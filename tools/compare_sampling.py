"""Compare latest-sample torque polling on a common synthetic 0.5 ms grid."""
from dataclasses import replace
import json
import random
from statistics import mean

from build_throttle_series import OUT
import simulate_pedal as sim


def sample_pair(t, seed):
    # A 1 kHz producer may be aligned or half a millisecond behind the consumer.
    # Keep cadence and arbiter identical. Use the same noise and force at shared times.
    wave, angles, back = sim._precompute_waveform(
        **{key: getattr(t, key) for key in ('target_rpm','accel_ms','start_phase_deg',
        'peak_mv','stroke_exp','lr_asym','thermal_zero_offset_mv','adc_noise_std_mv',
        'back_twitch_deg','freehub_slack_deg')}, duration_ms=len(t.raw_wave),
        rng=random.Random(seed), samples_per_ms=2)
    fresh = replace(t, raw_wave=wave[1::2], fwd_angles=angles[1::2],
                    back_flags=tuple(a or b for a,b in zip(back[::2], back[1::2])))
    return replace(fresh, raw_wave=wave[::2]), fresh


def main():
    params = sim._extract_params(json.loads((OUT / 'M510RS_v4.4_throttle_bench.json').read_text()))
    rows = {}
    for i,t in enumerate(sim.generate_riding_trials(1000,42)):
        stale, fresh = sample_pair(t, 7000+i)
        for period in (10,5,4,2):
            for source,trial in [('1k', stale if i % 2 else fresh), ('2k',fresh)]:
                rows.setdefault((period,source),[]).append(sim.run_trial_fast(params,trial,period_ms=period))
    print('period_ms source mean_first_ms p95_first_ms mean_half_peak_ms')
    for key, m in rows.items():
        print(*key, round(mean(x.first_ms for x in m),3),
              round(sim.percentile(sorted(x.first_ms for x in m),95),3),
              round(mean(x.t50_ms for x in m),3))


if __name__ == '__main__':
    main()
