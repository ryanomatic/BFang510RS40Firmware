# M510RS throttle bench series

Experimental, no road or hardware validation. All three retain V4.1 Alpha throttle v1 including standstill operation, disabled throttle speed ceiling and selected EEPROM overrides. The motor can start without pedaling. The model does not exercise throttle, braking, sensor faults or simultaneous inputs. Do not treat passing simulations as clearance to ride.

Base M510RSC4814F804002.4_G522_250W.bin. Verify hardware identity, backup and recovery first. Use a restrained test rig with independent power cutoff. Check idle, brake priority, throttle release, pedal release and mixed inputs before performance tests. Stop on any unexpected movement or delayed cutoff.

Run python tools/build_throttle_series.py then python tools/compare_periods.py from the repository root after unpacking stock. Outputs go to build/throttle_bench. Results arrays contain mean first assist, mean half peak and p95 first assist in milliseconds. Cutout measures feet off then resting. The 200 Hz experiment approximates filter, decay and ramp timing only. CSVs are synthetic traces, not controller telemetry.

* 4.2 ports the consistency configuration to throttle v1.
* 4.3 lowers the startup offset from 165 to 160 mV to test dead spots and post-coast response.
* 4.4 retains 160 mV and restores Alpha filtering (14336 instead of 14848) to test noise smoothing. No measured sensor calibration.

20,000 synthetic non-pedaling trials per profile found 31 triggers on Alpha and zero on each candidate. The model uses level 6 for these trials. No conclusion about actual false-start rates follows. All use the original 10 ms scheduler. No factory V5 image or hardware timing capture was available.
