# Decompiled Firmware Findings — Bafang M510RS (`M510RSC4814F804002.4_G522_250W.bin`)

Full decompilation of the remaining firmware using **Ghidra 11.4.3 headless** (JDK 21) on `build/firmware.elf` with symbols from `symbols.json`.

- **469 functions decompiled, 0 failures**
- `decompiled/all_functions.c` — 750 KB / ~27,000 lines of C-pseudocode (every function, sorted by address)
- `decompiled/by_subsystem/*.c` — same output split by subsystem (`control`, `foc_motor`, `flash_crc`, `system`, `can`, `usart_spi`, `adc`, `startup`, `stdlib`)
- `decompiled/decompile_status.tsv` — addr, symbol, subsystem, status, line count
- `symbols.json` — 341/467 functions human-named (auto_named:false) with one-line comment + confidence tag; 126 helpers remain auto-named
- Names, comments and grouping in the `.c` files were refreshed from `symbols.json` after the Ghidra export; the decompiled code is unchanged
- `tools/ghidra_scripts/ExportDecompiledC.java` — post-script that applies `build/ghidra_symbols.tsv` and writes all decompiled C

Reproduce with:

```powershell
# ghids_11.4.3 + JDK 21 required (not in repo). Set JAVA_HOME.
analyzeHeadless <projectDir> BafangM510RS -import build/firmware.elf `
  -scriptPath tools/ghidra_scripts `
  -postScript ExportDecompiledC.java build/ghidra_symbols.tsv decompiled
```

---

## 1. Corrected labels from the earlier static analysis

The first pass mis-identified the ARMCC runtime library block at `0x0800AA4C..0x0800ABD2` as RCC/ADC HAL functions:

| Address | Old symbols.json label | Actual code |
|---|---|---|
| `0x0800AA4C` (+ interior labels `0x0800AA70`, `0x0800AA94`, `0x0800AAB8`) | `rcc_apb2_clock_cmd` / `rcc_apb1_clock_cmd` / `rcc_apb2_reset_cmd` / `rcc_apb1_reset_cmd` | ARMCC **`memcpy`** implementation (overlapping entry/branch labels) |
| `0x0800AAD6` (+ interior labels `0x0800AB1A`, `0x0800AB1E`, `0x0800AB6E`) | `adc_init` / `adc_cmd` | ARMCC **`__aeabi_memclr(dst, n)`** / `__aeabi_memclr4`: two arguments, always zeroes. Do **not** call it as C `memset(dst, v, n)` |
| `0x0800ABD2` | `sub_0800abd2` | C **heap/malloc init** (`__rt_stackheap_init`, free-list setup at `0x200010A8`) |

Labels corrected after checking the machine code:

| Address | Earlier label | Actual code |
|---|---|---|
| `0x0801B764` | `foc_tim_disable_bit` | `tim_main_output_cmd`: argument 1 **enables** the motor outputs (BDTR.MOE), 0 disables them |
| `0x0801228A` | `flash_lock` | `flash_unlock`: writes both KEYR unlock keys. `0x0801228E` is inside it, not an entry point |
| `0x0801223E` | `flash_program_halfword` | `flash_lock`: sets CR.LOCK |
| `0x08012250` | `flash_program_halfword_data` | `flash_program_halfword(addr, data)`. `0x08012264` is inside it, not an entry point |
| `0x0800F710` | `can_esr_bit24_get` | `can_tx_error_count_get`: ESR[23:16] |
| `0x080194DC`, `0x08019590` | `spi1_gpio_init`, `tim3_spi2_init` | TIM2 CH4 PWM output and TIM3 PWM-input capture; neither is SPI |
| `0x0801BDA8` | `hal_adc_dma_config` | `tim_pwm_input_config`; not ADC/DMA |

Older names such as `sub_XXXXXXXX` in this document can be matched to `symbols.json` by address.
Labels tagged `[med]` or `[low]` are unverified: check the disassembly before patching from them.

Real STM32/GD32 HAL helpers are elsewhere:

