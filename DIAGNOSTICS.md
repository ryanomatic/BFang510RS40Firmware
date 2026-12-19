# M510RS diagnostic telemetry feasibility

A single 100 Hz diagnostic report looks feasible on average bus load. Start with passive timing measurements. The prototype runs offline and does not reserve a CAN identifier.

## Evidence

* The 115.07 s CAN span of Ride_1797649826357_baseline (rider-reported V4.1 Alpha with throttle) contained 13,717 extended frames. Median intervals were about 100 ms for display mode 03106300, 250 ms for likely electrical data 02F83201 and 2 s for likely torque and cadence 02F83200. These intervals cannot resolve a 60 ms pedal response. The 200 ms 02F83208 field remains unidentified.
* The acquisition path in [SAMPLING.md](SAMPLING.md) has alternative sources. In [control.c](decompiled/by_subsystem/control.c), ride_control_scheduler_1ms at 0x0801C314 calls the arbiter before the modulo-10 phase containing torque processing and PAS. Sampling after PAS alone would pair new demand with an older arbiter result. Timestamp each stage separately.
* In [can.c](decompiled/by_subsystem/can.c), can_tx_poll_1ms at 0x08014428 advances the pending counter before passing shared staging memory to can_tx_transmit at 0x0800F8E6. That function returns 4 when all mailboxes are busy. The poller stores the result without visible local retry. Overwriting the staging buffer or occupying the last mailbox could displace production traffic.
* [foc_motor.c](decompiled/by_subsystem/foc_motor.c) shows TIM1_CC_IRQHandler invoking foc_isr_task_diag_logger at 0x0801E3DC before ADC conversion requests. The routine touches fault state and eight memory regions. Its label does not establish a usable telemetry buffer. Avoid adding work there.

## Classic CAN budget

At 250 kbit/s, an extended data frame of n bytes costs 67 + 8n bits including intermission, plus at most floor((53 + 8n) / 4) stuff bits. Weighting by captured DLC counts gives 4.32 to 5.22 percent mean occupancy excluding unseen traffic, retries and errors. A full 8-byte report takes 524 to 640 microseconds.

| Reports per second | Added bus use, one full frame | Two full frames per report |
|---:|---:|---:|
| 50 | 2.62 to 3.20% | 5.24 to 6.40% |
| 100 | 5.24 to 6.40% | 10.48 to 12.80% |
| 200 | 10.48 to 12.80% | 20.96 to 25.60% |
| 1000 | 52 to 64% | 105 to 128% |

The last row illustrates why streaming every arbiter tick is unsuitable. Arbitration delay, burst occupancy and processor deadlines need separate checks.

## Bench plan

1. Confirm the exact binary hash, torque source, ADC freshness, field widths and scaling. Cross-check current against an independent instrument. Measure interrupt and foreground execution times under load on a restrained rig with an independent power cutoff.
2. Verify RAM ownership, stack margin and timebase rollover. Prototype a bounded RAM trace of torque threshold, cadence gate, PAS request and applied-command transitions, using controller timestamps. Preserve the stock scheduler. Validate first with output disabled.
3. Before any bus experiment check identifier routing and filters on all nodes, including service and startup states. Silence in this capture does not reserve an ID. Test on an isolated bench bus with an acknowledging peer. A silent RH02 alone cannot acknowledge traffic.
4. Evaluate one low-priority frame per 10 ms at most. A candidate layout is a 16-bit millisecond tick and three 16-bit fields for raw input, filtered torque and PAS demand. Unwrap ticks every 65.536 s and count skipped slots. Drop diagnostics first when busy, never block or retry in the control path. Use the RAM trace for sub-cycle timing.
5. Compare worst-case task times, missed frames, CAN error counters, brake priority, cutoff and sensor faults against stock. Stop on any regression. USB batch arrival times cannot substitute for controller timestamps.

## Offline prototype

[trace.c](telemetry/trace.c) stores 128 timestamped events in 1,540 bytes of caller-owned memory. Capture stops accepting events when full. PAS records use raw input, filtered torque and PAS demand. Arbiter and gate transitions have separate timestamps. Only PAS records can be packed into the eight-byte offline format. No storage is reserved on the motor. No controller hook or transmitter is installed.

    python -m ziglang cc -DTRACE_TEST telemetry/trace.c -o build/ride/trace_test.exe
    build/ride/trace_test.exe
    python -m ziglang cc -target thumb-freestanding-eabi -mcpu=cortex_m4 -mfloat-abi=soft -Os -c telemetry/trace.c -o build/ride/trace.o
