# Bafang M510RS (`M510RSC4814F804002.4_G522_250W.bin`) Firmware Analysis Report

## 1. Binary & MCU Overview
- **MCU Architecture**: GigaDevice **GD32F303** (ARM Cortex-M4, Thumb-2 little-endian, STM32F103-compatible peripheral map, soft-float EABI).
- **Compiler / Runtime**: Keil MDK / ARMCC (`__main`, `__scatterload`, `__decompress1`, `__scatterload_zeroinit`, `Region$$Table`).
- **Bootloader Offset**: Application starts at **`0x0800A800`** (preceded by `BOOTLOADER_V3` / Bafang BL38 in `0x08000000..0x0800A7FF`).
- **Discovered Functions**: **467** functions in `.text` (`0x0800A930..0x080231D0`)

## 2. Memory Map
| Region | Address Range | Size | Notes |
|--------|--------------|------|-------|
| File Header | `file 0x00000..0x0001F` | 32 B | `header[0x10:0x12]` BE = `0x497A` (`CRC16-XMODEM` of payload) |
| Vector Table | `0x0800A800..0x0800A92F` | 304 B | 76 vectors; active IRQs: `Reset`, `NMI`, `IRQ27 (TIM1_CC)` |
| `.text` (Code) | `0x0800A930..0x080231CF` | 100,512 B | Executable Thumb-2 + inline literal pools & `TBB`/`TBH` tables |
| `.rodata` (LUTs) | `0x080231D0..0x0803036F` | 53,664 B | Motor maps, battery/voltage LUTs, calibration constants |
| `Region$$Table` | `0x08030370..0x0803038F` | 32 B | Keil scatter init table (2 entries) |
| `.data` (LZ77) | `0x08030390..0x080304F7` | 360 B | Decompresses to `0x20000000..0x200010A7` (4,264 B) |
| `.bss` (ZeroInit) | `0x200010A8..0x200093D7` | 33,584 B | Zeroed at boot; initial `SP = 0x200093D8` |

## 3. Subsystem Breakdown
- **`control`**: 324 functions
- **`foc_motor`**: 44 functions
- **`system`**: 35 functions
- **`startup`**: 20 functions
- **`flash_crc`**: 16 functions
- **`stdlib`**: 11 functions
- **`can`**: 8 functions
- **`usart_spi`**: 6 functions
- **`adc`**: 3 functions

## 4. Confirmed Peripheral Usage (Functions Touching Each Peripheral)
- **`TIM1`**: 13 function(s)
- **`RCC`**: 13 function(s)
- **`FLASH`**: 11 function(s)
- **`ADC1`**: 9 function(s)
- **`TIM8`**: 9 function(s)
- **`CAN1`**: 8 function(s)
- **`TIM5`**: 7 function(s)
- **`TIM3`**: 7 function(s)
- **`GPIOB`**: 6 function(s)
- **`SCB`**: 6 function(s)
- **`IWDG`**: 5 function(s)
- **`TIM4`**: 5 function(s)
- **`GPIOA`**: 4 function(s)
- **`USART3`**: 4 function(s)
- **`CRC`**: 3 function(s)
- **`SysTick`**: 2 function(s)
- **`TIM7`**: 2 function(s)
- **`ADC2`**: 1 function(s)
- **`ADC3`**: 1 function(s)
- **`DMA2`**: 1 function(s)
- **`GPIOC`**: 1 function(s)
- **`DMA1`**: 1 function(s)
- **`NVIC`**: 1 function(s)
- **`SPI1`**: 1 function(s)
- **`TIM10`**: 1 function(s)
- **`TIM11`**: 1 function(s)
- **`TIM12`**: 1 function(s)
- **`TIM13`**: 1 function(s)
- **`TIM14`**: 1 function(s)
- **`TIM6`**: 1 function(s)
- **`TIM9`**: 1 function(s)
- **`USART1`**: 1 function(s)

