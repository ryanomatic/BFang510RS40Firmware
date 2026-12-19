"""Simulate paired 45-degree strokes from unloaded and standing starts."""
import csv
import json
import math
import random
from copy import deepcopy
from dataclasses import replace
from itertools import product
from pathlib import Path
from statistics import median

import simulate_pedal as sim

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / Path('build/ride/short_stroke')
PRE_MS = 350
AFTER_MS = 250
VOLTAGES = {'unloaded': (750,), 'standing': (805, 875, 950, 1025)}
ANGLES = {'unloaded': range(0, 181, 15), 'standing': range(65, 116, 5)}


def trial_set():
    base = sim.generate_riding_trials(1)[0]
    for scenario in VOLTAGES:
        for phase, preload, rpm, peak, level, offset in product(
                ANGLES[scenario], VOLTAGES[scenario], (35, 65), (400, 750), (1, 3, 5), (0, 3, 7)):
            seed = phase + 1000 * (preload + 1026 * (rpm + 66 * (peak + 751 * (level + 6 * offset))))
            noise = random.Random(seed)
            # Constant acceleration over the first 100 ms, then fixed forward speed.
            # Crank angle zero is top dead center. Force follows a half-sine envelope.
            distance_per_ms = rpm * 0.006
            elapsed = 0
            displacement = 0.0
            wave = [preload + round(noise.gauss(0, 8)) for _ in range(PRE_MS)]
            angles = [0.0] * PRE_MS
            while displacement < 45:
                elapsed += 1
                displacement = min(45.0, displacement + distance_per_ms * min(elapsed / 100, 1))
                leverage = abs(math.sin(math.radians(phase + displacement))) ** 1.5
                push = peak * min(elapsed / 65, 1) * leverage
                wave.append(round(preload + push + noise.gauss(0, 8)))
                angles.append(displacement)
            wave.extend(preload + round(noise.gauss(0, 8)) for _ in range(AFTER_MS))
            angles.extend([45.0] * AFTER_MS)
            yield (scenario, phase, preload, elapsed), replace(
                base, level=level, target_rpm=rpm, start_phase_deg=phase, post_coast_foot_mv=preload,
                is_post_coast=scenario=='standing', sched_phase_ms=offset, raw_wave=tuple(wave),
                fwd_angles=tuple(angles), back_flags=(False,) * len(wave))


class Trace:
    def __init__(self, stroke_ms):
        self.stop_ms = PRE_MS + stroke_ms
        self.pretrigger = False
        self.first = None
        self.usable = None
        self.strong = None
        self.last_assist = None

    def writerow(self, row):
        tick, *_, current = row
        if current >= 50:
            self.last_assist = tick
            if tick < PRE_MS:
                self.pretrigger = True
            elif tick < self.stop_ms and self.first is None:
                self.first = tick - PRE_MS
        if current >= 200 and PRE_MS <= tick < self.stop_ms and self.usable is None:
            self.usable = tick - PRE_MS
        if current >= 300 and PRE_MS <= tick < self.stop_ms and self.strong is None:
            self.strong = tick - PRE_MS


def candidates():
    base = json.loads((ROOT / 'tuning/pedal_response_v4_3_throttle_18a.json').read_text())
    base.pop('rider_power_current_a')  # The model represents motor command, not battery-current limiting.
    yield 'V4.3', base
    for label, gate, alpha, floor in (
        ('higher filter gain', 160, 15360, 800),
        ('higher startup gain', 160, 14848, 850),
        ('higher filter and startup gain', 160, 15360, 850),
        ('155 mV gate', 155, 14848, 800),
    ):
        cfg = deepcopy(base)
        cfg['torque_sensor'].update(startup_deadzone_offset_mv=gate, iir_alpha=alpha)
        cfg['pas_start']['startup_cad_eff_floor'] = floor
        yield label, cfg


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    trials = list(trial_set())
    safety = [t for seed in (1042, 1073, 1907, 2751)
              for t in sim.generate_safety_trials(5000, seed)]
    with (OUT / 'short_strokes.csv').open('w', newline='') as details, (OUT / 'summary.csv').open('w', newline='') as summary:
        rows = csv.writer(details)
        totals = csv.writer(summary)
        rows.writerow(['profile','case','angle','preload_mv','stroke_ms','model_level','rpm',
                       'phase_ms','first_0_5a_ms','first_2a_ms','first_3a_ms','pretrigger','cutout_ms'])
        totals.writerow(['profile','case','trials','reached_0_5a','reached_2a','reached_3a',
                         'median_0_5a_ms','median_2a_ms','median_3a_ms','p95_3a_ms','pretrigger','max_cutout_ms','false_starts_20k'])
        for name, cfg in candidates():
            params = sim._extract_params(cfg)
            false = sum(sim.run_safety_trial(params,t) for t in safety)
            grouped = {scenario: [] for scenario in VOLTAGES}
            for (scenario, phase, preload, elapsed), trial in trials:
                trace = Trace(elapsed)
                sim.run_trial_fast(params, trial, trace=trace)
                cutoff = max(0, trace.last_assist + 1 - trace.stop_ms) if trace.last_assist is not None else 0
                grouped[scenario].append((trace, cutoff))
                rows.writerow([name,scenario,phase,preload,elapsed,trial.level,trial.target_rpm,
                               trial.sched_phase_ms,trace.first,trace.usable,trace.strong,int(trace.pretrigger),cutoff])
            for scenario, group in grouped.items():
                first = [trace.first for trace, _ in group if trace.first is not None]
                usable = [trace.usable for trace, _ in group if trace.usable is not None]
                strong = sorted(trace.strong for trace, _ in group if trace.strong is not None)
                row = [name,scenario,len(group),len(first),len(usable),len(strong),
                       median(first) if first else '',median(usable) if usable else '', median(strong) if strong else '',
                       round(sim.percentile(strong,95),1) if strong else '',
                       sum(trace.pretrigger for trace, _ in group),max(cutoff for _,cutoff in group),false]
                totals.writerow(row)
                print(*row, flush=True)


if __name__ == '__main__':
    main()
