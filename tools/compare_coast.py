"""Compare modeled short pedal strokes after coasting against the Alpha baseline."""
import argparse
import csv
import json
import sys
from copy import deepcopy
from pathlib import Path
from statistics import median

import simulate_pedal as sim

ROOT = Path(__file__).resolve().parents[1]


def profiles():
    baseline = json.loads((ROOT / 'tuning/pedal_response_v4_1_alpha_throttle.json').read_text())
    yield 'Alpha', baseline
    gate_only = json.loads((ROOT / 'tuning/consistency_experimental.json').read_text())
    # Keep throttle-specific configuration and Alpha's slew, ramp and cutout settings.
    for gate, coefficient in [(165, 14848), (160, 14848), (160, 14336),
                              (155, 14848), (150, 14848), (145, 14848)]:
        cfg = deepcopy(baseline)
        cfg['torque_sensor'] = dict(gate_only['torque_sensor'],
                                 startup_deadzone_offset_mv=gate, iir_alpha=coefficient)
        name = {(165, 14848): 'V4.2', (160, 14848): 'V4.3', (160, 14336): 'V4.4'}.get(
            (gate, coefficient), f'Model {gate} mV')
        yield name, cfg


class CurrentCrossing:
    def __init__(self):
        self.first_2a_ms = None

    def writerow(self, row):
        if self.first_2a_ms is None and row[-1] >= 200:
            self.first_2a_ms = row[0]


def run(params, trial):
    crossing = CurrentCrossing()
    metric = sim.run_trial_fast(params, trial, trace=crossing)
    angle_2a = (trial.fwd_angles[crossing.first_2a_ms]
                if crossing.first_2a_ms is not None else float('inf'))
    return trial, metric, angle_2a


def summarize(rows, max_degrees):
    hits = [m.first_deg for _, m, _ in rows if m.engaged and m.first_deg <= max_degrees]
    return (len(rows), len(hits), sum(angle <= max_degrees for _, _, angle in rows),
            round(median(hits), 2) if hits else '')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--starts', type=int, default=2000, help='Starts per seed')
    parser.add_argument('--safety', type=int, default=5000, help='Non-pedaling trials per seed')
    args = parser.parse_args()
    if min(args.starts, args.safety) < 1:
        parser.error('Trial counts must be positive')

    trials = [t for seed in (2042, 2073) for t in sim.generate_post_coast_stress_trials(args.starts, seed)]
    safety = [t for seed in (1042, 1073, 1907, 2751) for t in sim.generate_safety_trials(args.safety, seed)]
    writer = csv.writer(sys.stdout, lineterminator='\n')
    writer.writerow(['profile', 'preload_band', 'crank_degrees', 'starts', 'reached_0_5a_by_angle', 'reached_2a_by_angle',
                     'median_engagement_angle_if_assisted', 'false_triggers_all_preloads',
                     'nonpedaling_trials', 'foot_off_cutout_ms', 'foot_resting_cutout_ms'])
    for name, cfg in profiles():
        params = sim._extract_params(cfg)
        counts = sum(sim.run_safety_trial(params, t) for t in safety)
        cutout = [sim.measure_cutout_ms(cfg, mv) for mv in (750, 805)]
        rows = [run(params, t) for t in trials]
        for band, selected in (
            ('all', rows),
            ('780-900 mV', [row for row in rows if row[0].post_coast_foot_mv <= 900]),
            ('901-1150 mV', [row for row in rows if row[0].post_coast_foot_mv > 900]),
        ):
            for limit in (45, 90, 180):
                writer.writerow([name, band, limit, *summarize(selected, limit),
                                 counts, len(safety), *cutout])
        sys.stdout.flush()


if __name__ == '__main__':
    main()
