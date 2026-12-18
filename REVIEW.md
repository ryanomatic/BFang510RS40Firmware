# M510RS control and build review

Reviewed master 6e73b99. This is a static review of the patch pipeline, release profiles, model and selected control paths in the disassembly. It does not establish motor safety, worst-case execution time or correctness of every reverse-engineered label. No released firmware changed.

## Reproduction

From the repository root after python tools/unpack.py run

    python -m unittest discover -s tools
    python tools/pack.py --verify-roundtrip
    python tools/build_patch.py --self-test
    python tools/simulate_pedal.py --monte-carlo 1000 --compare tuning/pedal_response_v4_1_beta.json
    python tools/simulate_pedal.py --monte-carlo 1000 --config tuning/pedal_response_v4_1_beta.json

Default seed 42, 1000 starts, 1000 post-coast stress trials and 1000 synthetic false-trigger cases per profile. All times in ms. Half peak uses each trial's own current peak with a 1 A threshold floor. Compare absolute current traces on hardware as well.

| Metric | Stock | Alpha | Beta |
|---|---:|---:|---:|
| Mean first assist at 0.5 A |220.8|64.3|60.4|
| p95 first assist |682.5|235|250|
| Mean half peak |337.2|122.1|114.6|
| p95 half peak |732.7|349|342|
| Mean post-coast stress half peak |351.8|132.9|129|
| Cutout feet off / resting |60/60|63/91|63/91|

All had zero modeled false triggers. Both tuned profiles increased the p95 positive current step over 10 ms from 2.32 to 3.50 A. Alpha mean half peak was 225 ms near dead spots versus 45 ms at 45-135 degrees. Use Alpha as the comparison baseline. Stratify slow starts by crank position, initial sensor offset, cadence edges and post-coast state before changing thresholds. Beta has no ride test recorded.

## Timing decision

At 0x0801C326 the scheduler calls a filter labeled torque IIR, then the arbiter at 0x0801C32A. The torque processor and PAS run together at 0x0801C368 and 0x0801C36C on a modulo-10 schedule. The model applies arbitration after PAS in the same step, so onset can be one tick optimistic. Confirm input channel identity and sample freshness before relying on the filter label.

Halving the polling period to 5 ms saves 2.5 ms average waiting for uniformly distributed arrivals with fresh samples. It also changes filter response, ramp rates, held torque decay and a gate incremented by 10 at 0x0800EBDA. The scheduler shares its divider with brake, speed, energy and zeroing work. Leave that divider alone. First capture timestamps for ADC updates, cadence edges, gating, PAS target and applied current on a restrained bench with an independent cutoff. Measure worst-case task time under interrupt load. Replay the traces with randomized arrival phase and check brake priority, sensor faults, no-motion starts, restart after coasting and both cutout cases before any motor experiment.

## Build findings

The stock initializer recompresses to 368 bytes in a 360-byte slot. Previously both relocated data and appended code started at 0x080304F8. The combined self-test now places code at 0x08030668 and checks initializer integrity. Fixed SRAM size is enforced. Generic raw manifests remain privileged edits and can change arbitrary bytes.

The tuning verifier accepted a CRC-correct throttle v2 descriptor changed from 6000 to 2500. Now it checks every byte against stock plus the requested edits before replacing the output. This checks packaging, while the four release fixtures also guard against changes to patch generation. Simulator reports now distinguish time from angle reduction and skip empty condition groups.

## Experimental consistency profile

Run python tools/compare_levels.py for identical pedal inputs at levels 1 through 9. Each level replays 300 starts (seed 73). The range is the slowest level mean minus the fastest level mean. Synthetic non-pedaling trials use the existing level 6 model (seed 1073). No hardware tests have been performed.

| Profile | First assist range | Half peak range | False triggers / 5000 |
|---|---:|---:|---:|
| Alpha | 15.98 ms | 34.49 ms | 6 |
| Beta | 0.57 ms | 36.41 ms | 0 |
| Experimental | 0.45 ms | 36.70 ms | 0 |

The experimental profile in tuning/consistency_experimental.json uses Beta's 165 mV gate and increases filter alpha from 14336 to 14848. Most of the gain comes from Beta's gate. Less smoothing may increase sensitivity to noise. Alpha with just the filter change produced seven false triggers and was rejected. The six Alpha triggers each included two simulated jitter edges. Verify sensor noise and cadence decoding on a restrained bench before considering deployment.

On 1000 mixed starts (seed 42), experimental first assist averaged 60.2 ms with p95 250 ms. Half peak averaged 114.2 ms with p95 342 ms. Cutout remained 63/91 ms and the p95 current step remained 3.50 A. First assist at p95 regressed by 15 ms versus Alpha. Half peak varies with the level-specific current target. Do not interpret the first assist range as a measure of all start-to-start variability or of switching levels while riding.

No scheduler, current limit, throttle or release binary changes. The profile is for bench evaluation only.
