/* Decompiled C: subsystem startup (firmware.elf) */

/* Function names, comments and grouping refreshed from symbols.json after the
 * Ghidra export; the decompiled code itself is unchanged. */

/* =========================================================================
 * 0x0800A930  __main  [startup]
 * size=8 bytes
 * ========================================================================= */

/* WARNING: Removing unreachable block (ram,0x0800a94a) */
/* WARNING: Removing unreachable block (ram,0x0800a95c) */
/* Keil C runtime entry: calls __scatterload then __rt_entry */

void __main(void)

{
  __scatterload();
  __rt_entry();
                    /* WARNING: Could not recover jumptable at 0x0800a962. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  __decompress1(&DAT_08030390,0x20000000,0x10a8);
  return;
}



/* =========================================================================
 * 0x0800A938  __scatterload  [startup]
 * size=44 bytes
 * ========================================================================= */

/* WARNING: Removing unreachable block (ram,0x0800a94a) */
/* WARNING: Removing unreachable block (ram,0x0800a95c) */
/* Keil scatter loader iterating Region$$Table */

void __scatterload(void)

{
                    /* WARNING: Could not recover jumptable at 0x0800a962. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  __decompress1(&DAT_08030390,0x20000000,0x10a8);
  return;
}



/* =========================================================================
 * 0x0800A96C  __decompress1  [startup]
 * size=90 bytes
 * ========================================================================= */

/* Keil LZ77/RLE decompressor for .data section */

void __decompress1(byte *param_1,byte *param_2,int param_3)

{
  byte bVar1;
  byte *pbVar2;
  byte *pbVar3;
  byte *pbVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  
  pbVar4 = param_2 + param_3;
  do {
    bVar1 = *param_1;
    uVar5 = bVar1 & 7;
    pbVar2 = param_1 + 1;
    if ((bVar1 & 7) == 0) {
      pbVar2 = param_1 + 2;
      uVar5 = (uint)param_1[1];
    }
    uVar6 = (int)(uint)bVar1 >> 4;
    param_1 = pbVar2;
    if (uVar6 == 0) {
      param_1 = pbVar2 + 1;
      uVar6 = (uint)*pbVar2;
    }
    while (uVar5 = uVar5 - 1, uVar5 != 0) {
      *param_2 = *param_1;
      param_1 = param_1 + 1;
      param_2 = param_2 + 1;
    }
    if ((bVar1 & 8) == 0) {
      while (uVar6 = uVar6 - 1, -1 < (int)uVar6) {
        *param_2 = 0;
        param_2 = param_2 + 1;
      }
    }
    else {
      pbVar3 = param_1 + 1;
      iVar7 = uVar6 + 2;
      pbVar2 = param_2 + -(uint)*param_1;
      while (iVar7 = iVar7 + -1, param_1 = pbVar3, -1 < iVar7) {
        *param_2 = *pbVar2;
        param_2 = param_2 + 1;
        pbVar2 = pbVar2 + 1;
      }
    }
  } while (param_2 < pbVar4);
  return;
}



/* =========================================================================
 * 0x0800A9C8  __scatterload_zeroinit  [startup]
 * size=28 bytes
 * ========================================================================= */

/* Keil .bss zero-initializer */

void __scatterload_zeroinit(undefined4 param_1,undefined4 *param_2,uint param_3)

{
  uint uVar1;
  
  do {
    uVar1 = param_3;
    param_3 = uVar1 - 0x10;
    if (0xf < uVar1) {
      *param_2 = 0;
      param_2[1] = 0;
      param_2[2] = 0;
      param_2[3] = 0;
      param_2 = param_2 + 4;
    }
  } while (0xf < uVar1 && param_3 != 0);
  if ((param_3 & 8) != 0) {
    *param_2 = 0;
    param_2[1] = 0;
    param_2 = param_2 + 2;
  }
  if ((int)(uVar1 * 0x20000000) < 0) {
    *param_2 = 0;
  }
  return;
}



/* =========================================================================
 * 0x0800A9E4  _sys_exit_stub  [startup]
 * size=4 bytes
 * ========================================================================= */

/* Keil runtime stub */

undefined8 _sys_exit_stub(undefined4 param_1,undefined4 param_2)

{
  return CONCAT44(param_2,param_1);
}



/* =========================================================================
 * 0x0800A9E8  __rt_lib_init_stub  [startup]
 * size=4 bytes
 * ========================================================================= */

/* Keil runtime library init stub */

void __rt_lib_init_stub(void)

{
  return;
}



/* =========================================================================
 * 0x0800A9EC  __rt_entry  [startup]
 * size=32 bytes
 * ========================================================================= */

/* WARNING: Removing unreachable block (ram,0x0800a94a) */
/* WARNING: Removing unreachable block (ram,0x0800a95c) */
/* Keil runtime setup calling main() at 0x08022C4C */

void __rt_entry(void)

{
  undefined4 uVar1;
  undefined4 extraout_r2;
  undefined8 uVar2;
  
  uVar1 = rt_stackheap_init_heapzero();
  _sys_exit_stub(uVar1,extraout_r2);
  main();
  uVar2 = rt_exit_after_main();
  __rt_lib_init_stub();
  sub_0800ac38((int)uVar2,(int)((ulonglong)uVar2 >> 0x20));
  SystemInit();
  __scatterload();
  __rt_entry();
                    /* WARNING: Could not recover jumptable at 0x0800a962. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  __decompress1(&DAT_08030390,0x20000000,0x10a8);
  return;
}



/* =========================================================================
 * 0x0800AA0C  Reset_Handler  [startup]
 * size=8 bytes
 * ========================================================================= */

/* WARNING: Removing unreachable block (ram,0x0800a94a) */
/* WARNING: Removing unreachable block (ram,0x0800a95c) */
/* ARM reset vector: calls SystemInit then __main */

void Reset_Handler(void)

{
  SystemInit();
  __scatterload();
  __rt_entry();
                    /* WARNING: Could not recover jumptable at 0x0800a962. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  __decompress1(&DAT_08030390,0x20000000,0x10a8);
  return;
}



/* =========================================================================
 * 0x0800AA14  HardFault_Handler  [startup]
 * size=2 bytes
 * ========================================================================= */

/* Default infinite loop handler */

void HardFault_Handler(void)

{
  do {
                    /* WARNING: Do nothing block with infinite loop */
  } while( true );
}



/* =========================================================================
 * 0x0800AA16  MemManage_Handler  [startup]
 * size=2 bytes
 * ========================================================================= */

/* Default infinite loop handler */

void MemManage_Handler(void)

{
  do {
                    /* WARNING: Do nothing block with infinite loop */
  } while( true );
}



/* =========================================================================
 * 0x0800AA18  BusFault_Handler  [startup]
 * size=2 bytes
 * ========================================================================= */

/* Default infinite loop handler */

void BusFault_Handler(void)

{
  do {
                    /* WARNING: Do nothing block with infinite loop */
  } while( true );
}



/* =========================================================================
 * 0x0800AA1A  UsageFault_Handler  [startup]
 * size=2 bytes
 * ========================================================================= */

/* Default infinite loop handler */

void UsageFault_Handler(void)

{
  do {
                    /* WARNING: Do nothing block with infinite loop */
  } while( true );
}



/* =========================================================================
 * 0x0800AA1C  SVC_Handler  [startup]
 * size=2 bytes
 * ========================================================================= */

/* Default infinite loop handler */

void SVC_Handler(void)

{
  do {
                    /* WARNING: Do nothing block with infinite loop */
  } while( true );
}



/* =========================================================================
 * 0x0800AA1E  DebugMon_Handler  [startup]
 * size=2 bytes
 * ========================================================================= */

/* Default infinite loop handler */

void DebugMon_Handler(void)

{
  do {
                    /* WARNING: Do nothing block with infinite loop */
  } while( true );
}



/* =========================================================================
 * 0x0800AA20  PendSV_Handler  [startup]
 * size=2 bytes
 * ========================================================================= */

/* Default infinite loop handler */

void PendSV_Handler(void)

{
  do {
                    /* WARNING: Do nothing block with infinite loop */
  } while( true );
}



/* =========================================================================
 * 0x0800AA22  SysTick_Handler  [startup]
 * size=2 bytes
 * ========================================================================= */

/* Default infinite loop handler (SysTick polled via COUNTFLAG) */

void SysTick_Handler(void)

{
  do {
                    /* WARNING: Do nothing block with infinite loop */
  } while( true );
}



/* =========================================================================
 * 0x0800AA24  Default_IRQHandler  [startup]
 * size=2 bytes
 * ========================================================================= */

/* Default infinite loop handler for unused IRQs */

void Default_IRQHandler(void)

{
  do {
                    /* WARNING: Do nothing block with infinite loop */
  } while( true );
}



/* =========================================================================
 * 0x0800AA28  __rt_stackheap_init  [startup]
 * size=10 bytes
 * ========================================================================= */

/* Initializes stack/heap bounds from literal pool */

undefined8 __rt_stackheap_init(void)

{
  return 0x200093d820008dd8;
}



/* =========================================================================
 * 0x0800ABD2  rt_stackheap_init_heapzero  [startup]
 * size=74 bytes
 * ========================================================================= */

/* Keil heap init: aligns SP, zeroes 64B heap at 0x200010A8 [high] */

void rt_stackheap_init_heapzero(void)

{
  uint uVar1;
  undefined4 *puVar2;
  undefined4 unaff_lr;
  uint *puVar3;
  
  uVar1 = sub_0800ac30();
  *(undefined4 *)((uVar1 & 0xfffffff8) + 0x5c) = unaff_lr;
  puVar3 = (uint *)((uVar1 & 0xfffffff8) + 0x58);
  *puVar3 = uVar1;
  __rt_stackheap_init();
  puVar2 = (undefined4 *)*puVar3;
  *puVar2 = 0;
  puVar2[1] = 0;
  puVar2[2] = 0;
  puVar2[3] = 0;
  puVar2[4] = 0;
  puVar2[5] = 0;
  puVar2[6] = 0;
  puVar2[7] = 0;
  puVar2[8] = 0;
  puVar2[9] = 0;
  puVar2[10] = 0;
  puVar2[0xb] = 0;
  puVar2[0xc] = 0;
  puVar2[0xd] = 0;
  puVar2[0xe] = 0;
  puVar2[0xf] = 0;
  return;
}



/* =========================================================================
 * 0x0801A542  NMI_Handler  [startup]
 * size=52 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* NMI interrupt handler: checks RCC clock security / clears flags */

void NMI_Handler(void)

{
  int iVar1;
  
  iVar1 = rcc_get_int_status(0x80);
  if (iVar1 != 0) {
    rcc_cir_byte_write(0x80);
    _DAT_40021000 = _DAT_40021000 & 0xfffeffff;
    system_clock_init();
    DAT_20000d18 = 0;
  }
  return;
}



/* =========================================================================
 * 0x0801B3D0  SystemInit  [startup]
 * size=274 bytes
 * ========================================================================= */

/* WARNING: Removing unreachable block (ram,0x0801b4ba) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Configure Flash prefetch/wait states, RCC PLL/clocks, and VTOR */

void SystemInit(void)

{
  uint uVar1;
  int local_c;
  
  _DAT_40021004 = _DAT_40021004 & 0xf8800000;
  _DAT_40021008 = 0x9f0000;
  local_c = 0;
  uVar1 = _DAT_40021000 & 0xfef2ffff | 0x10001;
  do {
    local_c = local_c + 1;
    if ((_DAT_40021000 & 0x20000) != 0) break;
  } while (local_c != 0x500);
  if (-1 < (int)(uVar1 << 0xe)) {
    _DAT_40021000 = uVar1;
    system_clock_init();
    _DAT_40021000 = _DAT_40021000 | 0x80000;
    _DAT_40021024 = _DAT_40021024 | 1;
    _DAT_e000ed08 = 0x8000000;
    return;
  }
  do {
  } while (-1 < (int)((_DAT_40021000 & 0xfef2ffff | 0x1010001) << 6));
  do {
  } while( true );
}