| Address | Function |
|---|---|
| `0x0801AA68` | RCC `APB1ENR` clock gate (writes `0x4002101C`) |
| `0x0801AA80` | RCC `APB1RSTR` peripheral reset assert/release (writes `0x40021010`) |
| `0x0801AA98` | RCC `APB2ENR` clock gate (writes `0x40021018`) |
| `0x0801AAB0` | RCC `APB2RSTR` peripheral reset (writes `0x4002100C`) |
| `0x0801AAD4` | `SystemCoreClock` / APB clock tree calculator from `RCC->CFGR` |
| `0x0800AD74`, `0x0800ADD8`, `0x0800AE44` | genuine ADC regular/injected config and SW-conversion helpers |

Other misleading auto-names: `adc_sub_*` functions are mostly FOC/parameter-table logic that merely call the misidentified `memset`/`memcpy`. The huge `adc_sub_0801cda8` (5,684 B) is not ADC code — it is a massive generated **pointer-table initializer** (sets hundreds of pointers in `0x200017b8..0x20002a84`, with only a couple of `memset` calls at the end).

---

## 2. Whole-firmware architecture snapshot

### Main loop & state machine
- `main` (`0x08022C4C`): `system_app_init()` then tight loop polling `can_sub_0801f0dc()` + `usart3_sub_0801f8dc()` until SysTick, then `main_state_machine_tick()` (`0x0801ABD4`).
- `main_state_machine_tick` uses a 24-entry `tbh` jump table at `0x0801AC0C`.
  - **Actually implemented states:** `0, 1, 2, 4, 6, 8, 10, 12, 13, 14, 15, 16, 20, 21, 22, 23`; states `3, 5, 7, 9, 11, 17, 18, 19` all jump to the idle handler `0x0801ADF0`.
  - Boot sequence: `0 → 1 → 2` (loads model strings / `flash_param_sub_080147d4` / parameter storage) `→ 6 → 4` (FOC startup, `enableIRQinterrupts`) `→ 8` (load control+hw params) `→ 10 → 12/13 → 14 → … → 20` (run) or `23` (main run path).
  - States **20 (`0x14`) and 23 (`0x17`)** are the two runtime loops (sensor/comms + ride-control schedulers). `0x15/0x16` are shutdown/standby paths.
  - Watchdog is fed by `sub_08016d00` (`0x40003000 = 0xAAAA`).
- Two 1 ms cooperative schedulers:
  - `hw_sensor_comms_scheduler_1ms` (`0x0801F294`): CAN/USART3 RX, cadence/PAS, torque HW read, battery/fault monitors, throttle at 10 ms slot 7, `hal_sub_08016f48` at 10 ms slot 8; 100 ms and 1 s slots for speed/CAN-period tasks.
  - `ride_control_scheduler_1ms` (`0x0801C314`): 1 ms tasks (rider power, IIR filters, motor arbiter, param service, freewheel guard), 10 ms torque/PAS/rider-power, 20/30/40/50 ms tasks (speed-limiter/derating, fault logic), 100 ms battery SOC/fault aggregator, 1 s odometer/energy counters.

### Features present in the firmware
Torque sensor processing + auto-zero, quadrature cadence decoder (72 magnets → 144 edges/rev), PAS assist gate/soft-start, analog throttle state machine, motor drive arbiter (idle / walk / throttle / PAS), FOC motor driver (TIM1 ISR), freewheel anti-runaway guard, rider power/energy/calorie accumulators, battery SOC/voltage LUTs (4 pack types), speed estimator & two speed limits, fault/error-code aggregator, 4 profile parameter banks with Flash/EEPROM emulation, CAN bus stack with UART3 0x55AA bridge.

---

## 3. UART3 ↔ CAN bridge (previously undocumented)

The firmware implements a bidirectional **CAN-frame-over-UART3 tunnel** (and a local CAN parser):

### UART3 (9600 8N1, `0x40004800`)
- Init `usart3_sub_08019892` sets baud div for **9600 baud** (`0x2580` = 9600).
- Frame format (`usart3_sub_0801f8dc` RX / `usart3_sub_08019974` TX):

