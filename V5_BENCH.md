# V5 bench release

V5 promotes the V4.3 throttle profile with the 18 A rider-power current setting. The published binary is identical to the V4.3 18 A bench build. It retains standstill throttle operation and the disabled throttle speed ceiling. The controller has yet to be tested at the new setting.

The change from the original V4.3 bench binary is limited to five rider-power current descriptors (0x00B5), their EEPROM override flags and the header CRC. Measured battery and phase currents require bench instrumentation.

## Short-stroke results

The paired simulation uses 468 unloaded strokes starting between 0 and 180 degrees from top dead center, and 1,584 standing strokes starting within 25 degrees of horizontal. Each stroke ends after 45 degrees. The standing cases use 805 to 1,025 mV of synthetic static preload. The model reports motor command current and does not implement the battery-current change. Median latency includes only strokes that reached the threshold.

| Case | Reached 2 A | Reached 3 A | Median time to 3 A |
|---|---:|---:|---:|
| Unloaded | 335 / 468 | 299 / 468 | 65 ms |
| Standing | 1,567 / 1,584 | 1,376 / 1,584 | 35 ms |

Higher filter and startup gain increased the standing 3 A count to 1,424 without reducing median latency. The longest modeled cutout increased from 125 to 128 ms. A lower startup gate produced four simulated false starts in 20,000 trials, compared with zero for the selected profile. See [diagnostic timing](DIAGNOSTICS.md) for the limits of the ride logs and the proposed controller measurements.

## Reproduce

```powershell
python tools/apply_tuning.py --config tuning/pedal_response_v5_throttle_18a.json --out build/v5/M510RS_v5_throttle_18A_bench.bin --manifest build/v5/manifest.json
python tools/compare_short_strokes.py
python -m unittest discover -s tools
```

The simulation writes its aggregate and per-stroke results under build/ride/short_stroke. It uses V4.3 in the output to identify the unchanged response tuning.
