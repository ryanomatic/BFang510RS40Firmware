#!/usr/bin/env python3
"""Fixed-point simulator for Bafang M510RS pedal-to-power response.

Models the exact 1ms and 10ms loops reconstructed from:
  - cadence_sensor_tick_1ms   (0x0801898A)
  - torque_proc_tick_10ms     (0x0800EB62)
  - pas_assist_tick_10ms      (0x0800D80C)
  - motor_arbiter_tick_1ms    (0x0800BE00)

Compares a tuning JSON config (e.g. tuning/pedal_response.json) against
stock_baseline.json across realistic pedaling scenarios and an optional custom
run.
"""

from __future__ import annotations

import argparse
import csv
import json
import math
import os
from dataclasses import dataclass

ROOT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEFAULT_CONFIG = os.path.join(ROOT_DIR, "tuning", "pedal_response.json")
DEFAULT_BASELINE = os.path.join(ROOT_DIR, "tuning", "stock_baseline.json")

# Stock assist ratios per level 1..9 (param 0x008D..0x0095)
STOCK_ASSIST_RATIOS = [30, 60, 100, 140, 170, 200, 240, 340, 340]
# Stock 6-point divisor LUT @ 0x0802B11A: (rider_watts_x?, denom)
WATTS_DENOM_LUT = [(5, 175), (10, 175), (20, 190), (30, 280), (40, 370), (60, 550)]


def iir_step(acc: int, out: int, inp: int, alpha: int, shift: int) -> tuple[int, int]:
    """Exact iir_filter_step (0x0801A74A) integer arithmetic."""
    delta = inp - out
    acc_new = acc + ((delta * alpha) >> shift)
    out_new = acc_new >> (14 - shift)
    return acc_new, out_new


