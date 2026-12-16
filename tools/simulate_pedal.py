#!/usr/bin/env python3
"""Fixed-point simulator & Monte Carlo optimizer for Bafang M510RS pedal response.

Models the exact 1ms and 10ms loops reconstructed from:
  - cadence_sensor_tick_1ms   (0x0801898A)
  - torque_proc_tick_10ms     (0x0800EB62)
  - pas_assist_tick_10ms      (0x0800D80C)
  - motor_arbiter_tick_1ms    (0x0800BE00)

Modes:
  1. Default: compares Stock vs Tuned across 4 deterministic reference scenarios.
  2. --monte-carlo N: evaluates Stock vs Tuned over N randomized realistic starts
     plus 500 non-pedaling / bumpy-coast false-trigger safety trials.
  3. --optimize: prints a one-at-a-time parameter sensitivity sweep, searches
     firmware-legal combinations under 0.0% false triggers, evaluates Top-5 on
     the full Monte Carlo set, and optionally saves the winner (--write-best).
"""

from __future__ import annotations

import argparse
import copy
import csv
import json
import math
import os
import random
import statistics
import time
from dataclasses import dataclass

ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEFAULT_CONFIG = os.path.join(ROOT_DIR, "tuning", "pedal_response.json")
DEFAULT_BASELINE = os.path.join(ROOT_DIR, "tuning", "stock_baseline.json")

STOCK_ASSIST_RATIOS = [30, 60, 100, 140, 170, 200, 240, 340, 340]
WATTS_DENOM_LUT = [(5, 175), (10, 175), (20, 190), (30, 280), (40, 370), (60, 550)]


def iir_step(acc: int, out: int, inp: int, alpha: int, shift: int) -> tuple[int, int]:
    """Exact iir_filter_step (0x0801A74A) integer arithmetic."""
    delta = inp - out
    acc_new = acc + ((delta * alpha) >> shift)
    out_new = acc_new >> (14 - shift)
    return acc_new, out_new


def lut_denom(cadence_rpm: int) -> int:
    """Piecewise-linear interpolation matching 0x0802B11A LUT indexed by cadence_rpm."""
    if cadence_rpm <= WATTS_DENOM_LUT[0][0]:
        return WATTS_DENOM_LUT[0][1]
    for (x0, y0), (x1, y1) in zip(WATTS_DENOM_LUT, WATTS_DENOM_LUT[1:]):
        if cadence_rpm <= x1:
            return y0 + ((cadence_rpm - x0) * (y1 - y0)) // (x1 - x0)
    return WATTS_DENOM_LUT[-1][1]


def percentile(sorted_vals: list[float], p: float) -> float:
    if not sorted_vals:
        return 0.0
    if len(sorted_vals) == 1:
        return sorted_vals[0]
    k = (len(sorted_vals) - 1) * (p / 100.0)
    f = math.floor(k)
    c = math.ceil(k)
    if f == c:
        return sorted_vals[int(k)]
    return sorted_vals[f] + (sorted_vals[c] - sorted_vals[f]) * (k - f)


@dataclass
class SimResult:
    label: str
    trace: list[dict]
    peak_curr_180_a: float
    steady_curr_a: float
    first_power_ms: int | None
    first_power_deg: float | None
    t25_ms: int | None
    d25_deg: float | None
    t75_ms: int | None
    d75_deg: float | None


@dataclass(frozen=True)
class TrialSpec:
    level: int
    target_rpm: float
    accel_ms: float
    start_phase_deg: float
    peak_mv: int
    stroke_exp: float
    lr_asym: float
    thermal_zero_offset_mv: int
    post_coast_foot_mv: int
    is_post_coast: bool
    adc_noise_std_mv: float
    sched_phase_ms: int
    back_twitch_deg: float
    raw_wave: tuple[int, ...]
    fwd_angles: tuple[float, ...]
    back_flags: tuple[bool, ...]


@dataclass(frozen=True)
class SafetyTrial:
    post_coast_foot_mv: int
    thermal_zero_offset_mv: int
    sched_phase_ms: int
    jitter_edges: int
    raw_wave: tuple[int, ...]


@dataclass(frozen=True)
class FastMetrics:
    engaged: bool
    first_ms: int
    first_deg: float
    t50_ms: int
    d50_deg: float
    avg_curr_180_a: float
    steady_curr_a: float
    max_jerk_a: float


