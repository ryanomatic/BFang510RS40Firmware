/* Decompiled C: subsystem adc (firmware.elf) */

/* Function names, comments and grouping refreshed from symbols.json after the
 * Ghidra export; the decompiled code itself is unchanged. */

/* =========================================================================
 * 0x0800AD74  adc_regular_channel_config  [adc]
 * size=78 bytes
 * ========================================================================= */

/* Configure ADC regular sequence channel & sample time */

void adc_regular_channel_config(int param_1,uint param_2,int param_3,int param_4)

{
  uint uVar1;
  int iVar2;
  
  uVar1 = param_2 * 3;
  iVar2 = 0x10;
  if (9 < param_2) {
    uVar1 = uVar1 - 0x1e;
    iVar2 = 0xc;
  }
  *(uint *)(param_1 + iVar2) =
       param_4 << (uVar1 & 0xff) | *(uint *)(param_1 + iVar2) & ~(7 << (uVar1 & 0xff));
  uVar1 = (param_3 + (~(*(uint *)(param_1 + 0x38) >> 0x14) | 0xfc) + 3 & 0xff) * 5;
  *(uint *)(param_1 + 0x38) =
       param_2 << (uVar1 & 0xff) | *(uint *)(param_1 + 0x38) & ~(0x1f << (uVar1 & 0xff));
  return;
}



/* =========================================================================
 * 0x0800ADD8  adc_injected_channel_config  [adc]
 * size=98 bytes
 * ========================================================================= */

/* Configure ADC injected sequence channel & sample time */

void adc_injected_channel_config(int param_1,uint param_2,uint param_3,int param_4)

{
  uint *puVar1;
  uint uVar2;
  int iVar3;
  
  uVar2 = param_2 * 3;
  iVar3 = 0x10;
  if (9 < param_2) {
    uVar2 = uVar2 - 0x1e;
    iVar3 = 0xc;
  }
  *(uint *)(param_1 + iVar3) =
       param_4 << (uVar2 & 0xff) | *(uint *)(param_1 + iVar3) & ~(7 << (uVar2 & 0xff));
  if (param_3 < 7) {
    puVar1 = (uint *)(param_1 + 0x34);
    iVar3 = -5;
  }
  else if (param_3 < 0xd) {
    puVar1 = (uint *)(param_1 + 0x30);
    iVar3 = -0x23;
  }
  else {
    puVar1 = (uint *)(param_1 + 0x2c);
    iVar3 = -0x41;
  }
  uVar2 = param_3 * 5 + iVar3;
  *puVar1 = param_2 << (uVar2 & 0xff) | *puVar1 & ~(0x1f << (uVar2 & 0xff));
  return;
}



/* =========================================================================
 * 0x0800AE44  adc_sw_start_conv_cmd  [adc]
 * size=18 bytes
 * ========================================================================= */

/* Trigger software ADC conversion (ADC->CR2) */

void adc_sw_start_conv_cmd(int param_1,int param_2)

{
  uint uVar1;
  
  uVar1 = *(uint *)(param_1 + 8) | 0x500000;
  if (param_2 == 0) {
    uVar1 = *(uint *)(param_1 + 8) & 0xffafffff;
  }
  *(uint *)(param_1 + 8) = uVar1;
  return;
}



