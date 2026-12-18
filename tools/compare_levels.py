"""Compare Alpha and experimental tuning on identical starts at each assist level."""
from dataclasses import replace
import json
from pathlib import Path
from statistics import mean, pstdev

import simulate_pedal as sim


def compare(count=300, seed=73):
    trials = sim.generate_riding_trials(count, seed)
    safety = sim.generate_safety_trials(5000, seed + 1000)
    for name in ("pedal_response", "pedal_response_v4_1_beta", "consistency_experimental"):
        path = Path(__file__).resolve().parents[1] / "tuning" / (name + ".json")
        params = sim._extract_params(json.loads(path.read_text()))
        print(name, "level | first mean | half peak mean / SD / p95 (ms) | missed")
        averages = []
        first = []
        for level in range(1, 10):
            rows = [sim.run_trial_fast(params, replace(t, level=level)) for t in trials]
            times = sorted(r.t50_ms for r in rows)
            first.append(mean(r.first_ms for r in rows))
            averages.append(mean(times))
            print(level, *(round(v, 2) for v in (mean(r.first_ms for r in rows),
                  mean(times), pstdev(times), sim.percentile(times, 95))),
                  sum(not r.engaged for r in rows))
        print("False triggers in 5000 trials", sum(sim.run_safety_trial(params, t) for t in safety))
        print("Range of first assist means (ms)", round(max(first) - min(first), 2))
        print("Range of half peak means (ms)", round(max(averages) - min(averages), 2))


if __name__ == "__main__":
    compare()