def _precompute_waveform(
    *,
    target_rpm: float,
    accel_ms: float,
    start_phase_deg: float,
    peak_mv: int,
    stroke_exp: float,
    lr_asym: float,
    thermal_zero_offset_mv: int,
    adc_noise_std_mv: float,
    back_twitch_deg: float,
    duration_ms: int,
    rng: random.Random,
) -> tuple[tuple[int, ...], tuple[float, ...], tuple[bool, ...]]:
    base_zero = 750 + thermal_zero_offset_mv
    span = peak_mv - base_zero
    raw_wave: list[int] = []
    fwd_angles: list[float] = []
    back_flags: list[bool] = []

    fwd_deg = 0.0
    twitch_progress = 0.0
    next_back_deg = 2.5
    twitch_ms = 40.0 if back_twitch_deg > 0.0 else 0.0

    for t in range(duration_ms):
        if back_twitch_deg > 0.0 and t < twitch_ms:
            twitch_progress += back_twitch_deg / twitch_ms
            if twitch_progress >= next_back_deg:
                next_back_deg += 2.5
                back_flags.append(True)
            else:
                back_flags.append(False)
            # Light initial weight shift during micro back-twitch
            force = 0.05 * (t / twitch_ms)
        else:
            back_flags.append(False)
            t_fwd = t - twitch_ms
            rpm_now = target_rpm * min(1.0, (t_fwd + 20.0) / accel_ms)
            fwd_deg += (rpm_now * 360.0) / 60000.0
            phase_deg = start_phase_deg + fwd_deg
            s = abs(math.sin(math.radians(phase_deg)))
            asym = 1.0 if ((int(phase_deg // 180.0)) % 2 == 0) else lr_asym
            force = (s ** stroke_exp) * asym

        fwd_angles.append(fwd_deg)
        noise = rng.gauss(0.0, adc_noise_std_mv) if adc_noise_std_mv > 0.0 else 0.0
        mv = int(round(base_zero + span * force + noise))
        if mv < 0:
            mv = 0
        elif mv > 3200:
            mv = 3200
        raw_wave.append(mv)

    return tuple(raw_wave), tuple(fwd_angles), tuple(back_flags)


def generate_riding_trials(n: int, seed: int = 42, duration_ms: int = 1200) -> list[TrialSpec]:
    rng = random.Random(seed)
    levels = [1, 2, 3, 4, 5, 6, 7, 8, 9]
    weights = [0.10, 0.14, 0.18, 0.16, 0.14, 0.10, 0.08, 0.05, 0.05]
    trials: list[TrialSpec] = []
    for _ in range(n):
        level = rng.choices(levels, weights=weights, k=1)[0]
        target_rpm = rng.triangular(25.0, 85.0, 52.0)
        accel_ms = rng.uniform(80.0, 320.0)
        start_phase = rng.uniform(0.0, 180.0)
        peak_mv = int(round(rng.triangular(1050.0, 2100.0, 1450.0)))
        stroke_exp = rng.uniform(1.15, 1.75)
        lr_asym = rng.uniform(0.88, 1.0)
        therm = int(round(max(-15.0, min(15.0, rng.gauss(0.0, 8.0)))))
        is_post_coast = rng.random() < 0.55
        post_foot = int(round(rng.uniform(780.0, 1150.0))) if is_post_coast else (750 + max(0, therm))
        noise_std = rng.uniform(6.0, 16.0)
        sched_phase = rng.randint(0, 9)
        back_twitch = rng.uniform(2.5, 5.5) if rng.random() < 0.15 else 0.0

        raw_wave, fwd_angles, back_flags = _precompute_waveform(
            target_rpm=target_rpm,
            accel_ms=accel_ms,
            start_phase_deg=start_phase,
            peak_mv=peak_mv,
            stroke_exp=stroke_exp,
            lr_asym=lr_asym,
            thermal_zero_offset_mv=therm,
            adc_noise_std_mv=noise_std,
            back_twitch_deg=back_twitch,
            duration_ms=duration_ms,
            rng=rng,
        )
        trials.append(
            TrialSpec(
                level=level,
                target_rpm=target_rpm,
                accel_ms=accel_ms,
                start_phase_deg=start_phase,
                peak_mv=peak_mv,
                stroke_exp=stroke_exp,
                lr_asym=lr_asym,
                thermal_zero_offset_mv=therm,
                post_coast_foot_mv=post_foot,
                is_post_coast=is_post_coast,
                adc_noise_std_mv=noise_std,
                sched_phase_ms=sched_phase,
                back_twitch_deg=back_twitch,
                raw_wave=raw_wave,
                fwd_angles=fwd_angles,
                back_flags=back_flags,
            )
        )
    return trials


def generate_safety_trials(n: int = 500, seed: int = 1042, duration_ms: int = 600) -> list[SafetyTrial]:
    rng = random.Random(seed)
    trials: list[SafetyTrial] = []
    for i in range(n):
        therm = int(round(max(-15.0, min(15.0, rng.gauss(0.0, 7.0)))))
        # Resting foot weight while coasting or stopped at a light
        foot_base = rng.uniform(750.0, 815.0)
        is_bumpy = i < (n // 5)  # 20% include road bumps + up to 2 jitter edges
        jitter_edges = rng.randint(1, 2) if is_bumpy else rng.randint(0, 1)
        noise_std = rng.uniform(10.0, 16.0)
        bump_t = rng.randint(60, 450) if is_bumpy else -1
        bump_amp = rng.uniform(18.0, 35.0) if is_bumpy else 0.0
        post_foot = int(round(rng.uniform(760.0, 1080.0))) if (i % 2 == 0) else 750
        sched_phase = rng.randint(0, 9)

        wave: list[int] = []
        for t in range(duration_ms):
            spike = bump_amp if (bump_t >= 0 and bump_t <= t < bump_t + 15) else 0.0
            mv = int(round(foot_base + therm + spike + rng.gauss(0.0, noise_std)))
            wave.append(max(0, min(3200, mv)))
        trials.append(
            SafetyTrial(
                post_coast_foot_mv=post_foot,
                thermal_zero_offset_mv=therm,
                sched_phase_ms=sched_phase,
                jitter_edges=jitter_edges,
                raw_wave=tuple(wave),
            )
        )
    return trials


def _extract_params(cfg: dict, level: int) -> tuple:
    torq_cfg = cfg["torque_sensor"]
    pas_cfg = cfg["pas_start"]
    ramp_cfg = cfg["soft_start_ramp"]
    slew_cfg = cfg["motor_current_slew"]

    zero_mv = int(torq_cfg["zero_mv"])
    run_thresh_mv = int(torq_cfg["running_threshold_mv"])
    startup_off_mv = int(torq_cfg["startup_deadzone_offset_mv"])
    rezero_en = bool(torq_cfg["dynamic_rezero_enabled"])
    rezero_max_mv = int(torq_cfg["dynamic_rezero_max_mv"])

    start_edges = max(2, (int(pas_cfg["start_degree_deg"]) * 72) // 180)
    start_torque_override = int(pas_cfg["start_torque_override_param"]) * 50

    min_ramp = int(ramp_cfg["min_ramp_ticks_10ms"])
    max_ramp = int(ramp_cfg["max_ramp_ticks_10ms"])
    ramp_down = int(ramp_cfg["ramp_down_ticks_10ms"])
    sens = int(ramp_cfg["start_sensitivity_by_level"][level - 1])
    step_sz = (max_ramp - min_ramp) // 7
    ramp_ticks = (max_ramp + step_sz) - step_sz * max(1, min(8, sens))
    ramp_up_step_q = 0xA000 // max(1, ramp_ticks)
    ramp_down_step_q = -(0xA000 // max(1, ramp_down))

    assist_ratio = STOCK_ASSIST_RATIOS[level - 1]
    curr_slew_up = max(1, int(slew_cfg["pas_ramp_up_raw"]) // 10)
    return (
        zero_mv,
        run_thresh_mv,
        startup_off_mv,
        rezero_en,
        rezero_max_mv,
        start_edges,
        start_torque_override,
        ramp_up_step_q,
        ramp_down_step_q,
        assist_ratio,
        curr_slew_up,
    )


def run_trial_fast(cfg: dict, trial: TrialSpec) -> FastMetrics:
    (
        zero_mv,
        run_thresh_mv,
        startup_off_mv,
        rezero_en,
        rezero_max_mv,
        start_edges,
        start_torque_override,
        ramp_up_step_q,
        ramp_down_step_q,
        assist_ratio,
        curr_slew_up,
    ) = _extract_params(cfg, trial.level)

    dyn_zero_mv = zero_mv if not rezero_en else max(zero_mv, min(trial.post_coast_foot_mv, rezero_max_mv))
    curr_slew_dn = 50
    max_curr_10ma = 6000

    prev_dir = 0
    forward_edges = 0
    period_edges = 0
    edge_timer_ms = 0
    cadence_rpm = 0
    cad_acc = 0
    cad_timeout_ms = 208

    torq_acc = 0
    filtered_torq = 0
    held_torque = 0
    ramped_q = 0
    pas_assist_demand = 0
    cmd_curr_10ma = 0
    next_edge_deg = 2.5

    raw_wave = trial.raw_wave
    fwd_angles = trial.fwd_angles
    back_flags = trial.back_flags
    sched_phase = trial.sched_phase_ms

    n = len(raw_wave)
    first_ms = -1
    first_deg = 999.0
    sum_curr_180 = 0
    cnt_curr_180 = 0
    peak_curr = 0
    max_jerk = 0
    prev_10ms_curr = 0
    curr_trace = [0] * n

    for t in range(n):
        angle_deg = fwd_angles[t]
        raw_mv = raw_wave[t]

        # 1) Cadence decoder @ 1ms (cadence_sensor_tick_1ms exact counters)
        edge_timer_ms += 1
        if back_flags[t]:
            # Small backward edge resets forward_edges & period_edges
            prev_dir = -1
            forward_edges = 0
            period_edges = 0
            edge_timer_ms = 0
            cadence_rpm = 0
            cad_acc = 0
        elif angle_deg >= next_edge_deg:
            next_edge_deg += 2.5
            forward_edges += 1
            if prev_dir != 1:
                prev_dir = 1
                period_edges = 0
                edge_timer_ms = 0
                cadence_rpm = 0
                cad_acc = 0
            else:
                period_edges += 1
                if period_edges >= 3 and edge_timer_ms > 0:
                    inst_rpm = (750 * 5 // edge_timer_ms) // 3 if period_edges == 3 else (250 * 5 // edge_timer_ms) // 3
                    if period_edges == 3:
                        cadence_rpm = inst_rpm
                        cad_acc = cadence_rpm << 2
                    else:
                        cad_acc, cadence_rpm = iir_step(cad_acc, cadence_rpm, inst_rpm, 4915, 12)
                    edge_timer_ms = 0
            cad_timeout_ms = max(25, min(208, 180000 // (144 * cadence_rpm + 1)))
        elif edge_timer_ms >= cad_timeout_ms:
            prev_dir = 0
            forward_edges = 0
            period_edges = 0
            cadence_rpm = 0
            cad_acc = 0

        # 2) Torque + PAS Assist @ 10ms
        if (t + sched_phase) % 10 == 0:
            thresh_mv = (dyn_zero_mv + startup_off_mv) if pas_assist_demand == 0 else run_thresh_mv
            if raw_mv <= thresh_mv:
                torq_acc = 0
                filtered_torq = 0
            else:
                raw_eff = raw_mv - thresh_mv
                torq_acc, filtered_torq = iir_step(torq_acc, filtered_torq, raw_eff, 6176, 12)

            if filtered_torq > held_torque:
                held_torque = filtered_torq
            else:
                k = 40 if cadence_rpm == 0 else cadence_rpm * 8
                held_torque = (held_torque * k) // (k | 1)

            if (forward_edges >= start_edges or held_torque >= start_torque_override) and held_torque > 0:
                cad_eff = 700 if cadence_rpm <= 20 else cadence_rpm * 35
                rider_power = (held_torque * cad_eff) // 10000
                watts = (rider_power * 637) // 1000
                assist_watts = (watts * assist_ratio) // 100
                denom = lut_denom(cadence_rpm)
                pct_1000 = min(1000, (assist_watts * 1000) // denom)
                target_q = (pct_1000 * 0xA000) // 1000
            else:
                target_q = 0

            delta_q = target_q - ramped_q
            if delta_q > ramp_up_step_q:
                ramped_q += ramp_up_step_q
            elif delta_q < ramp_down_step_q:
                ramped_q += ramp_down_step_q
            else:
                ramped_q = target_q
            pas_assist_demand = ramped_q // 10

            jerk = cmd_curr_10ma - prev_10ms_curr
            if jerk > max_jerk:
                max_jerk = jerk
            prev_10ms_curr = cmd_curr_10ma

        # 3) Motor arbiter @ 1ms
        target_curr_10ma = (pas_assist_demand * max_curr_10ma) >> 12
        diff_c = target_curr_10ma - cmd_curr_10ma
        if diff_c > curr_slew_up:
            cmd_curr_10ma += curr_slew_up
        elif diff_c < -curr_slew_dn:
            cmd_curr_10ma -= curr_slew_dn
        else:
            cmd_curr_10ma = target_curr_10ma

        curr_trace[t] = cmd_curr_10ma
        if cmd_curr_10ma > peak_curr:
            peak_curr = cmd_curr_10ma
        if first_ms < 0 and cmd_curr_10ma >= 50:  # >= 0.50 A
            first_ms = t
            first_deg = angle_deg
        if 0.0 < angle_deg <= 180.0:
            sum_curr_180 += cmd_curr_10ma
            cnt_curr_180 += 1

    thresh_50 = max(100, peak_curr // 2)  # 50% of trial's achieved steady current (floor 1.0A)
    t50_ms = n
    d50_deg = fwd_angles[-1]
    for t in range(n):
        if curr_trace[t] >= thresh_50:
            t50_ms = t
            d50_deg = fwd_angles[t]
            break

    engaged = first_ms >= 0
    if not engaged:
        first_ms = n
        first_deg = fwd_angles[-1]

    return FastMetrics(
        engaged=engaged,
        first_ms=first_ms,
        first_deg=first_deg,
        t50_ms=t50_ms,
        d50_deg=d50_deg,
        avg_curr_180_a=(sum_curr_180 / max(1, cnt_curr_180)) / 100.0,
        steady_curr_a=peak_curr / 100.0,
        max_jerk_a=max_jerk / 100.0,
    )


def run_safety_trial(cfg: dict, st: SafetyTrial) -> bool:
    """Return True if a non-pedaling trial triggers >= 0.50A motor assist."""
    (
        zero_mv,
        run_thresh_mv,
        startup_off_mv,
        rezero_en,
        rezero_max_mv,
        start_edges,
        start_torque_override,
        ramp_up_step_q,
        ramp_down_step_q,
        assist_ratio,
        curr_slew_up,
    ) = _extract_params(cfg, 6)

    dyn_zero_mv = zero_mv if not rezero_en else max(zero_mv, min(st.post_coast_foot_mv, rezero_max_mv))
    forward_edges = st.jitter_edges
    cadence_rpm = 0
    torq_acc = 0
    filtered_torq = 0
    held_torque = 0
    ramped_q = 0
    pas_assist_demand = 0
    cmd_curr_10ma = 0
    sched = st.sched_phase_ms

    for t, raw_mv in enumerate(st.raw_wave):
        if (t + sched) % 10 == 0:
            thresh_mv = (dyn_zero_mv + startup_off_mv) if pas_assist_demand == 0 else run_thresh_mv
            if raw_mv <= thresh_mv:
                torq_acc = 0
                filtered_torq = 0
            else:
                torq_acc, filtered_torq = iir_step(torq_acc, filtered_torq, raw_mv - thresh_mv, 6176, 12)
            if filtered_torq > held_torque:
                held_torque = filtered_torq
            else:
                held_torque = (held_torque * 40) // 41
            if (forward_edges >= start_edges or held_torque >= start_torque_override) and held_torque > 0:
                rider_power = (held_torque * 700) // 10000
                watts = (rider_power * 637) // 1000
                assist_watts = (watts * assist_ratio) // 100
                denom = lut_denom(cadence_rpm)
                pct_1000 = min(1000, (assist_watts * 1000) // denom)
                target_q = (pct_1000 * 0xA000) // 1000
            else:
                target_q = 0
            delta_q = target_q - ramped_q
            ramped_q += min(ramp_up_step_q, delta_q) if delta_q > 0 else max(ramp_down_step_q, delta_q)
            pas_assist_demand = ramped_q // 10

        target_curr = (pas_assist_demand * 6000) >> 12
        diff_c = target_curr - cmd_curr_10ma
        cmd_curr_10ma += min(curr_slew_up, diff_c) if diff_c > 0 else max(-50, diff_c)
        if cmd_curr_10ma >= 50:
            return True
    return False


def evaluate_config(cfg: dict, trials: list[TrialSpec], safety_trials: list[SafetyTrial]) -> dict:
    metrics = [run_trial_fast(cfg, tr) for tr in trials]
    false_cnt = sum(1 for st in safety_trials if run_safety_trial(cfg, st))

    first_ms = sorted(float(m.first_ms) for m in metrics)
    first_deg = sorted(m.first_deg for m in metrics)
    t50_ms = sorted(float(m.t50_ms) for m in metrics)
    d50_deg = sorted(m.d50_deg for m in metrics)
    jerks = sorted(m.max_jerk_a for m in metrics)
    avg180 = [m.avg_curr_180_a for m in metrics]

    n = len(metrics)
    mean_d50 = statistics.fmean(d50_deg)
    std_d50 = statistics.pstdev(d50_deg)
    p90_d50 = percentile(d50_deg, 90.0)
    mean_first_deg = statistics.fmean(first_deg)
    p95_jerk = percentile(jerks, 95.0)
    score = (
        1.0 * mean_d50
        + 0.6 * p90_d50
        + 0.5 * std_d50
        + 0.5 * mean_first_deg
        + 2.0 * max(0.0, p95_jerk - 3.5)
    )
    if false_cnt > 0:
        score += 10000.0 + 1000.0 * false_cnt

    return {
        "metrics": metrics,
        "false_cnt": false_cnt,
        "false_pct": 100.0 * false_cnt / max(1, len(safety_trials)),
        "engage_pct": 100.0 * sum(1 for m in metrics if m.engaged) / n,
        "first_ms": first_ms,
        "first_deg": first_deg,
        "t50_ms": t50_ms,
        "d50_deg": d50_deg,
        "jerks": jerks,
        "avg180_mean": statistics.fmean(avg180),
        "gt90_pct": 100.0 * sum(1 for d in d50_deg if d > 90.0) / n,
        "gt135_pct": 100.0 * sum(1 for d in d50_deg if d > 135.0) / n,
        "mean_first_ms": statistics.fmean(first_ms),
        "mean_first_deg": mean_first_deg,
        "p50_first_deg": percentile(first_deg, 50.0),
        "p90_first_deg": percentile(first_deg, 90.0),
        "p95_first_deg": percentile(first_deg, 95.0),
        "std_first_deg": statistics.pstdev(first_deg),
        "mean_t50_ms": statistics.fmean(t50_ms),
        "mean_d50_deg": mean_d50,
        "p50_d50_deg": percentile(d50_deg, 50.0),
        "p90_d50_deg": p90_d50,
        "p95_d50_deg": percentile(d50_deg, 95.0),
        "std_d50_deg": std_d50,
        "p95_jerk": p95_jerk,
        "score": score,
    }


def print_mc_report(
    stock_cfg: dict,
    tuned_cfg: dict,
    trials: list[TrialSpec],
    safety_trials: list[SafetyTrial],
) -> None:
    s_ev = evaluate_config(stock_cfg, trials, safety_trials)
    t_ev = evaluate_config(tuned_cfg, trials, safety_trials)
    n = len(trials)

    print(f"Monte Carlo Evaluation ({n} randomized starts + {len(safety_trials)} safety trials)")
    print(f"Stock: '{stock_cfg.get('profile_name')}' vs Tuned: '{tuned_cfg.get('profile_name')}'")
    print("=" * 82)

    def pct_red(a: float, b: float) -> str:
        if a <= 0.0:
            return "  n/a"
        return f"{((b - a) / a) * 100.0:+5.1f}%"

    print("\n[1] First Assist Detection (>0.5A)")
    print(f"  Mean   : Stock {s_ev['mean_first_ms']:6.1f} ms ({s_ev['mean_first_deg']:5.1f} deg) | Tuned {t_ev['mean_first_ms']:6.1f} ms ({t_ev['mean_first_deg']:5.1f} deg)  [{pct_red(s_ev['mean_first_deg'], t_ev['mean_first_deg'])}]")
    print(f"  p50    : Stock {percentile(s_ev['first_ms'],50):6.1f} ms ({s_ev['p50_first_deg']:5.1f} deg) | Tuned {percentile(t_ev['first_ms'],50):6.1f} ms ({t_ev['p50_first_deg']:5.1f} deg)")
    print(f"  p90    : Stock {percentile(s_ev['first_ms'],90):6.1f} ms ({s_ev['p90_first_deg']:5.1f} deg) | Tuned {percentile(t_ev['first_ms'],90):6.1f} ms ({t_ev['p90_first_deg']:5.1f} deg)")
    print(f"  p95    : Stock {percentile(s_ev['first_ms'],95):6.1f} ms ({s_ev['p95_first_deg']:5.1f} deg) | Tuned {percentile(t_ev['first_ms'],95):6.1f} ms ({t_ev['p95_first_deg']:5.1f} deg)")
    print(f"  StdDev : Stock {statistics.pstdev(s_ev['first_ms']):6.1f} ms ({s_ev['std_first_deg']:5.1f} deg) | Tuned {statistics.pstdev(t_ev['first_ms']):6.1f} ms ({t_ev['std_first_deg']:5.1f} deg)")

    print("\n[2] Usable Power (50% of steady assist)")
    print(f"  Mean   : Stock {s_ev['mean_t50_ms']:6.1f} ms ({s_ev['mean_d50_deg']:5.1f} deg) | Tuned {t_ev['mean_t50_ms']:6.1f} ms ({t_ev['mean_d50_deg']:5.1f} deg)  [{pct_red(s_ev['mean_d50_deg'], t_ev['mean_d50_deg'])}]")
    print(f"  p50    : Stock {percentile(s_ev['t50_ms'],50):6.1f} ms ({s_ev['p50_d50_deg']:5.1f} deg) | Tuned {percentile(t_ev['t50_ms'],50):6.1f} ms ({t_ev['p50_d50_deg']:5.1f} deg)")
    print(f"  p90    : Stock {percentile(s_ev['t50_ms'],90):6.1f} ms ({s_ev['p90_d50_deg']:5.1f} deg) | Tuned {percentile(t_ev['t50_ms'],90):6.1f} ms ({t_ev['p90_d50_deg']:5.1f} deg)")
    print(f"  p95    : Stock {percentile(s_ev['t50_ms'],95):6.1f} ms ({s_ev['p95_d50_deg']:5.1f} deg) | Tuned {percentile(t_ev['t50_ms'],95):6.1f} ms ({t_ev['p95_d50_deg']:5.1f} deg)")
    print(f"  StdDev : Stock {statistics.pstdev(s_ev['t50_ms']):6.1f} ms ({s_ev['std_d50_deg']:5.1f} deg) | Tuned {statistics.pstdev(t_ev['t50_ms']):6.1f} ms ({t_ev['std_d50_deg']:5.1f} deg)")

    print("\n[3] Consistency, Output Power & Safety")
    print(f"  >90 deg (quarter+ pedal lag) : Stock {s_ev['gt90_pct']:5.1f}% | Tuned {t_ev['gt90_pct']:5.1f}%")
    print(f"  >135 deg (near half-pedal)   : Stock {s_ev['gt135_pct']:5.1f}% | Tuned {t_ev['gt135_pct']:5.1f}%")
    print(f"  p95-p50 spread (usable deg)  : Stock {s_ev['p95_d50_deg']-s_ev['p50_d50_deg']:5.1f} deg | Tuned {t_ev['p95_d50_deg']-t_ev['p50_d50_deg']:5.1f} deg")
    print(f"  Avg 1st-half-pedal current   : Stock {s_ev['avg180_mean']:5.2f} A  | Tuned {t_ev['avg180_mean']:5.2f} A")
    print(f"  p95 10ms current jerk        : Stock {s_ev['p95_jerk']:5.2f} A  | Tuned {t_ev['p95_jerk']:5.2f} A")
    print(f"  False triggers ({len(safety_trials)} safety)  : Stock {s_ev['false_pct']:5.2f}% ({s_ev['false_cnt']}) | Tuned {t_ev['false_pct']:5.2f}% ({t_ev['false_cnt']})")

    print("\n[4] Condition Breakdown (Usable Power Delay: mean deg / mean ms)")
    subsets = [
        ("Fresh starts", [i for i, tr in enumerate(trials) if not tr.is_post_coast]),
        ("Post-coast w/ foot", [i for i, tr in enumerate(trials) if tr.is_post_coast]),
        ("Low assist (Lvl 1-3)", [i for i, tr in enumerate(trials) if tr.level <= 3]),
        ("Mid assist (Lvl 4-6)", [i for i, tr in enumerate(trials) if 4 <= tr.level <= 6]),
        ("High assist (Lvl 7-9)", [i for i, tr in enumerate(trials) if tr.level >= 7]),
        ("Dead-spot (0-30 / 150-180)", [i for i, tr in enumerate(trials) if tr.start_phase_deg <= 30.0 or tr.start_phase_deg >= 150.0]),
        ("Sweet-spot (45-135 deg)", [i for i, tr in enumerate(trials) if 45.0 <= tr.start_phase_deg <= 135.0]),
    ]
    for name, idxs in subsets:
        sm = [s_ev["metrics"][i] for i in idxs]
        tm = [t_ev["metrics"][i] for i in idxs]
        sd = statistics.fmean(m.d50_deg for m in sm)
        sms = statistics.fmean(m.t50_ms for m in sm)
        td = statistics.fmean(m.d50_deg for m in tm)
        tms = statistics.fmean(m.t50_ms for m in tm)
        print(f"  {name:28s} (n={len(idxs):4d}): Stock {sd:5.1f}d ({sms:5.0f}ms) -> Tuned {td:5.1f}d ({tms:5.0f}ms) [{pct_red(sd, td)}]")


def run_optimize(
    stock_cfg: dict,
    mc_trials_n: int,
    opt_trials_n: int,
    seed: int,
    write_best_path: str | None,
) -> None:
    t0 = time.perf_counter()
    opt_trials = generate_riding_trials(opt_trials_n, seed=seed)
    safety_trials = generate_safety_trials(500, seed=seed + 1000)

    print(f"Parameter Sensitivity Sweep (n={opt_trials_n} paired starts, {len(safety_trials)} safety trials)")
    print("=" * 82)
    base_ev = evaluate_config(stock_cfg, opt_trials, safety_trials)
    print(f"  {'Baseline (stock)':42s} | first={base_ev['mean_first_deg']:5.1f}d | d50={base_ev['mean_d50_deg']:5.1f}d (p90={base_ev['p90_d50_deg']:5.1f}d) | >90d={base_ev['gt90_pct']:4.1f}% | false={base_ev['false_pct']:4.1f}%")

    def test_one(label: str, mutator) -> None:
        c = copy.deepcopy(stock_cfg)
        mutator(c)
        ev = evaluate_config(c, opt_trials, safety_trials)
        print(f"  {label:42s} | first={ev['mean_first_deg']:5.1f}d | d50={ev['mean_d50_deg']:5.1f}d (p90={ev['p90_d50_deg']:5.1f}d) | >90d={ev['gt90_pct']:4.1f}% | false={ev['false_pct']:4.1f}%")

    for dz in (150, 110, 90, 75, 60):
        test_one(f"startup_deadzone_offset_mv = {dz}", lambda c, v=dz: c["torque_sensor"].__setitem__("startup_deadzone_offset_mv", v))
    for rz_en, rz_max in [(True, 799), (True, 783), (True, 767), (False, 783)]:
        lbl = f"dynamic_rezero = {'OFF' if not rz_en else str(rz_max)+'mV'}"
        def _mut_rz(c, en=rz_en, mx=rz_max):
            c["torque_sensor"]["dynamic_rezero_enabled"] = en
            c["torque_sensor"]["dynamic_rezero_max_mv"] = mx
        test_one(lbl, _mut_rz)
    for deg in (7, 5):
        test_one(f"start_degree_deg = {deg}", lambda c, v=deg: c["pas_start"].__setitem__("start_degree_deg", v))
    for ovr in (20, 14, 12):
        test_one(f"start_torque_override_param = {ovr}", lambda c, v=ovr: c["pas_start"].__setitem__("start_torque_override_param", v))
    test_one("fast_ramp (max=70, sens=[6..8])", lambda c: (
        c["soft_start_ramp"].__setitem__("min_ramp_ticks_10ms", 20),
        c["soft_start_ramp"].__setitem__("max_ramp_ticks_10ms", 70),
        c["soft_start_ramp"].__setitem__("start_sensitivity_by_level", [6, 7, 7, 7, 8, 8, 8, 8, 8]),
    ))
    test_one("pas_ramp_up_raw = 400 (0.40A/ms)", lambda c: c["motor_current_slew"].__setitem__("pas_ramp_up_raw", 400))

    # Firmware-legal candidate grid (all dynamic_rezero_max_mv pass Thumb-2 CMP.W encoding)
    ramp_presets = [
        ("smooth_fast", 20, 80, [6, 6, 7, 7, 7, 8, 8, 8, 8], 350),
        ("balanced_snappy", 20, 70, [6, 7, 7, 7, 8, 8, 8, 8, 8], 400),
        ("very_snappy", 20, 55, [7, 7, 7, 8, 8, 8, 8, 8, 8], 450),
        ("ultra_instant", 20, 40, [8, 8, 8, 8, 8, 8, 8, 8, 8], 550),
    ]
    rezero_opts = [(False, 783), (True, 767), (True, 783), (True, 799)]
    deadzone_opts = [85, 95, 105, 115, 130]
    deg_opts = [5, 7]
    ovr_opts = [12, 16, 20]

    candidates: list[tuple[dict, str, dict]] = []
    for dz in deadzone_opts:
        for rz_en, rz_mx in rezero_opts:
            for sdeg in deg_opts:
                for ovr in ovr_opts:
                    for r_name, mn_r, mx_r, sens, slew_r in ramp_presets:
                        cfg = copy.deepcopy(stock_cfg)
                        cfg["profile_name"] = "mc_optimized_pedal_v2"
                        cfg["force_override_eeprom"] = True
                        cfg["torque_sensor"]["startup_deadzone_offset_mv"] = dz
                        cfg["torque_sensor"]["dynamic_rezero_enabled"] = rz_en
                        cfg["torque_sensor"]["dynamic_rezero_max_mv"] = rz_mx
                        cfg["pas_start"]["start_degree_deg"] = sdeg
                        cfg["pas_start"]["start_torque_override_param"] = ovr
                        cfg["soft_start_ramp"]["min_ramp_ticks_10ms"] = mn_r
                        cfg["soft_start_ramp"]["max_ramp_ticks_10ms"] = mx_r
                        cfg["soft_start_ramp"]["start_sensitivity_by_level"] = list(sens)
                        cfg["motor_current_slew"]["pas_ramp_up_raw"] = slew_r
                        ev = evaluate_config(cfg, opt_trials, safety_trials)
                        tag = f"dz={dz} rz={'OFF' if not rz_en else rz_mx} deg={sdeg} ovr={ovr} {r_name}"
                        candidates.append((ev, tag, cfg))

    safe_cands = [c for c in candidates if c[0]["false_cnt"] == 0]
    safe_cands.sort(key=lambda c: c[0]["score"])
    print(f"\nEvaluated {len(candidates)} combinations; {len(safe_cands)} achieved 0.0% false triggers.")
    if not safe_cands:
        raise RuntimeError("No candidate achieved 0.0% false triggers on the safety suite!")

    full_trials = generate_riding_trials(mc_trials_n, seed=seed)
    top5_full: list[tuple[dict, str, dict]] = []
    for _, tag, cfg in safe_cands[:5]:
        ev_full = evaluate_config(cfg, full_trials, safety_trials)
        top5_full.append((ev_full, tag, cfg))
    top5_full.sort(key=lambda c: c[0]["score"])

    print(f"\nTop-5 Leaderboard (evaluated on {mc_trials_n} randomized trials + {len(safety_trials)} safety trials):")
    print("=" * 82)
    for rank, (ev, tag, _) in enumerate(top5_full, 1):
        print(
            f"  #{rank} score={ev['score']:6.2f} | {tag}\n"
            f"     first={ev['mean_first_deg']:4.1f}d ({ev['mean_first_ms']:4.0f}ms) | "
            f"usable={ev['mean_d50_deg']:4.1f}d (p90={ev['p90_d50_deg']:4.1f}d std={ev['std_d50_deg']:4.1f}d) | "
            f">90d={ev['gt90_pct']:4.1f}% | jerk_p95={ev['p95_jerk']:4.2f}A | false={ev['false_pct']:4.1f}%"
        )

    winner_ev, winner_tag, winner_cfg = top5_full[0]
    winner_cfg["description"] = (
        f"Monte Carlo optimized ({mc_trials_n} trials, 0% false triggers): "
        f"{winner_tag}. Mean usable power={winner_ev['mean_d50_deg']:.1f} deg "
        f"({winner_ev['mean_t50_ms']:.0f} ms), p90={winner_ev['p90_d50_deg']:.1f} deg."
    )
    print(f"\nCompleted in {time.perf_counter() - t0:.2f}s.")

    if write_best_path:
        os.makedirs(os.path.dirname(os.path.abspath(write_best_path)), exist_ok=True)
        with open(write_best_path, "w", encoding="utf-8") as f:
            json.dump(winner_cfg, f, indent=2)
            f.write("\n")
        print(f"Saved winning config to {write_best_path}")


def simulate_scenario(
    cfg: dict,
    *,
    label: str,
    level: int,
    rpm: float,
    start_phase_deg: float,
    peak_mv: int,
    post_coast_foot_mv: int,
    duration_ms: int = 1600,
) -> SimResult:
    """Deterministic single-scenario simulation with full per-ms trace output."""
    (
        zero_mv,
        run_thresh_mv,
        startup_off_mv,
        rezero_en,
        rezero_max_mv,
        start_edges,
        start_torque_override,
        ramp_up_step_q,
        ramp_down_step_q,
        assist_ratio,
        curr_slew_up,
    ) = _extract_params(cfg, level)

    dyn_zero_mv = zero_mv if not rezero_en else max(zero_mv, min(post_coast_foot_mv, rezero_max_mv))
    curr_slew_dn = 50
    max_curr_10ma = 6000

    prev_dir = 0
    forward_edges = 0
    period_edges = 0
    edge_timer_ms = 0
    cadence_rpm = 0
    cad_acc = 0
    cad_timeout_ms = 208
    torq_acc = 0
    filtered_torq = 0
    held_torque = 0
    ramped_q = 0
    pas_assist_demand = 0
    cmd_curr_10ma = 0
    angle_deg = 0.0
    next_edge_deg = 2.5

    deg_per_ms = (rpm * 360.0) / 60000.0
    trace: list[dict] = []

    for t in range(duration_ms):
        angle_deg += deg_per_ms
        phase_rad = math.radians(start_phase_deg + angle_deg)
        pedal_force = abs(math.sin(phase_rad)) ** 1.25
        raw_mv = min(3200, int(round(zero_mv + (peak_mv - zero_mv) * pedal_force)))

        edge_timer_ms += 1
        if angle_deg >= next_edge_deg:
            next_edge_deg += 2.5
            forward_edges += 1
            if prev_dir != 1:
                prev_dir = 1
                period_edges = 0
                edge_timer_ms = 0
                cadence_rpm = 0
                cad_acc = 0
            else:
                period_edges += 1
                if period_edges >= 3 and edge_timer_ms > 0:
                    inst_rpm = (750 * 5 // edge_timer_ms) // 3 if period_edges == 3 else (250 * 5 // edge_timer_ms) // 3
                    if period_edges == 3:
                        cadence_rpm = inst_rpm
                        cad_acc = cadence_rpm << 2
                    else:
                        cad_acc, cadence_rpm = iir_step(cad_acc, cadence_rpm, inst_rpm, 4915, 12)
                    edge_timer_ms = 0
            cad_timeout_ms = max(25, min(208, 180000 // (144 * cadence_rpm + 1)))
        elif edge_timer_ms >= cad_timeout_ms:
            prev_dir = 0
            forward_edges = 0
            period_edges = 0
            cadence_rpm = 0
            cad_acc = 0

        if t % 10 == 0:
            thresh_mv = (dyn_zero_mv + startup_off_mv) if pas_assist_demand == 0 else run_thresh_mv
            if raw_mv <= thresh_mv:
                torq_acc = 0
                filtered_torq = 0
            else:
                torq_acc, filtered_torq = iir_step(torq_acc, filtered_torq, raw_mv - thresh_mv, 6176, 12)

            if filtered_torq > held_torque:
                held_torque = filtered_torq
            else:
                k = 40 if cadence_rpm == 0 else cadence_rpm * 8
                held_torque = (held_torque * k) // (k | 1)

            if (forward_edges >= start_edges or held_torque >= start_torque_override) and held_torque > 0:
                cad_eff = 700 if cadence_rpm <= 20 else cadence_rpm * 35
                rider_power = (held_torque * cad_eff) // 10000
                watts = (rider_power * 637) // 1000
                assist_watts = (watts * assist_ratio) // 100
                denom = lut_denom(cadence_rpm)
                pct_1000 = min(1000, (assist_watts * 1000) // denom)
                target_q = (pct_1000 * 0xA000) // 1000
            else:
                target_q = 0

            delta_q = target_q - ramped_q
            if delta_q > ramp_up_step_q:
                ramped_q += ramp_up_step_q
            elif delta_q < ramp_down_step_q:
                ramped_q += ramp_down_step_q
            else:
                ramped_q = target_q
            pas_assist_demand = ramped_q // 10

        target_curr_10ma = (pas_assist_demand * max_curr_10ma) >> 12
        diff_c = target_curr_10ma - cmd_curr_10ma
        if diff_c > curr_slew_up:
            cmd_curr_10ma += curr_slew_up
        elif diff_c < -curr_slew_dn:
            cmd_curr_10ma -= curr_slew_dn
        else:
            cmd_curr_10ma = target_curr_10ma

        trace.append(
            {
                "t_ms": t,
                "angle_deg": round(angle_deg, 2),
                "raw_mv": raw_mv,
                "eff_torq_mv": filtered_torq,
                "edges": forward_edges,
                "rpm": cadence_rpm,
                "demand_q12": pas_assist_demand,
                "curr_a": cmd_curr_10ma / 100.0,
            }
        )

    half_pedal = [r["curr_a"] for r in trace if r["angle_deg"] <= 180.0]
    peak_180 = max(half_pedal) if half_pedal else 0.0
    steady_curr = max(r["curr_a"] for r in trace)
    ref_curr = steady_curr if steady_curr > 0.1 else 1.0

    def first_crossing(thresh_a: float) -> tuple[int | None, float | None]:
        for r in trace:
            if r["curr_a"] >= thresh_a:
                return r["t_ms"], r["angle_deg"]
        return None, None

    t_first, d_first = first_crossing(0.5)
    t25, d25 = first_crossing(0.25 * ref_curr)
    t75, d75 = first_crossing(0.75 * ref_curr)

    return SimResult(
        label=label,
        trace=trace,
        peak_curr_180_a=peak_180,
        steady_curr_a=steady_curr,
        first_power_ms=t_first,
        first_power_deg=d_first,
        t25_ms=t25,
        d25_deg=d25,
        t75_ms=t75,
        d75_deg=d75,
    )


def fmt_pt(ms: int | None, deg: float | None) -> str:
    if ms is None or deg is None:
        return "never"
    return f"{ms:4d}ms ({deg:5.1f} deg / {deg/360.0:.2f} rev)"


def ascii_curve(stock: SimResult, tuned: SimResult, max_deg: float = 180.0) -> str:
    lines = ["Angle   Stock (A)             Tuned (A)"]
    peak = max(stock.steady_curr_a, tuned.steady_curr_a, 1.0)
    for deg_mark in range(0, int(max_deg) + 1, 15):
        s_row = min(stock.trace, key=lambda r: abs(r["angle_deg"] - deg_mark))
        t_row = min(tuned.trace, key=lambda r: abs(r["angle_deg"] - deg_mark))
        sb = "#" * int(round(16 * s_row["curr_a"] / peak))
        tb = "#" * int(round(16 * t_row["curr_a"] / peak))
        lines.append(
            f"{deg_mark:3d} deg {s_row['curr_a']:5.1f}A [{sb:<16s}] | {t_row['curr_a']:5.1f}A [{tb:<16s}]"
        )
    return "\n".join(lines)


def main() -> None:
    parser = argparse.ArgumentParser(description="Simulate and optimize M510RS pedal engagement.")
    parser.add_argument("--config", default=DEFAULT_CONFIG, help="Tuned config JSON path")
    parser.add_argument("--baseline", default=DEFAULT_BASELINE, help="Stock baseline JSON path")
    parser.add_argument("--monte-carlo", type=int, nargs="?", const=2000, default=None, help="Run N randomized starts + 500 safety trials")
    parser.add_argument("--optimize", action="store_true", help="Run parameter sensitivity sweep and multi-objective grid search")
    parser.add_argument("--opt-trials", type=int, default=400, help="Trials per grid candidate in --optimize")
    parser.add_argument("--mc-trials", type=int, default=2000, help="Full Monte Carlo trial count for Top-5 re-ranking in --optimize")
    parser.add_argument("--write-best", default=None, help="Write winning --optimize config JSON to this path")
    parser.add_argument("--seed", type=int, default=42, help="RNG seed for randomized trials")
    parser.add_argument("--level", type=int, default=None, help="Override assist level (1..9) for single scenario")
    parser.add_argument("--rpm", type=float, default=None, help="Override cadence RPM for single scenario")
    parser.add_argument("--peak-mv", type=int, default=None, help="Override peak torque sensor mV")
    parser.add_argument("--csv", default=None, help="Optional CSV output path for the first deterministic scenario")
    args = parser.parse_args()

    with open(args.baseline, "r", encoding="utf-8") as f:
        stock_cfg = json.load(f)

    if args.optimize:
        run_optimize(stock_cfg, args.mc_trials, args.opt_trials, args.seed, args.write_best)
        return

    with open(args.config, "r", encoding="utf-8") as f:
        tuned_cfg = json.load(f)

    if args.monte_carlo is not None:
        trials = generate_riding_trials(args.monte_carlo, seed=args.seed)
        safety = generate_safety_trials(500, seed=args.seed + 1000)
        print_mc_report(stock_cfg, tuned_cfg, trials, safety)
        return

    scenarios = [
        ("1. Fresh start near TDC (Lvl 3, 50 RPM, peak 1350mV, clean 750mV zero)",
         dict(level=3, rpm=50.0, start_phase_deg=10.0, peak_mv=1350, post_coast_foot_mv=750)),
        ("2. Post-coasting w/ foot on pedal (Lvl 3, 50 RPM, peak 1350mV, drifted zero)",
         dict(level=3, rpm=50.0, start_phase_deg=10.0, peak_mv=1350, post_coast_foot_mv=1050)),
        ("3. Standing firm push from stop (Lvl 2, 25 RPM, peak 1800mV, clean zero)",
         dict(level=2, rpm=25.0, start_phase_deg=25.0, peak_mv=1800, post_coast_foot_mv=750)),
        ("4. High assist after coasting (Lvl 6, 55 RPM, peak 1400mV, drifted zero)",
         dict(level=6, rpm=55.0, start_phase_deg=10.0, peak_mv=1400, post_coast_foot_mv=1050)),
    ]

    if args.level or args.rpm or args.peak_mv:
        scenarios = [(
            f"Custom (Lvl {args.level or 3}, {args.rpm or 50.0} RPM, peak {args.peak_mv or 1350}mV)",
            dict(
                level=args.level or 3,
                rpm=args.rpm or 50.0,
                start_phase_deg=10.0,
                peak_mv=args.peak_mv or 1350,
                post_coast_foot_mv=1050,
            ),
        )]

    print(f"Simulating '{tuned_cfg.get('profile_name')}' vs '{stock_cfg.get('profile_name')}'")
    print("=" * 78)

    csv_rows: list[dict] = []
    for idx, (title, kw) in enumerate(scenarios):
        s_res = simulate_scenario(stock_cfg, label="Stock", **kw)
        t_res = simulate_scenario(tuned_cfg, label="Tuned", **kw)
        print(f"\n{title}")
        print(f"  First >0.5A : Stock={fmt_pt(s_res.first_power_ms, s_res.first_power_deg)} | Tuned={fmt_pt(t_res.first_power_ms, t_res.first_power_deg)}")
        print(f"  25% Power   : Stock={fmt_pt(s_res.t25_ms, s_res.d25_deg)} | Tuned={fmt_pt(t_res.t25_ms, t_res.d25_deg)}")
        print(f"  75% Power   : Stock={fmt_pt(s_res.t75_ms, s_res.d75_deg)} | Tuned={fmt_pt(t_res.t75_ms, t_res.d75_deg)}")
        print(f"  Peak <=180d : Stock={s_res.peak_curr_180_a:5.1f} A (steady {s_res.steady_curr_a:4.1f} A) | Tuned={t_res.peak_curr_180_a:5.1f} A (steady {t_res.steady_curr_a:4.1f} A)")
        if idx in (0, 1):
            print("\n" + ascii_curve(s_res, t_res))
        if idx == 0 and args.csv:
            for sr, tr in zip(s_res.trace, t_res.trace):
                csv_rows.append({
                    "t_ms": sr["t_ms"],
                    "angle_deg": sr["angle_deg"],
                    "raw_mv": sr["raw_mv"],
                    "stock_curr_a": sr["curr_a"],
                    "tuned_curr_a": tr["curr_a"],
                })

    if args.csv and csv_rows:
        os.makedirs(os.path.dirname(os.path.abspath(args.csv)), exist_ok=True)
        with open(args.csv, "w", newline="", encoding="utf-8") as f:
            writer = csv.DictWriter(f, fieldnames=list(csv_rows[0].keys()))
            writer.writeheader()
            writer.writerows(csv_rows)
        print(f"\nWrote CSV trace to {args.csv}")


if __name__ == "__main__":
    main()
