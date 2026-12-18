# Why the Bafang M510RS Hesitates When You Pedal — and How We Fixed It

> **TL;DR (Updated for V4.1 Alpha & V4.1 Beta):** By reverse-engineering the stock M510RS firmware (`M510RSC4814F804002.4_G522_250W.bin`), fixing the `-12%` low-RPM startup gain dip, and tightening zero-cadence decay (`k = 40 → 4` @ `0x0800D916`), our **V4.1 Alpha** build ([`build/M510RS_v4.1_alpha.bin`](firmware/M510RS_v4.1_alpha.bin) / [`build/M510RS_tuned.bin`](build/M510RS_tuned.bin)) cuts average first-assist by **80.2%** (`43.8° → 8.7°`), usable power (`50%` assist) by **71.7%** (`78.9° → 22.4°`), and **post-coast usable delay by 75.7% (`92.9° → 22.6°` / `126 ms`)**, drops quarter-pedal+ lag to **`1.0%`**, lowers `p95` jerk to **`3.50 A`**, cuts stop-pedaling overrun to **`63 ms` foot-off / `91 ms` foot-resting**, and keeps false triggers at **`0.00%` (`0/1000`)**. **V4.1 Beta** ([`build/M510RS_v4.1_beta.bin`](firmware/M510RS_v4.1_beta.bin)) adds a gate-only deadzone for **`21.1°` (`118.0 ms`)** mean and **`0.8%` `>90°`**.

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
Everything is parameterized—just edit [`tuning/pedal_response.json`](tuning/pedal_response.json) (for example, `max_ramp_ticks_10ms: 20` and `pas_ramp_up_raw: 300–350` for an even softer `3.0 A` jerk profile, or `start_torque_override_param: 45` for faster `182 ms` stop-pedaling cutout) and run:

```powershell
# 1. Test your tweak in 2,000 standard + 1,000 post-coast stress + 1,000 safety checks:
python tools/simulate_pedal.py --monte-carlo 2000 --config tuning/pedal_response.json --compare tuning/pedal_response_v2.json

# 2. Rebuild & verify the flashable firmware binary:
python tools/apply_tuning.py --config tuning/pedal_response.json --out build/M510RS_tuned.bin
```

---

## 8. Version 3 Update: Consistency & Post-Coasting Optimization (`mc_optimized_pedal_v3`)

After v2 solved the major half-pedal hesitation, we inspected deeper firmware constants and expanded `tools/simulate_pedal.py` to hunt specifically for **tighter stroke-to-stroke consistency** and **faster post-coasting resume** without sacrificing safety:

### What New Levers We Found in Disassembly
1. **Torque IIR Smoothing (`0x0800EB54`, `iir_alpha`: `6176 → 14336`):** Stock heavily smoothed raw torque readings (`~20–30 ms` extra filter lag), causing starts late in the power stroke (`125°–155°`) to run out of stroke before reaching 50% assist. Increasing `iir_alpha` to `14336` keeps high-frequency ADC spike rejection while sharpening rise time.
2. **Override Scale (`0x0800D6A2`, `50 → 10 mV/unit`) + Override (`30 × 10 = 300 mV`):** Because `.rodata` locks `param 0x0083` to `>= 12`, v2 could go no lower than `600 mV` static override. Rescaling the multiplier to `10 mV/unit` unlocks fine-grained `300 mV` torque-start so mid/late-stroke pushes wake the motor immediately.
3. **Lower Running Threshold (`param 0x0164`: `820 → 760 mV`):** Once pedaling is already active (`> 0 A`), lowering the running threshold bridges pedal dead-spots near `12 o'clock` / `6 o'clock` without affecting idle safety.
4. **Capped Micro Re-Zero (`767 mV`) + `+115 mV` Startup Deadzone:** Under our hardened `1,000`-trial safety test (adding warm thermal drift up to `+22 mV` and double road bumps), v2's `85 mV` un-rezeroed floor tripped `3/1000` harsh trials. Allowing tiny upward re-zeroing up to **`767 mV`** (instead of stock's `995 mV` trap) paired with `+115 mV` startup deadzone achieves **`0/1000` false triggers** (`865–882 mV` trigger floor) while staying immune to resting-foot drift.
5. **Symmetric Fast Ramp (`120 ms`, `max/min_ramp_ticks_10ms = 12`) & Slew (`0.40 A/ms`):** Firmware runtime validation at `0x0800D706` allows down to `10` (`100 ms`), so lowering descriptor `min` from `20` to `10` and setting all 9 levels uniformly to sensitivity `8` eliminates low-vs-high assist delay differences (`2.1°` spread vs `18.9°` stock).

