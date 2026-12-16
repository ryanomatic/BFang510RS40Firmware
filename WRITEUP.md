# Why the Bafang M510RS Hesitates When You Pedal — and How We Fixed It

> **TL;DR:** By reverse-engineering the stock M510RS firmware (`M510RSC4814F804002.4_G522_250W.bin`), we found four stacked software bottlenecks—including a hidden hardcoded deadzone (`+245 mV`), a coasting "auto-zero" trap that made the bike feel randomly sluggish, an unreachable static torque-start threshold, and a `0.9–1.5 second` soft-start ramp. Using an exact firmware simulator and a 2,000-trial Monte Carlo search (plus 500 non-pedaling safety tests), we tuned these parameters cleanly in [`build/M510RS_tuned.bin`](build/M510RS_tuned.bin), cutting average first-assist delay by **76.9%** (`42.5° → 9.8°`), eliminating coasting inconsistency, and keeping false triggers at **0.00%**.

---

## 1. The Symptom

When riding the bike from a stop or resuming pedaling after coasting, power delivery felt **consistently slow** and **unpredictably inconsistent**: sometimes you could push nearly **half a pedal rotation (`~135°–180°`)** before the motor finally woke up and started assisting.

To fix it properly—without blind trial-and-error—we needed to see the exact math the motor controller runs every millisecond.

---

## 2. How We Took the Firmware Apart

Think of a firmware `.bin` file like a compiled book written in raw machine numbers instead of English.

