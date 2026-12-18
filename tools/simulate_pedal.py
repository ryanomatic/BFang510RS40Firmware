#!/usr/bin/env python3
"""Fixed-point simulator & parallel Monte Carlo optimizer for Bafang M510RS pedal response.

Models the exact 1ms and 10ms loops reconstructed from:
  - cadence_sensor_tick_1ms   (0x0801898A)
  - torque_proc_tick_10ms     (0x0800EB62)
  - pas_assist_tick_10ms      (0x0800D80C)
  - motor_arbiter_tick_1ms    (0x0800BE00)

Modes:
  1. Default: compares Stock vs Tuned across 4 deterministic reference scenarios.
  2. --monte-carlo N: evaluates Stock vs Tuned (and optional --compare configs)
     over N randomized starts + 1,000-trial post-coast stress suite + 1,000
     hardened non-pedaling safety trials + stop-pedaling cutout verification.
  3. --optimize: prints a one-at-a-time sensitivity sweep, searches thousands
     of firmware-legal combinations in parallel across all CPU cores under
     0/1000 false triggers, re-ranks top overall and family-constrained configs
     on the full benchmark, and optionally saves the winner (--write-best).
"""

from __future__ import annotations

import argparse
import concurrent.futures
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


@dataclass(frozen=True)
class ExtractedParams:
    zero_mv: int
    run_thresh_mv: int
    startup_off_mv: int
    rezero_en: bool
    rezero_max_mv: int
    iir_alpha: int
    gate_only_deadzone: bool
    start_edges: int
    start_torque_override: int
    startup_cad_eff_floor: int
    zero_cadence_decay_k: int
    ramp_up_by_level: tuple[int, ...]
    ramp_down_step_q: int
    curr_slew_up: int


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
    freehub_slack_deg: float
    raw_wave: tuple[int, ...]
    fwd_angles: tuple[float, ...]
    back_flags: tuple[bool, ...]


@dataclass(frozen=True)
class SafetyTrial:
    post_coast_foot_mv: int
    thermal_zero_offset_mv: int
    sched_phase_ms: int
    jitter_edges: int
    is_harsh: bool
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
    freehub_slack_deg: float = 0.0,
    duration_ms: int,
    rng: random.Random,
    samples_per_ms: int = 1,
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

    if samples_per_ms not in (1, 2):
        raise ValueError("Expected one or two samples per millisecond")
    for tick in range(duration_ms * samples_per_ms):
        t = tick / samples_per_ms
        if back_twitch_deg > 0.0 and t < twitch_ms:
            twitch_progress += back_twitch_deg / twitch_ms / samples_per_ms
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
            fwd_deg += (rpm_now * 360.0) / 60000.0 / samples_per_ms
            phase_deg = start_phase_deg + fwd_deg
            s = abs(math.sin(math.radians(phase_deg)))
            asym = 1.0 if ((int(phase_deg // 180.0)) % 2 == 0) else lr_asym
            stroke_force = (s ** stroke_exp) * asym
            if freehub_slack_deg > 0.0 and fwd_deg < freehub_slack_deg:
                engage_frac = fwd_deg / freehub_slack_deg
                force = 0.08 * (1.0 - engage_frac) + stroke_force * engage_frac
            else:
                force = stroke_force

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
            freehub_slack_deg=0.0,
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
                freehub_slack_deg=0.0,
                raw_wave=raw_wave,
                fwd_angles=fwd_angles,
                back_flags=back_flags,
            )
        )
    return trials


def generate_post_coast_stress_trials(n: int = 1000, seed: int = 2042, duration_ms: int = 1200) -> list[TrialSpec]:
    """Generate challenging post-coasting resume trials (warm drift, foot preload, freehub slack, back-twitch)."""
    rng = random.Random(seed)
    levels = [1, 2, 3, 4, 5, 6, 7, 8, 9]
    weights = [0.10, 0.14, 0.18, 0.16, 0.14, 0.10, 0.08, 0.05, 0.05]
    trials: list[TrialSpec] = []
    for _ in range(n):
        level = rng.choices(levels, weights=weights, k=1)[0]
        target_rpm = rng.triangular(40.0, 85.0, 62.0)
        accel_ms = rng.uniform(60.0, 220.0)
        start_phase = rng.uniform(0.0, 180.0)
        peak_mv = int(round(rng.triangular(1050.0, 2100.0, 1450.0)))
        stroke_exp = rng.uniform(1.15, 1.75)
        lr_asym = rng.uniform(0.88, 1.0)
        therm = int(round(max(-15.0, min(25.0, rng.gauss(5.0, 9.0)))))
        post_foot = int(round(rng.uniform(780.0, 1150.0)))
        noise_std = rng.uniform(6.0, 16.0)
        sched_phase = rng.randint(0, 9)
        back_twitch = rng.uniform(2.5, 6.0) if rng.random() < 0.25 else 0.0
        freehub_slack = rng.uniform(2.0, 10.0)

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
            freehub_slack_deg=freehub_slack,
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
                is_post_coast=True,
                adc_noise_std_mv=noise_std,
                sched_phase_ms=sched_phase,
                back_twitch_deg=back_twitch,
                freehub_slack_deg=freehub_slack,
                raw_wave=raw_wave,
                fwd_angles=fwd_angles,
                back_flags=back_flags,
            )
        )
    return trials


def generate_safety_trials(n: int = 1000, seed: int = 1042, duration_ms: int = 600) -> list[SafetyTrial]:
    """Generate non-pedaling / bumpy-coast trials: first 500 match v2 baseline, remaining are harsh."""
    rng = random.Random(seed)
    trials: list[SafetyTrial] = []
    base_n = min(n, 500)
    for i in range(base_n):
        therm = int(round(max(-15.0, min(15.0, rng.gauss(0.0, 7.0)))))
        foot_base = rng.uniform(750.0, 815.0)
        is_bumpy = i < (base_n // 5)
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
                is_harsh=False,
                raw_wave=tuple(wave),
            )
        )

    for j in range(max(0, n - base_n)):
        therm = int(round(max(-10.0, min(22.0, rng.gauss(6.0, 8.0)))))
        foot_base = rng.uniform(755.0, 825.0)
        is_bumpy = rng.random() < 0.40
        jitter_edges = rng.randint(1, 2) if is_bumpy else rng.randint(0, 1)
        noise_std = rng.uniform(10.0, 17.0)
        bump1_t = rng.randint(40, 260) if is_bumpy else -1
        bump2_t = rng.randint(300, 500) if is_bumpy else -1
        bump1_amp = rng.uniform(20.0, 45.0) if is_bumpy else 0.0
        bump2_amp = rng.uniform(20.0, 45.0) if is_bumpy else 0.0
        post_foot = int(round(rng.uniform(760.0, 1080.0))) if (j % 2 == 0) else 750
        sched_phase = rng.randint(0, 9)

        wave = []
        for t in range(duration_ms):
            spike = 0.0
            if bump1_t >= 0 and bump1_t <= t < bump1_t + 20:
                spike += bump1_amp
            if bump2_t >= 0 and bump2_t <= t < bump2_t + 20:
                spike += bump2_amp
            mv = int(round(foot_base + therm + spike + rng.gauss(0.0, noise_std)))
            wave.append(max(0, min(3200, mv)))
        trials.append(
            SafetyTrial(
                post_coast_foot_mv=post_foot,
                thermal_zero_offset_mv=therm,
                sched_phase_ms=sched_phase,
                jitter_edges=jitter_edges,
                is_harsh=True,
                raw_wave=tuple(wave),
            )
        )
    return trials