```
0x55 0xAA | 4-byte header (CAN extended ID, little-endian) | 1-byte len (0..8)
          | data[len] | 2-byte CRC16 | 0x0D
```
  CRC is computed over the whole frame including `0x55AA` sync (`sub_0801a71c`, CRC16-MODBUS, reflected poly `0xA001`).
- RX path (`0x0801F8DC`): validates header/CRC, copies the inner **13-byte message** `{u32 ID, u8 DLC, u8 data[8]}` into `0x20000D22`, then `hal_sub_0802266E` (`0x0802266E`) queues it at `0x2000331C` (u16 seq + 13-byte message) when the sequence changes.
- TX path (`0x08019974`): drains `0x20000D30` count / `0x20000D32` message buffer, wraps it in the `0x55AA…0D` frame and sends it. Special handling when low 16 bits of the message ID are `0x4001`.

### CAN1 (`0x40006400`)
- Init `can_init` (`0x0801416E`): enables APB1 CAN clock, pulses APB1 reset, packs bit timing via `can_timing_init` (`BTR` from timing struct, default `0x203`; `0x20D` is passed at init), and installs **3 × 32-bit mask-mode extended-ID filters** (`can_filter_config` `0x0800F664`, packing `CONCAT22` into `0x40006640+bank*8`):
  - Raw values passed: `0x40080 / 0x40040 / 0x407C0`, mask `0x707C0` (mode words `0x01010000/01/02`). Earlier printed `FR1/FR2` values were byte-swapped — re-derive from `can.c:113-126` if editing.
- RX: `can_sub_0801F0DC` reads FIFO0/1 mailboxes (`sub_0800F832`), producing a 20-byte RX record at `0x20003348`:
  `std_id@0, ext_id@4, IDE@8, RTR@9, DLC@10, data[8]@11`.
  It pushes a compact **13-byte frame** `{ext_id u32, DLC u8, data[8]}` into a 10-entry ring buffer (`header 3 bytes + 10×13`) anchored by `g_bss_20003F68` (`0x20000D1C` points to it), ring layout: `+0 head, +1 tail, +2 cap(0x0A), entries at +3`.

### Frame routing (`sub_08022A2E`, `0x08022A2E`)
- Pops frames from the CAN RX ring (`DAT_20000D1C`):
  - If `(ext_id & 0x1FF80000) == 0x05080000` (ID bits 19..28 = `0xA1`, i.e. range 0x05080000–0x050FFFFF) or `(ext_id & 0xFFFF) == 0x3005`, **copies the frame into `0x20000D32` and increments `0x20000D30`** → transmitted out USART3 as a 0x55AA frame.
  - All other frames are copied to the last-frame buffer `0x20003F1D` for local handling (`sub_0800F984`).
- CAN TX (`can_sub_08014428`, `0x08014428`) reads frames queued from UART3 (`0x2000331C`), fills TX mailbox struct at `0x20003334` and calls `sub_0800F8E6` (`0x0800F8E6`) to transmit to mailbox 0/1/2. This is the **only** caller of the CAN TX helper.
- Local CAN parser `sub_0800F984` (`0x0800F984`, 1,144 B) decodes the extended-ID fields:
  - bits 28..24 = device/message class (checked against table at `0x20001076`: `00 01 02 03 04 05 07 09 13 1F`, valid classes `{1,2,3,4,5,7,9,0x13,0x1F}` from index 1)
  - bits 23..19 = command group (0x1F = special copy-to-buffer path; 2 = another class)
  - bits 18..16 = message type (0,1,2 checked)
  - bits 15..8 = command byte (checks `0x60`, `0xF0`/`0xF2` thresholds)
  - bits 7..0 = remaining sub-address/data.
  - Call handlers `0x08010012`, `0x080104EC`, `0x080108A6`, `0x08010B98`, `0x08011172`, `0x08011258` implement device handshakes/timeouts (CAN node presence monitoring lives around `sub_0800FE42`, which watches class bits `0x4,0x5,0x7,0x9` with 2000-tick timeouts).

