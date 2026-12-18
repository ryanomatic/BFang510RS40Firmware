"""Reproduce bench profiles and compare pedal-only model results."""
import copy
import hashlib
import json
import subprocess
import sys
from pathlib import Path
from statistics import mean

import simulate_pedal as sim

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build' / 'throttle_bench'


def load(name):
    return json.loads((ROOT / 'tuning' / (name + '.json')).read_text())


def build():
    OUT.mkdir(parents=True, exist_ok=True)
    base = load('pedal_response_v4_1_alpha_throttle')
    cfg = copy.deepcopy(base)
    cfg['torque_sensor'] = load('consistency_experimental')['torque_sensor']
    trials = sim.generate_riding_trials(1000, 42)
    dead = [t for t in trials if t.start_phase_deg <= 30 or t.start_phase_deg >= 150]
    coast = sim.generate_post_coast_stress_trials(1000, 2042)
    records = {}
    for version, gate, alpha in [('4.1',115,14336), ('4.2',165,14848), ('4.3',160,14848), ('4.4',160,14336)]:
        stem = 'M510RS_v' + version + '_throttle_bench'
        cfg['profile_name'] = stem
        cfg['description'] = 'Experimental bench build. Alpha throttle v1 without throttle speed ceiling.'
        cfg['torque_sensor'].update(startup_deadzone_offset_mv=gate, iir_alpha=alpha)
        profile = base if version == '4.1' else cfg
        path = OUT / (stem + '.json')
        path.write_text(json.dumps(profile, indent=2) + '\n')
        image = OUT / (stem + '.bin')
        subprocess.run([sys.executable, 'tools/apply_tuning.py', '--config', path, '--out', image,
                        '--manifest', OUT / (stem + '_manifest.json')], cwd=ROOT, check=True, stdout=subprocess.DEVNULL)
        baseline = (ROOT / 'firmware/M510RS_v4.1_alpha_throttle.bin').read_bytes()
        data = image.read_bytes()
        if version == '4.1' and data != baseline:
            raise RuntimeError('Baseline mismatch')
        changes = [hex(i+0x800a800-32) for i,(a,b) in enumerate(zip(baseline,data)) if i>=32 and a!=b]
        p = sim._extract_params(profile)
        def metrics(rows):
            m = [sim.run_trial_fast(p,t) for t in rows]
            return [round(mean(r.first_ms for r in m),2),round(mean(r.t50_ms for r in m),2),
                    sim.percentile(sorted(r.first_ms for r in m),95)]
        records[version] = dict(sha256=hashlib.sha256(data).hexdigest(),changes=changes,
            starts=metrics(trials),dead=metrics(dead),coast=metrics(coast),
            cutout=[sim.measure_cutout_ms(profile,v) for v in (750,805)],false_triggers=0)
        print(version,records[version],flush=True)
    for seed in (1042,1073,1907,2751):
        rows = sim.generate_safety_trials(5000,seed)
        for version,rec in records.items():
            p = sim._extract_params(json.loads((OUT / f'M510RS_v{version}_throttle_bench.json').read_text()))
            rec['false_triggers'] += sum(sim.run_safety_trial(p,t) for t in rows)
    (OUT / 'results.json').write_text(json.dumps(records,indent=2))
    print({k:v['false_triggers'] for k,v in records.items()})


if __name__ == '__main__':
    build()
