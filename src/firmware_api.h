#ifndef BAFANG_M510RS_FIRMWARE_API_H
#define BAFANG_M510RS_FIRMWARE_API_H

#include <stdint.h>

/*
 * Bafang M510RS (GD32F303 / ARM Cortex-M4) Firmware Symbol & Peripheral API
 * Linked against build/symbols.ld generated from symbols.json.
 */

/* --- Core Hardware Peripheral Bases (GD32F303 / STM32F103 compatible) --- */
#define PERIPH_TIM3_BASE    0x40000400UL
#define PERIPH_IWDG_BASE    0x40003000UL
#define PERIPH_USART3_BASE  0x40004800UL
#define PERIPH_CAN1_BASE    0x40006400UL
#define PERIPH_GPIOA_BASE   0x40010800UL
#define PERIPH_GPIOB_BASE   0x40010C00UL
#define PERIPH_GPIOC_BASE   0x40011000UL
#define PERIPH_ADC1_BASE    0x40012400UL
#define PERIPH_TIM1_BASE    0x40012C00UL
#define PERIPH_SPI1_BASE    0x40013000UL
#define PERIPH_TIM8_BASE    0x40013400UL
#define PERIPH_USART1_BASE  0x40013800UL
#define PERIPH_RCC_BASE     0x40021000UL
#define PERIPH_FLASH_BASE   0x40022000UL
#define PERIPH_CRC_BASE     0x40023000UL

#define REG32(addr)         (*(volatile uint32_t *)(addr))
#define REG16(addr)         (*(volatile uint16_t *)(addr))
#define REG8(addr)          (*(volatile uint8_t *)(addr))

/* --- Selected Firmware Functions (resolved via build/symbols.ld) --- */
extern void SystemInit(void);
extern void main_state_machine_tick(void);
extern void iwdg_feed(void);
extern uint32_t crc32_hw_calc(const void *buf, uint32_t halfword_count);
extern void crc_hw_reset(void);
extern uint32_t systick_check_countflag(void);

/* --- Selected SRAM Globals (resolved via build/symbols.ld) --- */
extern uint8_t g_main_state_ctx[];
extern char g_hw_model_str[];
extern char g_fw_version_str[];
extern uint32_t g_rodata_ptr_table[6];

#endif /* BAFANG_M510RS_FIRMWARE_API_H */