---

## 4. Flash parameter storage / EEPROM emulation

### Parameter descriptor tables (`.rodata`)
Entry format (13 bytes): `u16 pid, u32 sram_ptr, u16 min, u16 max, u16 default, u8 flags`.
- `0x0802DBD8` profile 0 (778 entries, targets `0x2000417B..0x20004687`)
- `0x08028998` profile 1 (778, `0x20004689..0x20004B95`)
- `0x08026216` profile 2 (778, `0x20004B97..0x200050A3`)
- `0x0802B22E` profile 3 (778, `0x200050A5..0x200055B1`)
- `0x080232A4` global table (934 entries; first 778 structured, rest non-descriptor junk/data)
- The 4 profile tables have identical defaults; they are 4 saved parameter banks (each 0x50C bytes of 16-bit values).

### Flash service state machine (`flash_crc_sub_08015294`, `0x08015294`)
Driven by command byte at `0x20000A2E` (written via `adc_sub_08022322` from mailbox `0x20003ED8` → `0x200011C0`, populated by `sub_0800B716`). Command map:

| cmd | Flash address | Size/unit | Purpose (observed) |
|---|---|---|---|
| `0x0D` | `0x08038000` | `0x287` halfwords (0x50E B) | Save profile 3 (`DAT_200033AC` ← `0x200050A5`) |
| `0x0E` | `0x08039000` | `0x287` | Save profile 2 (`DAT_200033A8` ← `0x20004B97`) |
| `0x0F` | `0x0803A800` | `0x287` | Save profile 1 (`DAT_200033A4` ← `0x20004689`) |
| `0x03` | `0x0803B800` | `0x287` | Save profile 0 (`DAT_200033A0` ← `0x2000417B`) |
| `0x11` | `0x0803C000` | 3 halfwords | Small config record |
| `0x10` | `0x0803D800` | 5 halfwords | Small config record |
| `0x12` | `0x08039800` | `0x81` halfwords | Config block |
| `0x13` | `0x0803C800` | `0x21` halfwords | Config block |
| `0x04` | `0x0803A000` | `0xE7` halfwords | Config block |
| `0x05` | `0x0803E000` | `0x100` halfwords | Config block |
| `0x06` | `0x0803D000` | 3 halfwords | Config record |
| `0x07` | `0x0803E800` counter → `0x0803F000 + n*0x2000` | `0x1000` halfwords | Blocked/log area indexed by word at `0x0803E800` |
| `0x02` | `0x0803F000` | `0x800` halfwords (`0x1000` B) | Upload/readback area (`0x0803F000`, page-sized) |
| `0x0C` | `0x0803E000` | erase + small rewrite | `sub_08014716` erase/program sequence |
| `0x0B..0x08` | — | — | Reset profile N to defaults via `adc_sub_08020CCC(N-8)` |

- `flash_param_sub_080147D4` (`0x080147D4`) runs at boot: copies 0x800 bytes from **flash `0x08003000`** → SRAM `0x20005AC1` (pointer stored at `0x20000A70`), restores the 4 profile blocks from `0x08038000/39000/3A800/3B800` into SRAM, verifies them with the hardware **CRC32** (`crc32_hw_calc` over 0x285 halfwords), and falls back to `.rodata` defaults when invalid.
- Big 2,202–2,606 B functions `0x0801FB60`, `0x0802042C`, `0x08020CCC`, `0x08021622` are **default profile writers** (write all factory defaults into a profile RAM block). `sub_08021590` is a fifth related helper.
- `sub_0800D430` (`0x0800D430`) selects a default-set/profile variant based on 16-bit code at `0x20004145`; recognized codes: `0x01BF, 0x0211, 0x0C06, 0x1208, 0x1301, 0x1305, 0x2816, 0x2909, 0x8207, 0x9710`. Looks like a bike/model/hardware config ID from the bootloader data block.

---

## 5. Interesting parameter defaults (PID table)

Some concrete, code-verified PIDs from the 778-entry profile table (all 4 profiles same defaults):

