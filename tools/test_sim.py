import contextlib
import io
import json
import unittest
from pathlib import Path

import simulate_pedal as sim


class TestLatencyReport(unittest.TestCase):
    def test_single_trial_without_all_subgroups(self):
        tuning = Path(__file__).resolve().parents[1] / "tuning"
        stock = json.loads((tuning / "stock_baseline.json").read_text())
        beta = json.loads((tuning / "pedal_response_v4_1_beta.json").read_text())
        trials = sim.generate_riding_trials(1)
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            sim.print_mc_report(stock, beta, trials, sim.generate_safety_trials(2),
                                sim.generate_post_coast_stress_trials(1))
        a, b = [sim.run_trial_fast(sim._extract_params(c), trials[0]) for c in (stock, beta)]
        change = 100 * (b.first_ms - a.first_ms) / a.first_ms
        self.assertIn(f"[time {change:+5.1f}%, angle ", output.getvalue())
        self.assertIn("half of trial peak current", output.getvalue())
