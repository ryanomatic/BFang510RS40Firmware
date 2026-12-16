# Bafang M510RS Firmware Teardown, Labeling & Recompile Toolkit

Workspace for reverse-engineering, labeling, tuning, and rebuilding `M510RSC4814F804002.4_G522_250W.bin`.

## Firmware Summary
- **Target MCU**: GigaDevice **GD32F303** (ARM Cortex-M4, Thumb-2 little-endian, STM32F103-compatible peripheral map, soft-float EABI)
- **Compiler / Runtime**: Keil MDK / ARMCC (`__main`, `__scatterload`, `__decompress1`, `Region$$Table`)
- **Application Base Address**: `0x0800A800` (runs behind `BOOTLOADER_V3` / Bafang BL38 in `0x08000000..0x0800A7FF`)
- **File Header (`0x00..0x1F`)**: 32 bytes; `header[0x10:0x12]` (big-endian) is **`CRC16-XMODEM`** (`0x497A`) over `payload` (`data[0x20:]`)
- **Active Vector Entries**: `Reset_Handler` (`0x0800AA0D`), `NMI_Handler` (`0x0801A543`), `TIM1_CC_IRQHandler` (`0x0801B689`, primary FOC motor control ISR)
- **Sections**:
  - `.text`: `0x0800A800 .. 0x080231CF` (467 discovered functions)
  - `.rodata`: `0x080231D0 .. 0x0803036F` (battery SOC/voltage LUTs, 5 motor assist/torque maps, calibration constants)
  - `Region$$Table`: `0x08030370 .. 0x0803038F`
  - Compressed `.data`: `0x08030390 .. 0x080304F7` (360 bytes LZ77 -> decompresses to `0x20000000 .. 0x200010A7`, 4,264 bytes)
  - `.bss`: `0x200010A8 .. 0x200093D7` (33,584 bytes zero-initialized; initial `SP = 0x200093D8`)

## Directory Layout
- `M510RSC4814F804002.4_G522_250W.bin` — Original untouched firmware binary
- `symbols.json` — Editable symbol database (`functions`, `globals`, `tables`)
- `tools/unpack.py` — Unpacks header, payload, `Region$$Table`, and decompresses `.data` (`__decompress1`)
- `tools/analyze.py` — Discovers functions, resolves `MOVW/MOVT` & literal pools, maps GD32F303 peripherals, writes `symbols.json` & `analysis/`
- `tools/disassemble.py` — Regenerates `disasm/firmware.asm`, `disasm/by_subsystem/*.asm`, and `build/firmware.elf` from `symbols.json`
- `tools/ghidra_apply_symbols.py` — Ghidra script to import/refresh `symbols.json` labels on `build/firmware.elf`
- `tools/pack.py` — Repacks header + payload (with optional `.data` LZ77 recompression and JSON byte/table patches) and updates `CRC16-XMODEM`
- `tools/build_patch.py` — Generates `build/symbols.ld`, compiles `src/*.c` with `arm-none-eabi-gcc` or `python -m ziglang cc`, installs `B.W` trampolines, and packs `.bin`
- `extracted/` — Raw unpacked sections, `header.json`, `sram_data_init.bin`, `sram_data_map.txt`
- `analysis/` — `callgraph.json` and `firmware_report.md`
- `disasm/` — Full annotated `firmware.asm` and per-subsystem `.asm` files
- `src/` — C patch template (`patches.c`, `firmware_api.h`, `hooks.json`)
- `build/` — Generated `firmware.elf`, `symbols.ld`, and repacked `.bin` outputs

## Common Workflows

### 1. Inspect & Label Functions
1. Browse `analysis/firmware_report.md` and `disasm/by_subsystem/*.asm` (`foc_motor_tim1_adc.asm`, `can_bus.asm`, `flash_crc_eeprom.asm`, `usart_spi_sensors.asm`, `control_logic.asm`, etc.).
2. Rename functions/globals/tables or add comments in `symbols.json` (set `"auto_named": false` so re-running `analyze.py` preserves your custom names).
3. Regenerate disassembly and ELF:
   ```powershell
   python tools/disassemble.py
   ```
   You can also open `build/firmware.elf` in **Ghidra** and run `tools/ghidra_apply_symbols.py` for interactive decompilation.

### 2. Tune `.rodata` Lookup Tables or `.data` Parameters
- **Raw / LUT tuning**: Create a patch JSON (e.g. `my_patch.json`):
  ```json
  {
    "patches": [
      { "addr": "0x080231E8", "u16": 4000 }
    ]
  }
  ```
  Pack with:
  ```powershell
  python tools/pack.py --patch-json my_patch.json -o build/M510RS_tuned.bin
  ```
- **`.data` modification**: Edit `extracted/sram_data_init.bin` and pack with:
  ```powershell
  python tools/pack.py --data-bin extracted/sram_data_init.bin -o build/M510RS_data_tuned.bin
  ```
  (`pack.py` automatically recompresses using Keil `__decompress1` format and relocates `Region$$Table[0].src` if the compressed stream exceeds the original 360-byte slot.)