| PID | Default | Meaning / evidence |
|---|---|---|
| `0x0004` | 2500 | **PAS/global speed limit raw** (25.00 km/h), used in `sub_0800E208` (`DAT_200015F4`) via `lut_sub_0800E010`; >`0x3FFE` disables |
| `0x005A` | 2500 | **Throttle speed limit raw** (25.00 km/h), used in `sub_0800E208` (`DAT_200015F6`) |
| `0x00CF` | 1 | Speed-limit enable (`DAT_200015F0`) |
| `0x0059` | 0 | Throttle min-start speed raw |
| `0x0006` | 2230 | **Wheel circumference (mm)** (`DAT_20000B52`, used in speed calc `sub_08019DF0`/`sub_0801A014`) |
| `0x0004/5/6` | 2500 / 448 / 2230 | First 3 values of the profile block; `sub_0800B716` compares the live block with the saved copy (`0x200055BB/...`) and triggers flash-save commands when they differ |
| `0x00B4` | 48 | **Battery nominal voltage** → selects SOC LUT in `lut_sub_0800AF4C`: `0x10CC` (43×100) → `0x08023214` (4920→3800), `0x12C0` (48×100) → `0x08023244` (5330→4200), `0x1450` (52×100) → `0x08023274` (5740→4450); fallback `0x080231E4` (4050→3200). Values are (mV, SOC%) pairs |
| `0x00C0` | 72 | Cadence magnet count (72 magnets → 144 edges/rev) |
| `0x0163..0x0169`, `0x0083..0x008C`, `0x013E` | — | Torque/PAS/ramp/slew params (already used by tuning tools) |
| `0x00BE` | 0 | Throttle assist mode (0..4) |
| `0x00CD` | 12 | Throttle start voltage (`1.2 V` scaled) |
| `0x00CE` | 36 | Throttle full voltage (`3.6 V` scaled) |
| `0x02B5` | 6 | Throttle low fault voltage (`0.6 V`) |
| `0x02B6` | 47 | Throttle high fault voltage (`4.7 V`) |
| `0x0183` | 1 | Throttle voltage mode enable |
| `0x0262` | 2013 | Threshold used by `foc_sub_0801462A` (sets `DAT_20000CEF`, disables TIM1) |
| `0x0263` | 1900 | Upper bound in same check |
| `0x0264` | 700 | Counter/limit used in same check |
| `0x02CD/2CE/2CF` | 16000 / 12000 / 8000 | Large raw thresholds (purpose unverified) |
| `0x02EC` | 1 | Enables the "bootloader jump" condition (see §6) |

Key code patch sites already known (torque/PAS) remain valid; the decompiled C confirms them.

---

## 6. Hidden bootloader handoff path

`hal_sub_0801F0B2` (`0x0801F0B2`) is not a HAL helper — it is a **jump to the bootloader at `0x08000000`**:

```c
SCB->VTOR = 0x08000000;
setMSP(*(uint32_t*)0x08000000);
setPSP(*(uint32_t*)0x08000000);
// indirect jump to *(uint32_t*)0x08000004  (bootloader reset vector)
```

It is invoked from `hal_sub_0802266E` (`0x0802266E`) only when **all** of these hold:

- `0x200040D3 == 0` (parameter-store flag, normally set to 1 by init/param load)
- `0x2000464D == 1` (PID `0x02EC`, default 1)
- `0x20003F3F == 1` (CAN/comms state flag)
- `0x200040A0 == 0` and `0x20000A21 == 0` (two runtime state flags)
- `0x200040F8 == 'r'` (0x72)
- two 16-bit words at the `0x08003000`-block fields (`0x20000A70 + 0x1E`) sum to one of `0xBBBB`, `0xDDDD`, `0xCCCC`