## 5. Key Entry Points & Core Functions
| Address | Symbol | Subsystem | Notes |
|---------|--------|-----------|-------|
| `0x0800A930` | `__main` | `startup` | Keil C runtime entry: calls __scatterload then __rt_entry |
| `0x0800A938` | `__scatterload` | `startup` | Keil scatter loader iterating Region$$Table |
| `0x0800A96C` | `__decompress1` | `startup` | Keil LZ77/RLE decompressor for .data section |
| `0x0800A9C8` | `__scatterload_zeroinit` | `startup` | Keil .bss zero-initializer |
| `0x0800A9E4` | `_sys_exit_stub` | `startup` | Keil runtime stub |
| `0x0800A9E8` | `__rt_lib_init_stub` | `startup` | Keil runtime library init stub |
| `0x0800A9EC` | `__rt_entry` | `startup` | Keil runtime setup calling main() at 0x08022C4C |
| `0x0800AA0C` | `Reset_Handler` | `startup` | ARM reset vector: calls SystemInit then __main |
| `0x0800AA14` | `HardFault_Handler` | `startup` | Default infinite loop handler |
| `0x0800AA16` | `MemManage_Handler` | `startup` | Default infinite loop handler |
| `0x0800AA18` | `BusFault_Handler` | `startup` | Default infinite loop handler |
| `0x0800AA1A` | `UsageFault_Handler` | `startup` | Default infinite loop handler |
| `0x0800AA1C` | `SVC_Handler` | `startup` | Default infinite loop handler |
| `0x0800AA1E` | `DebugMon_Handler` | `startup` | Default infinite loop handler |
| `0x0800AA20` | `PendSV_Handler` | `startup` | Default infinite loop handler |
| `0x0800AA22` | `SysTick_Handler` | `startup` | Default infinite loop handler (SysTick polled via COUNTFLAG) |
| `0x0800AA24` | `Default_IRQHandler` | `startup` | Default infinite loop handler for unused IRQs |
| `0x0800AA28` | `__rt_stackheap_init` | `startup` | Initializes stack/heap bounds from literal pool |
| `0x0800AA4C` | `memcpy` | `stdlib` | ARMCC memcpy entry; copies src->dst for n bytes, returns dst [high] |
| `0x0800AA70` | `memcpy_dst_align_loop` | `stdlib` | INTERIOR of memcpy; dst-aligned fast loop for n>=4 [high] |
| `0x0800AA94` | `memcpy_src_align_loop` | `stdlib` | INTERIOR of memcpy; src-aligned word-copy loop [high] |
| `0x0800AAB8` | `memcpy_tail_bytes` | `stdlib` | INTERIOR of memcpy; tail copy of remaining 1-3 bytes [high] |
| `0x0800AAD6` | `__aeabi_memclr` | `stdlib` | ARMCC memclr(dst, n): TWO args, always zeroes; not C memset(dst, v, n) [high] |
| `0x0800AB1A` | `__aeabi_memclr4` | `stdlib` | ARMCC memclr4(dst, n): TWO args, word-aligned dst; also a branch target of memclr [high] |
| `0x0800AD74` | `adc_regular_channel_config` | `adc` | Configure ADC regular sequence channel & sample time |
| `0x0800ADD8` | `adc_injected_channel_config` | `adc` | Configure ADC injected sequence channel & sample time |
| `0x0800AE44` | `adc_sw_start_conv_cmd` | `adc` | Trigger software ADC conversion (ADC->CR2) |
| `0x080112AC` | `crc32_hw_calc` | `flash_crc` | Feed data buffer into hardware CRC->DR (0x40023000) and return CRC32 |
| `0x080112EA` | `crc_hw_init_reset` | `flash_crc` | Enable AHB CRC clock and reset CRC->CR |
| `0x08011302` | `crc_hw_reset` | `flash_crc` | Reset hardware CRC->CR = 1 |
| `0x080121C8` | `flash_clear_flag` | `flash_crc` | Clear FLASH->SR flags |
| `0x080121D4` | `flash_erase_page` | `flash_crc` | Erase 1 flash page via FLASH->CR/AR |
| `0x08012214` | `flash_get_status` | `flash_crc` | Read FLASH->SR busy/error status |
| `0x0801223E` | `flash_lock` | `flash_crc` | Locks flash: sets FLASH->CR LOCK (bit 7) [high] |
| `0x08012264` | `flash_program_halfword_interior` | `flash_crc` | INTERIOR of flash_program_halfword (0x08012250); not a callable entry [high] |
| `0x0801228E` | `flash_unlock_interior` | `flash_crc` | INTERIOR of flash_unlock (0x0801228A); not a callable entry [high] |
| `0x080122A8` | `flash_wait_for_last_operation` | `flash_crc` | Poll flash_get_status with timeout |
| `0x08013468` | `iwdg_enable` | `system` | Enable Independent Watchdog (IWDG->KR = 0xCCCC) |
| `0x08013478` | `iwdg_feed` | `system` | Reload Independent Watchdog (IWDG->KR = 0xAAAA) |
| `0x08013488` | `iwdg_set_prescaler` | `system` | Write IWDG->PR |
| `0x08013494` | `iwdg_set_reload` | `system` | Write IWDG->RLR |
| `0x080134A0` | `iwdg_write_access_cmd` | `system` | Write IWDG->KR access key |
| `0x08018F6C` | `systick_check_countflag` | `system` | Poll SysTick->CTRL bit 16 (COUNTFLAG) for 1ms/loop pacing |
| `0x0801A542` | `NMI_Handler` | `startup` | NMI interrupt handler: checks RCC clock security / clears flags |
| `0x0801AA50` | `rcc_ahb_clock_cmd` | `system` | Enable/disable AHB peripheral clocks (RCC->AHBENR) |
| `0x0801ABD4` | `main_state_machine_tick` | `control` | Main 24-state controller dispatcher (tbh jump table at 0x0801AC0C) |
| `0x0801B3D0` | `SystemInit` | `startup` | Configure Flash prefetch/wait states, RCC PLL/clocks, and VTOR |
| `0x0801B688` | `TIM1_CC_IRQHandler` | `foc_motor` | Primary FOC motor control ISR triggered by TIM1 CC4 |
| `0x0801B746` | `tim_clear_it_pending_bit` | `foc_motor` | Clear TIMx->SR interrupt pending flag |
| `0x0801B9F4` | `tim_get_it_status` | `foc_motor` | Check TIMx->SR & TIMx->DIER interrupt status |
| `0x0801F1BC` | `system_app_init` | `control` | Top-level hardware, peripherals, and parameter initialization called by main() |
| `0x08022C4C` | `main` | `control` | Firmware entry point: calls system_app_init then runs SysTick-paced main_state_machine_tick loop |
| `0x08022C70` | `__aeabi_ddiv` | `stdlib` | ARM EABI software double-precision floating-point division |
| `0x08023128` | `__aeabi_dadd_core` | `stdlib` | ARM EABI software double-precision add/sub core |