def lut_denom(watts: int) -> int:
    """Piecewise-linear interpolation matching 0x0802B11A LUT in pas_assist_tick_10ms."""
    if watts <= WATTS_DENOM_LUT[0][0]:
        return WATTS_DENOM_LUT[0][1]
    for (x0, y0), (x1, y1) in zip(WATTS_DENOM_LUT, WATTS_DENOM_LUT[1:]):
        if watts <= x1:
            return y0 + ((watts - x0) * (y1 - y0)) // (x1 - x0)
    return WATTS_DENOM_LUT[-1][1]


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
    """Simulate 1ms ticks for a pedal stroke starting from rest."""
    torq_cfg = cfg["torque_sensor"]
    pas_cfg = cfg["pas_start"]
    ramp_cfg = cfg["soft_start_ramp"]
    slew_cfg = cfg["motor_current_slew"]

    zero_mv = int(torq_cfg["zero_mv"])
    run_thresh_mv = int(torq_cfg["running_threshold_mv"])
    startup_off_mv = int(torq_cfg["startup_deadzone_offset_mv"])
    rezero_en = bool(torq_cfg["dynamic_rezero_enabled"])
    rezero_max_mv = int(torq_cfg["dynamic_rezero_max_mv"])

    # Compute effective dynamic_zero_mv after coasting with resting foot weight
    if not rezero_en:
        dyn_zero_mv = zero_mv
    else:
        dyn_zero_mv = max(zero_mv, min(post_coast_foot_mv, rezero_max_mv))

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
    curr_slew_up = max(1, int(slew_cfg["pas_ramp_up_raw"]) // 10)  # units of 10mA per 1ms
    curr_slew_dn = 50  # 0.50 A / ms (param 0x013F=500 -> 50)
    max_curr_10ma = 6000  # 60.00 A

    # State variables
    prev_dir = 0
    forward_edges = 0
    edge_timer_ms = 0
    cadence_rpm = 0
    cad_acc = 0
    cad_timeout_ms = 208

    torq_acc = 0
    filtered_torq = 0

    held_torque = 0
    ramped_q = 0
    pas_assist_demand = 0  # 0..4096

    cmd_curr_10ma = 0
    angle_deg = 0.0
    next_edge_deg = 2.5

    deg_per_ms = (rpm * 360.0) / 60000.0
    trace: list[dict] = []

    for t in range(duration_ms):
        angle_deg += deg_per_ms
        # Sensor torque waveform: resting zero + smooth half-sine pedal force
        # Torque pulse starts cleanly with pedal stroke; crank phase shapes leverage.
        phase_rad = math.radians(start_phase_deg + angle_deg)
        pedal_force = max(0.0, math.sin(phase_rad))
        raw_mv = min(3200, int(round(zero_mv + (peak_mv - zero_mv) * pedal_force)))

        # 1) Cadence decoder @ 1ms (cadence_sensor_tick_1ms)
        edge_timer_ms += 1
        if angle_deg >= next_edge_deg:
            next_edge_deg += 2.5
            if prev_dir == 0:
                prev_dir = 1
                forward_edges = 0
                edge_timer_ms = 0
            else:
                forward_edges += 1
                if forward_edges >= 3 and edge_timer_ms > 0:
                    # Exact fixed-point cadence update from 0x08018ab8..0x08018ad4
                    inst_rpm = (750 * 5 // edge_timer_ms) // 3 if forward_edges == 3 else (250 * 5 // edge_timer_ms) // 3
                    if forward_edges == 3:
                        cadence_rpm = inst_rpm
                        cad_acc = cadence_rpm << 2
                    else:
                        cad_acc, cadence_rpm = iir_step(cad_acc, cadence_rpm, inst_rpm, 4915, 12)
                edge_timer_ms = 0
            cad_timeout_ms = max(25, min(208, 180000 // (144 * max(0, cadence_rpm) + 1)))
        elif edge_timer_ms >= cad_timeout_ms:
            prev_dir = 0
            forward_edges = 0
            cadence_rpm = 0
            cad_acc = 0

        # 2) Torque processor + PAS Assist engine @ 10ms
        if t % 10 == 0:
            # torque_proc_tick_10ms (0x0800EB62)
            thresh_mv = (dyn_zero_mv + startup_off_mv) if pas_assist_demand == 0 else run_thresh_mv
            if raw_mv < thresh_mv:
                raw_eff = 0
                torq_acc = 0
                filtered_torq = 0
            else:
                raw_eff = min(raw_mv, 3200) - thresh_mv
                if raw_eff == 0:
                    torq_acc = 0
                    filtered_torq = 0
                else:
                    torq_acc, filtered_torq = iir_step(torq_acc, filtered_torq, raw_eff, 6176, 12)

            # pas_assist_tick_10ms (0x0800D80C)
            if filtered_torq > held_torque:
                held_torque = filtered_torq
            else:
                k = 40 if cadence_rpm == 0 else cadence_rpm * 8
                held_torque = (held_torque * k) // (k | 1)

            gate_open = (forward_edges >= start_edges) or (held_torque >= start_torque_override)
            if gate_open and held_torque > 0:
                cad_eff = 700 if cadence_rpm <= 20 else cadence_rpm * 35
                rider_power = (held_torque * cad_eff) // 10000
                watts = (rider_power * 637) // 1000
                assist_watts = (watts * assist_ratio) // 100
                denom = lut_denom(watts)
                pct_1000 = min(1000, (assist_watts * 1000) // max(1, denom))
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

        # 3) Motor arbiter @ 1ms (motor_arbiter_tick_1ms)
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
    parser = argparse.ArgumentParser(description="Simulate M510RS Stock vs Tuned pedal engagement.")
    parser.add_argument("--config", default=DEFAULT_CONFIG, help="Tuned config JSON path")
    parser.add_argument("--baseline", default=DEFAULT_BASELINE, help="Stock baseline JSON path")
    parser.add_argument("--level", type=int, default=None, help="Override assist level (1..9) for custom scenario")
    parser.add_argument("--rpm", type=float, default=None, help="Override cadence RPM for custom scenario")
    parser.add_argument("--peak-mv", type=int, default=None, help="Override peak torque sensor mV")
    parser.add_argument("--csv", default=None, help="Optional CSV output path for the first scenario traces")
    args = parser.parse_args()

    with open(args.config, "r", encoding="utf-8") as f:
        tuned_cfg = json.load(f)
    with open(args.baseline, "r", encoding="utf-8") as f:
        stock_cfg = json.load(f)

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
