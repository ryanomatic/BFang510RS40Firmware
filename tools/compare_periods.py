"""Host-only timing experiment. Run after build_throttle_series.py."""
import csv
import json
from statistics import mean

import simulate_pedal as sim
from build_throttle_series import OUT


def main():
    cfg = json.loads((OUT / 'M510RS_v4.4_throttle_bench.json').read_text())
    params = sim._extract_params(cfg)
    trials = sim.generate_riding_trials(1000, 42)
    dead = next(t for t in trials if t.start_phase_deg <= 30)
    for period in (10, 5):
        with (OUT / f'model_{period}ms.csv').open('w', newline='') as stream:
            trace = csv.writer(stream)
            trace.writerow(['ms','raw_mv','filtered','held','edges','rpm','target_10ma','command_10ma'])
            sim.run_trial_fast(params, dead, period_ms=period, trace=trace)
        metrics = [sim.run_trial_fast(params,t,period_ms=period) for t in trials]
        print(period, 'ms period, mean first, mean half peak, p95 first (ms)',
              mean(m.first_ms for m in metrics), mean(m.t50_ms for m in metrics),
              sim.percentile(sorted(m.first_ms for m in metrics),95))


if __name__ == '__main__':
    main()