### 3. Compile Custom C Patches & Hooks
1. Edit `src/patches.c` (calling existing firmware functions and globals declared via `src/firmware_api.h` / `build/symbols.ld`).
2. Add hook entries in `src/hooks.json`:
   ```json
   {
     "hooks": [
       { "target": "0x0801ABD4", "replacement": "my_example_hook" }
     ]
   }
   ```
3. Compile, link, install 4-byte `B.W` trampolines, and pack:
   ```powershell
   python tools/build_patch.py -o build/M510RS_patched.bin
   ```

## Important Flashing & `BOOTLOADER_V3` / BL38 Warning
> **Read before flashing over CAN bus:**
> - `tools/pack.py` recalculates the 32-byte header's **`CRC16-XMODEM`** (`header[0x10:0x12]`), which is verified exact against the stock image.
> - Inside the application firmware, hardware `CRC` (`0x40023000`) is used by parameter/Flash-storage routines (`0x080147D4..0x08015670`), not for self-checking `.text`.
> - However, community reports on Bafang controllers running **BL38 (`BOOTLOADER_V3`)** indicate the factory CAN bootloader performs additional validation beyond the 32-byte header CRC16 and may refuse to boot modified images flashed over CAN (staying in bootloader mode until stock firmware is re-flashed).
> - **Always keep your original untouched `M510RSC4814F804002.4_G522_250W.bin` backup** and verify flashing/recovery procedures (CAN restore or SWD programmer) before writing modified firmware to a live controller.

## Parameterized Pedal-Response Tuning & Simulation

All pedal-engagement parameters live in [`tuning/pedal_response.json`](tuning/pedal_response.json) (with factory defaults in [`tuning/stock_baseline.json`](tuning/stock_baseline.json) and archived v2 in [`tuning/pedal_response_v2.json`](tuning/pedal_response_v2.json)):

1. **Edit parameters** in `tuning/pedal_response.json`:
   - `torque_sensor`: `zero_mv`, `running_threshold_mv`, `startup_deadzone_offset_mv`, `dynamic_rezero_enabled`, `dynamic_rezero_max_mv`, `iir_alpha` (`torque_proc_load_params` @ `0x0800EB54`)
   - `pas_start`: `start_degree_deg`, `min_start_edges` (`1` or `2` @ `0x0800D688`), `start_torque_override_param`, `start_torque_override_scale_mv` (`mV/unit` @ `0x0800D6A2`)
   - `soft_start_ramp`: `min_ramp_ticks_10ms` (`>= 10` runtime floor), `max_ramp_ticks_10ms`, `ramp_down_ticks_10ms`, `start_sensitivity_by_level`
   - `motor_current_slew`: `pas_ramp_up_raw`
2. **Simulate Stock vs. Tuned pedal engagement** (exact fixed-point model of `cadence_sensor_tick_1ms`, `torque_proc_tick_10ms`, `pas_assist_tick_10ms`, and `motor_arbiter_tick_1ms`):
   ```powershell
   # 4 deterministic reference scenarios:
   python tools/simulate_pedal.py --config tuning/pedal_response.json

   # 2,000-trial standard + 1,000 post-coast stress + 1,000 hardened safety trials:
   python tools/simulate_pedal.py --monte-carlo 2000 --config tuning/pedal_response.json --compare tuning/pedal_response_v2.json

   # Multi-core parallel sensitivity sweep & 36,000-candidate optimizer:
   python tools/simulate_pedal.py --optimize --mc-trials 2000 --write-best tuning/pedal_response.json
   ```
   - **Verified `mc_optimized_pedal_v3` results** (`0/1000` false triggers): mean usable power (`50%` assist) cut from `78.4°` (`332 ms`, Stock) and `31.4°` (`170 ms`, v2) down to **`23.1°` (`127 ms`)**, StdDev down to **`28.0°`** (vs `68.0°` Stock / `30.8°` v2), `p95` **`78.5°`**, `>90°` lag down to **`1.6%`**, post-coast standard **`23.3°` (`127 ms`)**, and 1,000-trial post-coast stress **`29.2°` (`133 ms`)** (vs `108.3°` Stock / `37.0°` v2).
3. **Build the custom `.bin` with verified patches and `CRC16-XMODEM`**:
   ```powershell
   python tools/apply_tuning.py --config tuning/pedal_response.json --out build/M510RS_tuned.bin
   ```
   - With `force_override_eeprom: true`, modified `.rodata` descriptors also clear `(flags & 3)` so `param_apply_rodata_defaults_and_clamp` (`0x08015AC4`) overwrites previously saved controller EEPROM values on boot and persists the new settings with an updated hardware CRC32.
   - Because `BOOTLOADER_V3` / BL38 CAN-flashing may reject non-stock signatures on some controllers, keep `M510RSC4814F804002.4_G522_250W.bin` ready for recovery.