Before jumping it calls `sub_0801F240`, which **erases flash page `0x08003000` and programs 0x800 bytes (0x400 halfwords)** from RAM `0x200033DC` (built by `flash_param_sub_080147D4`), then disables IRQ and jumps. `0x08003000` is outside the application image (in the bootloader's address range, not present in the `.bin`); it is also the source of the 0x800-byte boot config block copied at boot. This looks like a deliberate **factory/service "return to bootloader / reflash mode" handshake** between app and `BL38`/`BOOTLOADER_V3`.

---

## 7. Fault / error-code aggregator (`sub_0800B230`, `0x0800B230`)

`sub_0800B230` runs every 100 ms from `ride_control_scheduler_1ms` and builds:
- status bitfield `g_bss_20001168` (bits for brake/fault/etc, also copied to `0x20003E7C` and reported out)
- one-byte error code at `*0x20003E60` (`g_ctrl_ctx + 0x2F8`, cleared to 0 when all clear and `g_main_state_ctx[0x1A] != 1`).

Error codes written (likely Bafang BCD error codes **03,04,05,06,07,08,09,12,13,18,21,27,35**), in priority order (later overrides earlier):

| Code | Trigger flag / routine | Observed source |
|---|---|---|
| `0x35` (`'5'`) | `DAT_20003BA2` (from `DAT_20000CEF`) sustained 8 ticks | `foc_sub_0801462A`: motor speed/threshold check, disables TIM1 via `sub_0801B764` |
| `0x27` | `DAT_20003BA3._1_1_` (from `DAT_20000CEE`) after 3 ticks | FOC/ADC fault flag initialized via pointer table in `0x0801CDA8` |
| `0x21` (`!`) | `DAT_20003BA5` = `DAT_20000CEC` | `sub_0801A014`: speed-estimator limit/flag (`DAT_20003A5C`) |
| `0x18` | `DAT_200013A6` | `sub_0800CB8C`: integral overload/derating guard |
| `0x13` | `g_main_state_ctx[0x0F]` ← `DAT_20000CDC` | `hal_sub_08017990` (GPIOA startup/self-check state) |
| `0x12` | `g_main_state_ctx[0x10]` or `[0x11]` ← `DAT_20000CE0/CE1` | `hal_sub_08015F14` (GPIOB check) |
| `0x09` | `g_main_state_ctx[0x13]` ← `DAT_20000CD7` | `sub_08018212` (compares three ADC/FOC signals `0x20000018/1C/20`) |
| `0x08` | `g_main_state_ctx[0x12]` ← `DAT_20000CD5` or `[0x1A]` | FOC ISR `foc_sub_08013AF0` ORs `0x200032D0|330C|330D`; also set in `motor_arbiter_load_params` |
| `0x07` | `DAT_20001791 == 1` | Battery **over-voltage** flag from `sub_0800EFA4` |
| `0x06` | `DAT_20001790 == 1` or `DAT_2000115C == 1` | Battery **under-voltage** flag (`sub_0800EFA4`) or `battery_soc_tick_100ms` low-SOC flag |
| `0x05` | `DAT_20003B9A`/`CE` byte | `throttle_proc_tick_10ms` flag (`DAT_2000371F/3721/3720`) |
| `0x04` | `DAT_20003B9B`/`CE` byte | `throttle_proc_tick_10ms` flag |
| `0x03` | `DAT_20003B9F` ← `DAT_20000CDA` | `sub_08014094` debounced GPIO/input state machine (likely brake/pedal switch) |

Caveat: exact error-code-to-condition mapping for a few codes is approximate (based on flag provenance); the throttle (04/05), battery voltage (06/07) and FOC/motor (08/09/27/35) groups are the strongest.

---

## 8. Other notable findings

- **Battery voltage hysteresis monitor** `sub_0800EFA4` (`0x0800EFA4`): compares battery voltage against thresholds loaded per pack type and sets over/under-voltage flags with 5–10 tick debounce; battery SOC/voltage LUTs at `0x08023214/244/274` and fallback `0x080231E4`.
- **Speed calculation** `sub_0801A014` (`0x0801A014`, 1,214 B): uses wheel circumference, cadence pulses, timeouts, IIR filter to produce speed and rider power; wheelspeed cadence source selection via `DAT_20000B50/B51`.
- **Speed limiter / derating** `lut_sub_0800E010` + `sub_0800E208` (`0x0800E010`/`0x0800E208`): builds per-mode speed limits from PID `0x0004` (PAS) or `0x005A` (throttle) and level percentage curves, plus a 10-entry table at `0x0802D9B0`; `0x20001642` is a computed limit (`DAT_20003E3C` is only a pointer assignment, not a limit).
- **FOC motor driver**: `TIM1_CC_IRQHandler` (`0x0801B688`) dispatches 14 FOC task functions + 2 ADC-trigger calls (17 dispatch slots total); the four near-identical 2.2–2.6 KB functions listed in §4 are parameter default writers; `0x0801CDA8` is a global pointer-table initializer for the control/protocol contexts; the 512-byte table at `0x0802D9D8` is a 256-entry u16 curve/LUT (`0, 201, 402, 603, 804, ...`).
- **CAN node monitoring** `can_node_timeout_monitor` (`0x0800FE42`) watches classes `3,5,9` (`1<<class & 0x228`) plus IDs `0x400/500/700/900` and sets timeout bits after ~2000 ticks; `can_dispatch_retry`/`can_parser_decode` implement a retrying per-device state machine (indices/version/commands). This appears to be battery/display presence + firmware/version handshake logic over CAN.
- **Model/profile ID dispatch** `sub_0800D430` (`0x0800D430`) recognizes bike/model codes (`0x01BF, 0x0211, 0x0C06, 0x1208, 0x1301, 0x1305, 0x2816, 0x2909, 0x8207, 0x9710`) and calls default-parameter writers accordingly; it also feeds the flash-save service (`sub_0800B716`) — useful if you want to understand what switches parameter sets.
- **`0x08003000` shared block**: 0x800-byte data block copied at boot into `0x20005AC1`; contains bootloader handshake/magic words and fields referenced by control (`0x20000A70`, `0x20000D48/D58/D5C`). Not present in the application `.bin`.
- **CAN bridging summary**: controller transmits on CAN only frames received from UART3 (via `0x2000331C` queue → `can_sub_08014428` → `sub_0800F8E6`), and transmits on UART3 only CAN RX frames matching `(id & 0x1FF80000)==0x05080000` or `(id & 0xFFFF)==0x3005` (via `0x20000D30/D32` queue → `usart3_sub_08019974`).

---

## 9. Suggested next steps / promising leads

1. **PAS vs throttle speed cap**: throttle v2 raised PID `0x005A` to 6000 (60 km/h), but PAS/global speed limit PID `0x0004` (2500 = 25 km/h) is still stock. If the bike still limits-assisted speed at 25 km/h, patch `0x0004` and/or `0x0006` (wheel circumference) across all 4 profile records — note EEPROM flags (`force_override_eeprom`) as in `tools/apply_tuning.py`.
2. **Bootloader jump trigger**: the magic handshake in `hal_sub_0802266E` is worth exploring as a way to request reflash mode from the display/CAN side; back up the 0x08003000 page contents on a live unit first (not in `.bin`).
3. **CAN/UART protocol**: could be a low-level path for display/tool parameter reads/writes; reversing `0x0800F984` message classes could expose manufacturer configuration commands (wheel size, speed limits, battery type) without flashing.
4. **Fault codes**: map the remaining FOC/ADC fault flags (`0x20000CEE`, `0x200013A6`) to actual conditions to know what the controller reports to the display; could also allow clearing/enabling limits (e.g., over-speed/temperature derating).
5. **Profile/write protocol**: `sub_0800B716` + `0x08015294` can write arbitrary 0x50E-byte profile blocks to flash; there may be a way to inject tuned parameter blocks through the normal display protocol instead of repacking/CRC patching the whole image (still constrained by bootloader validation).

---

*Generated from Ghidra headless decompilation; all addresses are absolute Thumb-2 VAs. Symbols/comments are from `symbols.json`; runtime names shown as `DAT_...` come from the decompiler where no symbol exists at that exact address.*
