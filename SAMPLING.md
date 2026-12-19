# Torque acquisition and passive logging

## What the binary shows

* 0x080197F0 selects a source via 0x20003728. With zero it reads the halfword pointed to by 0x2000002C. Maps 8 and 17 point at 0x20000004. DMA setup at 0x08014478 maps ADC data from 0x4001244C into SRAM starting at 0x20000000. TIM1_CC_IRQHandler at 0x0801B688 requests conversions after FOC work. This supports acquisition faster than the foreground read but does not prove conversion completion or sensor bandwidth.
* The other branch uses timer capture at 0x40000400, divides capture values, holds the last result on missed events and clears it on the 33rd missed poll. Doubling calls would halve that timeout. Source selection traces through 0x20000B62 to 0x200045EB. Descriptor defaults are zero but runtime overrides are unknown.
* The scaled sample goes to 0x20000D06 then 0x20003BF8. At 0x0800EB62 the torque routine can use this value or a separate pointer to 0x200040D4 depending on 0x20001709. The 1 ms filter at 0x0800AED8 instead uses 0x20003BAC/AE. Its label alone does not establish torque sampling frequency.
* Verify source, DMA completion intervals, capture flags, sample age at PAS and worst-case interrupt time on the bench before changing scheduling. Keep stale timeouts in elapsed time. No controller code was modified.

## Model

After tools/build_throttle_series.py run python tools/compare_sampling.py. Both cases replay a synthetic 2 kHz waveform and keep cadence and arbitration at 1 ms. For 1 kHz, half the starts align and half use the preceding half-step. For 2 kHz, all use the latest sample. No averaging. The ramp and filter scaling is approximate. This comparison cannot validate hardware timing, cutout or safety.

## CAN capture

Check exact adapter firmware first. tools/log_can.py requires a serial SLCAN device supporting acknowledged C, S and silent open commands. For RH02 Elite with [Elmue SLCAN 2.5](https://www.netcult.ch/elmue/CANable%20Firmware%20Update/) use --rh02 for OS. The default L is for other compatible serial firmware. It does not support candleLight/gs_usb or assume all CANable variants implement L. Use a verified listen-only adapter on a properly terminated bus. No automatic active-mode fallback. Do not connect the adapter power pin to the bike.

Run python -m serial.tools.list_ports. Example for a confirmed 250 kbit/s bus and COM7 with pyserial installed

    python tools/log_can.py --rh02 COM7 build/alpha_idle.csv --bitrate 250000 --seconds 60

Record idle and display assist-level changes first. Keep firmware, time of each action and test conditions in a separate note. On a restrained rig record repeated pedal starts, coast restarts and release separately. Compare ID counts, intervals and changing bytes before assigning signal names. Host timestamps are per USB read batch. Optional adapter timestamps are raw hex. Neither proves ADC cadence or sub-millisecond latency.