## 6. Flash & Hardware CRC32 Findings
- Hardware `CRC` (`0x40023000`) helper `crc32_hw_calc` (`0x080112AC`) is called by 2 function(s): `0x080147D4`, `0x08015294`.
- Flash HAL (`FLASH_ErasePage` / `FLASH_Program*`) is called by 5 function(s): `0x080146CA`, `0x08014784`, `0x080147D4`, `0x08015294`, `0x08015E1C`.
- **Conclusion**: The application uses hardware CRC32 and Flash page erase/program for runtime parameter/EEPROM storage and protocol checks, while image-level boot verification is performed by the factory bootloader (`0x08000000..0x0800A7FF`) before jumping to `0x0800A800`.

## 7. Major `.rodata` Lookup Tables
| Address | Name | Size | Notes |
|---------|------|------|-------|
| `0x080231E6` | `lut_battery_soc_mv` | 46 B | Battery voltage/SOC curve (u16 pairs: pct, mV) |
| `0x080232A4` | `param_desc_table_global` | 12146 B | 934-entry (13B stride) global/general parameter descriptor table (pid, sram_ptr, min, max, default, flags) |
| `0x08026216` | `param_desc_table_profile2` | 10114 B | 778-entry (13B stride) Profile 2 parameter descriptor table (0x20004B97..0x200050A3) |
| `0x08028998` | `param_desc_table_profile1` | 10114 B | 778-entry (13B stride) Profile 1 parameter descriptor table (0x20004689..0x20004B95) |
| `0x0802B132` | `rodata_0802b132` | 92 B | Referenced by: lut_sub_08018f86 |
| `0x0802B18E` | `rodata_0802b18e` | 92 B | Referenced by: lut_sub_08018f86 |
| `0x0802B1EA` | `rodata_0802b1ea` | 68 B | Referenced by: lut_sub_08018f86 |
| `0x0802B22E` | `param_desc_table_profile3` | 10114 B | 778-entry (13B stride) Profile 3 parameter descriptor table (0x200050A5..0x200055B1, master flags source for param_apply_rodata_defaults_and_clamp) |
| `0x0802D9D8` | `rodata_0802d9d8` | 512 B | Referenced by: lut_sub_0801bf5c, lut_sub_0801c108 |
| `0x0802DBD8` | `param_desc_table_profile0` | 10116 B | 778-entry (13B stride) Profile 0 active parameter descriptor table (0x2000417B..0x20004687) |
| `0x0803035C` | `lut_end_descriptor` | 20 B | Descriptor/table at end of .rodata (pointed to by g_rodata_ptr_table[0]) |