### Stock → v2 → v3 Comparison (2,000 Standard + 1,000 Post-Coast Stress + 1,000 Safety Trials)

| Metric | Stock | v2 (`pedal_response_v2.json`) | **v3 (`pedal_response.json`)** | Physics Floor (0-lag) |
|---|---:|---:|---:|---:|
| **Mean Usable Power (`50%`)** | `78.4°` (`332 ms`) | `31.4°` (`170 ms`) | **`23.1°` (`127 ms`)** | `16.3°` (`88 ms`) |
| **Consistency (`StdDev`)** | `68.0°` | `30.8°` | **`28.0°`** | `24.4°` |
| **Worst-Case (`p95`) Delay** | `159.9°` (`644 ms`) | `90.8°` (`395 ms`) | **`78.5°` (`352 ms`)** | `68.4°` |
| **Quarter+ Pedal Lag (`>90°`)** | `30.6%` | `5.3%` | **`1.6%`** | `0.0%` |
| **Post-Coast Mean (Standard)** | `92.3°` (`375 ms`) | `31.6°` (`170 ms`) | **`23.3°` (`127 ms`)** | — |
| **Post-Coast Stress (1k trials w/ slack)** | `108.3°` (`352 ms`) | `37.0°` (`157 ms`) | **`29.2°` (`133 ms`)** | — |
| **Fresh vs. Coast Gap** | `31.4°` | `0.4°` | **`0.4°`** | — |
| **Assist-Level Spread (Lvl 1–9)** | `18.9°` | `3.1°` | **`2.1°`** | — |
| **Smoothness (`p95` 10 ms step)** | `2.32 A` | `3.01 A` | `4.00 A` | — |
| **Stop-Pedaling Cutout (`<0.5 A`)** | `80 ms` | `80 ms` | `324 ms` *(still `<= 350 ms`)* | — |
| **Hardened Safety (`1,000` trials)** | `0/1000` | `3/1000` (harsh) | **`0/1000` (0%)** | — |

**Note on tradeoffs & build verification:**
- Notice the minor intentional tradeoffs for that speed & `0/1000` harsh safety: `p95` 10 ms current step is `4.00 A` (still smooth and well below shock loads; switching `pas_ramp_up_raw` to `350` gives `3.50 A`, or `min/max_ramp=20, pas_ramp_up_raw=300` gives v2-identical `3.01 A` jerk at `23.9°` mean / `27.9°` Std), and stop-pedaling cutout from cruise is `324 ms` (because lowering `start_torque_override` to `300 mV` means decaying `held_torque` stays above `300 mV` slightly longer when your feet suddenly freeze; setting `param=45` (`450 mV`) cuts this to `182 ms` at `25.8°` mean delay).
- Built binary [`build/M510RS_tuned.bin`](build/M510RS_tuned.bin) (archived v3 config in [`tuning/pedal_response_v3.json`](tuning/pedal_response_v3.json)): `154,904` bytes, `CRC16-XMODEM = 0xE341`, `165` verified patch entries.

---

## 9. Version 4.1 Alpha & Beta: Startup Gain Fix + Fast Stop-Pedaling Cutout

Examining why the `120°–150°` falling-edge crank positions caused excess lag and why foot-resting stop-pedaling cutout lingered yielded three purely torque-proportional refinements:

1. **Fix A (`startup_cad_eff_floor` @ `0x0800D9B2`, `700 → 800`, `+14%`) — V4.1 Alpha & Beta:** While `cadence_rpm <= 20` (the first `40–80 ms` before cadence locks in), stock multiplies pedal torque by `700 / 175 = 4.00`, whereas cruising at `65–75 RPM` multiplies by `4.45–4.77`. Setting `movw r0, #800` matches normal cruising gain from millisecond 1 while keeping output 100% proportional to pedal force, paired with smoother `0.35 A/ms` slew (`pas_ramp_up_raw = 350`, `3.50 A` jerk).
2. **Fast Zero-Cadence Cutout (`zero_cadence_decay_k` @ `0x0800D916`, `40 → 4`) — V4.1 Alpha & Beta:** In real firmware (`0x0800DC24`), lifting your foot completely (`filtered_torque == 0` at `0 RPM`) already cuts power in **`63 ms`**. However, if you stop pedaling with a light foot resting on the pedal (`~805 mV`), `held_torque` decayed slowly (`40/41` per `10 ms`), keeping power above the `300 mV` override for `331 ms`. Patching that single 2-byte constant (`2822 → 0422`, `4/5 = -20%` per `10 ms`) drops foot-resting cutout to **`91 ms`** (`-73%`).
3. **Fix B (`gate_only_deadzone` @ `0x0800ED24`, `dz = 165 mV`) — V4.1 Beta only:** Turns the startup deadzone into a pure trigger gate (`raw_mv >= 915–932 mV` wakes assist) that subtracts `running_threshold_mv` (`760 mV`) immediately on tick #1 rather than subtracting the gate voltage. Slightly trades ultra-light initial feathering for an extra `~1.3°` faster wake-up.

| Metric (2k std + 1k stress + 1k safety) | Stock | v3 | **V4.1 Alpha (Natural)** | **V4.1 Beta (Gate-Only)** | 0-Lag Floor |
|---|---:|---:|---:|---:|---:|
| **First Assist (`>0.5 A`)** | `43.8°` (`217ms`) | `7.6°` (`62ms`) | **`8.7°` (`65.5 ms`)** | `8.9°` (`62.2 ms`) | — |
| **Mean Usable Power (`50%`)** | `78.9°` (`333ms`) | `23.1°` (`127ms`) | **`22.4°` (`125.1 ms`)** | `21.1°` (`118.0 ms`) | `16.3°` (`88ms`) |
| **Consistency (`StdDev`)** | `68.3°` | `28.0°` | **`27.2°`** | `26.9°` | `24.4°` |
| **Worst-Case (`p95`) Delay** | `163.4°` | `78.5°` | **`76.7°` (`349 ms`)** | `75.7°` (`344 ms`) | `68.4°` |
| **Quarter+ Lag (`>90°`)** | `31.1%` | `1.6%` | **`1.0%`** | `0.8%` | `0.0%` |
| **Post-Coast Mean (Std)** | `92.9°` (`377ms`) | `23.3°` (`127ms`) | **`22.6°` (`126 ms`)** | `21.2°` (`118 ms`) | — |
| **Post-Coast Stress (1k)** | `108.4°` (`352ms`) | `29.2°` (`133ms`) | **`29.1°` (`132.9 ms`)** | `28.2°` (`128.8 ms`) | — |
| **Smoothness (`p95` step)** | `2.32 A` | `4.00 A` | **`3.50 A`** | `3.50 A` | — |
| **Cutout (Foot-Off / Foot-Rest)** | `60 / 60 ms` | `63 / 324 ms` | **`63 / 91 ms`** | **`63 / 91 ms`** | — |
| **Hardened Safety (`1k`)** | `0/1000` | `0/1000` | **`0/1000`** | **`0/1000`** | — |

- **V4.1 Alpha Binary:** [`build/M510RS_v4.1_alpha.bin`](firmware/M510RS_v4.1_alpha.bin) (also [`build/M510RS_tuned.bin`](build/M510RS_tuned.bin)) — `154,904` bytes, `CRC16-XMODEM = 0x63F0`, `SHA-256 = 3b1a15deb2210fbe38b8a5f577ecd0dc50db6b36e76f177ea7b5b8ae93867075` (from [`tuning/pedal_response.json`](tuning/pedal_response.json)).
- **V4.1 Beta Binary:** [`build/M510RS_v4.1_beta.bin`](firmware/M510RS_v4.1_beta.bin) — `154,904` bytes, `CRC16-XMODEM = 0x563A`, `SHA-256 = 2b78da6e45f5641b9e8eb461b0bf84cb17784c85dff5564b8d0730e1dcb55410` (from [`tuning/pedal_response_v4_1_beta.json`](tuning/pedal_response_v4_1_beta.json)).