def _extract_params(cfg: dict) -> ExtractedParams:
    torq_cfg = cfg["torque_sensor"]
    pas_cfg = cfg["pas_start"]
    ramp_cfg = cfg["soft_start_ramp"]
    slew_cfg = cfg["motor_current_slew"]

    zero_mv = int(torq_cfg["zero_mv"])
    run_thresh_mv = int(torq_cfg["running_threshold_mv"])
    startup_off_mv = int(torq_cfg["startup_deadzone_offset_mv"])
    rezero_en = bool(torq_cfg["dynamic_rezero_enabled"])
    rezero_max_mv = int(torq_cfg["dynamic_rezero_max_mv"])
    iir_alpha = int(torq_cfg.get("iir_alpha", 6176))
    gate_only_deadzone = bool(torq_cfg.get("gate_only_deadzone", False))

    min_start_edges = int(pas_cfg.get("min_start_edges", 2))
    ovr_scale = int(pas_cfg.get("start_torque_override_scale_mv", 50))
    start_edges = max(min_start_edges, (int(pas_cfg["start_degree_deg"]) * 72) // 180)
    start_torque_override = int(pas_cfg["start_torque_override_param"]) * ovr_scale
    startup_cad_eff_floor = int(pas_cfg.get("startup_cad_eff_floor", 700))
    zero_cadence_decay_k = int(pas_cfg.get("zero_cadence_decay_k", 40))

    min_ramp = int(ramp_cfg["min_ramp_ticks_10ms"])
    max_ramp = int(ramp_cfg["max_ramp_ticks_10ms"])
    ramp_down = int(ramp_cfg["ramp_down_ticks_10ms"])
    step_sz = (max_ramp - min_ramp) // 7
    ramp_up_by_level = tuple(
        0xA000 // max(1, (max_ramp + step_sz) - step_sz * max(1, min(8, int(s))))
        for s in ramp_cfg["start_sensitivity_by_level"]
    )
    ramp_down_step_q = -(0xA000 // max(1, ramp_down))
    curr_slew_up = max(1, int(slew_cfg["pas_ramp_up_raw"]) // 10)

    return ExtractedParams(
        zero_mv=zero_mv,
        run_thresh_mv=run_thresh_mv,
        startup_off_mv=startup_off_mv,
        rezero_en=rezero_en,
        rezero_max_mv=rezero_max_mv,
        iir_alpha=iir_alpha,
        gate_only_deadzone=gate_only_deadzone,
        start_edges=start_edges,
        start_torque_override=start_torque_override,
        startup_cad_eff_floor=startup_cad_eff_floor,
        zero_cadence_decay_k=zero_cadence_decay_k,
        ramp_up_by_level=ramp_up_by_level,
        ramp_down_step_q=ramp_down_step_q,
        curr_slew_up=curr_slew_up,
    )


def run_trial_fast(p: ExtractedParams, trial: TrialSpec, *, period_ms: int = 10, trace=None) -> FastMetrics:
    dyn_zero_mv = p.zero_mv if not p.rezero_en else max(p.zero_mv, min(trial.post_coast_foot_mv, p.rezero_max_mv))
    ramp_up_step_q = p.ramp_up_by_level[trial.level - 1]
    ramp_down_step_q = p.ramp_down_step_q
    assist_ratio = STOCK_ASSIST_RATIOS[trial.level - 1]
    curr_slew_up = p.curr_slew_up
    curr_slew_dn = 50
    max_curr_10ma = 6000
    iir_alpha = p.iir_alpha

    if period_ms not in (2, 4, 5, 10):
        raise ValueError("Expected a 2, 4, 5 or 10 ms pedal period")
    if period_ms != 10:
        # Approximate the same time constants at the experimental pedal rate.
        iir_alpha = round(16384 * (1 - (1 - iir_alpha / 16384) ** (period_ms / 10)))
        ramp_up_step_q = ramp_up_step_q * period_ms // 10
        ramp_down_step_q = -((-ramp_down_step_q) * period_ms // 10)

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

        # 2) Torque and PAS (non-stock periods are model-only experiments)
        if (t + sched_phase) % period_ms == 0:
            thresh_mv = (dyn_zero_mv + p.startup_off_mv) if pas_assist_demand == 0 else p.run_thresh_mv
            if raw_mv <= thresh_mv:
                torq_acc = 0
                filtered_torq = 0
            else:
                sub_thr = p.run_thresh_mv if p.gate_only_deadzone else thresh_mv
                torq_acc, filtered_torq = iir_step(torq_acc, filtered_torq, raw_mv - sub_thr, iir_alpha, 12)

            if filtered_torq > held_torque:
                held_torque = filtered_torq
            else:
                k = p.zero_cadence_decay_k if cadence_rpm == 0 else cadence_rpm * 8
                if period_ms != 10:
                    held_torque = int(held_torque * (k / (k | 1)) ** (period_ms / 10))
                else:
                    held_torque = (held_torque * k) // (k | 1)

            if (forward_edges >= p.start_edges or held_torque >= p.start_torque_override) and held_torque > 0:
                cad_eff = p.startup_cad_eff_floor if cadence_rpm <= 20 else cadence_rpm * 35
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
            if filtered_torq == 0 and cadence_rpm == 0:
                held_torque = 0
                ramped_q = 0
                pas_assist_demand = 0

        if (t + sched_phase) % 10 == 0:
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
        if trace is not None:
            trace.writerow([t, raw_mv, filtered_torq, held_torque, forward_edges,
                            cadence_rpm, target_curr_10ma, cmd_curr_10ma])
        if first_ms < 0 and cmd_curr_10ma >= 50:
            first_ms = t
            first_deg = angle_deg
        if 0.0 < angle_deg <= 180.0:
            sum_curr_180 += cmd_curr_10ma
            cnt_curr_180 += 1

    thresh_50 = max(100, peak_curr // 2)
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


def run_safety_trial(p: ExtractedParams, st: SafetyTrial) -> bool:
    """Return True if a non-pedaling trial triggers >= 0.50A motor assist."""
    dyn_zero_mv = p.zero_mv if not p.rezero_en else max(p.zero_mv, min(st.post_coast_foot_mv, p.rezero_max_mv))
    ramp_up_step_q = p.ramp_up_by_level[5]
    ramp_down_step_q = p.ramp_down_step_q
    assist_ratio = STOCK_ASSIST_RATIOS[5]
    forward_edges = st.jitter_edges
    iir_alpha = p.iir_alpha
    torq_acc = 0
    filtered_torq = 0
    held_torque = 0
    ramped_q = 0
    pas_assist_demand = 0
    cmd_curr_10ma = 0
    sched = st.sched_phase_ms

    for t, raw_mv in enumerate(st.raw_wave):
        if (t + sched) % 10 == 0:
            thresh_mv = (dyn_zero_mv + p.startup_off_mv) if pas_assist_demand == 0 else p.run_thresh_mv
            if raw_mv <= thresh_mv:
                torq_acc = 0
                filtered_torq = 0
            else:
                sub_thr = p.run_thresh_mv if p.gate_only_deadzone else thresh_mv
                torq_acc, filtered_torq = iir_step(torq_acc, filtered_torq, raw_mv - sub_thr, iir_alpha, 12)
            if filtered_torq > held_torque:
                held_torque = filtered_torq
            else:
                held_torque = (held_torque * p.zero_cadence_decay_k) // (p.zero_cadence_decay_k | 1)
            if (forward_edges >= p.start_edges or held_torque >= p.start_torque_override) and held_torque > 0:
                rider_power = (held_torque * p.startup_cad_eff_floor) // 10000
                watts = (rider_power * 637) // 1000
                assist_watts = (watts * assist_ratio) // 100
                pct_1000 = min(1000, (assist_watts * 1000) // 175)
                target_q = (pct_1000 * 0xA000) // 1000
            else:
                target_q = 0
            delta_q = target_q - ramped_q
            ramped_q += min(ramp_up_step_q, delta_q) if delta_q > 0 else max(ramp_down_step_q, delta_q)
            pas_assist_demand = ramped_q // 10
            if filtered_torq == 0:
                held_torque = 0
                ramped_q = 0
                pas_assist_demand = 0

        target_curr = (pas_assist_demand * 6000) >> 12
        diff_c = target_curr - cmd_curr_10ma
        cmd_curr_10ma += min(p.curr_slew_up, diff_c) if diff_c > 0 else max(-50, diff_c)
        if cmd_curr_10ma >= 50:
            return True
    return False


def measure_cutout_ms(cfg: dict, rest_mv: int = 750) -> int:
    """Measure stop-pedaling cutout latency (ms from pedal stop until current < 0.50A)."""
    p = _extract_params(cfg)
    ramp_up_step_q = p.ramp_up_by_level[5]
    assist_ratio = STOCK_ASSIST_RATIOS[5]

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
    deg_per_ms = (55.0 * 360.0) / 60000.0
    stop_t = 600

    for t in range(1400):
        if t < stop_t:
            angle_deg += deg_per_ms
            force = abs(math.sin(math.radians(20.0 + angle_deg))) ** 1.3
            raw_mv = min(3200, int(round(750 + (1450 - 750) * force)))
        else:
            raw_mv = rest_mv

        edge_timer_ms += 1
        if t < stop_t and angle_deg >= next_edge_deg:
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
            thresh_mv = (p.zero_mv + p.startup_off_mv) if pas_assist_demand == 0 else p.run_thresh_mv
            if raw_mv <= thresh_mv:
                torq_acc = 0
                filtered_torq = 0
            else:
                sub_thr = p.run_thresh_mv if p.gate_only_deadzone else thresh_mv
                torq_acc, filtered_torq = iir_step(torq_acc, filtered_torq, raw_mv - sub_thr, p.iir_alpha, 12)
            if filtered_torq > held_torque:
                held_torque = filtered_torq
            else:
                k = p.zero_cadence_decay_k if cadence_rpm == 0 else cadence_rpm * 8
                held_torque = (held_torque * k) // (k | 1)
            if (forward_edges >= p.start_edges or held_torque >= p.start_torque_override) and held_torque > 0:
                cad_eff = p.startup_cad_eff_floor if cadence_rpm <= 20 else cadence_rpm * 35
                watts = (((held_torque * cad_eff) // 10000) * 637) // 1000
                denom = lut_denom(cadence_rpm)
                pct_1000 = min(1000, (((watts * assist_ratio) // 100) * 1000) // denom)
                target_q = (pct_1000 * 0xA000) // 1000
            else:
                target_q = 0
            delta_q = target_q - ramped_q
            if delta_q > ramp_up_step_q:
                ramped_q += ramp_up_step_q
            elif delta_q < p.ramp_down_step_q:
                ramped_q += p.ramp_down_step_q
            else:
                ramped_q = target_q
            pas_assist_demand = ramped_q // 10
            if filtered_torq == 0 and cadence_rpm == 0:
                held_torque = 0
                ramped_q = 0
                pas_assist_demand = 0

        target_curr = (pas_assist_demand * 6000) >> 12
        diff_c = target_curr - cmd_curr_10ma
        if diff_c > p.curr_slew_up:
            cmd_curr_10ma += p.curr_slew_up
        elif diff_c < -50:
            cmd_curr_10ma -= 50
        else:
            cmd_curr_10ma = target_curr

        if t >= stop_t + 10 and cmd_curr_10ma < 50:
            return t - stop_t
    return 800


def compute_physics_floor(trials: list[TrialSpec]) -> dict:
    """Zero-lag physical bound: instantaneous torque-proportional motor from pedal signal alone."""
    d50_list: list[float] = []
    t50_list: list[float] = []
    for tr in trials:
        base_zero = 750 + tr.thermal_zero_offset_mv
        peak = max(tr.raw_wave) - base_zero
        half = peak * 0.5
        found = False
        for t, mv in enumerate(tr.raw_wave):
            if (mv - base_zero) >= half:
                d50_list.append(tr.fwd_angles[t])
                t50_list.append(float(t))
                found = True
                break
        if not found:
            d50_list.append(tr.fwd_angles[-1])
            t50_list.append(float(len(tr.raw_wave)))
    d50_s = sorted(d50_list)
    return {
        "mean_d50_deg": statistics.fmean(d50_s),
        "mean_t50_ms": statistics.fmean(t50_list),
        "std_d50_deg": statistics.pstdev(d50_s),
        "p50_d50_deg": percentile(d50_s, 50.0),
        "p90_d50_deg": percentile(d50_s, 90.0),
        "p95_d50_deg": percentile(d50_s, 95.0),
        "gt90_pct": 100.0 * sum(1 for d in d50_s if d > 90.0) / len(d50_s),
    }


def evaluate_config(
    cfg: dict,
    trials: list[TrialSpec],
    safety_trials: list[SafetyTrial],
    stress_trials: list[TrialSpec] | None = None,
    *,
    fast_safety: bool = False,
    include_arrays: bool = True,
) -> dict:
    p = _extract_params(cfg)

    if fast_safety:
        # Check harsh safety trials first for fast rejection of unsafe candidates
        for st in reversed(safety_trials):
            if run_safety_trial(p, st):
                return {"false_cnt": 999, "std_false_cnt": 0, "harsh_false_cnt": 1, "score": 1e9}
        std_false = 0
        harsh_false = 0
        false_cnt = 0
    else:
        std_false = 0
        harsh_false = 0
        for st in safety_trials:
            if run_safety_trial(p, st):
                if st.is_harsh:
                    harsh_false += 1
                else:
                    std_false += 1
        false_cnt = std_false + harsh_false

    metrics = [run_trial_fast(p, tr) for tr in trials]
    stress_metrics = [run_trial_fast(p, tr) for tr in stress_trials] if stress_trials else []
    cutout_ms = measure_cutout_ms(cfg, 750)
    cutout_foot_ms = measure_cutout_ms(cfg, 805)

    first_ms = sorted(float(m.first_ms) for m in metrics)
    first_deg = sorted(m.first_deg for m in metrics)
    t50_ms = sorted(float(m.t50_ms) for m in metrics)
    d50_deg = sorted(m.d50_deg for m in metrics)
    jerks = sorted(m.max_jerk_a for m in metrics)
    avg180 = [m.avg_curr_180_a for m in metrics]

    fresh_d50 = [m.d50_deg for tr, m in zip(trials, metrics) if not tr.is_post_coast]
    coast_m = [m for tr, m in zip(trials, metrics) if tr.is_post_coast]
    coast_d50 = [m.d50_deg for m in coast_m]
    coast_t50 = [float(m.t50_ms) for m in coast_m]

    low_d50 = [m.d50_deg for tr, m in zip(trials, metrics) if tr.level <= 3]
    mid_d50 = [m.d50_deg for tr, m in zip(trials, metrics) if 4 <= tr.level <= 6]
    high_d50 = [m.d50_deg for tr, m in zip(trials, metrics) if tr.level >= 7]
    lvl_means = [statistics.fmean(x) for x in (low_d50, mid_d50, high_d50) if x]
    level_spread = (max(lvl_means) - min(lvl_means)) if lvl_means else 0.0

    fresh_mean = statistics.fmean(fresh_d50) if fresh_d50 else 0.0
    coast_mean = statistics.fmean(coast_d50) if coast_d50 else 0.0
    coast_t50_mean = statistics.fmean(coast_t50) if coast_t50 else 0.0
    coast_std = statistics.pstdev(coast_d50) if coast_d50 else 0.0
    fresh_vs_coast_gap = abs(coast_mean - fresh_mean)

    if stress_metrics:
        s_d50 = sorted(m.d50_deg for m in stress_metrics)
        s_t50 = [float(m.t50_ms) for m in stress_metrics]
        stress_mean_d50 = statistics.fmean(s_d50)
        stress_mean_t50 = statistics.fmean(s_t50)
        stress_std_d50 = statistics.pstdev(s_d50)
        stress_p95_d50 = percentile(s_d50, 95.0)
        stress_gt90 = 100.0 * sum(1 for d in s_d50 if d > 90.0) / len(s_d50)
    else:
        stress_mean_d50 = coast_mean
        stress_mean_t50 = coast_t50_mean
        stress_std_d50 = coast_std
        stress_p95_d50 = percentile(sorted(coast_d50), 95.0) if coast_d50 else 0.0
        stress_gt90 = 0.0

    n = len(metrics)
    mean_d50 = statistics.fmean(d50_deg)
    std_d50 = statistics.pstdev(d50_deg)
    p50_d50 = percentile(d50_deg, 50.0)
    p90_d50 = percentile(d50_deg, 90.0)
    p95_d50 = percentile(d50_deg, 95.0)
    gt90_pct = 100.0 * sum(1 for d in d50_deg if d > 90.0) / n
    gt135_pct = 100.0 * sum(1 for d in d50_deg if d > 135.0) / n
    mean_first_deg = statistics.fmean(first_deg)
    p95_jerk = percentile(jerks, 95.0)

    # Consistency & post-coast weighted v3 score (lower is better)
    score = (
        1.0 * std_d50
        + 0.7 * p95_d50
        + 1.5 * gt90_pct
        + 1.2 * coast_mean
        + 1.2 * stress_mean_d50
        + 0.6 * stress_std_d50
        + 0.8 * mean_d50
        + 0.4 * mean_first_deg
        + 1.5 * fresh_vs_coast_gap
        + 0.8 * level_spread
        + 3.0 * max(0.0, p95_jerk - 3.5)
        + 12.0 * max(0.0, p95_jerk - 4.0)
    )
    if false_cnt > 0:
        score += 10000.0 + 1000.0 * false_cnt
    if cutout_ms > 350:
        score += 5000.0 + 10.0 * (cutout_ms - 350)

    res = {
        "false_cnt": false_cnt,
        "std_false_cnt": std_false,
        "harsh_false_cnt": harsh_false,
        "false_pct": 100.0 * false_cnt / max(1, len(safety_trials)),
        "engage_pct": 100.0 * sum(1 for m in metrics if m.engaged) / n,
        "cutout_ms": cutout_ms,
        "cutout_foot_ms": cutout_foot_ms,
        "avg180_mean": statistics.fmean(avg180),
        "gt90_pct": gt90_pct,
        "gt135_pct": gt135_pct,
        "mean_first_ms": statistics.fmean(first_ms),
        "mean_first_deg": mean_first_deg,
        "p50_first_deg": percentile(first_deg, 50.0),
        "p90_first_deg": percentile(first_deg, 90.0),
        "p95_first_deg": percentile(first_deg, 95.0),
        "std_first_deg": statistics.pstdev(first_deg),
        "mean_t50_ms": statistics.fmean(t50_ms),
        "mean_d50_deg": mean_d50,
        "p50_d50_deg": p50_d50,
        "p90_d50_deg": p90_d50,
        "p95_d50_deg": p95_d50,
        "std_d50_deg": std_d50,
        "p95_jerk": p95_jerk,
        "fresh_mean_d50_deg": fresh_mean,
        "post_coast_mean_d50_deg": coast_mean,
        "post_coast_mean_t50_ms": coast_t50_mean,
        "post_coast_std_d50_deg": coast_std,
        "fresh_vs_coast_gap_deg": fresh_vs_coast_gap,
        "level_spread_deg": level_spread,
        "stress_pc_mean_d50_deg": stress_mean_d50,
        "stress_pc_mean_t50_ms": stress_mean_t50,
        "stress_pc_std_d50_deg": stress_std_d50,
        "stress_pc_p95_d50_deg": stress_p95_d50,
        "stress_pc_gt90_pct": stress_gt90,
        "score": score,
    }
    if include_arrays:
        res["metrics"] = metrics
        res["first_ms"] = first_ms
        res["first_deg"] = first_deg
        res["t50_ms"] = t50_ms
        res["d50_deg"] = d50_deg
        res["jerks"] = jerks
    return res


def print_mc_report(
    stock_cfg: dict,
    tuned_cfg: dict,
    trials: list[TrialSpec],
    safety_trials: list[SafetyTrial],
    stress_trials: list[TrialSpec],
    compare_cfgs: list[dict] | None = None,
) -> None:
    s_ev = evaluate_config(stock_cfg, trials, safety_trials, stress_trials)
    t_ev = evaluate_config(tuned_cfg, trials, safety_trials, stress_trials)
    floor = compute_physics_floor(trials)
    n = len(trials)

    print(
        f"Monte Carlo Evaluation ({n} standard + {len(stress_trials)} post-coast stress + {len(safety_trials)} safety trials)"
    )
    print(f"Stock: '{stock_cfg.get('profile_name')}' vs Tuned: '{tuned_cfg.get('profile_name')}'")
    print("=" * 84)

    def pct_red(a: float, b: float) -> str:
        if a <= 0.0:
            return "  n/a"
        return f"{((b - a) / a) * 100.0:+5.1f}%"

    print("\n[1] First Assist Detection (>=0.5A)")
    print(f"  Mean   : Stock {s_ev['mean_first_ms']:6.1f} ms ({s_ev['mean_first_deg']:5.1f} deg) | Tuned {t_ev['mean_first_ms']:6.1f} ms ({t_ev['mean_first_deg']:5.1f} deg)  [time {pct_red(s_ev['mean_first_ms'], t_ev['mean_first_ms'])}, angle {pct_red(s_ev['mean_first_deg'], t_ev['mean_first_deg'])}]")
    print(f"  p50    : Stock {percentile(s_ev['first_ms'],50):6.1f} ms ({s_ev['p50_first_deg']:5.1f} deg) | Tuned {percentile(t_ev['first_ms'],50):6.1f} ms ({t_ev['p50_first_deg']:5.1f} deg)")
    print(f"  p90    : Stock {percentile(s_ev['first_ms'],90):6.1f} ms ({s_ev['p90_first_deg']:5.1f} deg) | Tuned {percentile(t_ev['first_ms'],90):6.1f} ms ({t_ev['p90_first_deg']:5.1f} deg)")
    print(f"  p95    : Stock {percentile(s_ev['first_ms'],95):6.1f} ms ({s_ev['p95_first_deg']:5.1f} deg) | Tuned {percentile(t_ev['first_ms'],95):6.1f} ms ({t_ev['p95_first_deg']:5.1f} deg)")
    print(f"  StdDev : Stock {statistics.pstdev(s_ev['first_ms']):6.1f} ms ({s_ev['std_first_deg']:5.1f} deg) | Tuned {statistics.pstdev(t_ev['first_ms']):6.1f} ms ({t_ev['std_first_deg']:5.1f} deg)")

    print("\n[2] Usable Power (half of trial peak current rounded down to 10 mA, minimum 1 A)")
    print(f"  Mean   : Stock {s_ev['mean_t50_ms']:6.1f} ms ({s_ev['mean_d50_deg']:5.1f} deg) | Tuned {t_ev['mean_t50_ms']:6.1f} ms ({t_ev['mean_d50_deg']:5.1f} deg)  [time {pct_red(s_ev['mean_t50_ms'], t_ev['mean_t50_ms'])}, angle {pct_red(s_ev['mean_d50_deg'], t_ev['mean_d50_deg'])}]")
    print(f"  p50    : Stock {percentile(s_ev['t50_ms'],50):6.1f} ms ({s_ev['p50_d50_deg']:5.1f} deg) | Tuned {percentile(t_ev['t50_ms'],50):6.1f} ms ({t_ev['p50_d50_deg']:5.1f} deg)")
    print(f"  p90    : Stock {percentile(s_ev['t50_ms'],90):6.1f} ms ({s_ev['p90_d50_deg']:5.1f} deg) | Tuned {percentile(t_ev['t50_ms'],90):6.1f} ms ({t_ev['p90_d50_deg']:5.1f} deg)")
    print(f"  p95    : Stock {percentile(s_ev['t50_ms'],95):6.1f} ms ({s_ev['p95_d50_deg']:5.1f} deg) | Tuned {percentile(t_ev['t50_ms'],95):6.1f} ms ({t_ev['p95_d50_deg']:5.1f} deg)")
    print(f"  StdDev : Stock {statistics.pstdev(s_ev['t50_ms']):6.1f} ms ({s_ev['std_d50_deg']:5.1f} deg) | Tuned {statistics.pstdev(t_ev['t50_ms']):6.1f} ms ({t_ev['std_d50_deg']:5.1f} deg)")

    print("\n[3] Consistency, Output Power & Safety")
    print(f"  >90 deg (quarter+ pedal lag) : Stock {s_ev['gt90_pct']:5.1f}% | Tuned {t_ev['gt90_pct']:5.1f}%")
    print(f"  >135 deg (near half-pedal)   : Stock {s_ev['gt135_pct']:5.1f}% | Tuned {t_ev['gt135_pct']:5.1f}%")
    print(f"  p95-p50 spread (usable deg)  : Stock {s_ev['p95_d50_deg']-s_ev['p50_d50_deg']:5.1f} deg | Tuned {t_ev['p95_d50_deg']-t_ev['p50_d50_deg']:5.1f} deg")
    print(f"  Fresh vs Coast gap           : Stock {s_ev['fresh_vs_coast_gap_deg']:5.1f} deg | Tuned {t_ev['fresh_vs_coast_gap_deg']:5.1f} deg")
    print(f"  Assist-level spread          : Stock {s_ev['level_spread_deg']:5.1f} deg | Tuned {t_ev['level_spread_deg']:5.1f} deg")
    print(f"  Avg 1st-half-pedal current   : Stock {s_ev['avg180_mean']:5.2f} A   | Tuned {t_ev['avg180_mean']:5.2f} A")
    print(f"  p95 10ms current jerk        : Stock {s_ev['p95_jerk']:5.2f} A   | Tuned {t_ev['p95_jerk']:5.2f} A")
    print(
        f"  False triggers ({len(safety_trials)} safety) : Stock {s_ev['false_pct']:5.2f}% "
        f"({s_ev['std_false_cnt']} std + {s_ev['harsh_false_cnt']} harsh) | "
        f"Tuned {t_ev['false_pct']:5.2f}% ({t_ev['std_false_cnt']} std + {t_ev['harsh_false_cnt']} harsh)"
    )
    print(
        f"  Stop-pedaling cutout (<0.5A) : Stock {s_ev['cutout_ms']:3d}ms off / {s_ev['cutout_foot_ms']:3d}ms rest | "
        f"Tuned {t_ev['cutout_ms']:3d}ms off / {t_ev['cutout_foot_ms']:3d}ms rest"
    )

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
        if not idxs:
            continue
        sm = [s_ev["metrics"][i] for i in idxs]
        tm = [t_ev["metrics"][i] for i in idxs]
        sd = statistics.fmean(m.d50_deg for m in sm)
        sms = statistics.fmean(m.t50_ms for m in sm)
        td = statistics.fmean(m.d50_deg for m in tm)
        tms = statistics.fmean(m.t50_ms for m in tm)
        print(f"  {name:28s} (n={len(idxs):4d}): Stock {sd:5.1f}d ({sms:5.0f}ms) -> Tuned {td:5.1f}d ({tms:5.0f}ms) [time {pct_red(sms, tms)}, angle {pct_red(sd, td)}]")

    print(f"\n[5] Post-Coast Stress Suite ({len(stress_trials)} trials w/ freehub slack & back-twitch)")
    print(f"  Mean   : Stock {s_ev['stress_pc_mean_t50_ms']:6.1f} ms ({s_ev['stress_pc_mean_d50_deg']:5.1f} deg) | Tuned {t_ev['stress_pc_mean_t50_ms']:6.1f} ms ({t_ev['stress_pc_mean_d50_deg']:5.1f} deg) [time {pct_red(s_ev['stress_pc_mean_t50_ms'], t_ev['stress_pc_mean_t50_ms'])}, angle {pct_red(s_ev['stress_pc_mean_d50_deg'], t_ev['stress_pc_mean_d50_deg'])}]")
    print(f"  StdDev : Stock {s_ev['stress_pc_std_d50_deg']:5.1f} deg | Tuned {t_ev['stress_pc_std_d50_deg']:5.1f} deg [{pct_red(s_ev['stress_pc_std_d50_deg'], t_ev['stress_pc_std_d50_deg'])}]")
    print(f"  p95    : Stock {s_ev['stress_pc_p95_d50_deg']:5.1f} deg | Tuned {t_ev['stress_pc_p95_d50_deg']:5.1f} deg")
    print(f"  >90d   : Stock {s_ev['stress_pc_gt90_pct']:5.1f}%    | Tuned {t_ev['stress_pc_gt90_pct']:5.1f}%")

    print("\n[6] Theoretical Zero-Lag Physics Floor (pedal waveform alone)")
    print(
        f"  Ideal  : mean={floor['mean_d50_deg']:4.1f}d ({floor['mean_t50_ms']:4.1f}ms) | "
        f"std={floor['std_d50_deg']:4.1f}d | p50={floor['p50_d50_deg']:4.1f}d | "
        f"p90={floor['p90_d50_deg']:4.1f}d | p95={floor['p95_d50_deg']:4.1f}d | >90d={floor['gt90_pct']:4.1f}%"
    )

    if compare_cfgs:
        print("\n[7] Multi-Profile Comparison")
        print("-" * 108)
        print(f"  {'Profile':24s} {'Mean':>11s} {'Std':>6s} {'p95':>6s} {'>90d':>6s} {'PC_Std':>11s} {'PC_Stress':>12s} {'Gap':>6s} {'LvlSpd':>6s} {'Jerk95':>6s} {'False':>6s}")
        all_rows = [(stock_cfg.get("profile_name", "stock"), s_ev)]
        for c in compare_cfgs:
            all_rows.append((c.get("profile_name", "cfg"), evaluate_config(c, trials, safety_trials, stress_trials)))
        all_rows.append((tuned_cfg.get("profile_name", "tuned"), t_ev))
        for nm, ev in all_rows:
            print(
                f"  {nm:24s} {ev['mean_d50_deg']:4.1f}d/{ev['mean_t50_ms']:3.0f}ms "
                f"{ev['std_d50_deg']:5.1f}d {ev['p95_d50_deg']:5.1f}d {ev['gt90_pct']:5.1f}% "
                f"{ev['post_coast_mean_d50_deg']:4.1f}d/{ev['post_coast_mean_t50_ms']:3.0f}ms "
                f"{ev['stress_pc_mean_d50_deg']:4.1f}d/{ev['stress_pc_mean_t50_ms']:3.0f}ms "
                f"{ev['fresh_vs_coast_gap_deg']:5.1f}d {ev['level_spread_deg']:5.1f}d "
                f"{ev['p95_jerk']:5.2f}A {ev['false_cnt']:3d}/1k"
            )


# Globals initialized locally inside each worker process (zero large-object IPC)
_W_BASE_CFG: dict = {}
_W_TRIALS: list[TrialSpec] = []
_W_STRESS: list[TrialSpec] = []
_W_SAFETY: list[SafetyTrial] = []


def _init_worker(base_cfg: dict, trials_n: int, stress_n: int, safety_n: int, seed: int) -> None:
    global _W_BASE_CFG, _W_TRIALS, _W_STRESS, _W_SAFETY
    _W_BASE_CFG = base_cfg
    _W_TRIALS = generate_riding_trials(trials_n, seed=seed)
    _W_STRESS = generate_post_coast_stress_trials(stress_n, seed=seed + 2000)
    _W_SAFETY = generate_safety_trials(safety_n, seed=seed + 1000)


def _spec_to_cfg(base_cfg: dict, spec: tuple) -> tuple[str, dict]:
    alpha, rt, dz, rz_en, rz_mx, sdeg, me, ovp, ovs, mn_r, mx_r, sens, slew_r = spec
    return _make_cand_cfg(
        base_cfg,
        iir_alpha=alpha,
        run_thresh=rt,
        dz=dz,
        rz_en=rz_en,
        rz_mx=rz_mx,
        sdeg=sdeg,
        min_edges=me,
        ovr_param=ovp,
        ovr_scale=ovs,
        mn_r=mn_r,
        mx_r=mx_r,
        sens=list(sens),
        slew_r=slew_r,
    )


def _eval_worker(spec: tuple) -> tuple[dict, str, tuple]:
    tag, cfg = _spec_to_cfg(_W_BASE_CFG, spec)
    ev = evaluate_config(cfg, _W_TRIALS, _W_SAFETY, _W_STRESS, fast_safety=True, include_arrays=False)
    return ev, tag, spec


def _make_cand_cfg(
    stock_cfg: dict,
    *,
    iir_alpha: int,
    run_thresh: int,
    dz: int,
    rz_en: bool,
    rz_mx: int,
    sdeg: int,
    min_edges: int,
    ovr_param: int,
    ovr_scale: int,
    mn_r: int,
    mx_r: int,
    sens: list[int],
    slew_r: int,
) -> tuple[str, dict]:
    cfg = copy.deepcopy(stock_cfg)
    cfg["profile_name"] = "mc_optimized_pedal_v3"
    cfg["force_override_eeprom"] = True
    cfg["torque_sensor"]["running_threshold_mv"] = run_thresh
    cfg["torque_sensor"]["startup_deadzone_offset_mv"] = dz
    cfg["torque_sensor"]["dynamic_rezero_enabled"] = rz_en
    cfg["torque_sensor"]["dynamic_rezero_max_mv"] = rz_mx
    cfg["torque_sensor"]["iir_alpha"] = iir_alpha
    cfg["pas_start"]["start_degree_deg"] = sdeg
    cfg["pas_start"]["min_start_edges"] = min_edges
    cfg["pas_start"]["start_torque_override_param"] = ovr_param
    cfg["pas_start"]["start_torque_override_scale_mv"] = ovr_scale
    cfg["soft_start_ramp"]["min_ramp_ticks_10ms"] = mn_r
    cfg["soft_start_ramp"]["max_ramp_ticks_10ms"] = mx_r
    cfg["soft_start_ramp"]["start_sensitivity_by_level"] = list(sens)
    cfg["motor_current_slew"]["pas_ramp_up_raw"] = slew_r
    ovr_mv = ovr_param * ovr_scale
    tag = (
        f"a={iir_alpha} rt={run_thresh} dz={dz} rz={'OFF' if not rz_en else rz_mx} "
        f"deg={sdeg}/e{min_edges} ovr={ovr_mv}mV rmp={mn_r} slew={slew_r}"
    )
    return tag, cfg


def run_optimize(
    stock_cfg: dict,
    mc_trials_n: int,
    opt_trials_n: int,
    seed: int,
    write_best_path: str | None,
) -> None:
    t0 = time.perf_counter()
    opt_trials = generate_riding_trials(opt_trials_n, seed=seed)
    opt_stress_n = min(200, opt_trials_n)
    opt_stress = generate_post_coast_stress_trials(opt_stress_n, seed=seed + 2000)
    safety_trials = generate_safety_trials(1000, seed=seed + 1000)

    print(
        f"Parameter Sensitivity Sweep (n={opt_trials_n} std + {len(opt_stress)} pc-stress + {len(safety_trials)} safety trials)",
        flush=True,
    )
    print("=" * 102, flush=True)
    base_ev = evaluate_config(stock_cfg, opt_trials, safety_trials, opt_stress, include_arrays=False)

    def show_sweep(label: str, ev: dict) -> None:
        print(
            f"  {label:42s} | std={ev['std_d50_deg']:4.1f}d p95={ev['p95_d50_deg']:5.1f}d "
            f"| d50={ev['mean_d50_deg']:4.1f}d pc={ev['post_coast_mean_d50_deg']:4.1f}d "
            f"st={ev['stress_pc_mean_d50_deg']:4.1f}d | >90={ev['gt90_pct']:4.1f}% | fls={ev['false_cnt']}",
            flush=True,
        )

    show_sweep("Baseline (stock)", base_ev)

    def test_one(label: str, mutator) -> None:
        c = copy.deepcopy(stock_cfg)
        mutator(c)
        show_sweep(label, evaluate_config(c, opt_trials, safety_trials, opt_stress, include_arrays=False))

    for alpha in (9216, 12288, 14336):
        test_one(f"iir_alpha = {alpha}", lambda c, v=alpha: c["torque_sensor"].__setitem__("iir_alpha", v))
    for dz in (115, 95, 85, 75):
        test_one(f"startup_deadzone_offset_mv = {dz}", lambda c, v=dz: c["torque_sensor"].__setitem__("startup_deadzone_offset_mv", v))
    for rt in (800, 775, 760):
        test_one(f"running_threshold_mv = {rt}", lambda c, v=rt: c["torque_sensor"].__setitem__("running_threshold_mv", v))
    for rz_en, rz_max in [(True, 783), (True, 767), (False, 783)]:
        lbl = f"dynamic_rezero = {'OFF' if not rz_en else str(rz_max)+'mV'}"
        def _mut_rz(c, en=rz_en, mx=rz_max):
            c["torque_sensor"]["dynamic_rezero_enabled"] = en
            c["torque_sensor"]["dynamic_rezero_max_mv"] = mx
        test_one(lbl, _mut_rz)
    for deg, me in [(5, 2), (3, 1)]:
        def _mut_deg(c, d=deg, m=me):
            c["pas_start"]["start_degree_deg"] = d
            c["pas_start"]["min_start_edges"] = m
        test_one(f"start_degree={deg} (min_edges={me})", _mut_deg)
    for ovp, ovs in [(12, 50), (22, 10), (16, 10)]:
        def _mut_ovr(c, p_=ovp, s_=ovs):
            c["pas_start"]["start_torque_override_param"] = p_
            c["pas_start"]["start_torque_override_scale_mv"] = s_
        test_one(f"start_torque_override = {ovp*ovs} mV", _mut_ovr)
    for rm in (20, 12, 10):
        def _mut_rmp(c, r=rm):
            c["soft_start_ramp"]["min_ramp_ticks_10ms"] = r
            c["soft_start_ramp"]["max_ramp_ticks_10ms"] = r
            c["soft_start_ramp"]["start_sensitivity_by_level"] = [8] * 9
        test_one(f"uniform soft-start ramp = {rm*10} ms", _mut_rmp)

    # Full v3 firmware-legal candidate grid (lightweight tuples)
    iir_opts = [6176, 9216, 11264, 12288, 13312, 14336]
    rt_opts = [760, 770, 785, 800, 820]
    dz_opts = [75, 85, 95, 105, 115]
    rezero_opts = [(False, 783), (True, 767), (True, 775), (True, 783)]
    start_gate_opts = [
        (5, 2, 12, 50),   # 5 deg (2 edges), 600 mV override
        (5, 2, 30, 10),   # 5 deg (2 edges), 300 mV override
        (5, 2, 22, 10),   # 5 deg (2 edges), 220 mV override
        (5, 2, 16, 10),   # 5 deg (2 edges), 160 mV override
        (3, 1, 22, 10),   # 2.5 deg (1 edge), 220 mV override
        (3, 1, 16, 10),   # 2.5 deg (1 edge), 160 mV override
    ]
    ramp_slew_opts = [
        (20, 20, (8,) * 9, 350),
        (20, 20, (8,) * 9, 450),
        (16, 16, (8,) * 9, 350),
        (16, 16, (8,) * 9, 400),
        (12, 12, (8,) * 9, 300),
        (12, 12, (8,) * 9, 350),
        (12, 12, (8,) * 9, 400),
        (10, 10, (8,) * 9, 300),
        (10, 10, (8,) * 9, 350),
        (10, 10, (8,) * 9, 400),
    ]

    specs: list[tuple] = [
        (alpha, rt, dz, rz_en, rz_mx, sdeg, me, ovp, ovs, mn_r, mx_r, sens, slew_r)
        for alpha in iir_opts
        for rt in rt_opts
        for dz in dz_opts
        for rz_en, rz_mx in rezero_opts
        for sdeg, me, ovp, ovs in start_gate_opts
        for mn_r, mx_r, sens, slew_r in ramp_slew_opts
    ]

    workers = os.cpu_count() or 4
    print(
        f"\nStage 1: Screening {len(specs)} firmware-legal combinations across {workers} CPU cores "
        f"({len(opt_trials)} std + {len(opt_stress)} stress + {len(safety_trials)} safety trials each)...",
        flush=True,
    )
    t_s1 = time.perf_counter()

    safe_cands: list[tuple[dict, str, tuple]] = []
    with concurrent.futures.ProcessPoolExecutor(
        max_workers=workers,
        initializer=_init_worker,
        initargs=(stock_cfg, opt_trials_n, opt_stress_n, len(safety_trials), seed),
    ) as pool:
        done = 0
        for ev, tag, spec in pool.map(_eval_worker, specs, chunksize=128):
            done += 1
            if ev["false_cnt"] == 0:
                safe_cands.append((ev, tag, spec))
            if done % 6000 == 0 or done == len(specs):
                print(
                    f"  Progress: {done:5d}/{len(specs)} screened | "
                    f"safe={len(safe_cands):5d} | elapsed={time.perf_counter() - t_s1:5.1f}s",
                    flush=True,
                )

    if not safe_cands:
        raise RuntimeError("No candidate achieved 0/1000 false triggers on the hardened safety suite!")

    safe_cands.sort(key=lambda c: c[0]["score"])
    # spec indices: 9=mn_r, 3=rz_en
    strict_cands = [c for c in safe_cands if c[2][9] >= 20]
    rezero_cands = [c for c in safe_cands if c[2][3]]
    smooth_cands = [c for c in safe_cands if c[0]["p95_jerk"] <= 3.10]

    shortlist_map: dict[str, tuple] = {}
    for bucket in (safe_cands[:30], strict_cands[:5], rezero_cands[:5], smooth_cands[:5]):
        for _, tag, spec in bucket:
            shortlist_map.setdefault(tag, spec)
    shortlist = list(shortlist_map.values())

    full_stress_n = 1000
    print(
        f"\nStage 2: Re-ranking {len(shortlist)} shortlisted configs on full benchmark "
        f"({mc_trials_n} std + {full_stress_n} pc-stress + {len(safety_trials)} safety) across {workers} cores...",
        flush=True,
    )

    full_results: list[tuple[dict, str, dict]] = []
    with concurrent.futures.ProcessPoolExecutor(
        max_workers=workers,
        initializer=_init_worker,
        initargs=(stock_cfg, mc_trials_n, full_stress_n, len(safety_trials), seed),
    ) as pool:
        for ev_full, tag, spec in pool.map(_eval_worker, shortlist, chunksize=1):
            _, cfg = _spec_to_cfg(stock_cfg, spec)
            full_results.append((ev_full, tag, cfg))

    full_trials = generate_riding_trials(mc_trials_n, seed=seed)
    full_stress = generate_post_coast_stress_trials(full_stress_n, seed=seed + 2000)

    # Verify top finalists with full safety split (no early exit)
    verified_results: list[tuple[dict, str, dict]] = []
    for _, tag, cfg in sorted(full_results, key=lambda c: c[0]["score"]):
        ev_exact = evaluate_config(cfg, full_trials, safety_trials, full_stress, fast_safety=False, include_arrays=False)
        if ev_exact["false_cnt"] == 0 and ev_exact["cutout_ms"] <= 350:
            verified_results.append((ev_exact, tag, cfg))

    verified_results.sort(key=lambda c: c[0]["score"])
    if not verified_results:
        raise RuntimeError("No shortlisted candidate passed exact Stage 2 verification!")

    print(f"\nTop-10 Leaderboard ({mc_trials_n} std + {len(full_stress)} stress + {len(safety_trials)} safety):", flush=True)
    print("=" * 116)
    for rank, (ev, tag, _) in enumerate(verified_results[:10], 1):
        print(
            f"  #{rank:2d} score={ev['score']:6.2f} | {tag}\n"
            f"      std={ev['std_d50_deg']:4.1f}d p95={ev['p95_d50_deg']:4.1f}d >90={ev['gt90_pct']:4.1f}% | "
            f"mean={ev['mean_d50_deg']:4.1f}d({ev['mean_t50_ms']:3.0f}ms) | "
            f"pc={ev['post_coast_mean_d50_deg']:4.1f}d({ev['post_coast_mean_t50_ms']:3.0f}ms) "
            f"st_pc={ev['stress_pc_mean_d50_deg']:4.1f}d({ev['stress_pc_mean_t50_ms']:3.0f}ms) | "
            f"gap={ev['fresh_vs_coast_gap_deg']:3.1f}d lvl={ev['level_spread_deg']:3.1f}d "
            f"jerk={ev['p95_jerk']:4.2f}A cut={ev['cutout_ms']}ms fls={ev['false_cnt']}/1000",
            flush=True,
        )

    v2_path = os.path.join(ROOT_DIR, "tuning", "pedal_response_v2.json")
    v2_cfg = None
    if os.path.exists(v2_path):
        with open(v2_path, "r", encoding="utf-8") as f:
            v2_cfg = json.load(f)

    best_overall = verified_results[0]
    best_strict = next((c for c in verified_results if c[2]["soft_start_ramp"]["min_ramp_ticks_10ms"] >= 20), None)
    best_smooth = next((c for c in verified_results if c[0]["p95_jerk"] <= 3.10), None)
    best_rezero = next((c for c in verified_results if c[2]["torque_sensor"]["dynamic_rezero_enabled"]), None)

    print("\nFamily Comparison vs Stock Baseline & v2:")
    print("=" * 116)
    print(f"  {'Family / Config':30s} {'Mean':>11s} {'Std':>6s} {'p95':>6s} {'>90d':>6s} {'PC_Std':>11s} {'PC_Stress':>12s} {'Gap':>5s} {'Lvl':>5s} {'Jrk95':>6s} {'Cut':>5s} {'Fls':>5s}")
    rows: list[tuple[str, dict]] = [
        ("Stock baseline", evaluate_config(stock_cfg, full_trials, safety_trials, full_stress, include_arrays=False)),
    ]
    if v2_cfg is not None:
        rows.append(("v2 (mc_optimized_pedal_v2)", evaluate_config(v2_cfg, full_trials, safety_trials, full_stress, include_arrays=False)))
    rows.append(("v3 Best Overall", best_overall[0]))
    if best_strict is not None:
        rows.append(("v3 Best Strict Bounds (>=20)", best_strict[0]))
    if best_smooth is not None:
        rows.append(("v3 Best Ultra-Smooth (<=3.1A)", best_smooth[0]))
    if best_rezero is not None:
        rows.append(("v3 Best Re-Zero Enabled", best_rezero[0]))

    for lbl, ev in rows:
        print(
            f"  {lbl:30s} {ev['mean_d50_deg']:4.1f}d/{ev['mean_t50_ms']:3.0f}ms "
            f"{ev['std_d50_deg']:5.1f}d {ev['p95_d50_deg']:5.1f}d {ev['gt90_pct']:5.1f}% "
            f"{ev['post_coast_mean_d50_deg']:4.1f}d/{ev['post_coast_mean_t50_ms']:3.0f}ms "
            f"{ev['stress_pc_mean_d50_deg']:4.1f}d/{ev['stress_pc_mean_t50_ms']:3.0f}ms "
            f"{ev['fresh_vs_coast_gap_deg']:4.1f}d {ev['level_spread_deg']:4.1f}d "
            f"{ev['p95_jerk']:5.2f}A {ev['cutout_ms']:3d}ms {ev['false_cnt']:2d}/1k"
        )

    winner_ev, winner_tag, winner_cfg = best_overall
    winner_cfg["description"] = (
        f"Monte Carlo v3 consistency & post-coast optimized ({mc_trials_n} std + {len(full_stress)} pc-stress, "
        f"0/{len(safety_trials)} false triggers): {winner_tag}. "
        f"Mean usable={winner_ev['mean_d50_deg']:.1f} deg ({winner_ev['mean_t50_ms']:.0f} ms), "
        f"std={winner_ev['std_d50_deg']:.1f} deg, p95={winner_ev['p95_d50_deg']:.1f} deg, "
        f"post-coast={winner_ev['post_coast_mean_d50_deg']:.1f} deg ({winner_ev['post_coast_mean_t50_ms']:.0f} ms)."
    )
    print(f"\nCompleted in {time.perf_counter() - t0:.2f}s.", flush=True)

    if write_best_path:
        os.makedirs(os.path.dirname(os.path.abspath(write_best_path)), exist_ok=True)
        with open(write_best_path, "w", encoding="utf-8") as f:
            json.dump(winner_cfg, f, indent=2)
            f.write("\n")
        print(f"Saved winning config to {write_best_path}", flush=True)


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
    p = _extract_params(cfg)
    ramp_up_step_q = p.ramp_up_by_level[level - 1]
    assist_ratio = STOCK_ASSIST_RATIOS[level - 1]

    dyn_zero_mv = p.zero_mv if not p.rezero_en else max(p.zero_mv, min(post_coast_foot_mv, p.rezero_max_mv))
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
        raw_mv = min(3200, int(round(p.zero_mv + (peak_mv - p.zero_mv) * pedal_force)))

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
            thresh_mv = (dyn_zero_mv + p.startup_off_mv) if pas_assist_demand == 0 else p.run_thresh_mv
            if raw_mv <= thresh_mv:
                torq_acc = 0
                filtered_torq = 0
            else:
                sub_thr = p.run_thresh_mv if p.gate_only_deadzone else thresh_mv
                torq_acc, filtered_torq = iir_step(torq_acc, filtered_torq, raw_mv - sub_thr, p.iir_alpha, 12)

            if filtered_torq > held_torque:
                held_torque = filtered_torq
            else:
                k = p.zero_cadence_decay_k if cadence_rpm == 0 else cadence_rpm * 8
                held_torque = (held_torque * k) // (k | 1)

            if (forward_edges >= p.start_edges or held_torque >= p.start_torque_override) and held_torque > 0:
                cad_eff = p.startup_cad_eff_floor if cadence_rpm <= 20 else cadence_rpm * 35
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
            elif delta_q < p.ramp_down_step_q:
                ramped_q += p.ramp_down_step_q
            else:
                ramped_q = target_q
            pas_assist_demand = ramped_q // 10
            if filtered_torq == 0 and cadence_rpm == 0:
                held_torque = 0
                ramped_q = 0
                pas_assist_demand = 0

        target_curr_10ma = (pas_assist_demand * max_curr_10ma) >> 12
        diff_c = target_curr_10ma - cmd_curr_10ma
        if diff_c > p.curr_slew_up:
            cmd_curr_10ma += p.curr_slew_up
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
    parser.add_argument("--compare", nargs="*", default=None, help="Additional config JSONs to include in MC comparison table")
    parser.add_argument("--monte-carlo", type=int, nargs="?", const=2000, default=None, help="Run N randomized starts + 1000 stress + 1000 safety trials")
    parser.add_argument("--optimize", action="store_true", help="Run parameter sensitivity sweep and parallel multi-objective search")
    parser.add_argument("--opt-trials", type=int, default=300, help="Standard trials per grid candidate in Stage 1 --optimize")
    parser.add_argument("--mc-trials", type=int, default=2000, help="Full Monte Carlo trial count for Stage 2 re-ranking")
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
        stress = generate_post_coast_stress_trials(1000, seed=args.seed + 2000)
        safety = generate_safety_trials(1000, seed=args.seed + 1000)
        compare_cfgs = []
        if args.compare:
            for pth in args.compare:
                with open(pth, "r", encoding="utf-8") as f:
                    compare_cfgs.append(json.load(f))
        print_mc_report(stock_cfg, tuned_cfg, trials, safety, stress, compare_cfgs=compare_cfgs)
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
        print(f"  First >=0.5A : Stock={fmt_pt(s_res.first_power_ms, s_res.first_power_deg)} | Tuned={fmt_pt(t_res.first_power_ms, t_res.first_power_deg)}")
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
