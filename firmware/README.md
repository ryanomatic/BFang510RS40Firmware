# M510RS firmware builds

Modified builds of the stock Bafang M510RS firmware `M510RSC4814F804002.4_G522_250W.bin` (48 V, 250 W).

> [!CAUTION]
> - **Unofficial, and use at your own risk.** Only for controllers that shipped with the stock firmware named above.
> - **Some controllers may reject these files.** Bafang's BL38 / `BOOTLOADER_V3` bootloader may refuse modified firmware and stay in bootloader mode until stock is flashed back. Have a tested recovery method before you start.
> - **Test with the drive wheel off the ground first.** Check that the motor stops when you stop pedaling, release the throttle, and pull the brake.
> - **The throttle builds can move the bike without pedaling, including from a standstill.**
> - **The throttle builds may not be street legal.** They raise or disable the throttle speed limit. Check your local rules.

## V5 bench build

V5 promotes the V4.3 throttle tuning with the 18 A rider-power setting. See the [V5 bench notes](../V5_BENCH.md) for the short-stroke results and build command.

## Which one do I want?

| File | Pedal assist | Throttle | Choose it if |
|---|---|---|---|
| [`M510RS_v4.1_alpha.bin`](M510RS_v4.1_alpha.bin) | Faster, natural feel | Not enabled | You have no throttle. **Start here.** |
| [`M510RS_v4.1_beta.bin`](M510RS_v4.1_beta.bin) | Slightly faster again in simulation; **untested on a bike** | Not enabled | You tried Alpha and want a sharper start |
| [`M510RS_v4.1_alpha_throttle.bin`](M510RS_v4.1_alpha_throttle.bin) | Same tuning as Alpha | On, throttle speed limiter switched off | Superseded by v2; kept for reference |
| [`M510RS_v4.1_alpha_throttle_v2.bin`](M510RS_v4.1_alpha_throttle_v2.bin) | Same tuning as Alpha | On, limited to 60 km/h (37 mph) | You have a throttle |
| [Stock](../M510RSC4814F804002.4_G522_250W.bin) ([zip](../backup/M510RSC4814F804002.4_G522_250W_STOCK_BACKUP.zip)) | Factory | Not enabled | You want to go back to the original |

None of these builds changes the **pedal-assist** speed limit setting (factory default 25 km/h / 15.5 mph).

## What each build does

### V4.1 Alpha
Fixes the stock delay between pushing the pedals and getting power.
- Needs less pedal force and less crank rotation before assist starts.
- Ramps up in 0.12 s at every assist level. Stock takes about 0.9 to 1.5 s on levels 1 to 6.
- Stops a foot resting on the pedal while coasting from dulling the next start.
- Removes a power dip at low pedaling speed.
- Stops almost as quickly as stock when you stop pedaling (63 to 91 ms in simulation, against 60 ms for stock).

### V4.1 Beta
Alpha plus one change to how pedal force is measured. The sensor must pass a higher threshold (+165 mV instead of +115 mV) to start assist, but once it does, nearly all of your force counts immediately. The start is slightly quicker and sharper.

### V4.1 Alpha + Throttle (v1)
Alpha's pedal tuning plus support for a 5 V Hall thumb throttle:
- Starts at 1.2 V and reaches full power at 3.2 V. Readings outside 0.6 to 4.7 V are treated as a fault.
- Controls torque, with a soft start of about 0.22 s.
- Throttle current depends on the assist level:

| Level | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| Current | 30% | 40% | 50% | 60% | 70% | 78% | 85% | 92% | 100% |

- The throttle speed limiter is switched off.

### V4.1 Alpha + Throttle v2
The same as v1 except for the speed limiter. v2 leaves the limiter on and raises its ceiling from 25 to 60 km/h. It was made to remove a throttle cap of roughly 13 to 18 mph.

## Ride feedback

Impressions from the maintainer's own riding, not measurements:

| Build | Ridden? | Feedback |
|---|---|---|
| V4.1 Alpha | Yes | Fantastic, and far more responsive than stock |
| V4.1 Alpha + Throttle v2 | Yes | Fantastic, but the throttle isn't super powerful |
| V4.1 Alpha + Throttle (v1) | Yes | Fantastic, but the throttle isn't super powerful |
| V4.1 Beta | **No** | Untested on a bike |

## Simulated pedal response

These figures come from the project's simulator (`tools/simulate_pedal.py`), **not from measurements on a bike**. "Usable power" means 50% of the requested assist.

| | Stock | V4.1 Alpha | V4.1 Beta |
|---|--:|--:|--:|
| Average crank rotation to usable power | 78.9° | 22.4° | 21.1° |
| Same, after coasting | 92.9° | 22.6° | 21.2° |
| Starts needing more than 90° | about 31% | 1.0% | 0.8% |
| Power cutoff after feet leave the pedals | 60 ms | 63 ms | 63 ms |
| Power cutoff with feet resting on the pedals | 60 ms | 91 ms | 91 ms |
| False starts in 1,000 safety trials | 0 | 0 | 0 |

The throttle builds use a different maximum-ramp setting to satisfy a firmware check. It is designed to give the same 0.12 s pedal ramp as Alpha.

## Going back to stock

Flashing the stock file restores the original program, but **it may not restore every setting**. These builds overwrite the settings saved in the controller, and stock firmware normally keeps saved settings. Throttle and pedal settings could therefore carry over, so check the bike's behavior after going back.

## Check your download

Compare the result with [`SHA256SUMS`](SHA256SUMS):

```powershell
Get-FileHash .\M510RS_v4.1_alpha.bin -Algorithm SHA256
```

## Rebuild from source

Each file can be reproduced byte for byte from its config:

| File | Config |
|---|---|
| `M510RS_v4.1_alpha.bin` | [`tuning/pedal_response.json`](../tuning/pedal_response.json) |
| `M510RS_v4.1_beta.bin` | [`tuning/pedal_response_v4_1_beta.json`](../tuning/pedal_response_v4_1_beta.json) |
| `M510RS_v4.1_alpha_throttle.bin` | [`tuning/pedal_response_v4_1_alpha_throttle.json`](../tuning/pedal_response_v4_1_alpha_throttle.json) |
| `M510RS_v4.1_alpha_throttle_v2.bin` | [`tuning/pedal_response_v4_1_alpha_throttle_v2.json`](../tuning/pedal_response_v4_1_alpha_throttle_v2.json) |

```powershell
python tools/apply_tuning.py --config tuning/pedal_response.json --out build/M510RS_v4.1_alpha.bin
```

`M510RS_tuned.bin`, mentioned elsewhere in this repo, is the tool's default output name. The current one is identical to V4.1 Alpha. For the engineering details, see [`WRITEUP.md`](../WRITEUP.md).