1. **Unpacking the Container (`tools/unpack.py`)**
   - The `154,904`-byte file starts with a `32`-byte header (containing a `CRC16-XMODEM` checksum, `0x497A`, to detect file corruption) followed by the executable image loaded into the controller's **GigaDevice GD32F303** (ARM Cortex-M4) chip at `0x0800A800`.
   - At the tail of the binary sits a compressed block of startup data (`360` bytes compressed via Keil's LZ77 format, expanding to `4,264` bytes of SRAM variables, version strings like `M510RS` and `BOOTLOADER_V3`, and lookup pointers).

2. **Translating Machine Code Back into Readable Steps (`tools/analyze.py`, `tools/disassemble.py`)**
   - Using an ARM disassembler (`Capstone`), we decoded all **467 functions** across the firmware and traced how the controller talks to its hardware sensors (timers, ADCs, CAN bus, and the FOC motor loop).
   - We labeled the key pedal/assist functions and memory structures in `symbols.json` and generated readable annotated assembly files plus an ELF binary (`build/firmware.elf`) ready for inspection.

```mermaid
flowchart LR
    S["Pedal Sensors<br/>72-magnet Cadence + 0..3300 mV Torque"] --> R["Hardware Readers (1 ms)<br/>cadence_sensor_tick_1ms<br/>torque_sensor_hw_read"]
    R --> T["Torque Deadzone &amp; Auto-Zero (10 ms)<br/>torque_proc_tick_10ms"]
    T --> P["Assist Gate &amp; Soft-Start Ramp (10 ms)<br/>pas_assist_tick_10ms"]
    P --> M["Current Slew Arbiter (1 ms)<br/>motor_arbiter_tick_1ms"]
    M --> F["FOC Motor Driver (IRQ27)<br/>TIM1_CC_IRQHandler"]
```

3. **Discovering the Hidden Factory Settings Tables**
   - Inside `.rodata`, we found **5 parameter descriptor tables** (each entry is `13` bytes: Parameter ID, SRAM target address, Min allowed, Max allowed, Factory Default, and EEPROM Flags).
   - Those tables told us every factory default, valid safety range, and whether the controller saves that setting in Flash EEPROM or reloads it from firmware on boot.

---

## 3. What We Found: Four Stacked Bottlenecks

Looking at the disassembled pedal pipeline (`0x0801898A` → `0x0800EB62` → `0x0800D80C` → `0x0800BE00`), the lag wasn't one bug—it was **four delays piling on top of each other**:

### Bottleneck #1: A Hidden `+245 mV` Hardcoded Startup Deadzone (`0x0800ED08`)
- While you are **already riding**, the torque sensor (`750 mV` resting zero) only needs to pass **`820 mV`** (`+70 mV`) to register pedal force.
- However, when assist is **off** (`0 A`), a hardcoded instruction inside `torque_proc_tick_10ms` (`addeq.w r0, r1, #0xf5`) ignores `820 mV` and adds **`+245 mV`** on top of the current zero point!
- That means the pedal torque sensor has to reach **`995 mV`** (**3.5× harder** than while riding) before the controller stops reading `0` torque. Because human pedal leverage is weakest near the top (`12 o'clock`) and bottom (`6 o'clock`) of the stroke, starting there forces your crank far past top-dead-center before torque clears the bar.

### Bottleneck #2: The Coasting "Auto-Zero" Trap (`0x0800EC8A..0x0800ECFC`) — *Why It Felt Inconsistent*
- Whenever you coast above `10 km/h` for `3.0 seconds` with zero cadence, the firmware averages `128` torque samples over `1.28 seconds` and updates its "resting zero"—allowing it to drift anywhere between **`750 mV` and `995 mV`**.
- **The catch:** If your feet are resting casually on the pedals while coasting, that weight gets baked into the new zero!
- Next time you start pedaling, your startup threshold becomes `995 + 245 = 1,240 mV` (**`+490 mV`** above true resting zero). The bike randomly feels half-broken after coasting until you later coast again with completely unloaded pedals.

### Bottleneck #3: Unreachable Static Torque-Start (`0x0800D69A..0x0800D98A`)
- In `pas_assist_tick_10ms`, assist can open via **either** forward crank rotation (`start_degree = 10°`, requiring `4` clean forward magnet edges; tiny backward twitches reset the count to zero) **or** a strong push (`start_torque_override`).
- On stock firmware, `start_torque_override` is configured to `50 × 50 = 2,500 mV` *above* the startup threshold (`≥ 3,495 mV` raw). Since the sensor physically caps at `3,200 mV`, **static torque-start can never trigger**. You are forced to rotate cleanly forward first *and* break through the heavy startup deadzone.

### Bottleneck #4: A `0.90–1.54 Second` Soft-Start Ramp (`0x0800D724..0x0800DC22`)
- Even *after* both gates open, the controller ramps assist from `0% → 100%` slowly in Levels `1–7` (`1.54 s` on Levels 1–2, `1.22 s` on Levels 3–4, `0.90 s` on Levels 5–6).
- At `50 RPM`, an entire **half-pedal stroke (`180°`) only takes `0.60 s`**, so you only get a small fraction of real assist during the first half-stroke.

---

## 4. How We Tuned It Without Guessing (Simulator & Monte Carlo)

Instead of guessing numbers and flashing blindly, we built three parameterized tools driven by one JSON file ([`tuning/pedal_response.json`](tuning/pedal_response.json)):

1. **Exact Firmware Simulator (`tools/simulate_pedal.py`)**
   - Replicates the controller's exact 1 ms cadence decoder, 10 ms torque IIR filter, 10 ms assist power lookup + soft-start ramp, and 1 ms current slew math.
2. **Randomized Monte Carlo Testing (`--monte-carlo 2000`)**
   - Real starts aren't identical: sometimes your crank starts near `12 o'clock` (`0°`), sometimes mid-stroke (`90°`); sometimes you're in Gear/Assist 2 climbing slowly (`25 RPM`), sometimes spinning at `65 RPM` after coasting with a foot resting on the pedal.
   - We generated **2,000 randomized realistic starts** (random start crank angle, cadence, acceleration, pedal pressure, left/right asymmetry, thermal zero drift, ADC sensor noise, 10 ms timer jitter, small initial back-twitches, and `55%` post-coast starts).
   - Just as important, we added **500 non-pedaling "safety" trials** (coasting or stopped at a light with feet resting at `750–815 mV` + road-bump spikes + ±2° crank jitter) and required **`0.00%` false triggers**—so lowering deadzones never makes the bike surge accidentally when your foot rests on a pedal.
3. **Multi-Objective Grid Search (`--optimize`)**
   - Swept **480 firmware-legal parameter combinations**, scoring them on fast engagement, low worst-case (`p90`) delay, tight consistency (`StdDev`), smooth current ramp (`p95` 10 ms current jump ≤ `3.5 A` to protect the drivetrain), and strictly zero false triggers.

> **EEPROM Note:** Some parameters (like `start_degree` and per-level soft-start sensitivity) can be cached in controller Flash EEPROM. Setting `"force_override_eeprom": true` in our config clears the `(flags & 3)` descriptor bits so the controller reloads our tuned values on boot and updates its internal EEPROM CRC32 automatically.

---

## 5. Results: Stock vs. Optimized Firmware (2,000 Randomized Trials)

Comparing [`stock_baseline.json`](tuning/stock_baseline.json) against the winning [`pedal_response.json`](tuning/pedal_response.json) (`mc_optimized_pedal_v2`):

| Metric (2,000 random starts + 500 safety trials) | Stock Firmware | Tuned Firmware | Improvement |
|---|---:|---:|---|
| **First Assist (`>0.5 A`) — Mean** | `212.9 ms` (`42.5°`) | **`86.3 ms` (`9.8°`)** | **`-76.9%` crank angle** |
| **First Assist (`>0.5 A`) — 95th percentile** | `553.2 ms` (`126.3°`) | **`217.0 ms` (`36.5°`)** | **`-71.1%` worst-case** |
| **Usable Power (`50%` assist) — Mean** | `331.9 ms` (`78.4°`) | **`170.1 ms` (`31.4°`)** | **`-59.9%` crank angle** |
| **Usable Power (`50%` assist) — 95th percentile** | `644.2 ms` (`159.9°`) | **`395.0 ms` (`90.8°`)** | **`-43.2%` worst-case** |
| **Quarter+ Pedal Lag (`>90°` to usable power)** | `30.6%` of starts | **`5.3%` of starts** | **`-25.3 pts`** |
| **Near Half-Pedal Lag (`>135°` to usable power)** | `7.5%` of starts | **`0.1%` of starts** | **Virtually eliminated** |
| **Fresh vs. Post-Coast Consistency** | `60.8°` vs `92.3°` | **`31.2°` vs `31.6°`** | **Coasting penalty gone** |
| **Avg Current in First Half-Pedal (`0°–180°`)** | `7.68 A` | **`10.71 A`** | **`+39.5%` initial drive** |
| **Smoothness (`p95` 10 ms current step)** | `2.32 A` | **`3.01 A`** | **Smooth & controlled** |
| **False Triggers (500 bumpy/resting-foot trials)** | `0.00%` (`0/500`) | **`0.00%` (`0/500`)** | **100% safe** |

In plain terms: **whether you start fresh from a standstill or start pedaling after coasting with a foot on the pedal, usable assist arrives consistently around `~31°` (~1/11th of a turn) instead of swinging wildly from `61°` up to `160°` (nearly half a turn).**

---

## 6. Exact Changes Inside `build/M510RS_tuned.bin`

Every change in [`build/M510RS_tuned.bin`](build/M510RS_tuned.bin) (`154,904` bytes, `CRC16-XMODEM = 0x76E6`):

| Setting / Location | Stock | Tuned | What It Does |
|---|---:|---:|---|
| Hardcoded startup deadzone (`0x0800ED08`) | `+245 mV` | **`+85 mV`** | Cuts required initial push (`835 mV` vs `995–1240 mV`) |
| Coasting auto-rezero (`0x0800EC8A`) | `750–995 mV` drift | **Disabled** (`b #0x800ecb0`) | Prevents resting foot weight while coasting from desensitizing pedal |
| `start_degree_deg` (`param 0x0166`) | `10°` (`4` edges) | **`5°`** (`2` edges) | Halves required forward crank rotation |
| `start_torque_override` (`param 0x0083`) | `50` (`2,500 mV`, dead) | **`12`** (`600 mV`) | Allows firm push to trigger assist before crank rotates |
| Soft-start ramp max/min (`0x0168` / `0x0167`) | `2.50 s` / `0.25 s` | **`0.55 s` / `0.20 s`** | Quicker smooth power delivery across all levels |
| Assist-level sensitivities (`0x0084..0x008C`) | `[4,4,5,5,6,6,7,8,8]` | **`[7,7,7,8,8,8,8,8,8]`** | Removes sluggishness on Levels 1–7 |
| Motor current slew (`0x013E`) | `0.25 A/ms` | **`0.45 A/ms`** | Faster 1 ms current response |

---

## 7. Verification, Backups, and Next Steps

### What Was Verified
- **Exact Stock Round-Trip:** Running `tools/apply_tuning.py` with `tuning/stock_baseline.json` reproduced the factory `.bin` **byte-for-byte** (`SHA-256 = 8c83d7e359c93ce729fa6ebfffc66a286c456b2a96d65c2d5fcd7993e5868a46`).
- **Disassembly & Bounds Verification:** `tools/apply_tuning.py` automatically checks all `147` `.rodata` descriptor writes against factory min/max bounds, re-disassembles every patched Thumb-2 instruction with Capstone, and recomputes the `CRC16-XMODEM` header checksum.
- **Safe Backups:** Your original stock firmware is preserved untouched in Git (`d053fe8`) and as a ready-to-use zip archive in [`backup/M510RSC4814F804002.4_G522_250W_STOCK_BACKUP.zip`](backup/M510RSC4814F804002.4_G522_250W_STOCK_BACKUP.zip).

> [!CAUTION]
> **Bootloader Note (`BOOTLOADER_V3` / BL38):** Some Bafang BL38 controllers run an extra signature/integrity check during CAN flashing and will refuse to boot a modified `.bin` (staying safely in bootloader mode until the stock file is flashed back). Keep your stock `.bin` / zip backup handy whenever flashing over CAN or SWD.

### Want to Tweak the Feel Later?
Everything is parameterized—just edit [`tuning/pedal_response.json`](tuning/pedal_response.json) (for example, make `max_ramp_ticks_10ms` higher like `70–80` for an even softer launch, or lower `startup_deadzone_offset_mv` cautiously while watching false triggers) and run:

```powershell
# 1. Test your tweak in 2,000 randomized starts + 500 safety checks:
python tools/simulate_pedal.py --monte-carlo 2000 --config tuning/pedal_response.json

# 2. Rebuild & verify the flashable firmware binary:
python tools/apply_tuning.py --config tuning/pedal_response.json --out build/M510RS_tuned.bin
```
