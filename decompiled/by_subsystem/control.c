/* Decompiled C: subsystem control (firmware.elf) */

/* Function names, comments and grouping refreshed from symbols.json after the
 * Ghidra export; the decompiled code itself is unchanged. */

/* =========================================================================
 * 0x0800AA26  unused_irq_handler  [control]
 * size=2 bytes
 * ========================================================================= */

/* Padding/unused-vector stub; spins forever, no return [high] */

void unused_irq_handler(void)

{
  do {
                    /* WARNING: Do nothing block with infinite loop */
  } while( true );
}



/* =========================================================================
 * 0x0800AC1C  rt_exit_after_main  [control]
 * size=18 bytes
 * ========================================================================= */

/* Thunk after main(); preserves return then tail-calls exit path [med] */

/* WARNING: Removing unreachable block (ram,0x0800a94a) */
/* WARNING: Removing unreachable block (ram,0x0800a95c) */

void rt_exit_after_main(undefined4 param_1,undefined4 param_2)

{
  __rt_lib_init_stub();
  sub_0800ac38(param_1,param_2);
  SystemInit();
  __scatterload();
  __rt_entry();
                    /* WARNING: Could not recover jumptable at 0x0800a962. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  __decompress1(&DAT_08030390,0x20000000,0x10a8);
  return;
}



/* =========================================================================
 * 0x0800AC30  sub_0800ac30  [control]
 * size=4 bytes
 * ========================================================================= */

undefined4 * sub_0800ac30(void)

{
  return &g_bss_200010a8;
}



/* =========================================================================
 * 0x0800AC38  sub_0800ac38  [control]
 * size=8 bytes
 * ========================================================================= */

void sub_0800ac38(void)

{
  software_bkpt(0xab);
  do {
                    /* WARNING: Do nothing block with infinite loop */
  } while( true );
}



/* =========================================================================
 * 0x0800AC46  sub_0800ac46  [control]
 * size=6 bytes
 * ========================================================================= */

void sub_0800ac46(uint *param_1,uint param_2)

{
  *param_1 = ~param_2;
  return;
}



/* =========================================================================
 * 0x0800AC4C  sub_0800ac4c  [control]
 * size=18 bytes
 * ========================================================================= */

void sub_0800ac4c(int param_1,int param_2)

{
  uint uVar1;
  
  uVar1 = *(uint *)(param_1 + 8) | 1;
  if (param_2 == 0) {
    uVar1 = *(uint *)(param_1 + 8) & 0xfffffffe;
  }
  *(uint *)(param_1 + 8) = uVar1;
  return;
}



/* =========================================================================
 * 0x0800AC5E  sub_0800ac5e  [control]
 * size=18 bytes
 * ========================================================================= */

void sub_0800ac5e(int param_1,int param_2)

{
  uint uVar1;
  
  uVar1 = *(uint *)(param_1 + 8) | 0x100;
  if (param_2 == 0) {
    uVar1 = *(uint *)(param_1 + 8) & 0xfffffeff;
  }
  *(uint *)(param_1 + 8) = uVar1;
  return;
}



/* =========================================================================
 * 0x0800ACBC  sub_0800acbc  [control]
 * size=18 bytes
 * ========================================================================= */

void sub_0800acbc(int param_1,int param_2)

{
  uint uVar1;
  
  uVar1 = *(uint *)(param_1 + 8) | 0x100000;
  if (param_2 == 0) {
    uVar1 = *(uint *)(param_1 + 8) & 0xffefffff;
  }
  *(uint *)(param_1 + 8) = uVar1;
  return;
}



/* =========================================================================
 * 0x0800ACCE  sub_0800acce  [control]
 * size=18 bytes
 * ========================================================================= */

void sub_0800acce(int param_1,int param_2)

{
  uint uVar1;
  
  uVar1 = *(uint *)(param_1 + 8) | 0x8000;
  if (param_2 == 0) {
    uVar1 = *(uint *)(param_1 + 8) & 0xffff7fff;
  }
  *(uint *)(param_1 + 8) = uVar1;
  return;
}



/* =========================================================================
 * 0x0800ACE0  sub_0800ace0  [control]
 * size=12 bytes
 * ========================================================================= */

void sub_0800ace0(int param_1,uint param_2)

{
  *(uint *)(param_1 + 8) = param_2 | *(uint *)(param_1 + 8) & 0xffff8fff;
  return;
}



/* =========================================================================
 * 0x0800ACEC  sub_0800acec  [control]
 * size=8 bytes
 * ========================================================================= */

uint sub_0800acec(int param_1)

{
  return (uint)(*(int *)(param_1 + 8) << 0x1d) >> 0x1f;
}



/* =========================================================================
 * 0x0800ACF4  sub_0800acf4  [control]
 * size=10 bytes
 * ========================================================================= */

uint sub_0800acf4(uint *param_1,uint param_2)

{
  param_2 = *param_1 & param_2;
  if (param_2 != 0) {
    param_2 = 1;
  }
  return param_2;
}



/* =========================================================================
 * 0x0800ACFE  sub_0800acfe  [control]
 * size=26 bytes
 * ========================================================================= */

uint sub_0800acfe(int param_1,int param_2)

{
  return *(uint *)(param_1 + param_2 + 0x28) & 0xffff;
}



/* =========================================================================
 * 0x0800AD18  sub_0800ad18  [control]
 * size=8 bytes
 * ========================================================================= */

uint sub_0800ad18(int param_1)

{
  return (uint)(*(int *)(param_1 + 8) << 0x1c) >> 0x1f;
}



/* =========================================================================
 * 0x0800AD20  sub_0800ad20  [control]
 * size=84 bytes
 * ========================================================================= */

void sub_0800ad20(int param_1,uint *param_2)

{
  *(uint *)(param_1 + 4) =
       *param_2 | *(uint *)(param_1 + 4) & 0xfff0feff | (uint)(byte)param_2[1] << 8;
  *(uint *)(param_1 + 8) =
       param_2[3] | *(uint *)(param_1 + 8) & 0xfff1f7fd | param_2[2] |
       (uint)*(byte *)((int)param_2 + 5) << 1;
  *(uint *)(param_1 + 0x2c) =
       *(uint *)(param_1 + 0x2c) & 0xff0fffff | ((byte)param_2[4] - 1 & 0xff) << 0x14;
  return;
}



/* =========================================================================
 * 0x0800ADC2  sub_0800adc2  [control]
 * size=22 bytes
 * ========================================================================= */

void sub_0800adc2(int param_1,int param_2)

{
  *(uint *)(param_1 + 0x38) =
       param_2 * 0x100000 - 0x100000U | *(uint *)(param_1 + 0x38) & 0xffcfffff;
  return;
}



/* =========================================================================
 * 0x0800AE3A  sub_0800ae3a  [control]
 * size=10 bytes
 * ========================================================================= */

void sub_0800ae3a(int param_1)

{
  *(uint *)(param_1 + 8) = *(uint *)(param_1 + 8) | 8;
  return;
}



/* =========================================================================
 * 0x0800AE56  sub_0800ae56  [control]
 * size=10 bytes
 * ========================================================================= */

void sub_0800ae56(int param_1)

{
  *(uint *)(param_1 + 8) = *(uint *)(param_1 + 8) | 4;
  return;
}



/* =========================================================================
 * 0x0800AE60  sub_0800ae60  [control]
 * size=16 bytes
 * ========================================================================= */

void sub_0800ae60(undefined4 *param_1)

{
  *param_1 = 0;
  *(undefined2 *)(param_1 + 1) = 0;
  param_1[2] = 0;
  param_1[3] = 0;
  *(undefined1 *)(param_1 + 4) = 1;
  return;
}



/* =========================================================================
 * 0x0800AED8  torque_iir_filter_tick_1ms  [control]
 * size=102 bytes
 * ========================================================================= */

/* IIR torque filter + proportional torque delta [med] */

void torque_iir_filter_tick_1ms(void)

{
  DAT_20001114 = DAT_20003bac._2_2_;
  g_bss_20001108._2_2_ = (undefined2)DAT_20003bac;
  g_bss_20001108._0_2_ = DAT_20003bac._2_2_;
  iir_filter_step(&DAT_20001114);
  DAT_20001124 = DAT_20001120 - (short)g_bss_20001108;
  DAT_20001126 = (short)((uint)((int)DAT_2000110e *
                               (int)(short)(DAT_20001120 - (short)g_bss_20001108)) >> 0xc);
  if (DAT_2000110c == '\0') {
    DAT_20001128 = 0;
  }
  else {
    if (DAT_2000110c != '\x01') {
      return;
    }
    DAT_20001128 = DAT_20001110;
    if ((DAT_20001126 <= DAT_20001110) && (DAT_20001128 = DAT_20001126, DAT_20001126 < DAT_20001112)
       ) {
      DAT_20001128 = DAT_20001112;
    }
  }
  return;
}



/* =========================================================================
 * 0x0800AF3E  battery_soc_reset_state  [control]
 * size=14 bytes
 * ========================================================================= */

/* Clears SOC state byte 0x2000114C [med] */

void battery_soc_reset_state(void)

{
  DAT_2000114c = 0;
  return;
}



/* =========================================================================
 * 0x0800AF4C  battery_soc_lut_load_params  [control]
 * size=140 bytes
 * ========================================================================= */

/* Selects SOC LUT by nominal voltage [high] */

void battery_soc_lut_load_params(void)

{
  DAT_2000113e = DAT_20003d1e;
  DAT_20001140 = (ushort)(byte)DAT_20003c5a;
  DAT_20001142 = (ushort)DAT_20003c5a._1_1_;
  DAT_2000113c = DAT_20003c5c;
  if (DAT_20003d1e == 0x10cc) {
    DAT_20001148 = rodata_08023214;
  }
  else if (DAT_20003d1e == 0x1450) {
    DAT_20001148 = rodata_08023274;
  }
  else if (DAT_20003d1e == 0x12c0) {
    DAT_20001148 = rodata_08023244;
  }
  else {
    DAT_20001148 = (undefined1 *)&rodata_080231e4;
  }
  DAT_20001146 = 0xc;
  if ((uint)DAT_20003c5a._1_1_ < (uint)(byte)DAT_20003c5a) {
    DAT_20001144 = (undefined2)(0x1000 / (int)((uint)(byte)DAT_20003c5a - (uint)DAT_20003c5a._1_1_))
    ;
  }
  else {
    DAT_20001144 = 0;
  }
  return;
}



/* =========================================================================
 * 0x0800AFD8  battery_soc_tick_100ms  [control]
 * size=552 bytes
 * ========================================================================= */

/* 100ms battery voltage/SOC lookup and low-voltage monitor */

void battery_soc_tick_100ms(void)

{
  undefined1 uVar1;
  uint uVar2;
  int iVar3;
  
  g_bss_2000112c._2_2_ = DAT_20003b82._2_2_;
  DAT_20001134 = g_main_state_ctx[0xe];
  g_bss_2000112c._0_2_ = (undefined2)DAT_20003b82;
  DAT_20001151 = lut_interp_u16((undefined2)DAT_20003b82,DAT_20001146,DAT_20001148);
  if (-1 < (int)((uint)(byte)DAT_20003c06 << 0x1c)) {
    if (DAT_200040da != 0) {
      DAT_20003c58 = DAT_200040da;
    }
    uVar2 = (uint)DAT_200040e6;
    DAT_20001130 = DAT_200040e1;
    if ((int)(uVar2 << 0x1e) < 0) {
      DAT_20001132 = 1;
LAB_0800b068:
      uVar1 = DAT_2000113c;
      if (DAT_2000114e < 0xc) {
        DAT_2000114e = DAT_2000114e + 1;
        uVar1 = DAT_20003ba7;
      }
    }
    else {
      if ((int)(uVar2 << 0x1a) < 0) {
        DAT_20001132 = (byte)((uVar2 << 0x17) >> 0x1f);
        if ((int)(uVar2 << 0x17) < 0) goto LAB_0800b068;
      }
      else {
        DAT_20001132 = 0;
      }
      DAT_2000114e = 0;
      uVar1 = 0;
    }
    DAT_20003ba7 = uVar1;
    iVar3 = (int)DAT_200040de;
    DAT_20001150 = DAT_200040de;
    DAT_2000115e = DAT_200040dc;
    if (DAT_200040de == '\0') {
      if (DAT_2000114f < 5) {
        DAT_2000114f = DAT_2000114f + 1;
      }
      else {
        DAT_2000115c = 1;
      }
    }
    else {
      DAT_2000115c = 0;
      DAT_2000114f = 0;
    }
    DAT_20001165 = 0;
    goto LAB_0800b172;
  }
  uVar2 = (uint)DAT_20003c58;
  DAT_20001138 = uVar2 * 0x24;
  DAT_20001136 = DAT_20003c58;
  switch((undefined1)DAT_2000114c) {
  case 0:
    DAT_20001150 = DAT_20001151;
    if (DAT_2000114c._1_1_ < 10) {
LAB_0800b0c8:
      DAT_2000114c = CONCAT11(DAT_2000114c._1_1_ + 1,(undefined1)DAT_2000114c);
    }
    else {
      DAT_2000114c = 1;
    }
    break;
  case 1:
    if (DAT_2000114c._1_1_ < 10) goto LAB_0800b0c8;
    DAT_2000114c = 0;
    if (DAT_20001134 == '\x01') {
      uVar1 = 2;
    }
    else {
      uVar1 = 3;
    }
LAB_0800b122:
    DAT_2000114c = CONCAT11(DAT_2000114c._1_1_,uVar1);
    break;
  case 2:
    if (DAT_20001134 != '\x01') {
LAB_0800b0fa:
      uVar1 = 1;
      goto LAB_0800b122;
    }
    if ((DAT_20001151 < DAT_20001150) &&
       (DAT_20001158 = g_bss_2000112c._2_2_ + DAT_20001158,
       (int)(DAT_20001158 + uVar2 * -0x24) < 0 == SBORROW4(DAT_20001158,DAT_20001138))) {
      DAT_20001158 = DAT_20001158 + uVar2 * -0x24;
      DAT_20001150 = DAT_20001150 + -1;
    }
    break;
  case 3:
    if (DAT_20001134 != '\0') goto LAB_0800b0fa;
    if ((int)DAT_20001151 < (int)DAT_20001150) {
      DAT_20001154 = 0;
      if (DAT_20001152 >> 3 < 0x4b) {
        DAT_20001152 = DAT_20001152 + 1;
      }
      else {
        DAT_20001152 = 0;
        DAT_20001150 = DAT_20001150 + -1;
      }
    }
    else if (DAT_20001150 + 10 < (int)DAT_20001151) {
      DAT_20001152 = 0;
      if (DAT_20001154 < 10) {
        DAT_20001154 = DAT_20001154 + 1;
      }
      else {
        DAT_20001154 = 0;
        DAT_20001150 = DAT_20001151;
      }
    }
  }
  if (DAT_20003e1b._1_1_ == '\x01') {
    DAT_20001150 = 'd';
  }
  else if ((char)DAT_20003e1b == '\x01') {
    DAT_20001150 = '\0';
  }
  iVar3 = (int)DAT_20001150;
  DAT_2000115c = iVar3 < 1;
  DAT_20001165 = 1;
  DAT_2000115e = (undefined2)((iVar3 * uVar2) / 100);
LAB_0800b172:
  if ((int)(uint)DAT_20001140 < iVar3) {
    DAT_20001162 = 0x1000;
    DAT_20001164 = 0;
  }
  else if (iVar3 < (int)(uint)DAT_20001142) {
    DAT_20001162 = 0;
    DAT_20001164 = 1;
  }
  else {
    DAT_20001162 = DAT_20001144 * ((short)DAT_20001150 - DAT_20001142);
    DAT_20001164 = 0;
    if (DAT_20001162 < 0x1000) {
      DAT_20001164 = 1;
    }
  }
  DAT_20001160 = DAT_20001150;
  *DAT_20003e2c = DAT_20001150;
  DAT_20003e22 = DAT_20001164;
  DAT_20003e18 = DAT_20001165;
  return;
}



/* =========================================================================
 * 0x0800B204  fault_aggregator_reset  [control]
 * size=20 bytes
 * ========================================================================= */

/* Clears fault bitfield + counters [med] */

void fault_aggregator_reset(void)

{
  g_bss_20001168 = 0;
  DAT_2000116d = 0;
  DAT_2000116f = 0;
  return;
}



/* =========================================================================
 * 0x0800B218  fault_aggregator_load_params  [control]
 * size=24 bytes
 * ========================================================================= */

/* Copies fault-enable param to context [med] */

void fault_aggregator_load_params(void)

{
  DAT_2000116c = DAT_20003c72;
  return;
}



/* =========================================================================
 * 0x0800B230  fault_aggregator_tick_100ms  [control]
 * size=1190 bytes
 * ========================================================================= */

/* Builds status bits + BCD error code [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void fault_aggregator_tick_100ms(void)

{
  byte bVar1;
  uint uVar2;
  
  if (DAT_20003c02 == 0) {
    g_bss_20001168 = g_bss_20001168 & 0x7fffffff;
  }
  else if (-1 < (int)g_bss_20001168) {
    g_bss_20001168 = g_bss_20001168 | 0x80000000;
    _DAT_20003ece = _DAT_20003ece + 1;
  }
  if (DAT_20003c00 == 0) {
    g_bss_20001168 = g_bss_20001168 & 0xbfffffff;
  }
  else if (-1 < (int)(g_bss_20001168 << 1)) {
    g_bss_20001168 = g_bss_20001168 | 0x40000000;
    DAT_20003ed0 = DAT_20003ed0 + 1;
  }
  if (DAT_20003c04 == 0) {
    g_bss_20001168 = g_bss_20001168 & 0xdfffffff;
  }
  else if (-1 < (int)(g_bss_20001168 << 2)) {
    g_bss_20001168 = g_bss_20001168 | 0x20000000;
    _DAT_20003ed2 = _DAT_20003ed2 + 1;
  }
  if (DAT_20003e78 == 0) {
    g_bss_20001168 = g_bss_20001168 & 0xefffffff;
  }
  else if (-1 < (int)(g_bss_20001168 << 3)) {
    g_bss_20001168 = g_bss_20001168 | 0x10000000;
    DAT_20003ed4 = DAT_20003ed4 + 1;
  }
  uVar2 = g_bss_20001168 & 0xfffeffff;
  if (DAT_20003ba7 == '\x01') {
    uVar2 = g_bss_20001168 | 0x10000;
  }
  g_bss_20001168 = uVar2 & 0xffff7fff;
  if (DAT_20003ba9 == '\x01') {
    g_bss_20001168 = uVar2 | 0x8000;
  }
  if (DAT_200016a0 == '\x01') {
    if (-1 < (int)(g_bss_20001168 << 0x11)) {
      g_bss_20001168 = g_bss_20001168 | 0x4000;
      DAT_20003eb8 = DAT_20003eb8 + 1;
    }
  }
  else {
    g_bss_20001168 = g_bss_20001168 & 0xffffbfff;
  }
  if (((int)((uint)DAT_20003c06 << 0x1d) < 0) && (DAT_20003ca7 == '\0')) {
    if (-1 < (int)(g_bss_20001168 << 0xe)) {
      g_bss_20001168 = g_bss_20001168 | 0x20000;
      DAT_20003eb6 = DAT_20003eb6 + 1;
    }
  }
  else {
    g_bss_20001168 = g_bss_20001168 & 0xfffdffff;
  }
  if (DAT_20003ba2 == '\x01') {
    if (-1 < (int)(g_bss_20001168 << 0x13)) {
      g_bss_20001168 = g_bss_20001168 | 0x1000;
      DAT_20003eb4 = DAT_20003eb4 + 1;
    }
    if (DAT_2000116f < 8) {
      DAT_2000116f = DAT_2000116f + 1;
    }
    else {
      *DAT_20003e60 = '5';
    }
  }
  else {
    g_bss_20001168 = g_bss_20001168 & 0xffffefff;
    DAT_2000116f = 0;
  }
  if (DAT_20003ba3._1_1_ == '\x01') {
    if (-1 < (int)(g_bss_20001168 << 0x14)) {
      g_bss_20001168 = g_bss_20001168 | 0x800;
      DAT_20003eb2 = DAT_20003eb2 + 1;
      DAT_2000116d._1_1_ = DAT_2000116d._1_1_ + 1;
    }
    if (2 < DAT_2000116d._1_1_) {
      DAT_2000116d._1_1_ = 3;
      *DAT_20003e60 = '\'';
    }
  }
  else {
    g_bss_20001168 = g_bss_20001168 & 0xfffff7ff;
  }
  if (DAT_20003ba5 == '\x01') {
    if (-1 < (int)(g_bss_20001168 << 0x15)) {
      DAT_20003eae._2_2_ = DAT_20003eae._2_2_ + 1;
      g_bss_20001168 = g_bss_20001168 | 0x400;
    }
    *DAT_20003e60 = '!';
  }
  else {
    g_bss_20001168 = g_bss_20001168 & 0xfffffbff;
  }
  if (DAT_200013a6 == '\x01') {
    if (-1 < (int)(g_bss_20001168 << 0x16)) {
      DAT_20003eae._0_2_ = (short)DAT_20003eae + 1;
      g_bss_20001168 = g_bss_20001168 | 0x200;
    }
    *DAT_20003e60 = '\x18';
  }
  else {
    g_bss_20001168 = g_bss_20001168 & 0xfffffdff;
  }
  uVar2 = g_bss_20001168 & 0xffffdfff;
  if (DAT_20003e1e == '\x01') {
    uVar2 = g_bss_20001168 | 0x2000;
  }
  if (g_main_state_ctx[0xf] == '\0') {
    g_bss_20001168 = uVar2 & 0xfffffeff;
  }
  else {
    g_bss_20001168 = uVar2;
    if (-1 < (int)(uVar2 << 0x17)) {
      DAT_20003eaa._2_2_ = DAT_20003eaa._2_2_ + 1;
      g_bss_20001168 = uVar2 | 0x100;
    }
    *DAT_20003e60 = '\x13';
  }
  if ((g_main_state_ctx[0x10] == '\x01') || (g_main_state_ctx[0x11] == '\x01')) {
    if (-1 < (int)(g_bss_20001168 << 0x18)) {
      DAT_20003eaa._0_2_ = (short)DAT_20003eaa + 1;
      g_bss_20001168 = g_bss_20001168 | 0x80;
    }
    *DAT_20003e60 = '\x12';
  }
  else {
    g_bss_20001168 = g_bss_20001168 & 0xffffff7f;
  }
  if (g_main_state_ctx[0x13] == '\x01') {
    if (-1 < (int)(g_bss_20001168 << 0x19)) {
      DAT_20003ea6._2_2_ = DAT_20003ea6._2_2_ + 1;
      g_bss_20001168 = g_bss_20001168 | 0x40;
    }
    *DAT_20003e60 = '\t';
  }
  else {
    g_bss_20001168 = g_bss_20001168 & 0xffffffbf;
  }
  if (g_main_state_ctx[0x12] == '\x01') {
    if (-1 < (int)(g_bss_20001168 << 0x1a)) {
      DAT_20003ea6._0_2_ = (short)DAT_20003ea6 + 1;
      g_bss_20001168 = g_bss_20001168 | 0x20;
    }
    if ((byte)DAT_2000116d < 8) {
      DAT_2000116d._0_1_ = (byte)DAT_2000116d + 1;
    }
    else {
      *DAT_20003e60 = '\b';
    }
  }
  else {
    DAT_2000116d._0_1_ = 0;
    g_bss_20001168 = g_bss_20001168 & 0xffffffdf;
  }
  if (g_main_state_ctx[0x1a] == '\x01') {
    *DAT_20003e60 = '\b';
  }
  if (DAT_20001791 == '\x01') {
    if (-1 < (int)(g_bss_20001168 << 0x1b)) {
      DAT_20003ea2._2_2_ = DAT_20003ea2._2_2_ + 1;
      g_bss_20001168 = g_bss_20001168 | 0x10;
    }
    *DAT_20003e60 = '\a';
  }
  else {
    g_bss_20001168 = g_bss_20001168 & 0xffffffef;
  }
  if ((DAT_20001790 == '\x01') || (DAT_2000115c == '\x01')) {
    if (-1 < (int)(g_bss_20001168 << 0x1c)) {
      DAT_20003ea2._0_2_ = (short)DAT_20003ea2 + 1;
      g_bss_20001168 = g_bss_20001168 | 8;
    }
    *DAT_20003e60 = '\x06';
  }
  else {
    g_bss_20001168 = g_bss_20001168 & 0xfffffff7;
  }
  if (DAT_20003b9a == '\x01') {
    if (-1 < (int)(g_bss_20001168 << 0x1d)) {
      _DAT_20003ea0 = _DAT_20003ea0 + 1;
      g_bss_20001168 = g_bss_20001168 | 4;
    }
    *DAT_20003e60 = '\x05';
  }
  else {
    g_bss_20001168 = g_bss_20001168 & 0xfffffffb;
  }
  if (DAT_20003b9b == '\x01') {
    if (-1 < (int)(g_bss_20001168 << 0x1e)) {
      DAT_20003e9e = DAT_20003e9e + 1;
      g_bss_20001168 = g_bss_20001168 | 2;
    }
    *DAT_20003e60 = '\x04';
  }
  else {
    g_bss_20001168 = g_bss_20001168 & 0xfffffffd;
  }
  if (DAT_20003b9f == '\x01') {
    if ((g_bss_20001168 & 1) == 0) {
      _DAT_20003e9c = _DAT_20003e9c + 1;
      g_bss_20001168 = g_bss_20001168 | 1;
    }
    *DAT_20003e60 = '\x03';
  }
  else {
    g_bss_20001168 = g_bss_20001168 & 0xfffffffe;
  }
  DAT_20003e16._0_1_ = 4;
  DAT_20003e16._1_1_ = 0;
  DAT_20003e7c = g_bss_20001168;
  if (((g_bss_20001168 & 0x1dff) == 0) && (g_main_state_ctx[0x1a] != '\x01')) {
    DAT_20003e16._0_1_ = 0;
    DAT_20003e16._1_1_ = 1;
    *DAT_20003e60 = '\0';
  }
  uVar2 = DAT_20003bcf - 1;
  if (DAT_20003bcf - 1 != 0) {
    uVar2 = (uint)DAT_2000116c;
  }
  DAT_20001170 = (byte)uVar2;
  bVar1 = DAT_20001170;
  if (*DAT_20003e60 != '\0') {
    bVar1 = DAT_20001170 & 0xf7;
  }
  *DAT_20003e74 = bVar1;
  return;
}



/* =========================================================================
 * 0x0800B6D6  param_dirty_snapshot_copy  [control]
 * size=64 bytes
 * ========================================================================= */

/* Copies dirty-flag pointers to shadow [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void param_dirty_snapshot_copy(void)

{
  DAT_200011c4 = DAT_2000117c;
  DAT_200011c8 = DAT_20001180;
  DAT_200011cc = DAT_20001184;
  DAT_200011d0 = DAT_20001188;
  DAT_200011d4 = DAT_20001190;
  DAT_200011d8 = DAT_20001194;
  DAT_200011dc = DAT_20001198;
  DAT_200011e0 = DAT_2000119c;
  DAT_200011e4 = DAT_200011a0;
  DAT_200011e8 = DAT_200011a4;
  _DAT_200011b5 = 0;
  return;
}



/* =========================================================================
 * 0x0800B716  param_service_tick_1ms  [control]
 * size=420 bytes
 * ========================================================================= */

/* Issues flash-save commands when profiles differ [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void param_service_tick_1ms(void)

{
  char *pcVar1;
  char cVar2;
  
  g_bss_20001174._0_1_ = DAT_20003c40;
  g_bss_20001174._1_1_ = *DAT_20003c34;
  if ((DAT_20003c40 != '\0') || (*DAT_20001178 != -1)) {
    return;
  }
  param_service_profile_scan();
  if ((*DAT_20001180 != '\0') && (DAT_20003ee0 == -1)) {
    DAT_200011c0 = 0xd;
    pcVar1 = DAT_200011c8;
LAB_0800b788:
    *pcVar1 = *pcVar1 + -1;
    return;
  }
  if ((DAT_20003ee0 == -1) && (*DAT_20001184 != '\0')) {
    DAT_200011c0 = 0xe;
    pcVar1 = DAT_200011cc;
    goto LAB_0800b788;
  }
  if ((DAT_20003ee0 == -1) && (*DAT_20001188 != '\0')) {
    DAT_200011c0 = 0xf;
    pcVar1 = DAT_200011d0;
    goto LAB_0800b788;
  }
  if ((DAT_20003ee0 == -1) && (*DAT_2000117c != '\0')) {
    DAT_200011c0 = 3;
    pcVar1 = DAT_200011c4;
    goto LAB_0800b788;
  }
  if (DAT_2000118d != '\0') {
    DAT_200011c0 = 0xd;
    DAT_2000118d = DAT_2000118d + -1;
    return;
  }
  if (DAT_2000118e != '\0') {
    DAT_200011c0 = 0xe;
    DAT_2000118e = DAT_2000118e + -1;
    return;
  }
  if (DAT_2000118f != '\0') {
    DAT_200011c0 = 0xf;
    DAT_2000118f = DAT_2000118f + -1;
    return;
  }
  if (DAT_2000118c != '\0') {
    DAT_200011c0 = 3;
    DAT_2000118c = DAT_2000118c + -1;
    return;
  }
  if (*DAT_20001190 != '\0') {
    DAT_200011c0 = 4;
    pcVar1 = DAT_200011d4;
    goto LAB_0800b788;
  }
  if (*DAT_200011a0 == '\0') {
    if (*DAT_200011a4 != '\0') {
      DAT_200011c0 = 0x12;
      pcVar1 = DAT_200011e8;
      goto LAB_0800b788;
    }
    if (*DAT_20001194 != '\0') {
      DAT_200011c0 = 0x13;
      pcVar1 = DAT_200011d8;
      goto LAB_0800b788;
    }
    if (*DAT_20001198 != '\0') {
      DAT_200011c0 = 0x10;
      pcVar1 = DAT_200011dc;
      goto LAB_0800b788;
    }
    if (*DAT_2000119c != '\0') {
      DAT_200011c0 = 6;
      pcVar1 = DAT_200011e0;
      goto LAB_0800b788;
    }
    if ((DAT_200011b4 == '\0') && (*DAT_200011b0 == '\x04')) {
      DAT_200011c0 = 5;
      DAT_200011b4 = 1;
      return;
    }
    if (DAT_20003c41 == -0x5b) {
      DAT_200011c0 = 5;
      DAT_20003c41 = 0;
      return;
    }
    if (g_bss_20001174._1_1_ != '\0') {
      DAT_200011c0 = 2;
      return;
    }
    if (*DAT_200011a8 != -1) {
      return;
    }
    DAT_200011c0 = 5;
    cVar2 = '\0';
    pcVar1 = DAT_200011a8;
    goto LAB_0800b834;
  }
  if ((DAT_200055bb & 0xffff) == (_DAT_20004183 & 0xffff)) {
    if ((DAT_200055bb._2_2_ != DAT_20004185) || (DAT_200055bf != DAT_20004187)) goto LAB_0800b818;
  }
  else {
LAB_0800b818:
    DAT_200055bb = _DAT_20004183;
    DAT_200011c0 = 0x11;
    DAT_200055bf = DAT_20004187;
  }
  cVar2 = *DAT_200011e4 + -1;
  pcVar1 = DAT_200011e4;
LAB_0800b834:
  *pcVar1 = cVar2;
  return;
}



/* =========================================================================
 * 0x0800B8BC  param_service_profile_scan  [control]
 * size=464 bytes
 * ========================================================================= */

/* Scans 4 profiles, queues descriptor apply [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void param_service_profile_scan(void)

{
  byte bVar1;
  undefined4 *puVar2;
  
  switch(DAT_200011b6) {
  case '\0':
    if (*DAT_2000117c == '\0') {
      DAT_20003ee0 = DAT_200011f0;
      return;
    }
    if (DAT_20004162 != -0x56) {
      DAT_20003ee0 = DAT_200011f0;
      return;
    }
    if (DAT_20004147 == 0x2111) {
      puVar2 = &DAT_20001188;
    }
    else if (DAT_20004147 == 0x4712) {
      puVar2 = &DAT_20001180;
    }
    else {
      if (DAT_20004147 != -0x78ec) goto LAB_0800ba06;
      puVar2 = &DAT_20001184;
    }
    *(char *)*puVar2 = *(char *)*puVar2 + '\x01';
    *DAT_2000117c = *DAT_2000117c + -1;
LAB_0800ba06:
    if (*DAT_2000117c == '\0') {
      *DAT_2000117c = '\0';
    }
    if ((DAT_20004185 == -1) || (0xffe < DAT_20004187)) {
      _DAT_20004183 = 0x1c009c4;
      DAT_20004187 = 0x8b6;
    }
    DAT_200011b6 = 1;
    DAT_200011f0 = 1;
    DAT_20003ee0 = 1;
    DAT_20004147 = 0;
    DAT_20004162 = 0x55;
    return;
  case '\x01':
    if (*DAT_20001180 == '\0') {
      if (*DAT_20001184 == '\0') {
        if (*DAT_20001188 == '\0') {
          if (*DAT_2000117c == '\0') {
            DAT_200011b6 = 0;
            DAT_200011ba = 0;
            DAT_200011f0 = 1;
            DAT_20003ee0 = 1;
            return;
          }
          DAT_200011b6 = 5;
          bVar1 = 0x14;
        }
        else {
          DAT_200011b6 = 4;
          bVar1 = 0x10;
        }
      }
      else {
        DAT_200011b6 = 3;
        bVar1 = 0xc;
      }
    }
    else {
      DAT_200011b6 = 2;
      bVar1 = 8;
    }
    DAT_200011ba = 0;
    DAT_200011bc = bVar1 | DAT_200011bc & 0xc3;
    DAT_200011f0 = 1;
    DAT_20003ee0 = 1;
    return;
  case '\x02':
    param_descriptor_apply_range(g_data_2000109c);
    if (DAT_200011ba != 0x30a) {
      DAT_20003ee0 = DAT_200011f0;
      return;
    }
    DAT_200011b8 = 0x1122;
    break;
  case '\x03':
    param_descriptor_apply_range(g_data_20001094);
    if (DAT_200011ba != 0x30a) {
      DAT_20003ee0 = DAT_200011f0;
      return;
    }
    DAT_200011b8 = 0x1123;
    break;
  case '\x04':
    param_descriptor_apply_range(g_data_20001098);
    if (DAT_200011ba != 0x30a) {
      DAT_20003ee0 = DAT_200011f0;
      return;
    }
    DAT_200011b8 = 0x1124;
    break;
  case '\x05':
    param_descriptor_apply_range(g_data_200010a0);
    if (DAT_200011ba != 0x30a) {
      DAT_20003ee0 = DAT_200011f0;
      return;
    }
    DAT_200011b8 = 0x626;
    break;
  default:
    if (DAT_200011b6 == -1) {
      DAT_200011b6 = 0;
      DAT_200011f0 = 0xff;
      DAT_20003ee0 = 0xff;
      return;
    }
    DAT_20003ee0 = DAT_200011f0;
    return;
  }
  DAT_200011b6 = 0xff;
  DAT_20003ee0 = DAT_200011f0;
  return;
}



/* =========================================================================
 * 0x0800BA94  param_descriptor_apply_range  [control]
 * size=638 bytes
 * ========================================================================= */

/* Applies 13B descriptors, clamps u8/u16 [med] */

void param_descriptor_apply_range(int param_1)

{
  byte bVar1;
  int iVar2;
  uint uVar3;
  ushort uVar4;
  undefined1 uVar5;
  undefined2 uVar6;
  int iVar7;
  ushort *puVar8;
  uint uVar9;
  int iVar10;
  undefined2 *puVar11;
  int iVar12;
  short sVar13;
  uint uVar14;
  
  uVar9 = (uint)DAT_200011ba;
  if (uVar9 < 0x2ce) {
    iVar2 = 0;
    do {
      iVar12 = g_data_200010a0;
      iVar10 = iVar2 + uVar9;
      iVar7 = iVar10 * 0xd + param_1;
      uVar9 = (uint)*(byte *)(iVar7 + 0xc);
      if ((*(byte *)(iVar7 + 0xc) & 3) == 0) {
        if ((uVar9 & 0xc0) == 0x80) {
          **(undefined2 **)(iVar7 + 2) = *(undefined2 *)(iVar7 + 10);
          iVar12 = ((uint)DAT_200011ba + iVar2) * 0xd + iVar12;
          uVar6 = *(undefined2 *)(iVar12 + 10);
          goto LAB_0800bb42;
        }
        **(undefined1 **)(iVar7 + 2) = (char)*(undefined2 *)(iVar7 + 10);
        iVar12 = ((uint)DAT_200011ba + iVar2) * 0xd + g_data_200010a0;
        uVar5 = *(undefined1 *)(iVar12 + 10);
LAB_0800bb6c:
        **(undefined1 **)(iVar12 + 2) = uVar5;
      }
      else {
        uVar14 = (uVar9 << 0x1a) >> 0x1c;
        if ((uVar14 < 6) && (((uint)DAT_200011bc << 0x1a) >> 0x1c <= uVar14)) {
          puVar11 = *(undefined2 **)(iVar10 * 0xd + g_data_200010a0 + 2);
          if ((uVar9 & 0xc0) == 0x80) {
            **(undefined2 **)(iVar7 + 2) = *puVar11;
          }
          else {
            **(undefined1 **)(iVar7 + 2) = *(undefined1 *)puVar11;
          }
        }
        else {
          puVar11 = *(undefined2 **)(iVar10 * 0xd + g_data_20001090 + 2);
          if ((uVar9 & 0xc0) != 0x80) {
            uVar5 = *(undefined1 *)puVar11;
            iVar12 = iVar10 * 0xd + g_data_200010a0;
            goto LAB_0800bb6c;
          }
          uVar6 = *puVar11;
          iVar12 = iVar10 * 0xd + g_data_200010a0;
LAB_0800bb42:
          **(undefined2 **)(iVar12 + 2) = uVar6;
        }
      }
      iVar12 = ((uint)DAT_200011ba + iVar2) * 0xd + param_1;
      puVar8 = *(ushort **)(iVar12 + 2);
      if ((*(byte *)(iVar12 + 0xc) & 0xc0) == 0x80) {
        if (*puVar8 < *(ushort *)(iVar12 + 8)) {
          if (*puVar8 <= *(ushort *)(iVar12 + 6)) {
            *puVar8 = *(ushort *)(iVar12 + 6);
          }
        }
        else {
          *puVar8 = *(ushort *)(iVar12 + 8);
        }
      }
      else {
        bVar1 = (byte)*(undefined2 *)(iVar12 + 8);
        if ((byte)*puVar8 < bVar1) {
          bVar1 = (byte)*(undefined2 *)(iVar12 + 6);
          if ((byte)*puVar8 <= bVar1) {
            *(byte *)puVar8 = bVar1;
          }
        }
        else {
          *(byte *)puVar8 = bVar1;
        }
      }
      iVar2 = iVar2 + 1;
      uVar9 = (uint)DAT_200011ba;
    } while (iVar2 != 0x3c);
    sVar13 = DAT_200011ba + 0x3c;
  }
  else if (uVar9 < 0x30a) {
    uVar14 = 0;
    uVar4 = 0;
    do {
      iVar2 = g_data_200010a0;
      iVar7 = uVar9 + uVar14;
      iVar12 = iVar7 * 0xd + param_1;
      uVar9 = (uint)*(byte *)(iVar12 + 0xc);
      if ((*(byte *)(iVar12 + 0xc) & 3) == 0) {
        if ((uVar9 & 0xc0) == 0x80) {
          **(undefined2 **)(iVar12 + 2) = *(undefined2 *)(iVar12 + 10);
          iVar2 = (DAT_200011ba + uVar14) * 0xd + iVar2;
          uVar6 = *(undefined2 *)(iVar2 + 10);
          goto LAB_0800bc7a;
        }
        **(undefined1 **)(iVar12 + 2) = (char)*(undefined2 *)(iVar12 + 10);
        iVar2 = (DAT_200011ba + uVar14) * 0xd + g_data_200010a0;
        uVar5 = *(undefined1 *)(iVar2 + 10);
LAB_0800bca4:
        **(undefined1 **)(iVar2 + 2) = uVar5;
      }
      else {
        uVar3 = (uVar9 << 0x1a) >> 0x1c;
        if ((uVar3 < 6) && (((uint)DAT_200011bc << 0x1a) >> 0x1c <= uVar3)) {
          puVar11 = *(undefined2 **)(iVar7 * 0xd + g_data_200010a0 + 2);
          if ((uVar9 & 0xc0) == 0x80) {
            **(undefined2 **)(iVar12 + 2) = *puVar11;
          }
          else {
            **(undefined1 **)(iVar12 + 2) = *(undefined1 *)puVar11;
          }
        }
        else {
          puVar11 = *(undefined2 **)(iVar7 * 0xd + g_data_20001090 + 2);
          if ((uVar9 & 0xc0) != 0x80) {
            uVar5 = *(undefined1 *)puVar11;
            iVar2 = iVar7 * 0xd + g_data_200010a0;
            goto LAB_0800bca4;
          }
          uVar6 = *puVar11;
          iVar2 = iVar7 * 0xd + g_data_200010a0;
LAB_0800bc7a:
          **(undefined2 **)(iVar2 + 2) = uVar6;
        }
      }
      iVar2 = (DAT_200011ba + uVar14) * 0xd + param_1;
      puVar8 = *(ushort **)(iVar2 + 2);
      if ((*(byte *)(iVar2 + 0xc) & 0xc0) == 0x80) {
        if (*puVar8 < *(ushort *)(iVar2 + 8)) {
          if (*puVar8 <= *(ushort *)(iVar2 + 6)) {
            *puVar8 = *(ushort *)(iVar2 + 6);
          }
        }
        else {
          *puVar8 = *(ushort *)(iVar2 + 8);
        }
      }
      else {
        bVar1 = (byte)*(undefined2 *)(iVar2 + 8);
        if ((byte)*puVar8 < bVar1) {
          bVar1 = (byte)*(undefined2 *)(iVar2 + 6);
          if ((byte)*puVar8 <= bVar1) {
            *(byte *)puVar8 = bVar1;
          }
        }
        else {
          *(byte *)puVar8 = bVar1;
        }
      }
      uVar9 = (uint)DAT_200011ba;
      uVar4 = uVar4 + 1;
      sVar13 = 0x30a;
      uVar14 = (uint)uVar4;
    } while ((int)uVar14 < (int)(0x30a - uVar9));
  }
  else {
    sVar13 = 0x30a;
  }
  DAT_200011ba = sVar13;
  return;
}



/* =========================================================================
 * 0x0800BD20  motor_arbiter_reset_state  [control]
 * size=34 bytes
 * ========================================================================= */

/* Resets arbiter mode + output pointers [med] */

void motor_arbiter_reset_state(void)

{
  DAT_2000126a = 0;
  DAT_20001214 = &DAT_20003bcf;
  DAT_20001218 = 0x20003b74;
  return;
}



/* =========================================================================
 * 0x0800BD42  motor_arbiter_load_params  [control]
 * size=188 bytes
 * ========================================================================= */

/* Load 1ms current slew rates (walk/PAS ramp up & down) and max current limit into
   g_motor_arbiter_ctx */

void motor_arbiter_load_params(void)

{
  DAT_20001230 = DAT_20003d36;
  DAT_20001232 = DAT_20003c74;
  DAT_20001234 = DAT_20003c76;
  DAT_2000123a = DAT_20003c7a;
  DAT_20001242 = DAT_20003c86;
  DAT_2000123c = DAT_20003c80;
  DAT_2000123e = DAT_20003c82;
  DAT_20001240 = DAT_20003c84;
  DAT_20001238 = DAT_20003c84 - DAT_20003c78;
  DAT_20001233 = 1;
  DAT_20001231 = DAT_20003c73;
  if ((((DAT_20003c82 == 0) || (DAT_20003c80 == 0)) || (DAT_20003c84 < DAT_20003c78)) ||
     ((17000 < (ushort)(DAT_20003c84 - 1000) || ((ushort)(DAT_20003c84 - DAT_20003c78) >> 3 < 0x7d))
     )) {
    DAT_2000126b = 1;
    DAT_20003e78 = DAT_20003e78 | 2;
  }
  else {
    DAT_2000126b = 0;
    DAT_20003e78 = DAT_20003e78 & 0xfffd;
  }
  if (DAT_20003c88 != 0) {
    return;
  }
  g_main_state_ctx[0x1a] = 1;
  return;
}



/* =========================================================================
 * 0x0800BE00  motor_arbiter_tick_1ms  [control]
 * size=1608 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* 1ms drive mode arbiter (idle/walk/throttle/PAS), current target slew, derating multipliers ->
   g_ctrl_ctx+0x2a6 */

void motor_arbiter_tick_1ms(void)

{
  char *pcVar1;
  uint uVar2;
  int iVar3;
  ushort *puVar4;
  ushort uVar5;
  short sVar6;
  
  g_motor_arbiter_ctx._1_1_ = g_main_state_ctx[0x17];
  g_motor_arbiter_ctx._0_1_ = g_main_state_ctx[0x18];
  DAT_200011fa = DAT_20003e28;
  DAT_200011fc = DAT_20003b96;
  DAT_200011fe = DAT_2000155e;
  DAT_20001200 = DAT_200012dc;
  DAT_20001202 = DAT_20003e0a;
  g_motor_arbiter_ctx._2_1_ = DAT_20003e48;
  DAT_20001206 = (short)DAT_20003bac;
  DAT_2000120a = DAT_20003bb6;
  DAT_20001208 = DAT_20003bb2;
  DAT_2000120c = *DAT_20003bdc;
  DAT_2000120e = DAT_20001128;
  DAT_20001210 = 0;
  DAT_2000126c = 0;
  DAT_2000126a = 0;
  DAT_2000121e = DAT_20003b7c / 0xb6;
  ram0x200011f7 = 0x100;
  DAT_20001212 = DAT_2000169e;
  DAT_200011f9 = 1;
  DAT_20001248 = g_bss_20001168 & 0x1830;
  DAT_2000122c = g_bss_20001168;
  DAT_2000121c = g_main_state_ctx[0x19];
  DAT_20001220 = DAT_20003bc4;
  if (g_bss_20001168 != 0) {
    if (DAT_20001248 != 0) {
      DAT_20001244 = '\x02';
      *DAT_20001214 = '\0';
      DAT_2000126d = 0;
      DAT_2000126f = 1;
      DAT_2000126e = (char)((int)(g_bss_20001168 << 0x1a) >> 0x1f);
      goto LAB_0800bf02;
    }
    if (DAT_20001244 == '\n') goto LAB_0800c14a;
    DAT_20001244 = '\x01';
switchD_0800bf0a_caseD_1:
    ram0x200011f7 = CONCAT11(DAT_200011f8,1);
    DAT_20001268 = 900;
    _DAT_2000124e = _DAT_2000124e & 0xffff0000;
    DAT_20001254 = 0;
    _DAT_20001264 = 0;
    *DAT_20003e3c = 0;
    DAT_2000124c = '\0';
    if (DAT_20001206 < 1) {
      _DAT_2000124e = _DAT_2000124e & 0xffff;
      DAT_2000125e = 0;
      DAT_200011f9 = 0;
      DAT_2000125a = 0x1000;
      DAT_2000125c = 0x1000;
    }
    else {
      if (DAT_20001231 == '\x01') {
        _DAT_2000124e = _DAT_2000124e & 0xffff;
        DAT_2000125e = 0x1e;
      }
      if (DAT_20001200 < DAT_2000125a) {
        DAT_2000125a = DAT_20001200;
      }
      if (DAT_20001202 < DAT_2000125c) {
        DAT_2000125c = DAT_20001202;
      }
    }
    if ((DAT_2000122c == 0) && (*DAT_20001218 == '\0')) {
      if ((g_motor_arbiter_ctx._2_1_ == -1) && (DAT_2000120c < 0x259)) {
        if (g_motor_arbiter_ctx._1_1_ != '\0') {
          DAT_20001244 = '\x04';
        }
      }
      else if (g_motor_arbiter_ctx._2_1_ < '\x01') {
        if (DAT_20001220 == '\x01') {
          if (DAT_20001221 == '\x15') {
            DAT_20001244 = '\n';
          }
          else {
            DAT_20001244 = '\v';
          }
        }
      }
      else if ((DAT_200011fc == 0) || (DAT_2000120c < DAT_2000123a)) {
        if (DAT_200011fe != 0) {
          DAT_20001244 = '\a';
        }
      }
      else {
        DAT_20001244 = '\x06';
      }
LAB_0800c3a8:
      if (*DAT_20001214 != '\x01') goto LAB_0800c3b6;
    }
    else {
      if (DAT_20001248 != 0) goto LAB_0800c3b6;
      if (DAT_20001220 != '\x01') goto LAB_0800c3a8;
      if (DAT_20001221 != '\x15') goto LAB_0800c3b6;
    }
    DAT_20001244 = '\n';
    goto LAB_0800c3b6;
  }
LAB_0800bf02:
  switch(DAT_20001244) {
  case '\0':
    goto switchD_0800bf0a_caseD_0;
  case '\x01':
    goto switchD_0800bf0a_caseD_1;
  case '\x02':
    DAT_20001268 = 900;
    DAT_2000125e = 0;
    DAT_200011f9 = 0;
    _DAT_2000124e = 0;
    DAT_20001254 = 0;
    _DAT_20001264 = 0;
    *DAT_20003e3c = 0;
    if (DAT_20001248 != 0) goto LAB_0800c3b6;
    break;
  default:
    _DAT_20001264 = 0;
    DAT_20001268 = 900;
    goto switchD_0800bf0a_caseD_0;
  case '\x04':
    DAT_2000125e = 2;
    *DAT_20003e3c = 0;
    DAT_20001258 = DAT_2000123c;
    DAT_20001268 = 900;
    _DAT_2000124e = CONCAT22(DAT_20001250,DAT_20001212);
    DAT_2000126a = 1;
    DAT_2000126c = 1;
    if (g_motor_arbiter_ctx._1_1_ == '\0') {
      DAT_2000124c = '\x01';
    }
    if (((g_motor_arbiter_ctx._2_1_ == -1) && (DAT_2000120c < 0x259)) &&
       ((char)g_motor_arbiter_ctx == '\x01')) {
      if ((g_motor_arbiter_ctx._1_1_ != '\0') && (DAT_2000124c == '\x01')) {
        DAT_2000124c = '\0';
        DAT_20001244 = '\x05';
      }
      goto LAB_0800c3b6;
    }
    if (g_motor_arbiter_ctx._2_1_ < '\0') goto LAB_0800c3b6;
    break;
  case '\x05':
    DAT_2000125e = 2;
    *DAT_20003e3c = 1;
    DAT_20001268 = 900;
    DAT_20001258 = DAT_20001234;
    uVar5 = DAT_20001238;
    if ((int)(short)DAT_200011fa < (int)(uint)DAT_20001238) {
      uVar5 = DAT_200011fa;
    }
    DAT_2000126a = 1;
    _DAT_2000124e = CONCAT22(DAT_20001250,uVar5);
    if ((g_motor_arbiter_ctx._2_1_ == -1) && (DAT_20001233 == '\x01')) {
      if ((g_motor_arbiter_ctx._1_1_ == '\0' && DAT_20003bce == '\0') &&
         (_DAT_2000124e = (uint)DAT_20001250 << 0x10, DAT_20001206 < 1)) {
        DAT_2000124c = '\0';
        DAT_20001244 = '\x04';
      }
    }
    else {
      DAT_20001244 = '\x01';
    }
    goto LAB_0800c3b6;
  case '\x06':
    DAT_2000125e = 2;
    DAT_20001210 = 1;
    DAT_20001268 = DAT_20001242;
    DAT_20001258 = DAT_2000123c;
    uVar5 = DAT_20001240;
    if ((int)(short)DAT_200011fa < (int)(uint)DAT_20001240) {
      uVar5 = DAT_200011fa;
    }
    _DAT_2000124e = CONCAT22(DAT_20001250,(short)((uint)DAT_200011fc * (int)(short)uVar5 >> 0xc));
    if (DAT_200011fc == 0) {
      if (DAT_200011fe != 0) {
        DAT_20001244 = '\a';
        goto LAB_0800c3b6;
      }
    }
    else {
LAB_0800c13a:
      DAT_20001268 = DAT_20001242;
      DAT_2000125e = 2;
      DAT_20001258 = DAT_2000123c;
      DAT_20001210 = 1;
      if ('\0' < g_motor_arbiter_ctx._2_1_) goto LAB_0800c3b6;
    }
    break;
  case '\a':
    DAT_2000125e = 2;
    DAT_20001210 = 1;
    DAT_20001268 = DAT_20001242;
    DAT_20001258 = DAT_2000123c;
    uVar5 = DAT_20001240;
    if ((int)(short)DAT_200011fa < (int)(uint)DAT_20001240) {
      uVar5 = DAT_200011fa;
    }
    _DAT_2000124e = CONCAT22(DAT_20001250,(short)((uint)DAT_200011fe * (int)(short)uVar5 >> 0xc));
    if ((DAT_200011fc != 0) && (DAT_2000123a <= DAT_2000120c)) {
      DAT_20001244 = '\x06';
      goto LAB_0800c3b6;
    }
    if (DAT_200011fe != 0) goto LAB_0800c13a;
    break;
  case '\n':
LAB_0800c14a:
    DAT_2000125e = 0x15;
    if (DAT_2000121c == '\x01') {
      if (DAT_2000121e < 0xb5) {
        DAT_2000126d = 1;
        DAT_2000126f = 1;
        uVar5 = DAT_2000121e;
      }
      else {
        DAT_2000126f = 0;
        DAT_2000126d = 1;
        uVar5 = 0x68 - DAT_2000121e;
      }
    }
    else {
      DAT_2000126d = 2;
      uVar5 = 0;
      DAT_2000126f = 1;
    }
    DAT_2000126e = (char)uVar5;
    if ((DAT_20001230 == '\x01' && DAT_2000121c == '\x01') && (DAT_2000121d == '\0')) {
      DAT_200062c1._0_2_ = (short)DAT_200062c1 + 1;
      DAT_200062c5._0_2_ = g_main_state_ctx._27_2_;
      ram0x200062c7 = ram0x20003b77;
      DAT_200062c1._2_2_ = DAT_20003b7c;
      *DAT_20003c24 = *DAT_20003c24 + '\x01';
      DAT_2000121d = '\x01';
      *DAT_20001218 = '\0';
      pcVar1 = DAT_20001214;
LAB_0800c27a:
      *pcVar1 = '\0';
    }
    else if (DAT_2000121c == '\0') {
      pcVar1 = &DAT_2000121d;
      goto LAB_0800c27a;
    }
    if ((*DAT_20001214 != '\0') || (*DAT_20001218 != '\0')) goto LAB_0800c3b6;
    goto switchD_0800c18a_caseD_1;
  case '\v':
    DAT_20001258 = DAT_2000123c;
    switch(DAT_20001221) {
    case '\0':
      _DAT_2000124e = (uint)DAT_20001250 << 0x10;
      DAT_20001254 = 0;
      goto LAB_0800c2f8;
    case '\x01':
    case '\x15':
      break;
    case '\x02':
      DAT_2000125e = 2;
      _DAT_2000124e = CONCAT22(DAT_20001250,(undefined2)DAT_20001226);
      goto LAB_0800c2fa;
    case '\x03':
      DAT_2000125e = 3;
      DAT_20001254 = DAT_20001224;
      break;
    default:
LAB_0800c2f8:
      DAT_2000125e = 0;
      _DAT_20001264 = 0;
LAB_0800c2fa:
      DAT_20001268 = 900;
      break;
    case '\n':
      DAT_2000125e = 10;
      DAT_20001254 = DAT_20001224;
      goto LAB_0800c326;
    case '\v':
      DAT_2000125e = 0xb;
      _DAT_2000124e = CONCAT22(DAT_20001250,(undefined2)DAT_20001226);
LAB_0800c326:
      ram0x200011f7 = ram0x200011f7 & 0xff;
      _DAT_20001264 = CONCAT22(DAT_20001266,DAT_20001226._2_2_);
      break;
    case '\f':
      DAT_2000125e = 0xc;
      DAT_20001254 = DAT_20001224;
      goto LAB_0800c352;
    case '\r':
      DAT_2000125e = 0xd;
      _DAT_2000124e = CONCAT22(DAT_20001250,(undefined2)DAT_20001226);
LAB_0800c352:
      ram0x200011f7 = ram0x200011f7 & 0xff;
      _DAT_20001264 = CONCAT22(DAT_2000122a,_DAT_20001264);
      break;
    case '\x16':
      DAT_2000125e = 0;
      _DAT_2000124e = (uint)DAT_20001250 << 0x10;
      break;
    case '\x17':
      DAT_2000125e = 0x17;
      _DAT_2000124e = CONCAT22(DAT_20001250,(undefined2)DAT_20001226);
      DAT_20001268 = DAT_2000122a + 900;
    }
switchD_0800c18a_caseD_1:
    if ((DAT_20001220 != '\0') && (g_motor_arbiter_ctx._2_1_ == '\0')) goto LAB_0800c3b6;
  }
  DAT_20001244 = '\x01';
LAB_0800c3b6:
  DAT_20001256 = DAT_2000124e - DAT_20001250;
  iVar3 = (int)DAT_20001256;
  if (DAT_20001258 < iVar3) {
    sVar6 = DAT_20001258 + DAT_20001250;
  }
  else {
    sVar6 = DAT_2000124e;
    if (iVar3 + DAT_2000123e < 0 != SBORROW4(iVar3,-(int)DAT_2000123e)) {
      sVar6 = DAT_20001250 - DAT_2000123e;
    }
  }
  puVar4 = &DAT_20001200;
  _DAT_2000124e = CONCAT22(sVar6,DAT_2000124e);
  if (g_motor_arbiter_ctx._3_1_ == '\x01') {
    puVar4 = &DAT_2000125a;
  }
  iVar3 = 0xe;
  if (g_motor_arbiter_ctx._3_1_ == '\x01') {
    iVar3 = 0x68;
  }
  uVar2 = (uint)*(ushort *)((int)&g_motor_arbiter_ctx + iVar3) *
          ((int)((uint)*puVar4 * (int)sVar6 * 0x10) >> 0x10);
  DAT_20001252 = (undefined2)(uVar2 >> 0xc);
  if (DAT_200011f8 == '\x01') {
    sVar6 = DAT_2000120e * (ushort)DAT_20001210 + (short)(uVar2 >> 0xc);
  }
  DAT_20003e0c._2_2_ = sVar6 * (ushort)DAT_200011f9;
  DAT_20003e00 = 0;
  DAT_20003dfc = DAT_2000125e;
  DAT_20003e10 = _DAT_20001264;
  _DAT_20001260 = CONCAT22(DAT_20001254,sVar6);
  DAT_20003e12._0_2_ = DAT_20001266;
  DAT_20003e12._2_2_ = DAT_20001268;
  DAT_20003e0c._0_2_ = DAT_20001254;
  DAT_20003dfd = DAT_2000126a;
  *DAT_20003e54 = DAT_2000126d;
  *DAT_20003e58 = DAT_2000126e;
  *DAT_20003e5c = DAT_2000126f;
  return;
switchD_0800bf0a_caseD_0:
  DAT_20001244 = '\x02';
  goto LAB_0800c3b6;
}



/* =========================================================================
 * 0x0800C490  rider_power_reset_state  [control]
 * size=18 bytes
 * ========================================================================= */

/* Clears rider-power accumulator counters [med] */

void rider_power_reset_state(void)

{
  DAT_2000127a = 0;
  g_bss_20001270._2_2_ = 0;
  return;
}



/* =========================================================================
 * 0x0800C4A2  rider_power_energy_tick_10ms  [control]
 * size=136 bytes
 * ========================================================================= */

/* 10ms rider power accumulator and energy/calorie counter */

void rider_power_energy_tick_10ms(void)

{
  ulonglong uVar1;
  uint uVar2;
  
  g_bss_20001270._0_2_ = DAT_2000155c;
  g_bss_20001270._2_2_ = g_bss_20001270._2_2_ + 1;
  if (g_bss_20001270._2_2_ == 100) {
    uVar1 = (ulonglong)DAT_20001274;
    DAT_20001278 = (undefined2)(DAT_20001274 / 100);
    DAT_20001274 = 0;
    uVar2 = (uint)(ushort)DAT_2000127a +
            (((uint)((int)(uVar1 * 0x51eb851f >> 0x20) << 0xb) >> 0x10) * 1000) / 0x3f0;
    DAT_2000127a._0_2_ = (ushort)uVar2;
    if (999 < (uVar2 & 0xffff)) {
      DAT_2000127a._0_2_ = (ushort)DAT_2000127a - 1000;
      DAT_2000127a._2_2_ = DAT_2000127a._2_2_ + 1;
    }
    g_bss_20001270._2_2_ = 0;
  }
  else {
    DAT_20001274 = DAT_2000155c + DAT_20001274;
  }
  *DAT_20003e40 = DAT_2000127a._2_2_;
  return;
}



/* =========================================================================
 * 0x0800C52A  rider_power_filter_reset  [control]
 * size=14 bytes
 * ========================================================================= */

/* Resets rider-power IIR filter [med] */

void rider_power_filter_reset(void)

{
  iir_filter_reset_inline(&DAT_200012b0);
  return;
}



/* =========================================================================
 * 0x0800C538  rider_power_load_params  [control]
 * size=154 bytes
 * ========================================================================= */

/* Loads rider-power gains/offsets params [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void rider_power_load_params(void)

{
  DAT_200012b4 = DAT_20003c64;
  DAT_20001294 = _DAT_20003c5e;
  DAT_200012b8 = DAT_20003c60._2_2_;
  DAT_200012bc = (int)DAT_20003c68._2_2_ << 0xc;
  DAT_200012c0 = (int)(short)DAT_20003c68 << 0xc;
  DAT_2000128c = DAT_20003c6c - DAT_20003dec;
  DAT_200012c4 = DAT_20003c68._2_2_;
  DAT_200012c6 = (short)DAT_20003c68;
  DAT_2000128e = DAT_20003c6c;
  DAT_20001290 = DAT_20003c6e;
  DAT_20001292 = DAT_20003c70;
  DAT_20001298 = DAT_20003d52;
  if ((((DAT_20003c6e < 1) || (DAT_2000128c <= DAT_20003c6e)) ||
      ((int)DAT_20003c68._2_2_ <= (int)(short)DAT_20003c68)) ||
     ((DAT_20003c6c < DAT_2000128c || (DAT_2000128c <= DAT_20003c70)))) {
    DAT_200012de = 1;
    DAT_20003e78 = DAT_20003e78 | 1;
  }
  else {
    DAT_200012de = 0;
    DAT_20003e78 = DAT_20003e78 & 0xfffe;
  }
  return;
}



/* =========================================================================
 * 0x0800C5D2  rider_power_tick_1ms  [control]
 * size=250 bytes
 * ========================================================================= */

/* Computes rider power from torque x cadence [med] */

void rider_power_tick_1ms(void)

{
  ushort *puVar1;
  short *psVar2;
  uint uVar3;
  
  puVar1 = &DAT_200015c2;
  if (DAT_20001244 == '\x06') {
    puVar1 = &DAT_200015c6;
  }
  g_bss_20001280._2_2_ = *puVar1;
  psVar2 = &DAT_2000128c;
  g_bss_20001280._0_1_ = DAT_20003e51;
  DAT_20001284 = DAT_20001162;
  DAT_20001286 = DAT_20003e24;
  DAT_20001288 = DAT_20003e26;
  if (DAT_20003e51 == '\x01') {
    psVar2 = &DAT_2000128e;
  }
  DAT_2000129a = *psVar2;
  uVar3 = (int)DAT_2000129a * (uint)g_bss_20001280._2_2_;
  DAT_2000129e = (short)(uVar3 / 100) - DAT_20001290;
  DAT_200012a4 = (short)(uVar3 / 100);
  if ((short)DAT_2000129e < 0) {
    DAT_2000129e = 0;
    DAT_200012a0 = DAT_200012a4;
  }
  else {
    DAT_200012a0 = DAT_20001290 + (short)((uint)DAT_2000129e * (uint)DAT_20001162 >> 0xc);
  }
  DAT_200012a2 = DAT_200012a4 - DAT_20001292;
  if ((short)DAT_200012a2 < 0) {
    DAT_200012a2 = 0;
  }
  else {
    uVar3 = ((int)((uint)DAT_200012a2 * (uint)DAT_20003e24 * 0x10) >> 0x10) * (uint)DAT_20003e26;
    DAT_200012a4 = DAT_20001292 + (short)(uVar3 >> 0xc);
    DAT_200012a6 = (undefined2)(uVar3 >> 0xc);
  }
  DAT_200012a8 = DAT_200012a0;
  if (DAT_200012a4 < DAT_200012a0) {
    DAT_200012a8 = DAT_200012a4;
  }
  DAT_2000129c = DAT_200012a8;
  DAT_20003bbc = DAT_200012a8;
  if (DAT_200012a8 < 0x65) {
    DAT_20003bbc = 100;
  }
  if (g_bss_20001280._2_2_ != 0) {
    return;
  }
  DAT_2000129c = 0;
  iir_filter_reset_inline(&DAT_200012b0);
  return;
}



/* =========================================================================
 * 0x0800C6CC  rider_power_derate_tick_1ms  [control]
 * size=134 bytes
 * ========================================================================= */

/* Slew-limits rider power output [med] */

void rider_power_derate_tick_1ms(void)

{
  short sVar1;
  uint uVar2;
  
  uVar2 = (int)DAT_2000129c * (uint)DAT_20003e08;
  DAT_200012aa = (short)(uVar2 >> 0xc);
  DAT_200012ac = (short)(uVar2 >> 0xc) - DAT_200012ae;
  sVar1 = DAT_200012aa;
  if ((short)DAT_20001294 < DAT_200012ac) {
    sVar1 = (short)DAT_20001294 + DAT_200012ae;
  }
  DAT_200012ae = sVar1;
  DAT_200012b0 = DAT_200012ae;
  if ((int)DAT_200012ae < (int)DAT_20001298) {
    DAT_200012b0 = DAT_20001298;
  }
  if ((int)DAT_2000129c <= (int)DAT_20001298) {
    DAT_200012b0 = DAT_200012ae;
  }
  DAT_200012b2 = DAT_20003b82._2_2_;
  DAT_2000128a = DAT_20003e08;
  foc_pi_step_d(&DAT_200012b0);
  if (DAT_200012d8 < 1) {
    DAT_200012d8 = 0;
  }
  DAT_200012dc = DAT_200012d8;
  return;
}



/* =========================================================================
 * 0x0800C752  derate_load_params  [control]
 * size=46 bytes
 * ========================================================================= */

/* Loads derating thresholds/pointers [med] */

void derate_load_params(void)

{
  DAT_200012fa = DAT_20003dd4;
  DAT_200012e4 = DAT_20003c48;
  DAT_200012e8 = DAT_20003c4c;
  DAT_200012ec = DAT_20003c54;
  DAT_200012f0 = DAT_20003c50;
  DAT_200012f4 = &DAT_20003c06;
  return;
}



/* =========================================================================
 * 0x0800C780  derate_tick_1s  [control]
 * size=134 bytes
 * ========================================================================= */

/* Updates derating state at 1s [med] */

void derate_tick_1s(void)

{
  byte bVar1;
  byte bVar2;
  
  if (DAT_200012fa == 0) {
    DAT_200012fc = 0;
  }
  else {
    g_bss_200012e0._0_1_ = *DAT_20003be0;
    g_bss_200012e0._1_1_ = *DAT_20003be4;
    if ((int)((uint)*DAT_200012f4 << 0x19) < 0) {
      g_bss_200012e0._2_1_ = 1;
      *DAT_200012e8 = '\x01';
    }
    else {
      g_bss_200012e0._2_1_ = *DAT_20003be8;
    }
    bVar2 = g_bss_200012e0._2_1_;
    if (g_bss_200012e0._2_1_ != 0) {
      bVar2 = 1;
    }
    bVar1 = g_bss_200012e0._1_1_;
    if (g_bss_200012e0._1_1_ != 0) {
      bVar1 = 1;
    }
    DAT_200012fe = bVar1 & bVar2;
    DAT_200012f8 = g_bss_200012e0._2_1_ + g_bss_200012e0._1_1_ * '\x02' +
                   (char)g_bss_200012e0 * '\x04';
    if ((DAT_200012f8 == '\a') && (*DAT_200012e8 == '\x01')) {
      DAT_200012fc = 0;
    }
    else {
      DAT_200012fc = 1;
    }
    sub_0800c806();
  }
  DAT_20003ba9 = DAT_200012fc;
  return;
}



/* =========================================================================
 * 0x0800C806  sub_0800c806  [control]
 * size=44 bytes
 * ========================================================================= */

void sub_0800c806(void)

{
  if (*DAT_200012e4 == '\0') {
    *DAT_200012f0 = 0xff;
    *DAT_200012ec = 0xff;
  }
  if ((int)((uint)*DAT_200012f4 << 0x1d) < 0) {
    DAT_200012fd = 0xff;
  }
  else {
    DAT_200012fd = *DAT_200012ec;
  }
  return;
}



/* =========================================================================
 * 0x0800C832  speed_derate_load_params  [control]
 * size=116 bytes
 * ========================================================================= */

/* Loads speed-derate table params [low] */

void speed_derate_load_params(void)

{
  ushort uVar1;
  ushort uVar2;
  
  DAT_20001324 = DAT_20003de6;
  DAT_20001325 = DAT_20003de7 + (byte)DAT_20003c5a;
  DAT_20001326 = DAT_20003d16 - DAT_20003de8;
  DAT_20001328 = DAT_20003d0e - DAT_20003dea;
  DAT_2000132a = 0x30a;
  uVar2 = DAT_20003e78 | 0x400;
  uVar1 = uVar2;
  if ((short)(DAT_20003d16 - DAT_20003de8) < DAT_20003d18) {
    uVar1 = DAT_20003e78 & 0xfbff;
  }
  if ((byte)(DAT_20003de7 + (byte)DAT_20003c5a) <= (byte)DAT_20003c5a) {
    uVar1 = uVar2;
  }
  if (DAT_20003d0e <= (short)(DAT_20003d0e - DAT_20003dea)) {
    uVar1 = uVar2;
  }
  DAT_20003e78 = uVar1;
  return;
}



/* =========================================================================
 * 0x0800C8A6  speed_derate_tick_1s  [control]
 * size=284 bytes
 * ========================================================================= */

/* Updates speed-derate outputs at 1s [med] */

void speed_derate_tick_1s(void)

{
  byte bVar1;
  int iVar2;
  int iVar3;
  
  g_bss_20001314._0_1_ = DAT_20003bd1;
  g_bss_20001314._1_1_ = *DAT_20003e60;
  g_bss_20001314._2_1_ = *DAT_20003e2c;
  DAT_20001318 = DAT_20003b7e;
  DAT_2000131a = DAT_20003b80;
  DAT_2000131c = DAT_20003e21;
  DAT_2000131d = DAT_20003e22;
  DAT_2000131e = DAT_20003bfa;
  DAT_20001320 = DAT_20003bb2;
  DAT_20001322 = (byte)(((uint)(byte)DAT_20003c06 << 0x1d) >> 0x1f);
  DAT_20001323 = DAT_20003e48;
  if (DAT_20003bb2 == 0 && DAT_20003bfa == 0) {
    if (DAT_2000132c < (byte)DAT_2000132a) {
      DAT_2000132c = DAT_2000132c + 1;
    }
    else {
      DAT_2000132e = 1;
    }
  }
  else {
    DAT_2000132c = 0;
    DAT_2000132e = 0;
  }
  if ((int)((uint)(byte)DAT_20003c06 << 0x1d) < 0) {
    if (DAT_2000132d < DAT_2000132a._1_1_) {
      DAT_2000132d = DAT_2000132d + 1;
    }
    else {
      DAT_2000132f = 1;
    }
  }
  else {
    DAT_2000132d = 0;
    DAT_2000132f = 0;
  }
  if ((((*DAT_20003e60 == '\0') && (DAT_20001324 == '\x01')) && (DAT_20003b7e < DAT_20001326)) &&
     ((DAT_20003b80 < DAT_20001328 && (DAT_20001325 < *DAT_20003e2c)))) {
    DAT_20001331 = '\x01';
  }
  else if (DAT_20003e21 == '\x01' || DAT_20003e22 == '\x01') {
    DAT_20001331 = '\0';
  }
  iVar2 = DAT_2000132e - 1;
  if (iVar2 != 0) {
    iVar2 = 1;
  }
  iVar3 = DAT_2000132f - 1;
  if (iVar3 != 0) {
    iVar3 = 1;
  }
  bVar1 = (byte)iVar2 & (byte)iVar3 & DAT_20003e48 == '\t';
  DAT_20001330 = bVar1 ^ 1;
  DAT_20001332 = bVar1 & (DAT_20001331 == '\x01' && DAT_20003bd1 == '\x01');
  DAT_20003e50 = DAT_20001331;
  DAT_20003e51 = DAT_20001332;
  return;
}



/* =========================================================================
 * 0x0800C9C2  sub_0800c9c2  [control]
 * size=108 bytes
 * ========================================================================= */

void sub_0800c9c2(void)

{
  uint uVar1;
  
  g_bss_20001334._0_2_ = (ushort)DAT_20003b82;
  DAT_20001338 = (short)DAT_20003bac;
  uVar1 = (uint)DAT_20003e06 *
          ((uint)((int)((ulonglong)((uint)(ushort)DAT_20003b82 * (uint)DAT_20001344) * 0x1b4e81b5 >>
                       0x20) << 7) >> 0x10);
  DAT_2000133a = (short)(uVar1 >> 0xc);
  uVar1 = (uint)((int)(short)DAT_20003bac << 0xc) / ((uVar1 * 0x10 >> 0x10) + 1);
  DAT_20001376 = (undefined2)uVar1;
  DAT_2000133c = DAT_20001376;
  if ((uVar1 & 0xffff) >> 0xc != 0) {
    DAT_20001376 = 0x1000;
  }
  if (DAT_2000133e == '\0') {
    DAT_20001376 = 0x1000;
  }
  return;
}



/* =========================================================================
 * 0x0800CA2E  sub_0800ca2e  [control]
 * size=14 bytes
 * ========================================================================= */

void sub_0800ca2e(void)

{
  iir_filter_reset_inline(&DAT_20001348);
  return;
}



/* =========================================================================
 * 0x0800CA3C  efficiency_load_params  [control]
 * size=72 bytes
 * ========================================================================= */

/* Loads efficiency calc params [med] */

void efficiency_load_params(void)

{
  DAT_2000134c = DAT_20003dda;
  DAT_20001350 = DAT_20003dd8;
  DAT_20001354 = 0x1000000;
  DAT_20001358 = 0;
  DAT_20001344 = DAT_20003dd6;
  DAT_2000135c = 0x1000;
  DAT_2000133e = DAT_20003dde._2_1_;
  DAT_2000133f = (undefined1)DAT_20003dde;
  DAT_20001340 = DAT_20003de2;
  return;
}



/* =========================================================================
 * 0x0800CA84  efficiency_tick_1ms  [control]
 * size=72 bytes
 * ========================================================================= */

/* Applies efficiency filter, writes limit [med] */

void efficiency_tick_1ms(void)

{
  DAT_20001348 = (undefined2)DAT_20001340;
  DAT_2000134a = DAT_20003b8a -
                 (short)((uint)DAT_20001340._2_2_ * (0x1000 - (uint)DAT_20001376) >> 0xc);
  foc_pi_step_d(&DAT_20001348);
  DAT_20001374 = DAT_20001370;
  DAT_20003e0a = DAT_20001370;
  if (DAT_2000133f != '\x01') {
    DAT_20003e0a = 0x1000;
  }
  return;
}



/* =========================================================================
 * 0x0800CACC  sub_0800cacc  [control]
 * size=2 bytes
 * ========================================================================= */

void sub_0800cacc(void)

{
  return;
}



/* =========================================================================
 * 0x0800CACE  assist_curve_load_params  [control]
 * size=190 bytes
 * ========================================================================= */

/* Derives assist-curve slopes from params [med] */

void assist_curve_load_params(void)

{
  ulonglong uVar1;
  ulonglong uVar2;
  uint uVar3;
  int iVar4;
  
  DAT_2000138e = DAT_20003c90;
  uVar1 = ((ulonglong)DAT_20003c93 * 0x1000) / 100;
  uVar3 = (uint)uVar1;
  uVar2 = ((ulonglong)DAT_20003c92 * 0x1000) / 100;
  iVar4 = (uVar3 - (int)(((ulonglong)DAT_20003c92 * 0x1000) / 100)) * 0x1000;
  DAT_2000139e = DAT_20003c98;
  DAT_20001396 = (short)((uint)(iVar4 / (int)((uint)DAT_20003c96 - (uint)DAT_20003c94)) >> 0xc);
  DAT_2000138f = DAT_20003c91;
  DAT_2000139a = DAT_20003c94;
  DAT_2000139c = DAT_20003c96;
  DAT_200013a0 = DAT_20003c9a;
  DAT_20001392 = (short)uVar2;
  DAT_20001394 = (short)uVar1;
  DAT_20001398 = (short)((uint)(iVar4 / (int)((uint)DAT_20003c9a - (uint)DAT_20003c98)) >> 0xc);
  if (((((uint)DAT_20003c9a < (uint)DAT_20003c98) || ((uint)DAT_20003c96 < (uint)DAT_20003c94)) ||
      (0x77 < DAT_20003c91 - 1)) || (uVar3 < (uint)uVar2)) {
    DAT_200013a7 = 1;
    DAT_20003e78 = DAT_20003e78 | 4;
  }
  else {
    DAT_200013a7 = 0;
    DAT_20003e78 = DAT_20003e78 & 0xfffb;
  }
  return;
}



/* =========================================================================
 * 0x0800CB8C  integral_overload_guard_tick_100ms  [control]
 * size=336 bytes
 * ========================================================================= */

/* Integral overload + derating guard, error 0x18 [high] */

void integral_overload_guard_tick_100ms(void)

{
  short sVar1;
  int iVar2;
  uint uVar3;
  int iVar4;
  
  iVar2 = (int)DAT_20003b80;
  g_bss_2000137c._0_2_ = DAT_20003b80;
  g_bss_2000137c._2_2_ = DAT_20003b7e;
  DAT_20001380 = DAT_20003dfc;
  DAT_2000138d = DAT_20003b98;
  DAT_20001386 = DAT_20003e0c._2_2_;
  DAT_20001388 = (ushort)DAT_20003e0c;
  DAT_2000138a = DAT_20003e06;
  DAT_20001382 = DAT_20003b96;
  DAT_20001384 = DAT_2000155e;
  DAT_2000138c = g_main_state_ctx[0x17];
  if (DAT_2000138e == '\0') {
    DAT_200013a6 = 0;
    return;
  }
  uVar3 = (uint)DAT_2000139a;
  iVar4 = (int)DAT_20003b7e;
  if (((((int)uVar3 <= iVar2) || (DAT_200013a4 = DAT_20001394, (int)(uint)DAT_2000139e <= iVar4)) &&
      (DAT_200013a4 = DAT_20001392, iVar2 <= (int)(uint)DAT_2000139c)) &&
     (iVar4 <= (int)(uint)DAT_200013a0)) {
    if ((((int)uVar3 < iVar2) && (iVar4 < (int)(uint)DAT_2000139e)) ||
       (((int)uVar3 <= iVar2 || (iVar4 <= (int)(uint)DAT_2000139e)))) {
      sVar1 = (DAT_20003b80 - DAT_2000139a) * DAT_20001396;
    }
    else {
      sVar1 = DAT_20001398 * (DAT_20003b7e - DAT_2000139e);
    }
    DAT_200013a4 = 0x1000 - sVar1;
  }
  uVar3 = (uint)DAT_2000138f * (int)DAT_200013a4 >> 0xc;
  if (((DAT_20003dfc - 1 < 3) && (99 < DAT_20003e0c._2_2_ || 0x31 < (ushort)DAT_20003e0c)) &&
     (0xff < DAT_20003e06)) {
    DAT_200013a2 = 1;
    if (DAT_20003b98 == '\0') {
      DAT_200013a3 = DAT_200013a3 + 1;
      if ((uVar3 & 0xff) < (uint)DAT_200013a3) {
        DAT_200013a6 = 1;
      }
      goto LAB_0800ccb6;
    }
  }
  else {
    DAT_200013a2 = 0;
  }
  DAT_200013a3 = 0;
LAB_0800ccb6:
  DAT_20003e04 = DAT_2000155e == 0 && DAT_20003b96 == 0;
  if (DAT_2000155e == 0 && DAT_20003b96 == 0) {
    DAT_20003e04 = g_main_state_ctx[0x17] == '\0';
  }
  if ((bool)DAT_20003e04) {
    DAT_200013a3 = 0;
    DAT_200013a6 = 0;
  }
  DAT_20001390 = (char)uVar3;
  return;
}



/* =========================================================================
 * 0x0800CCDC  ctrl_context_init_pointers  [control]
 * size=658 bytes
 * ========================================================================= */

/* Initializes ctrl-context pointer table [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void ctrl_context_init_pointers(void)

{
  DAT_20003bd4 = &DAT_20004183;
  DAT_20003bdc = &DAT_200040a0;
  DAT_20003bec = &DAT_200040d4;
  DAT_20003bf0 = &DAT_200040d6;
  DAT_20003bf4 = &DAT_200040d7;
  DAT_20003e74 = &DAT_200040ca;
  DAT_20003e2c = &DAT_20004098;
  DAT_20003e30 = &DAT_2000409b;
  DAT_20003e34 = &DAT_2000409c;
  DAT_20003e38 = &DAT_2000409e;
  DAT_20003e3c = &DAT_200040a8;
  DAT_20003e40 = &DAT_200040aa;
  DAT_20003e44 = &DAT_200040ac;
  DAT_20003e4c = &DAT_200040b7;
  DAT_20003e54 = &DAT_20004107;
  DAT_20003e58 = &DAT_20004108;
  DAT_20003e5c = &DAT_20004109;
  DAT_20003e60 = &DAT_200040c5;
  DAT_20003e64 = &DAT_200040c6;
  DAT_20003e68 = &DAT_200040c7;
  DAT_20003e6c = &DAT_200040c8;
  DAT_20003e70 = &DAT_200040c9;
  DAT_20003be0 = 0x200040f2;
  DAT_20003be4 = &DAT_200040f6;
  DAT_20003be8 = &DAT_200040f7;
  DAT_20003e0c = 0x1f401cc;
  DAT_20003dfc = 0;
  DAT_20003e00 = 0;
  DAT_20003e10 = 2000;
  DAT_20003e19 = 0;
  DAT_20003e12 = 0;
  DAT_20003e16 = 0;
  DAT_200011c0 = 0;
  DAT_20003c34 = &DAT_200063cd;
  DAT_20001178 = DAT_20003c08;
  DAT_2000117c = DAT_20003c0c;
  DAT_20001180 = DAT_20003c10;
  DAT_20001184 = DAT_20003c14;
  DAT_20001188 = DAT_20003c18;
  DAT_200011b0 = DAT_20003c44;
  DAT_20001190 = DAT_20003c1c;
  DAT_20001194 = DAT_20003c20;
  DAT_20001198 = DAT_20003c24;
  DAT_2000119c = DAT_20003c28;
  DAT_200011a0 = DAT_20003c2c;
  DAT_200011a4 = DAT_20003c30;
  DAT_200011a8 = DAT_20003c38;
  DAT_200011ac = DAT_20003c3c;
  param_dirty_snapshot_copy();
  fault_aggregator_reset();
  DAT_200011ec = DAT_200011b0;
  DAT_20003ed8 = &DAT_200011c0;
  DAT_20003edc = DAT_200011b0;
  DAT_20003bbe = DAT_20008c0a;
  DAT_20003bc0 = DAT_20008c6c;
  DAT_20003e88 = DAT_20008bd8;
  DAT_20003e8c = DAT_20008bdc;
  DAT_20003e90 = DAT_20008be0;
  DAT_20003e94 = &DAT_20008cb4;
  _DAT_20003e9c = _DAT_20008c14;
  DAT_20003e9e = DAT_20008c16;
  _DAT_20003ea0 = _DAT_20008c18;
  DAT_20003ea2 = DAT_20008c1a;
  DAT_20003ea6 = DAT_20008c1e;
  DAT_20003eaa = DAT_20008c22;
  DAT_20003eae = DAT_20008c28;
  DAT_20003eb2 = DAT_20008c2c;
  DAT_20003eb4 = DAT_20008c30;
  DAT_20003eb6 = DAT_20008c2e;
  DAT_20003eb8 = DAT_20008c46;
  DAT_20003e98 = &DAT_20008cb8;
  DAT_20003eba = DAT_20008c26;
  DAT_20003ebc = DAT_20008c34;
  DAT_20003ec0 = DAT_20008c38;
  DAT_20003ec4 = DAT_20008c3c;
  DAT_20003ecc = DAT_20008c44;
  _DAT_20003ece = _DAT_20008c4a;
  DAT_20003ed0 = DAT_20008c4c;
  DAT_20003ec8 = DAT_20008c40;
  _DAT_20003ed2 = _DAT_20008c4e;
  DAT_20003ed4 = DAT_20008c50;
  motor_arbiter_reset_state();
  pas_ramp_load_params();
  battery_soc_reset_state();
  DAT_20003c48 = &DAT_200040d3;
  DAT_20003c4c = &DAT_200040f1;
  DAT_20003c50 = &DAT_200040f5;
  DAT_20003c54 = &DAT_2000412e;
  DAT_20003ee4 = &DAT_200012fe;
  DAT_20003ee8 = &DAT_200012fd;
  return;
}



/* =========================================================================
 * 0x0800CF6E  pas_ramp_load_params  [control]
 * size=138 bytes
 * ========================================================================= */

/* Loads PAS soft-start ramp params [med] */

void pas_ramp_load_params(void)

{
  uint uVar1;
  
  DAT_200013b4 = DAT_20003bc0;
  DAT_20001460 = *DAT_20003e94 + 800;
  uVar1 = (DAT_20003bc0 * (uint)DAT_20003bbe + 2000000) / (DAT_20003bc0 + 800U);
  DAT_20001464 = *DAT_20003e98 + 1000;
  DAT_2000141b = 0;
  DAT_200013b8 = DAT_20003e94;
  DAT_200013bc = DAT_20003e98;
  DAT_20001430 = (undefined2)((DAT_20001460 * 0x400) / DAT_20001464);
  DAT_2000144c = DAT_20001430;
  DAT_2000142c = DAT_20001430;
  DAT_20001432 = (short)uVar1;
  DAT_20001434 = (short)(((ulonglong)(DAT_20001464 * (uVar1 & 0xffff)) / (ulonglong)DAT_20001460) /
                        10);
  return;
}



/* =========================================================================
 * 0x0800CFF8  pas_ramp_load_params_full  [control]
 * size=392 bytes
 * ========================================================================= */

/* Loads PAS target/slew params, calls ramp loader [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void pas_ramp_load_params_full(void)

{
  byte bVar1;
  longlong lVar2;
  short sVar3;
  ushort uVar4;
  undefined4 *puVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  short sVar9;
  undefined2 uVar10;
  int iVar11;
  ushort uVar12;
  uint uVar13;
  
  puVar5 = DAT_200013bc;
  _DAT_200013da = 0x663000;
  DAT_200013d6 = DAT_20003c58 / 100;
  uVar6 = (uint)DAT_20001434;
  DAT_20001424 = DAT_20008c68;
  DAT_20001428 = DAT_20008c68;
  if ((uVar6 < 0x32) || (iVar7 = (int)DAT_20003c6c, iVar7 + 300 < (int)uVar6)) {
    *DAT_200013b8 = 0;
    *puVar5 = 0;
    pas_ramp_load_params();
    iVar7 = (int)DAT_20003c6c;
    uVar6 = (uint)DAT_20001434;
  }
  uVar12 = 0x7fff;
  iVar8 = 0;
  do {
    iVar11 = ((int)((ulonglong)(iVar7 * (uint)(ushort)(&DAT_20003ca8)[iVar8]) * 0x51eb851f >> 0x20)
             << 0xb) >> 0x10;
    if ((int)uVar6 < iVar11) {
      sVar9 = (short)uVar6 + (short)(iVar11 - uVar6 >> 3);
    }
    else {
      sVar9 = (short)((iVar7 * (uint)(ushort)(&DAT_20003ca8)[iVar8]) / 100);
    }
    sVar3 = (short)uVar6 - sVar9;
    uVar4 = sVar3 >> 0xf;
    uVar4 = sVar3 + uVar4 ^ uVar4;
    (&DAT_20001436)[iVar8] = sVar9;
    if ((short)uVar4 <= (short)uVar12) {
      DAT_2000141c = (byte)iVar8;
      uVar12 = uVar4;
    }
    iVar8 = iVar8 + 1;
  } while (iVar8 != 10);
  iVar7 = 0;
  do {
    uVar6 = (uVar6 << 10) / (uint)(ushort)(&DAT_20001436)[iVar7];
    uVar13 = uVar6 & 0xffff;
    (&DAT_200013f2)[iVar7] = (short)uVar6;
    if (uVar13 >> 10 < 0x1f) {
      if (uVar13 < 0x67) {
        uVar10 = 0x66;
        goto LAB_0800d0f2;
      }
    }
    else {
      uVar10 = 0x7c00;
LAB_0800d0f2:
      (&DAT_200013f2)[iVar7] = uVar10;
    }
    bVar1 = (&DAT_20003c9d)[iVar7];
    lVar2 = (longlong)
            (int)((uint)(ushort)(&DAT_20003d7c)[DAT_2000141c] - (uint)(ushort)(&DAT_20003d7c)[iVar7]
                 ) * 0x66666667;
    uVar10 = (undefined2)(((ulonglong)bVar1 * 0x400) / 100);
    (&DAT_200013de)[iVar7] = (short)(uint)((ulonglong)lVar2 >> 0x22) - (short)(lVar2 >> 0x3f);
    if (bVar1 < 0xb) {
      uVar10 = 0x66;
    }
    (&DAT_200013c2)[iVar7] = uVar10;
    if (iVar7 == 9) {
      DAT_20001406 = 0x2134ffff;
      DAT_2000140a = 0x1e142008;
      DAT_2000140e = 0x1a901c20;
      DAT_20001412 = 0x17701900;
      DAT_20001416 = 0x13ec1644;
      DAT_200013c0 = DAT_20003c9c;
      return;
    }
    uVar6 = (uint)DAT_20001434;
    iVar7 = iVar7 + 1;
  } while( true );
}



/* =========================================================================
 * 0x0800D182  pas_torque_fusion_tick_100ms  [control]
 * size=686 bytes
 * ========================================================================= */

/* Fuses PAS/torque assist at 100ms [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void pas_torque_fusion_tick_100ms(void)

{
  ulonglong uVar1;
  ushort uVar2;
  int *piVar3;
  byte bVar4;
  char cVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  uint uVar9;
  uint uVar10;
  
  cVar5 = DAT_20003e49;
  bVar4 = DAT_20003e48;
  uVar2 = DAT_2000115e;
  uVar1 = ((ulonglong)DAT_20003c58 * 0x1000) / 10000;
  uVar7 = DAT_20003c58 / 100;
  uVar10 = (uint)DAT_20001160;
  uVar9 = (uint)DAT_2000115e;
  g_bss_200013a8._2_1_ = DAT_20001160;
  g_bss_200013a8._0_1_ = DAT_20003e48;
  g_bss_200013a8._1_1_ = DAT_20003e49;
  DAT_200013b0 = DAT_20008c68;
  DAT_200013ac = DAT_2000115e;
  DAT_20001468 = (undefined2)uVar1;
  DAT_200013d6 = (undefined2)uVar7;
  if ((DAT_20001420 == 0) && (10 < DAT_2000141e)) {
    DAT_2000141e = '\0';
    DAT_20001420 = DAT_2000115e;
  }
  else {
    DAT_2000141e = DAT_2000141e + 1;
  }
  if (DAT_2000141a - uVar10 == 1) {
    if ((DAT_2000141b == '\x01') &&
       (uVar6 = DAT_20008c68 - DAT_20001428, 0xffff < (int)(uVar6 * 0x10000))) {
      DAT_20001458 = uVar6 & 0xffff;
      DAT_2000144c = (ushort)((uVar6 * 0x400 & 0x3fffc00) / uVar7);
      DAT_2000145c = uVar7;
    }
    DAT_2000141b = '\x01';
    DAT_20001428 = DAT_20008c68;
  }
  DAT_2000141a = DAT_20001160;
  if ((0x640000 < (DAT_20008c68 - DAT_20001428) * 0x10000) &&
     (DAT_20001454 = (DAT_20008c68 - DAT_20001428 & 0xffffU) + DAT_20001458, DAT_2000145c != 0)) {
    DAT_2000144c = (ushort)((uint)(DAT_20001454 * 0x400) / DAT_2000145c);
  }
  uVar7 = DAT_20008c68 - DAT_20001424;
  DAT_2000144e = (undefined2)uVar7;
  if (0x640000 < (int)(uVar7 * 0x10000)) {
    *DAT_200013b8 = *DAT_200013b8 + (uVar7 & 0xffff);
    DAT_20001450 = DAT_20001420 - uVar2;
    DAT_20001460 = DAT_20001460 + (uVar7 & 0xffff);
    if (0 < (short)DAT_20001450) {
      uVar7 = (uint)DAT_20001450;
      *DAT_200013bc = *DAT_200013bc + uVar7;
      DAT_20001464 = DAT_20001464 + uVar7;
    }
    DAT_20001430 = (ushort)((uint)(DAT_20001460 << 10) / DAT_20001464);
    DAT_20001424 = DAT_200013b0;
    DAT_20001420 = uVar2;
  }
  piVar3 = DAT_200013bc;
  uVar7 = (uint)DAT_20001430 * 0x5f + (uint)DAT_2000144c * 5;
  uVar6 = uVar7 / 100;
  DAT_2000142c = (undefined2)uVar6;
  DAT_2000142e = DAT_2000142c;
  if (((uint)_DAT_200013da <= uVar7 / 100) || (uVar6 <= DAT_200013dc)) {
    *DAT_200013b8 = 0;
    *piVar3 = 0;
    uVar6 = 0x333;
    DAT_20001460 = 800;
    DAT_20001464 = 1000;
    DAT_20001430 = 0x333;
    DAT_2000142c = 0x333;
  }
  if (cVar5 == '\x05') {
    iVar8 = 2;
  }
  else if (cVar5 == '\x03') {
    iVar8 = 3;
  }
  else {
    iVar8 = 1;
  }
  DAT_2000141d = (undefined1)iVar8;
  if ((uint)DAT_20001434 < (uint)(ushort)(&DAT_20001436)[iVar8]) {
    DAT_2000144a = (ushort)(((uint)(ushort)(&DAT_20001436)[iVar8] << 10) / (uint)DAT_20001434);
  }
  else {
    DAT_2000144a = 0x400;
  }
  if ((char)bVar4 < '\x01') {
    DAT_2000146a = 0xffff;
    DAT_2000146c = 0xffff;
  }
  else {
    uVar7 = (uint)bVar4;
    if ((ushort)(&DAT_200013f2)[uVar7] == 0) {
      DAT_2000146a = 0xffff;
    }
    else {
      uVar9 = (uint)(ushort)(&DAT_200013de)[uVar7] +
              ((uint)(ushort)(&DAT_200013c2)[uVar7] *
               ((uint)(ushort)(&DAT_200013f2)[uVar7] *
                ((uVar6 * uVar9 * 0x40 >> 0x10) * (uint)DAT_2000144a >> 10 & 0xffff) * 0x40 >> 0x10)
              >> 10);
      DAT_2000146a = (undefined2)uVar9;
      if (0x7ffe < (uVar9 & 0xffff)) {
        DAT_2000146a = 0;
      }
    }
    DAT_2000146c = (undefined2)
                   ((((uint)((int)((ulonglong)(*(ushort *)((int)&DAT_20001406 + uVar7 * 2) * uVar10)
                                   * 0x51eb851f >> 0x20) << 0xb) >> 0x10) *
                     (uint)(ushort)(&DAT_200013c2)[uVar7] * 0x40 >> 0x10) * (int)uVar1 >> 0xc);
  }
  DAT_2000146e = DAT_2000146a;
  if (DAT_200013c0 == '\0') {
    DAT_2000146e = DAT_2000146c;
  }
  *DAT_20003e38 = DAT_2000146e;
  return;
}



/* =========================================================================
 * 0x0800D430  model_dispatch_tick_1ms  [control]
 * size=528 bytes
 * ========================================================================= */

/* Dispatches model code to default writers [high] */

void model_dispatch_tick_1ms(void)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  
  if (2 < DAT_200011b5) {
    if (DAT_200011b5 != 3) {
      if (DAT_200011b5 != 0xff) {
        return;
      }
      DAT_20004145 = 0;
      DAT_200011b5 = 0;
      return;
    }
    if (DAT_20004145 < 0x1305) {
      if (DAT_20004145 < 0xc06) {
        if (DAT_20004145 != 0x1bf) {
          if (DAT_20004145 != 0x211) {
            DAT_200011b5 = 0xff;
            DAT_20004162 = 0;
            return;
          }
          DAT_2000118d = DAT_2000118d + '\x01';
          DAT_200011b5 = 0xff;
          DAT_20004162 = 0;
          return;
        }
      }
      else {
        if (DAT_20004145 == 0xc06) goto LAB_0800d5a8;
        if (DAT_20004145 == 0x1208) goto LAB_0800d5b0;
        if (DAT_20004145 != 0x1301) {
          DAT_200011b5 = 0xff;
          DAT_20004162 = 0;
          return;
        }
      }
      DAT_2000118e = DAT_2000118e + '\x01';
      DAT_200011b5 = 0xff;
      DAT_20004162 = 0;
      return;
    }
    if (DAT_20004145 < 0x2909) {
      if (DAT_20004145 != 0x1305) {
        if (DAT_20004145 != 0x2816) {
          DAT_200011b5 = 0xff;
          DAT_20004162 = 0;
          return;
        }
LAB_0800d5a8:
        DAT_2000118f = DAT_2000118f + '\x01';
        DAT_200011b5 = 0xff;
        DAT_20004162 = 0;
        return;
      }
    }
    else if (DAT_20004145 != 0x9710) {
      if (DAT_20004145 == 0x8207) goto LAB_0800d5a8;
      if (DAT_20004145 != 0x2909) {
        DAT_200011b5 = 0xff;
        DAT_20004162 = 0;
        return;
      }
    }
LAB_0800d5b0:
    DAT_2000118c = DAT_2000118c + '\x01';
    *DAT_200011a0 = *DAT_200011a0 + '\x01';
    DAT_20004162 = 0;
    DAT_200011b5 = 0xff;
    return;
  }
  if (DAT_200011b5 == 0) {
    if (DAT_20004145 != 0) {
      DAT_200011b5 = 2;
      return;
    }
    return;
  }
  if (DAT_200011b5 != 2) {
    return;
  }
  DAT_200011b5 = 3;
  if (DAT_20004145 < 0x1305) {
    if (DAT_20004145 < 0xc06) {
      if (DAT_20004145 == 0x1bf) {
        profile2_default_writer(3);
        return;
      }
      if (DAT_20004145 == 0x211) {
        param_profile_write_variant(3);
        return;
      }
      DAT_200011b5 = 0xff;
      return;
    }
    if (DAT_20004145 == 0xc06) {
      profile1_default_writer(3);
      return;
    }
    if (DAT_20004145 == 0x1208) {
      puVar1 = &DAT_20004b97;
      goto LAB_0800d5f2;
    }
    if (DAT_20004145 != 0x1301) {
      DAT_200011b5 = 0xff;
      return;
    }
    puVar2 = &DAT_200050a5;
    puVar1 = &DAT_20004b97;
  }
  else {
    if (0x2908 < DAT_20004145) {
      if (DAT_20004145 == 0x2909) {
        puVar1 = &DAT_200050a5;
      }
      else {
        if (DAT_20004145 == 0x8207) {
          puVar2 = &DAT_200050a5;
          puVar1 = &DAT_20004689;
          goto LAB_0800d634;
        }
        if (DAT_20004145 != 0x9710) {
          DAT_200011b5 = 0xff;
          return;
        }
        puVar1 = &DAT_20004689;
      }
LAB_0800d5f2:
      memcpy(&DAT_2000417b,puVar1,0x50e);
      memcpy(&DAT_200055b3,puVar1,0x50e);
      return;
    }
    if (DAT_20004145 == 0x1305) {
      profile0_default_writer(3);
      puVar1 = (undefined2 *)&DAT_200055b3;
      puVar2 = &DAT_2000417b;
    }
    else {
      if (DAT_20004145 != 0x2816) {
        DAT_200011b5 = 0xff;
        return;
      }
      puVar1 = &DAT_20004689;
      puVar2 = &DAT_20004b97;
    }
  }
LAB_0800d634:
  memcpy(puVar1,puVar2,0x50e);
  return;
}



/* =========================================================================
 * 0x0800D640  pas_assist_load_params  [control]
 * size=460 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Load PAS start degree/edges, start torque override (param*50), per-level soft-start ramp rates,
   and assist ratios into g_pas_assist_ctx */

void pas_assist_load_params(void)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  
  DAT_20001518 = 0;
  DAT_20001490 = 1;
  if ((DAT_20003cfc != '\0') && (DAT_20003cfc != '\x03')) {
    if (DAT_20003cfc == '\x02') {
      DAT_20001490 = 0;
      return;
    }
    DAT_20001490 = 2;
  }
  DAT_20001496 = DAT_20003d66;
  if (DAT_20003d66 < 3) {
    DAT_20001496 = 2;
  }
  DAT_20001491 = DAT_20003d36;
  DAT_20001514 = rodata_0802b11a;
  DAT_20001494 = DAT_20003d6a * 0x32;
  DAT_20001510 = 6;
  _DAT_200014ea = _DAT_20003dc4;
  DAT_200014de = DAT_20003dc0;
  _DAT_200014f0 = _DAT_20003dca;
  uVar1 = (uint)(ushort)DAT_20003d6e;
  DAT_20001492 = DAT_20003dce;
  DAT_200014e8 = DAT_20003dc2;
  DAT_200014ee = DAT_20003dc8;
  uVar4 = (uint)DAT_20003d6c;
  DAT_200014e0 = DAT_20003d6c;
  DAT_200014e2 = (ushort)DAT_20003d6e;
  DAT_200014e4 = DAT_20003df2;
  DAT_200014e6 = DAT_20003d6e._2_2_;
  if ((((0x1000 < uVar1) || (uVar4 < 10)) || (uVar1 < uVar4)) || (DAT_20003df2 < 10)) {
    DAT_20001561 = 1;
    DAT_20003e78 = DAT_20003e78 | 0x200;
  }
  uVar4 = (int)(uVar1 - uVar4) / 7;
  uVar5 = (uint)DAT_20003d68;
  iVar2 = 0;
  do {
    uVar6 = (uint)(byte)(&DAT_20003d72)[iVar2];
    uVar7 = uVar6;
    if (7 < uVar6) {
      uVar7 = 8;
    }
    if (uVar6 == 0) {
      uVar7 = 1;
    }
    (&DAT_20001498)[iVar2] = (short)(0xa000 / ((uVar1 + uVar4) - (uVar4 & 0xffff) * uVar7 & 0xffff))
    ;
    DAT_200014ae = -(short)(0xa000 / DAT_200014e6);
    iVar3 = iVar2 + 1;
    (&DAT_200014b0)[iVar2] = (&DAT_20003d7c)[iVar2];
    (&DAT_200014c8)[iVar2] = (&DAT_20003d94)[iVar2];
    (&DAT_200014f8)[iVar2] = (short)((uVar5 * (ushort)(&DAT_20003dac)[iVar2]) / 5);
    iVar2 = iVar3;
  } while (iVar3 != 10);
  DAT_200014c6 = (undefined1)DAT_20003d90;
  DAT_200014f4 = DAT_20003da8;
  DAT_200014f6 = DAT_20003daa;
  DAT_2000150c = DAT_20003dd0;
  DAT_200014c4 = DAT_20003d8c._2_2_ + DAT_20003dee;
  DAT_200014c7 = (undefined1)DAT_20003d92;
  DAT_2000150e = DAT_20003dd2;
  DAT_200014ac = (short)(0xa000 / DAT_200014e4);
  DAT_200014dc = DAT_20003df0;
  return;
}



/* =========================================================================
 * 0x0800D80C  pas_assist_tick_10ms  [control]
 * size=1390 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* 10ms PAS/torque assist engine: angle/torque start gate, rider power calc, assist ratio,
   soft-start slew ramp, 850ms post-throttle/walk blanking */

void pas_assist_tick_10ms(void)

{
  undefined2 uVar1;
  uint uVar2;
  ushort uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  ushort *puVar8;
  uint uVar9;
  uint uVar10;
  ushort uVar11;
  bool bVar12;
  
  if (DAT_20001490 == '\0') {
    return;
  }
  uVar2 = (uint)(char)DAT_20003e48;
  g_pas_assist_ctx._0_1_ = DAT_20003e48;
  g_pas_assist_ctx._2_2_ = (undefined2)DAT_20003b82;
  _DAT_20001488 = CONCAT11(DAT_20003b9c & DAT_2000150e,DAT_20003dfd);
  DAT_20001474 = DAT_20003bba;
  DAT_20001476 = *DAT_20003bdc;
  uVar9 = (uint)DAT_20001476;
  DAT_2000147e = DAT_20003bfc;
  g_pas_assist_ctx._1_1_ = DAT_20003e49;
  DAT_20001478 = DAT_20003bb8;
  DAT_2000147c = DAT_20003bfa;
  DAT_20001484 = DAT_20003b94;
  DAT_2000148c = DAT_20003b94;
  if (DAT_20003b94 < DAT_2000150c) {
    DAT_2000148c = DAT_2000150c;
  }
  DAT_20001482 = DAT_20003b92;
  uVar10 = (uint)(short)DAT_20003bfa;
  DAT_20001480 = DAT_20003b90;
  DAT_20001486 = DAT_20003bfe;
  DAT_2000148a = DAT_20003e51;
  if (DAT_20001490 == '\x01') {
    uVar5 = (uint)DAT_20001750;
    DAT_20001487 = DAT_20003e03;
  }
  else {
    if ((int)uVar10 < 1) {
      uVar5 = 0;
    }
    else if (DAT_200014ec < uVar9) {
      if ((int)(DAT_20003bba - 500) < (int)uVar9) {
        uVar5 = (uint)DAT_200014f2;
      }
      else {
        uVar5 = (uint)_DAT_200014f0;
      }
    }
    else {
      uVar5 = (uint)DAT_200014ee;
    }
    DAT_20001487 = '\0';
  }
  DAT_2000147a = (short)uVar5;
  DAT_20001530 = DAT_20001494;
  DAT_2000152e = (ushort)DAT_20001496;
  if ((int)uVar10 < 0) {
    _DAT_2000151a = (uint)DAT_2000151c;
  }
  else {
    DAT_2000152c = (ushort)(uVar10 << 3);
    if (uVar10 == 0) {
      DAT_2000152c = 0x28;
    }
    uVar4 = uVar5;
    if ((_DAT_2000151a & 0xffff) < uVar5) {
LAB_0800d96e:
      _DAT_2000151a = uVar4;
      _DAT_2000151a = CONCAT22(DAT_20003bfc,DAT_2000151a);
      uVar1 = (undefined2)uVar5;
      _DAT_2000151e = CONCAT22(DAT_20001476,uVar1);
      DAT_20001522 = 0;
      _DAT_20001526 = CONCAT22(uVar1,uVar1);
      uVar6 = uVar5;
    }
    else {
      uVar6 = ((uint)DAT_2000152c * (_DAT_2000151a & 0xffff)) / (DAT_2000152c | 1);
      bVar12 = uVar5 != 0;
      _DAT_2000151a = CONCAT22(DAT_2000151c,(short)uVar6);
      uVar5 = uVar6;
      uVar4 = _DAT_2000151a;
      if (bVar12) goto LAB_0800d96e;
      if (DAT_20003bfe == '\x01') {
        DAT_20001522 = DAT_20003bfc - DAT_2000151c;
      }
      else {
        uVar6 = 0;
        _DAT_20001526 = 0;
        _DAT_2000151a = 0;
        _DAT_2000151e = 0;
        DAT_20001522 = 0;
      }
      puVar8 = &DAT_200014f8;
      if ((0 < (int)uVar2) && (DAT_200014f6 < DAT_20001520)) {
        puVar8 = &DAT_200014f8 + uVar2;
      }
      DAT_20001524 = *puVar8;
      uVar5 = 0;
      if (((uint)DAT_20001522 < (uint)DAT_20001524) && (DAT_20001526 != 0)) {
        uVar5 = (_DAT_2000151e & 0xffff) -
                ((_DAT_2000151e & 0xffff) * (uint)DAT_20001522) / (uint)DAT_20001524;
      }
      uVar4 = 0;
      if (((uint)DAT_20003b92 < (uint)DAT_20003b90) && (DAT_20001528 != 0)) {
        uVar4 = (_DAT_2000151e & 0xffff) -
                ((_DAT_2000151e & 0xffff) * (uint)DAT_20003b92) / (uint)DAT_20003b90;
      }
      _DAT_20001526 = CONCAT22((short)uVar4,(short)uVar5);
      uVar7 = uVar4;
      if (DAT_200014f4 == '\0') {
        uVar7 = uVar5;
      }
      if ((uVar5 & 0xffff) < (uVar4 & 0xffff)) {
        uVar7 = uVar5;
      }
      DAT_2000152a = (undefined2)uVar7;
      if ((uVar7 & 0xffff) < (uVar6 & 0xffff)) {
        _DAT_2000151a = CONCAT22(DAT_2000151c,DAT_2000152a);
        uVar6 = uVar7;
      }
    }
    if ((DAT_20003bfc < DAT_20001496) && ((uVar6 & 0xffff) < (uint)DAT_20001494)) {
      if ((DAT_20003bfe == '\0') || (DAT_20001487 == '\x01')) {
        uVar3 = 0;
        goto LAB_0800d9cc;
      }
      uVar3 = _DAT_20001532;
    }
    else {
      if ((int)uVar10 < 0x15) {
        uVar10 = (uVar6 & 0xffff) * 700;
      }
      else {
        uVar10 = (uVar6 & 0xffff) * (uint)DAT_20003bfa * 0x23;
      }
      uVar3 = (ushort)(uVar10 / 10000);
LAB_0800d9cc:
      _DAT_20001532 = (uint)uVar3;
    }
    uVar5 = ((uint)uVar3 * 0x27d) / 1000;
    DAT_20001538 = DAT_20003e49 + (char)(DAT_20003e49 + 1 >> 1);
    uVar10 = (uint)DAT_20003e48;
    _DAT_20001532 = CONCAT22((short)uVar5,_DAT_20001532);
    if ('\a' < (char)DAT_20001538) {
      DAT_20001538 = 8;
    }
    if ((DAT_200014e8 == '\x01') && (uVar10 == DAT_20001538)) {
      uVar7 = (uint)DAT_200014b0;
      uVar6 = ((uint)DAT_200014de * 100) / uVar7;
      DAT_2000153a = 0;
      DAT_20001536 = (undefined2)uVar6;
      uVar4 = (uint)(&DAT_200014b0)[uVar10];
      if (uVar7 < uVar4) {
        uVar4 = uVar7 + ((uVar4 - uVar7) * uVar5) / (uVar6 & 0xffff);
      }
      if ((uint)(&DAT_200014b0)[uVar10] < (uVar4 & 0xffff)) {
        uVar4 = (uint)(&DAT_200014b0)[uVar10];
      }
      DAT_2000153c = (ushort)uVar4;
      DAT_2000153b = DAT_20003e48;
      uVar10 = uVar2;
LAB_0800da76:
      DAT_20001558 = (&DAT_20001498)[uVar10];
      DAT_2000154c = (&DAT_200014c8)[uVar10];
    }
    else {
      if (0 < (int)uVar2) {
        DAT_2000153c = (&DAT_200014b0)[uVar10];
        uVar4 = (uint)DAT_2000153c;
        goto LAB_0800da76;
      }
      DAT_2000154c = 0;
      uVar4 = 0;
      DAT_2000153c = 0;
      DAT_20001558 = 0;
    }
    if (DAT_20003e51 == '\x01') {
      uVar4 = (uint)DAT_200014c4;
      DAT_2000153c = DAT_200014c4;
      DAT_20001558 = DAT_200014ac;
      DAT_2000154c = DAT_200014dc;
    }
    if (uVar9 < 0x3e9) {
      uVar2 = 200;
    }
    else if (DAT_20001476 >> 5 < 0x4b) {
      uVar2 = 200 - (int)(uVar9 - 1000) / 7;
    }
    else {
      uVar2 = 0;
    }
    DAT_20001542 = (ushort)uVar2;
    uVar3 = (ushort)uVar4;
    if ((DAT_20001492 == '\x01') && ((uVar2 & 0xffff) < (uVar4 & 0xffff))) {
      uVar3 = DAT_20001542;
      DAT_2000153c = DAT_20001542;
    }
    DAT_2000153e = uVar3 - DAT_20001540;
    if (_DAT_200014ea < DAT_2000153e) {
      uVar3 = _DAT_200014ea + DAT_20001540;
    }
    DAT_20001544 = (ushort)((uVar5 * uVar3) / 100);
    uVar11 = DAT_20003bb8;
    if (DAT_20001491 == '\x01') {
      uVar11 = DAT_20003bfa;
    }
    DAT_20001540 = uVar3;
    DAT_20001546 = lut_interp_u16(uVar11,DAT_20001510,DAT_20001514);
    uVar2 = ((uint)DAT_20001544 * 1000) / (uint)DAT_20001546;
    DAT_2000154a = (undefined2)uVar2;
    uVar2 = uVar2 & 0xffff;
    uVar3 = DAT_2000154e;
    if (((DAT_2000147a == 0) &&
        (uVar3 = DAT_2000154c, (short)DAT_2000147c <= (short)(ushort)DAT_200014c6)) &&
       (uVar3 = DAT_2000154e, (short)DAT_2000147c < (short)(ushort)DAT_200014c7)) {
      uVar3 = 0;
    }
    DAT_2000154e = uVar3;
    if (uVar2 >> 3 < 0x7d) {
      uVar9 = (uint)DAT_2000154e;
      if (uVar2 <= DAT_2000154e) goto LAB_0800dbba;
    }
    else {
      uVar9 = 1000;
LAB_0800dbba:
      uVar2 = uVar9;
      DAT_2000154a = (undefined2)uVar2;
    }
    uVar9 = 0xa000;
    if (((uVar2 << 0xc) / 1000 & 0xf000) == 0) {
      uVar9 = ((uVar2 << 0xc) / 1000) * 10;
    }
    DAT_20001554 = (uVar9 & 0xffff) - (uint)DAT_20001552;
    if (DAT_20001558 < DAT_20001554) {
      uVar3 = DAT_20001558 + DAT_20001552;
    }
    else {
      uVar3 = (ushort)uVar9;
      if (DAT_20001554 < DAT_200014ae) {
        uVar3 = DAT_200014ae + DAT_20001552;
      }
    }
    uVar10 = (uint)DAT_2000147c;
    _DAT_20001550 = CONCAT22(uVar3,(ushort)uVar9);
    DAT_2000155e = uVar3 / 10;
    if ((DAT_2000147a != 0) || (uVar10 != 0 && DAT_20001487 != '\x01')) goto LAB_0800dc56;
    _DAT_2000151a = _DAT_2000151a >> 0x10;
    _DAT_20001550 = 0;
  }
  DAT_2000154a = 0;
  DAT_20001544 = 0;
  _DAT_20001532 = 0;
  _DAT_2000151a = _DAT_2000151a << 0x10;
  DAT_2000155e = 0;
LAB_0800dc56:
  if ((DAT_20001488 == '\x01') || (DAT_20001489 == '\x01')) {
    _DAT_20001488 = 0;
    DAT_2000155a = 0;
  }
  DAT_20001560 = 0;
  if (DAT_2000155a < DAT_2000148c) {
    DAT_2000155a = DAT_2000155a + 10;
    if ((DAT_20001486 == '\x01') && (0x96 < (uVar10 + 0x96 & 0xffff))) {
      DAT_2000155a = DAT_2000148c - 0x14;
    }
    DAT_20001560 = 1;
    DAT_2000155e = 0;
  }
  DAT_2000155c = 0;
  if (DAT_20001490 == '\x01') {
    DAT_2000155c = DAT_20001534;
  }
  DAT_20003dfe = DAT_20001560;
  *DAT_20003e4c = DAT_2000155c;
  return;
}



/* =========================================================================
 * 0x0800DD7A  sub_0800dd7a  [control]
 * size=80 bytes
 * ========================================================================= */

void sub_0800dd7a(void)

{
  g_bss_20001564._2_1_ = DAT_20003ca7;
  memcpy(&DAT_20001568,&DAT_20003ca8,0x14);
  memcpy(&DAT_2000157c,&DAT_20003cbc,0x14);
  memcpy(&DAT_20001590,&DAT_20003cd0,0x14);
  memcpy(&DAT_200015a4,&DAT_20003ce4,0x14);
  return;
}



/* =========================================================================
 * 0x0800DDCC  pedal_input_tick_1ms  [control]
 * size=292 bytes
 * ========================================================================= */

/* Pedal/brake switch state machine, 1ms [med] */

void pedal_input_tick_1ms(void)

{
  char cVar1;
  undefined4 *puVar2;
  int iVar3;
  
  puVar2 = &g_bss_20001564;
  if ((g_bss_20001564._2_1_ == '\x01') && ((int)((uint)DAT_20003c06 << 0x1d) < 0)) {
    g_bss_20001564._0_1_ = 5;
    g_bss_20001564._1_1_ = '\x03';
  }
  else {
    g_bss_20001564._0_1_ = DAT_20003bc5;
    g_bss_20001564._1_1_ = DAT_20003bc7;
  }
  if ((DAT_200015b8 == (byte)g_bss_20001564) && (DAT_200015ba == g_bss_20001564._1_1_)) {
    DAT_200015bc = DAT_200015bc + 1;
    if (3 < DAT_200015bc) {
      DAT_200015bc = 3;
      DAT_200015b9 = (byte)g_bss_20001564;
      DAT_200015bb = g_bss_20001564._1_1_;
    }
  }
  else {
    DAT_200015bc = 0;
    DAT_200015b8 = (byte)g_bss_20001564;
    DAT_200015ba = g_bss_20001564._1_1_;
  }
  iVar3 = 1;
  DAT_200015be = -1;
  cVar1 = DAT_200015bb;
  switch(DAT_200015bb) {
  case '\x01':
    break;
  case '\x02':
    iVar3 = 5;
    cVar1 = '\x05';
    break;
  case '\x03':
    iVar3 = 9;
    cVar1 = '\t';
    break;
  default:
    DAT_200015be = '\0';
  case '\x06':
    DAT_200015c2 = DAT_20001568;
    DAT_200015c4 = DAT_2000157c;
    DAT_200015c6 = DAT_20001590;
    goto LAB_0800deda;
  case '\v':
    iVar3 = 2;
    cVar1 = '\x02';
    break;
  case '\f':
    iVar3 = 3;
    cVar1 = '\x03';
    break;
  case '\r':
    iVar3 = 4;
    cVar1 = '\x04';
    break;
  case '\x15':
    iVar3 = 6;
    cVar1 = '\x06';
    break;
  case '\x16':
    iVar3 = 7;
    cVar1 = '\a';
    break;
  case '\x17':
    iVar3 = 8;
    cVar1 = '\b';
  }
  DAT_200015be = cVar1;
  puVar2 = (undefined4 *)((int)&g_bss_20001564 + iVar3 * 2);
  DAT_200015c2 = (&DAT_20001568)[iVar3];
  DAT_200015c4 = (&DAT_2000157c)[iVar3];
  DAT_200015c6 = (&DAT_20001590)[iVar3];
LAB_0800deda:
  DAT_200015c8 = *(undefined2 *)(puVar2 + 0x10);
  DAT_200015bf = DAT_200015b9;
  if (6 < DAT_200015b9 - 3) {
    DAT_200015be = '\0';
    DAT_200015bf = 0xff;
  }
  DAT_20003e48 = DAT_200015be;
  DAT_20003e49 = DAT_200015bf;
  *DAT_20003e44 = g_bss_20001564._1_1_;
  return;
}



/* =========================================================================
 * 0x0800DF08  sub_0800df08  [control]
 * size=2 bytes
 * ========================================================================= */

void sub_0800df08(void)

{
  return;
}



/* =========================================================================
 * 0x0800DF0A  freewheel_guard_load_params  [control]
 * size=82 bytes
 * ========================================================================= */

/* Load motor-vs-cadence anti-runaway guard params (disabled when param 0x0153 == 65535) */

void freewheel_guard_load_params(void)

{
  int iVar1;
  
  DAT_200016ad = DAT_20003d36;
  DAT_200016ae = DAT_20003cf8;
  iVar1 = DAT_20003cfa - 0xffff;
  if (iVar1 != 0) {
    iVar1 = 1;
  }
  DAT_200016b0 = (short)(((uint)DAT_20003cfa * (uint)DAT_20003cf8) / 100);
  DAT_200016ac = DAT_20003d36 == '\x01' & (byte)iVar1;
  return;
}



/* =========================================================================
 * 0x0800DF5C  freewheel_guard_tick_1ms  [control]
 * size=164 bytes
 * ========================================================================= */

/* 1ms anti-runaway guard checking motor movement without cadence edges */

void freewheel_guard_tick_1ms(void)

{
  ushort uVar1;
  uint uVar2;
  
  g_bss_200016a4._0_2_ = (short)DAT_20003bac;
  DAT_200016b2 = (short)DAT_20003bac + ((short)DAT_20003bac >> 0xf) ^ (short)DAT_20003bac >> 0xf;
  g_bss_200016a4._2_2_ = DAT_20003bfa;
  DAT_200016a8 = DAT_20003bfc;
  DAT_200016aa = DAT_2000155e;
  if (DAT_20003bfc == DAT_200016b4) {
    uVar2 = (DAT_200016b6 & 0xffff) + ((uint)DAT_200016b2 * 3) / 5;
    uVar1 = 54000;
    if ((uVar2 & 0xffff) < 54000) {
      uVar1 = (ushort)uVar2;
    }
  }
  else {
    DAT_200016b4 = DAT_20003bfc;
    DAT_200016b6 = DAT_200016b6 << 0x10;
    uVar1 = 0;
  }
  DAT_200016b6 = CONCAT22(DAT_200016b6._2_2_,uVar1);
  if ((DAT_20003bfa == 0) || (DAT_2000155e == 0)) {
    DAT_200016b4 = DAT_20003bfc;
    DAT_200016b6 = 0;
    DAT_20003e03 = 0;
  }
  else {
    DAT_20003e03 = DAT_200016ac;
    if (uVar1 <= DAT_200016b0) {
      DAT_200016aa = DAT_2000155e;
      DAT_20003e03 = DAT_200016ba;
      return;
    }
  }
  DAT_200016ba = DAT_20003e03;
  return;
}



/* =========================================================================
 * 0x0800E000  sub_0800e000  [control]
 * size=16 bytes
 * ========================================================================= */

void sub_0800e000(void)

{
  DAT_20001636 = 3;
  return;
}



/* =========================================================================
 * 0x0800E010  speed_limiter_load_params  [control]
 * size=502 bytes
 * ========================================================================= */

/* Builds per-mode speed-limit tables [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void speed_limiter_load_params(void)

{
  short sVar1;
  
  DAT_200015ef = DAT_20003d37;
  DAT_200015f8 = DAT_20003d32;
  DAT_20001600 = (short)(((uint)DAT_20003d32 * 100) / (uint)DAT_20003d56);
  DAT_20001602 = (short)(((uint)DAT_20003d32 * 100) / (uint)_DAT_20003d54);
  DAT_2000160e = DAT_20003d3a;
  DAT_20001610 = _DAT_20003d3c;
  DAT_20001608 = (short)(((ulonglong)_DAT_20003d4e * 0x1000) / 100);
  DAT_20001674 = 0x1000;
  DAT_2000160c = DAT_20003d3e;
  DAT_20001612 = -DAT_20003d40;
  DAT_2000161a = DAT_20003d58;
  DAT_2000160a = DAT_20003d50;
  DAT_20001604 = _DAT_20003d4a;
  DAT_2000166c = 0x1000000;
  DAT_20001616 = -DAT_20003d48;
  DAT_200015ee = DAT_20003d36;
  DAT_200015fa = DAT_20003d5c;
  DAT_200015f4 = DAT_20003d2c;
  DAT_200015f6 = DAT_20003d2e;
  DAT_200015fe = DAT_20003d56;
  DAT_200015fc = _DAT_20003d54;
  DAT_200015f0 = DAT_20003d30;
  DAT_20001606 = DAT_20003d4c;
  DAT_20001614 = _DAT_20003d46;
  _DAT_20001664 = _DAT_20003d42;
  DAT_20001666 = DAT_20003d44;
  DAT_20001670 = 0;
  DAT_20001668 = 0;
  DAT_20001624 = DAT_20003d44;
  if (DAT_20003d36 == '\x01') {
    DAT_20001618 = 0;
    DAT_20001626 = DAT_20003d5e;
    sVar1 = DAT_20003d5c;
    if (DAT_20003d5c != 0) {
      sVar1 = 1;
    }
  }
  else {
    DAT_20001618 = 0x100;
    DAT_20001626 = 0;
    sVar1 = 0;
  }
  DAT_20001627 = DAT_20003d5f;
  DAT_20001628 = (short)(((ulonglong)DAT_20003d60 * 0x1000) / 100);
  DAT_2000162a = _DAT_20003d62;
  DAT_2000162c = -DAT_20003d64;
  DAT_200015f2 = (char)sVar1;
  DAT_200015ec = DAT_20003d38;
  if (sVar1 != 0) {
    DAT_200015ec = 3;
  }
  if (0x3ffe < DAT_20003d2c) {
    DAT_200015ec = 0;
  }
  DAT_200015f1 = DAT_20003d5a;
  if ((DAT_20003d30 == '\0') || (0x3ffe < DAT_20003d2e)) {
    DAT_200015ed = 0;
  }
  else {
    if (sVar1 == 0) {
      DAT_200015ed = DAT_20003d38;
      if ((DAT_20003d38 | 2) == 2) goto LAB_0800e1b8;
    }
    else {
      DAT_200015ed = 3;
    }
    DAT_200015f1 = 0;
  }
LAB_0800e1b8:
  DAT_20001620 = rodata_0802d9b0;
  DAT_2000161c = 10;
  if ((((DAT_20003d44 == 0) || (_DAT_20003d42 == 0)) || (_DAT_20003d54 == 0)) ||
     ((DAT_20003d56 == 0 || ((uint)DAT_20003d50 < DAT_20003d4c + 0x32)))) {
    DAT_20003e78 = DAT_20003e78 | 0x100;
  }
  else {
    DAT_20003e78 = DAT_20003e78 & 0xfeff;
  }
  return;
}



/* =========================================================================
 * 0x0800E208  speed_limiter_tick_10ms  [control]
 * size=1592 bytes
 * ========================================================================= */

/* Applies PAS/throttle speed limits [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void speed_limiter_tick_10ms(void)

{
  uint uVar1;
  ushort *puVar2;
  uint uVar3;
  uint uVar4;
  byte bVar5;
  undefined2 uVar6;
  uint uVar7;
  byte bVar8;
  ushort uVar9;
  
  g_bss_200015cc._0_1_ = DAT_20003e48;
  DAT_200015d0 = g_bss_20001168;
  uVar3 = (uint)DAT_200015c4;
  uVar1 = (uint)DAT_200015c8;
  DAT_200015d6 = DAT_200015c8;
  DAT_200015d4 = DAT_200015c4;
  DAT_200015e9 = DAT_20003e02;
  DAT_200015d8 = (ushort)DAT_20003bac + ((short)(ushort)DAT_20003bac >> 0xf) ^
                 (short)(ushort)DAT_20003bac >> 0xf;
  DAT_200015da = DAT_20003bb0;
  DAT_20001654 = DAT_2000160c;
  _DAT_20001664 = _DAT_20003d42;
  DAT_20001656 = DAT_20001612;
  DAT_2000166c = 0x1000000;
  g_bss_200015cc._1_1_ = DAT_20001244;
  DAT_200015e2 = DAT_20003b96;
  DAT_200015e4 = DAT_2000155e;
  DAT_200015e6 = DAT_20003b8c;
  DAT_20001670 = 0;
  DAT_20001674 = 0x1000;
  uVar4 = (uint)DAT_20003bb2;
  DAT_20001668 = 0;
  DAT_200015dc = DAT_20003bb6;
  DAT_200015de = DAT_20003bb2;
  DAT_200015e0 = DAT_20003bb2;
  DAT_200015e8 = DAT_20003ba1;
  if (DAT_20003ba1 != DAT_20001630) {
    bVar8 = DAT_20003ba1;
    if (DAT_20003ba1 != 0) {
      bVar8 = 1;
    }
    bVar5 = DAT_20001626;
    if (DAT_20001626 != 0) {
      bVar5 = 1;
    }
    DAT_20001631 = bVar8 & bVar5;
    DAT_20001630 = DAT_20003ba1;
  }
  if ((DAT_20001631 == 1) || (DAT_20001632 == '\x01')) {
    uVar9 = DAT_20001634 + DAT_2000162c;
    DAT_20001632 = DAT_20001633 < DAT_20001627;
    if ((bool)DAT_20001632) {
      DAT_20001633 = DAT_20001633 + 1;
    }
  }
  else {
    uVar9 = DAT_2000162a + DAT_20001634;
    DAT_20001633 = 0;
  }
  DAT_20001634 = DAT_20001628;
  if ((DAT_20001628 <= uVar9) && (DAT_20001634 = uVar9, 0x1000 < uVar9)) {
    DAT_20001634 = 0x1000;
  }
  uVar9 = DAT_20001698;
  switch(DAT_20001244) {
  case 1:
    if (DAT_200015ee != '\x02') {
      if (DAT_20003b96 == 0) {
        if (DAT_2000155e != 0) {
          puVar2 = &DAT_200015f4;
          goto LAB_0800e7f8;
        }
      }
      else {
        puVar2 = &DAT_200015f6;
        uVar3 = uVar1;
LAB_0800e7f8:
        DAT_20001642 = (ushort)((uVar3 * *puVar2) / 100);
      }
      DAT_20001644 = 0;
      iir_filter_reset_inline(&DAT_20001660);
      DAT_20001695 = '\0';
      DAT_2000168c = 0;
      if (DAT_20001694 != '\x01') {
        DAT_20001694 = '\x01';
        DAT_2000169a = DAT_200015e6;
      }
      uVar9 = DAT_20001698;
      if ((DAT_200015d0 != 0) || ((char)g_bss_200015cc < '\x01')) {
        DAT_20001658 = 0;
      }
    }
    break;
  case 2:
    if (DAT_20003b96 == 0) {
      if (DAT_2000155e != 0) {
        puVar2 = &DAT_200015f4;
        goto LAB_0800e7ae;
      }
    }
    else {
      puVar2 = &DAT_200015f6;
      uVar3 = uVar1;
LAB_0800e7ae:
      DAT_20001642 = (ushort)((uVar3 * *puVar2) / 100);
    }
    DAT_20001644 = 0;
    iir_filter_reset_inline(&DAT_20001660);
    DAT_20001695 = '\0';
    DAT_2000168c = 0;
    uVar9 = DAT_20001698;
    if ((DAT_200015d0 != 0) || ((char)g_bss_200015cc < '\x01')) {
      DAT_20001658 = 0;
    }
    break;
  case 4:
    DAT_20001648 = (ushort)DAT_20003bac;
    DAT_2000168c = 0x200;
    DAT_20001636 = 0;
    DAT_20001644 = 0;
    DAT_20001695 = '\x01';
    uVar9 = DAT_200015e6;
    if (DAT_20001696 == '\x01') {
      DAT_20001696 = '\0';
      iir_filter_reset_inline(&DAT_20001660);
      uVar9 = DAT_200015e6;
    }
    break;
  case 5:
    DAT_20001642 = DAT_200015f8;
    DAT_20001636 = 1;
    DAT_20001654 = DAT_2000160e;
    DAT_20001696 = '\x01';
    if (DAT_20001695 == '\x01') {
      DAT_20001695 = '\0';
      iir_filter_reset_inline(&DAT_20001660);
      uVar4 = (uint)DAT_200015de;
    }
    if (uVar4 >> 3 < 0x4b) {
      DAT_20001644 = (uint)DAT_20001642;
    }
    else {
      DAT_20001644 = 0;
      DAT_20001642 = 0;
    }
    DAT_20001648 = (ushort)uVar4;
    DAT_2000168c = 0x1000;
    goto LAB_0800e4e4;
  case 6:
    DAT_20001636 = DAT_200015ed;
    DAT_20001642 = (ushort)((uVar1 * DAT_200015f6) / 100);
    DAT_20001644 = (uint)DAT_200015fa;
    DAT_20001648 = DAT_200015d8;
    if (DAT_200015f2 != '\x01') {
      DAT_20001644 = ((uint)((int)((ulonglong)(uVar1 * DAT_200015f6) * 0x51eb851f >> 0x20) << 0xb)
                     >> 0x10) + (uint)DAT_20001606;
      DAT_20001648 = DAT_20003bb6;
    }
    DAT_2000168c = DAT_20003b96;
    if (DAT_20001634 < DAT_20003b96) {
      DAT_2000168c = DAT_20001634;
    }
    if (DAT_200015f1 != '\x01') {
      DAT_2000168c = DAT_20001634;
    }
    goto LAB_0800e4e4;
  case 7:
    DAT_20001636 = DAT_200015ec;
    DAT_20001642 = (ushort)((uVar3 * DAT_200015f4) / 100);
    DAT_20001644 = (uint)DAT_200015fa;
    DAT_20001648 = DAT_200015d8;
    DAT_2000168c = DAT_20001634;
    if (DAT_200015f2 != '\x01') {
      DAT_20001644 = ((uint)((int)((ulonglong)(uVar3 * DAT_200015f4) * 0x51eb851f >> 0x20) << 0xb)
                     >> 0x10) + (uint)DAT_20001606;
      DAT_20001648 = DAT_20003bb6;
    }
LAB_0800e4e4:
    DAT_20001694 = '\0';
    uVar9 = DAT_20001698;
    break;
  case 10:
  case 0xb:
    DAT_20001636 = 0;
    DAT_2000168c = 0x1000;
  }
  DAT_20001698 = uVar9;
  DAT_2000164c = DAT_20001644 * 10;
  DAT_20001650 = DAT_20001644 * 10 - DAT_20001658;
  if (DAT_20001654 < DAT_20001650) {
    uVar3 = DAT_20001658 + (int)DAT_20001654;
  }
  else {
    uVar3 = DAT_2000164c;
    if (DAT_20001650 < DAT_20001656) {
      uVar3 = DAT_20001658 + (int)DAT_20001656;
    }
  }
  DAT_2000165c = (undefined2)(uVar3 / 10);
  if (DAT_2000168c < DAT_20001618) {
    DAT_2000168c = DAT_20001618;
  }
  if (g_bss_200015cc._1_1_ != 4) {
    if (g_bss_200015cc._1_1_ == 5) {
      uVar6 = 0x400;
      DAT_2000166c = 0x400000;
      if (DAT_200015ee == '\x01') {
        uVar6 = 0x800;
        DAT_2000166c = 0x800000;
      }
    }
    else {
      DAT_2000166c = 0x1000000;
      uVar6 = 0x1000;
    }
    DAT_20001674 = CONCAT22(DAT_20001674._2_2_,uVar6);
  }
  DAT_20001662 = DAT_20001648;
  DAT_20001658 = uVar3;
  DAT_20001660 = DAT_2000165c;
  uVar3 = lut_interp_u16(DAT_20001644 & 0xffff,DAT_2000161c,DAT_20001620);
  if ((int)uVar3 < (int)(uint)DAT_20001624) {
    uVar3 = (uint)DAT_20001624;
  }
  _DAT_20001664 = CONCAT22((short)uVar3,_DAT_20001664);
  if (g_bss_200015cc._1_1_ == 4) {
    _DAT_20001664 = 0x8001000;
    DAT_20001674 = (uint)DAT_2000161a;
    DAT_2000166c = (int)(short)DAT_2000161a << 0xc;
LAB_0800e5e2:
    DAT_20001670 = 0;
    DAT_20001668 = 0;
  }
  else if ((g_bss_200015cc._1_1_ == 5) && (DAT_200015ef < 7)) {
    _DAT_20001664 = 0x80400;
    DAT_20001674 = 0x1000;
    DAT_2000166c = 0x1000000;
    goto LAB_0800e5e2;
  }
  foc_pi_step_d(&DAT_20001660);
  uVar3 = (uint)g_bss_200015cc._1_1_;
  if (uVar3 != DAT_20001637) {
    if ((DAT_20001637 == 1) && (uVar3 - 5 < 3)) {
      DAT_20001680 = (uint)DAT_20003e06 << 0xc;
      DAT_20001688 = DAT_20003e06;
      DAT_20001658 = (uint)DAT_20001648 * 10;
    }
    DAT_20001637 = g_bss_200015cc._1_1_;
  }
  if (uVar3 == 4) {
    DAT_2000169e = DAT_20001688;
LAB_0800e636:
    DAT_20001690 = DAT_2000168c;
    if ((DAT_20001636 | 2) == 3) goto LAB_0800e642;
  }
  else {
    DAT_2000168e = DAT_20001688;
    if (uVar3 == 5) {
      if ((uint)DAT_20001688 <= (uint)DAT_20001698) {
        DAT_20001680 = (uint)DAT_20001698 << 0xc;
        DAT_2000168e = DAT_20001698;
        DAT_20001688 = DAT_20001698;
      }
      goto LAB_0800e636;
    }
    if (((uVar3 & 0xfe) != 6) || (DAT_200015e9 != '\x01')) goto LAB_0800e636;
    DAT_20001636 = 1;
LAB_0800e642:
    DAT_20001690 = DAT_2000168e;
    if (DAT_200015f2 == '\x01') {
      if (DAT_2000168c < DAT_2000168e) {
        DAT_20001690 = DAT_2000168c;
        iir_filter_reset_inline(&DAT_20001660);
      }
      else {
        DAT_20001634 = DAT_2000168e;
      }
    }
  }
  DAT_20001650 = (int)(short)(DAT_20001690 - DAT_2000169a);
  if (DAT_20001614 < DAT_20001650) {
    DAT_20003e06 = DAT_20001614 + DAT_2000169a;
  }
  else {
    DAT_20003e06 = DAT_20001690;
    if (DAT_20001650 < DAT_20001616) {
      DAT_20003e06 = DAT_20001616 + DAT_2000169a;
    }
  }
  uVar3 = (uint)DAT_20001642;
  DAT_2000163c = DAT_2000160a + DAT_20001642;
  DAT_2000169a = DAT_20003e06;
  if (DAT_20001604 < uVar3) {
    uVar9 = DAT_20001642 - DAT_20001604;
LAB_0800e6fa:
    uVar1 = (uint)DAT_200015de;
    _DAT_20001638 = CONCAT22(DAT_20001606 + DAT_20001642,uVar9);
    uVar4 = (uint)uVar9;
    DAT_200016a0 = 0;
    if (uVar1 < uVar4) {
      DAT_20001692 = 0x1000;
      goto LAB_0800e746;
    }
    uVar7 = (uint)(ushort)(DAT_20001606 + DAT_20001642);
    if (uVar1 < uVar7) {
      DAT_20001692 = 0x1000 - (short)(((uVar1 - uVar4) * (0x1000 - (uint)DAT_20001608)) /
                                     (uVar7 - uVar4));
      goto LAB_0800e746;
    }
    if (uVar1 < DAT_2000163c) {
      DAT_20001692 = DAT_20001608 -
                     (short)(((uint)DAT_20001608 * (uVar1 - uVar7)) / (DAT_2000163c - uVar7));
      goto LAB_0800e746;
    }
  }
  else {
    uVar9 = DAT_20001604;
    if (uVar3 != 0) goto LAB_0800e6fa;
    _DAT_20001638 = 0;
    DAT_2000163c = 0;
  }
  DAT_200016a0 = 0;
  uVar1 = uVar3 - DAT_200015f4;
  if (uVar1 != 0) {
    uVar1 = 1;
  }
  uVar3 = uVar3 - DAT_200015f6;
  if (uVar3 != 0) {
    uVar3 = 1;
  }
  DAT_20001692 = 0;
  if (((uVar1 & uVar3) == 0) && (DAT_20001636 != 0)) {
    DAT_200016a0 = 1;
  }
LAB_0800e746:
  DAT_2000169c = DAT_20001692;
  if (DAT_20001636 < 2) {
    DAT_2000169c = 0x1000;
  }
  DAT_20003bba = DAT_20001642;
  DAT_20003e08 = DAT_2000169c;
  return;
}



/* =========================================================================
 * 0x0800E84C  sub_0800e84c  [control]
 * size=16 bytes
 * ========================================================================= */

void sub_0800e84c(void)

{
  DAT_200016e0 = 0;
  return;
}



/* =========================================================================
 * 0x0800E85C  walk_assist_load_params  [control]
 * size=214 bytes
 * ========================================================================= */

/* Loads walk-assist current/speed params [low] */

void walk_assist_load_params(void)

{
  ushort uVar1;
  int iVar2;
  int iVar3;
  
  DAT_200016ce = DAT_20003d12;
  iVar2 = (int)DAT_20003d16;
  iVar3 = (int)DAT_20003d18;
  DAT_200016d2 = DAT_20003c7c;
  DAT_200016d8 = DAT_20003c84 - DAT_20003c7c;
  DAT_200016cf = DAT_20003d13;
  DAT_200016c2 = DAT_20003d0e;
  DAT_200016c4 = DAT_20003d10;
  DAT_200016c8 = DAT_20003d16;
  DAT_200016ca = DAT_20003d18;
  DAT_200016d4 = DAT_20003c7e;
  DAT_200016d6 = DAT_20003c84;
  if (DAT_200016d8 < 1) {
    DAT_200016d8 = 0;
  }
  DAT_200016da = DAT_20003c84 - DAT_20003c7e;
  if (DAT_200016da < 1) {
    DAT_200016da = 0;
  }
  if ((int)DAT_20003d0e < (int)DAT_20003d10) {
    DAT_200016c6 = (undefined2)(0x1000 / ((int)DAT_20003d10 - (int)DAT_20003d0e));
    uVar1 = DAT_20003e78 & 0xffdf;
  }
  else {
    uVar1 = DAT_20003e78 | 0x20;
    DAT_200016c6 = 0;
  }
  if (iVar3 <= iVar2) {
    DAT_200016cc = 0;
    DAT_20003e78 = uVar1 | 0x40;
  }
  else {
    DAT_200016cc = (undefined2)(0x1000 / (iVar3 - iVar2));
    DAT_20003e78 = uVar1 & 0xffbf;
  }
  DAT_200016e0 = iVar3 <= iVar2;
  return;
}



/* =========================================================================
 * 0x0800E932  walk_assist_tick_1s  [control]
 * size=336 bytes
 * ========================================================================= */

/* Walk-assist timeout/output at 1s [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void walk_assist_tick_1s(void)

{
  uint uVar1;
  uint uVar2;
  
  g_bss_200016bc._0_2_ = DAT_20003b80;
  g_bss_200016bc._2_2_ = DAT_20003b7e;
  DAT_200016c0 = DAT_20003b9d;
  DAT_200016c1 = DAT_20003b9e;
  if (DAT_200016c4 < DAT_20003b80) {
    DAT_20003e1e = 1;
    DAT_200016dd = 1;
    DAT_200016e2 = 0;
  }
  else {
    DAT_20003e1e = 0;
    DAT_200016dd = 0;
    if (DAT_200016c2 < DAT_20003b80) {
      DAT_200016e2 = DAT_200016c6 * (DAT_200016c4 - DAT_20003b80);
      DAT_20003e1e = 0;
    }
    else {
      DAT_200016e2 = 0x1000;
    }
  }
  if (DAT_200016ca < DAT_20003b7e) {
    DAT_20003e20 = 1;
    DAT_200016df = 1;
    DAT_200016e4 = 0;
  }
  else {
    DAT_20003e20 = 0;
    DAT_200016df = 0;
    if (DAT_200016c8 < DAT_20003b7e) {
      DAT_200016e4 = DAT_200016cc * (DAT_200016ca - DAT_20003b7e);
      DAT_20003e20 = 0;
    }
    else {
      DAT_200016e4 = 0x1000;
    }
  }
  if ((DAT_20003b9d == '\x01') && (DAT_200016cf._1_1_ == '\x01')) {
    DAT_200016e2 = 0;
  }
  if ((DAT_20003b9e == '\x01') && ((char)DAT_200016cf == '\x01')) {
    DAT_200016e4 = 0;
  }
  if (DAT_200016ce == '\0') {
    DAT_20003e20 = 0;
    DAT_200016df = 0;
    DAT_200016e4 = 0x1000;
  }
  DAT_200016dc = DAT_200016e2 < 0x1000;
  DAT_20003e1f = DAT_200016e4 < 0x1000;
  uVar1 = (uint)DAT_200016d2 + ((uint)DAT_200016e2 * (int)DAT_200016d8 >> 0xc);
  uVar2 = (uint)DAT_200016d4 + ((uint)DAT_200016e4 * (int)DAT_200016da >> 0xc);
  DAT_200016e6 = (undefined2)uVar1;
  DAT_200016e8 = (undefined2)uVar2;
  _DAT_200016de = CONCAT11(DAT_200016df,DAT_20003e1f);
  DAT_20003e28 = DAT_200016e6;
  if ((uVar2 & 0xffff) < (uVar1 & 0xffff)) {
    DAT_20003e28 = DAT_200016e8;
  }
  DAT_20003e1d = DAT_200016dc;
  DAT_20003e21 = DAT_200016dc || DAT_20003e1f;
  DAT_20003e24 = DAT_200016e2;
  DAT_20003e26 = DAT_200016e4;
  return;
}



/* =========================================================================
 * 0x0800EA82  sub_0800ea82  [control]
 * size=18 bytes
 * ========================================================================= */

void sub_0800ea82(void)

{
  DAT_20001734 = 0;
  DAT_2000171c = 0;
  return;
}



/* =========================================================================
 * 0x0800EA94  torque_proc_load_params  [control]
 * size=206 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Load torque zero (750 mV), running threshold (820 mV), max (3200 mV), re-zero wait (3000 ms), IIR
   coeff into g_torque_ctx */

void torque_proc_load_params(void)

{
  bool bVar1;
  bool bVar2;
  
  if ((DAT_20003cfc != '\x03') && (DAT_20003cfc != '\0')) {
    DAT_20001708 = 0;
    DAT_20001750 = 0;
    DAT_2000174a = 0;
    DAT_20001748 = 0;
    return;
  }
  DAT_2000170c = DAT_20003d03;
  DAT_2000170a = DAT_20003cfe;
  DAT_20001708 = 1;
  DAT_2000170d = _DAT_20003d04;
  if (DAT_20003cfd == '\0') {
    DAT_2000170c = 1;
  }
  DAT_20001709 = DAT_20003cfd != '\0';
  DAT_2000170f = DAT_20003d00;
  DAT_20001710 = _DAT_20003d01;
  DAT_20001712 = DAT_20003d06;
  bVar2 = DAT_20003d0a <= DAT_20003d08;
  bVar1 = DAT_20003d08 == DAT_20003d0a;
  DAT_20001714 = DAT_20003d08;
  DAT_20001716 = DAT_20003d0a;
  DAT_20001718 = DAT_20003d0c;
  DAT_20001732 = DAT_20003d08;
  DAT_20001730 = DAT_20003d08 + 0xd2;
  if (!bVar2 || bVar1) {
    bVar2 = DAT_20003d0c <= DAT_20003d0a;
    bVar1 = DAT_20003d0a == DAT_20003d0c;
  }
  if (!bVar2 || bVar1) {
    DAT_2000171a = DAT_20003d0c - DAT_20003d08;
    DAT_20003e78 = DAT_20003e78 & 0xffef;
  }
  else {
    DAT_2000171a = 0;
    DAT_20003e78 = DAT_20003e78 | 0x10;
  }
  DAT_2000174a = bVar2 && !bVar1;
  DAT_2000173a = 0xc1820;
  return;
}



/* =========================================================================
 * 0x0800EB62  torque_proc_tick_10ms  [control]
 * size=640 bytes
 * ========================================================================= */

/* 10ms torque processor: coasting dynamic re-zero (750..995 mV), hardcoded +245 mV (0xF5) startup
   deadzone @ 0x0800ED08, IIR filter */

void torque_proc_tick_10ms(void)

{
  byte bVar1;
  byte *pbVar2;
  undefined1 uVar3;
  int iVar4;
  ushort uVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  
  pbVar2 = DAT_20003e30;
  g_torque_ctx._0_2_ = *DAT_20003bec;
  uVar8 = (uint)(ushort)g_torque_ctx;
  uVar9 = (uint)DAT_20003bf8;
  g_torque_ctx._2_2_ = DAT_20003bf8;
  uVar7 = (uint)DAT_20003bfa;
  DAT_200016fe = *DAT_20003bf0;
  DAT_200016fc = DAT_20003bfa;
  DAT_20001702 = *DAT_20003bdc;
  DAT_200016ff = *DAT_20003bf4;
  DAT_20001700 = DAT_20003e48;
  uVar6 = uVar7 & ~((int)uVar7 >> 0x1f);
  DAT_20001704 = DAT_2000155e;
  DAT_20001706 = DAT_20003dfc;
  if (0xfe < (int)uVar6) {
    uVar6 = 0xff;
  }
  bVar1 = (byte)uVar6;
  if ((DAT_20001708 == '\0') || (DAT_2000171c < DAT_2000170a)) {
    DAT_2000171c = DAT_2000171c + 10;
    DAT_20001750 = 0;
    DAT_20001748 = 0;
    DAT_2000174c = 0;
    DAT_2000174e = bVar1;
    *DAT_20003e34 = 0;
    *pbVar2 = bVar1;
    return;
  }
  DAT_2000171c = DAT_2000170a;
  DAT_20001722 = (ushort)g_torque_ctx;
  DAT_2000174e = DAT_200016fe;
  DAT_2000174c = (ushort)g_torque_ctx;
  if (DAT_20001709 == 0) {
    DAT_2000174c = 0x2ee;
    DAT_20001722 = DAT_20003bf8;
    uVar8 = uVar9;
    DAT_2000174e = bVar1;
    if (0x2ee < uVar9) {
      DAT_2000174c = DAT_20003bf8;
    }
  }
  iVar4 = uVar7 - DAT_200016fe;
  DAT_20001720 = (undefined2)iVar4;
  uVar5 = 0;
  if (DAT_200016fe == 0x1f) {
    uVar3 = 0;
    if ((0x3c < (iVar4 + 0x1eU & 0xffff)) &&
       (uVar5 = DAT_2000171e + 1, uVar3 = DAT_20003e02, 100 < (ushort)(DAT_2000171e + 1))) {
      uVar5 = 100;
      uVar3 = 1;
    }
  }
  else {
    uVar3 = 0;
  }
  DAT_20003e02 = uVar3;
  DAT_2000171e = uVar5;
  if ((DAT_20001734 < (char)DAT_2000170d) && (DAT_2000170c == '\x01')) {
    DAT_20001734 = DAT_20001734 + '\x01';
    if (DAT_20001730 < uVar8) {
      DAT_20001748 = CONCAT11(1,(byte)DAT_20001748);
      if (DAT_2000170d._1_1_ < (char)DAT_2000170d) {
        DAT_20001734 = (char)DAT_2000170d - DAT_2000170d._1_1_;
      }
      else {
        DAT_20001734 = '\0';
      }
    }
  }
  else {
    DAT_20001748 = DAT_20001748 & 0xff;
    if ((uVar7 == 0) && ((1000 < DAT_20001702 && (DAT_20003dfc == '\0')))) {
      DAT_20001726 = DAT_20001726 + 1;
      if (DAT_20001726 < DAT_20001712) {
        if (DAT_20001724 != '\x01') goto LAB_0800ecb6;
      }
      else {
        DAT_20001724 = '\x01';
        DAT_20001726 = DAT_20001712;
      }
      uVar5 = DAT_20001728 + 1;
      if (uVar5 < 0x81) {
        DAT_2000172c = DAT_2000172c + uVar8;
        DAT_20001728 = DAT_20001728 + 1;
      }
      else {
        DAT_20001728 = DAT_20001728 + 1;
        if (DAT_20001712 < uVar5) {
          uVar6 = (DAT_2000172c << 9) >> 0x10;
          DAT_20001732 = 0x2ee;
          if ((0x2ed < uVar6) && (DAT_20001732 = (ushort)(DAT_2000172c >> 7), 0x3e3 < uVar6)) {
            DAT_20001732 = 0x3e3;
          }
          goto LAB_0800ecb6;
        }
      }
    }
    else {
      DAT_20001724 = '\0';
      DAT_20001726 = 0;
LAB_0800ecb6:
      DAT_2000172c = 0;
      DAT_20001728 = 0;
    }
    uVar6 = (uint)DAT_20001716;
    if (DAT_2000155e == 0) {
      uVar6 = DAT_20001732 + 0xf5;
    }
    DAT_20001730 = (ushort)uVar6;
    if (uVar8 < (uVar6 & 0xffff)) {
      DAT_20001738 = 0;
LAB_0800ed3a:
      iir_filter_reset(&DAT_20001738);
    }
    else {
      if (DAT_20001718 < uVar8) {
        uVar8 = (uint)DAT_20001718;
      }
      DAT_20001738 = (undefined2)(uVar8 - uVar6);
      if ((uVar8 - uVar6 & 0xffff) == 0) goto LAB_0800ed3a;
      iir_filter_step(&DAT_20001738);
    }
    DAT_20001750 = DAT_20001744;
  }
  pbVar2 = DAT_20003e30;
  bVar1 = DAT_2000174e;
  if (DAT_200016ff == DAT_20001735) {
    DAT_20001736 = DAT_20001736 + '\x01';
    if (DAT_20001736 <= (char)DAT_20001710) goto LAB_0800ed92;
    DAT_20001736 = (char)DAT_20001710;
    uVar3 = 1;
  }
  else {
    DAT_20001736 = DAT_20001736 + -1;
    if ((int)(char)DAT_20001710 - (int)DAT_20001710._1_1_ <= (int)DAT_20001736) goto LAB_0800ed92;
    uVar3 = 0;
    DAT_20001736 = '\0';
  }
  DAT_20001748 = CONCAT11(DAT_20001748._1_1_,uVar3);
LAB_0800ed92:
  if (((DAT_20001709 & (byte)DAT_20001748) == 1 || DAT_2000174a == '\x01') ||
     (DAT_20001748._1_1_ == '\x01')) {
    DAT_20001750 = 0;
  }
  DAT_20001748 = CONCAT11(DAT_20001748._1_1_,DAT_20001709 & (byte)DAT_20001748 & DAT_2000170f);
  DAT_20001735 = DAT_200016ff;
  *DAT_20003e34 = DAT_2000174c;
  *pbVar2 = bVar1;
  DAT_20003bff = (byte)DAT_20001748;
  return;
}



/* =========================================================================
 * 0x0800EDE4  torque_autozero_tick_10ms  [control]
 * size=248 bytes
 * ========================================================================= */

/* Coasting torque auto-zero state machine [med] */

void torque_autozero_tick_10ms(void)

{
  DAT_2000175a = (ushort)DAT_20003b82;
  DAT_20001758 = g_main_state_ctx[0xe];
  if (g_main_state_ctx[0xe] == '\x01') {
    *g_bss_20001754 = '\0';
LAB_0800ee18:
    DAT_20001786 = 0;
    DAT_2000178c = 0;
    DAT_20001777 = 0;
    *g_bss_20001754 = '\0';
    return;
  }
  switch(DAT_20001777) {
  case 0:
    if (*g_bss_20001754 != '\x01' || g_main_state_ctx[0xe] != '\0') {
      return;
    }
    DAT_20001777 = 1;
    g_data_20000dc4._0_2_ = 2;
    return;
  case 1:
    if (DAT_20001786 < 0x40) {
      DAT_20001786 = DAT_20001786 + 1;
      DAT_2000178c = DAT_2000178c + (ushort)DAT_20003b82;
      return;
    }
    DAT_20001788 = (ushort)(DAT_2000178c >> 6);
    DAT_20001786 = 0;
    DAT_2000178c = 0;
    DAT_20001777 = 2;
    break;
  case 2:
    if (DAT_20001788 - 0x11f9 < 399) {
      g_data_20000dc4._2_2_ = (undefined2)(0x12c0000 / DAT_20001788);
      g_data_20000dc4._0_2_ = 1;
      *DAT_20003c28 = *DAT_20003c28 + '\x01';
    }
    else {
      g_data_20000dc4._0_2_ = 0;
    }
    DAT_20001777 = 3;
    break;
  case 3:
    goto LAB_0800ee18;
  default:
    DAT_20001777 = 0;
  }
  return;
}



/* =========================================================================
 * 0x0800EEE0  sub_0800eee0  [control]
 * size=26 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_0800eee0(void)

{
  _DAT_20001776 = 0;
  g_bss_20001754 = &DAT_20003bd0;
  return;
}



/* =========================================================================
 * 0x0800EEFA  battery_voltage_load_params  [control]
 * size=170 bytes
 * ========================================================================= */

/* Loads per-pack voltage thresholds [med] */

void battery_voltage_load_params(void)

{
  DAT_20001766 = DAT_20003d24;
  DAT_2000176c = DAT_20003d1a - DAT_20003d1c;
  DAT_2000176e = (short)DAT_20003d28;
  DAT_20001760 = DAT_20003d1e;
  DAT_20001762 = DAT_20003d22;
  DAT_20001768 = DAT_20003d20;
  DAT_20001764 = DAT_20003d22 - DAT_20003d26;
  DAT_2000176a = DAT_20003d1a;
  DAT_20001770 = (short)DAT_20003d28 + DAT_20003d1c;
  DAT_20001772 = DAT_20003d28._2_2_;
  DAT_20001774 = DAT_20003d28._2_2_ - DAT_20003d1c;
  if ((((DAT_20003d20 < DAT_20003d22 || DAT_20003d1e < DAT_20003d20) ||
       (DAT_20003d1a < DAT_20003d1e)) || (DAT_20003d1a < DAT_20003d1c)) ||
     (((DAT_20003d22 < DAT_20003d26 ||
       ((ushort)(DAT_20003d22 - DAT_20003d26) < (ushort)((short)DAT_20003d28 + DAT_20003d1c))) ||
      (DAT_20003d28._2_2_ < DAT_20003d1a)))) {
    DAT_20001792 = 1;
    DAT_20003e78 = DAT_20003e78 | 0x80;
  }
  else {
    DAT_20001792 = 0;
    DAT_20003e78 = DAT_20003e78 & 0xff7f;
  }
  return;
}



/* =========================================================================
 * 0x0800EFA4  battery_voltage_hysteresis_tick_100ms  [control]
 * size=284 bytes
 * ========================================================================= */

/* Over/under-voltage hysteresis monitor [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void battery_voltage_hysteresis_tick_100ms(void)

{
  ushort *puVar1;
  ushort *puVar2;
  ushort *puVar3;
  
  DAT_20003e1b = _DAT_20001790;
  DAT_2000175a = (ushort)DAT_20003b82;
  DAT_2000175c = DAT_20003b82._2_2_;
  if ((int)((uint)(byte)DAT_20003c06 << 0x1c) < 0) {
    puVar1 = &DAT_2000176c;
    puVar2 = &DAT_2000176a;
    puVar3 = &DAT_20001768;
    DAT_2000177c = DAT_20001762;
    DAT_2000177e = DAT_20001764;
  }
  else {
    puVar1 = &DAT_20001774;
    DAT_2000177c = DAT_2000176e;
    puVar2 = &DAT_20001772;
    puVar3 = &DAT_20001770;
    DAT_2000177e = DAT_2000176e;
  }
  DAT_20001780 = *puVar3;
  DAT_20001782 = *puVar2;
  DAT_20001784 = *puVar1;
  switch(DAT_20001776) {
  case 0:
    _DAT_20001778 = 0;
    break;
  case 1:
    if (DAT_20001782 < (ushort)DAT_20003b82) {
      if (DAT_20001779 < 5) {
        _DAT_20001778 = CONCAT11(DAT_20001779 + 1,DAT_20001778);
        return;
      }
      _DAT_20001790 = CONCAT11(1,DAT_20001790);
      _DAT_20001778 = _DAT_20001778 & 0xff;
      DAT_20001776 = 6;
      DAT_20003e1b = _DAT_20001790;
      return;
    }
    if ((DAT_2000177e < (ushort)DAT_20003b82) &&
       ((DAT_2000177c < (ushort)DAT_20003b82 || (DAT_20001766 < DAT_20003b82._2_2_)))) {
      _DAT_20001778 = 0;
      DAT_2000177a = 0;
      _DAT_20001790 = 0;
      DAT_20003e1b = 0;
      return;
    }
    if (DAT_20001778 < 10) {
      _DAT_20001778 = CONCAT11(DAT_20001779,DAT_20001778 + 1);
      return;
    }
    _DAT_20001790 = CONCAT11(DAT_20001791,1);
    _DAT_20001778 = (ushort)DAT_20001779 << 8;
    DAT_20001776 = 4;
    DAT_20003e1b = _DAT_20001790;
    return;
  default:
    DAT_20001776 = 0;
    return;
  case 4:
    if ((ushort)DAT_20003b82 <= DAT_20001780) {
      DAT_2000177a = 0;
      return;
    }
    if (DAT_2000177a < 5) {
LAB_0800f07a:
      DAT_2000177a = DAT_2000177a + 1;
      return;
    }
    _DAT_20001790 = (ushort)DAT_20001791 << 8;
    break;
  case 6:
    if (DAT_20001784 < (ushort)DAT_20003b82) {
      DAT_2000177a = 0;
      return;
    }
    if (DAT_2000177a < 5) goto LAB_0800f07a;
    _DAT_20001790 = _DAT_20001790 & 0xff;
  }
  DAT_2000177a = 0;
  DAT_20001776 = 1;
  DAT_20003e1b = _DAT_20001790;
  return;
}



/* =========================================================================
 * 0x0800F0C8  fault_bitfield_tick_100ms  [control]
 * size=486 bytes
 * ========================================================================= */

/* Aggregates secondary fault bitfield [med] */

void fault_bitfield_tick_100ms(void)

{
  if (g_main_state_ctx[0x14] == '\x01') {
    if (-1 < (int)(g_bss_20001794 << 0x1c)) {
      g_bss_20001794 = g_bss_20001794 | 8;
      DAT_20003ec0._2_2_ = DAT_20003ec0._2_2_ + 1;
    }
    *DAT_20003e6c = 0x36;
  }
  else {
    g_bss_20001794 = g_bss_20001794 & 0xfffffff7;
  }
  if (DAT_20003ba0 == '\x01') {
    if (-1 < (int)(g_bss_20001794 << 0x1d)) {
      g_bss_20001794 = g_bss_20001794 | 4;
      DAT_20003ec0._0_2_ = (short)DAT_20003ec0 + 1;
    }
    *DAT_20003e6c = 0x33;
  }
  else {
    g_bss_20001794 = g_bss_20001794 & 0xfffffffb;
  }
  if (DAT_20003bff == '\x01') {
    if (-1 < (int)(g_bss_20001794 << 0x1e)) {
      g_bss_20001794 = g_bss_20001794 | 2;
      DAT_20003ebc._2_2_ = DAT_20003ebc._2_2_ + 1;
    }
    *DAT_20003e6c = 0x25;
  }
  else {
    g_bss_20001794 = g_bss_20001794 & 0xfffffffd;
  }
  if (DAT_20003e18 == '\x01') {
    if ((g_bss_20001794 & 1) == 0) {
      g_bss_20001794 = g_bss_20001794 | 1;
      DAT_20003ebc._0_2_ = (short)DAT_20003ebc + 1;
    }
  }
  else {
    g_bss_20001794 = g_bss_20001794 & 0xfffffffe;
  }
  if (DAT_20003e1d == '\x01') {
    if (-1 < (int)(DAT_20001798 << 0x1b)) {
      DAT_20001798 = DAT_20001798 | 0x10;
      DAT_20003ecc = DAT_20003ecc + 1;
    }
  }
  else {
    DAT_20001798 = DAT_20001798 & 0xffffffef;
  }
  if (DAT_20003e1f == '\x01') {
    if (-1 < (int)(DAT_20001798 << 0x1c)) {
      DAT_20001798 = DAT_20001798 | 8;
      DAT_20003ec8._2_2_ = DAT_20003ec8._2_2_ + 1;
    }
  }
  else {
    DAT_20001798 = DAT_20001798 & 0xfffffff7;
  }
  if (DAT_20003b9d == '\x01') {
    if (-1 < (int)(DAT_20001798 << 0x1d)) {
      DAT_20001798 = DAT_20001798 | 4;
      DAT_20003ec8._0_2_ = (short)DAT_20003ec8 + 1;
    }
    *DAT_20003e70 = 0x15;
  }
  else {
    DAT_20001798 = DAT_20001798 & 0xfffffffb;
  }
  if (DAT_20003e1e == '\x01') {
    if (-1 < (int)(DAT_20001798 << 0x1a)) {
      DAT_20001798 = DAT_20001798 | 0x20;
      DAT_20003eba = DAT_20003eba + 1;
    }
    *DAT_20003e70 = 0x14;
  }
  else {
    DAT_20001798 = DAT_20001798 & 0xffffffdf;
  }
  if (DAT_20003b9e == '\x01') {
    if (-1 < (int)(DAT_20001798 << 0x1e)) {
      DAT_20001798 = DAT_20001798 | 2;
      DAT_20003ec4._2_2_ = DAT_20003ec4._2_2_ + 1;
    }
    *DAT_20003e70 = 0x11;
  }
  else {
    DAT_20001798 = DAT_20001798 & 0xfffffffd;
  }
  if (DAT_20003e20 == '\x01') {
    if ((DAT_20001798 & 1) == 0) {
      DAT_20001798 = DAT_20001798 | 1;
      DAT_20003ec4._0_2_ = (short)DAT_20003ec4 + 1;
    }
    *DAT_20003e70 = 0x10;
  }
  else {
    DAT_20001798 = DAT_20001798 & 0xfffffffe;
  }
  DAT_20003e80 = g_bss_20001794;
  DAT_20003e84 = DAT_20001798;
  if ((g_bss_20001794 & 0xe) == 0) {
    *DAT_20003e6c = 0;
  }
  if ((DAT_20001798 & 0x27) == 0) {
    *DAT_20003e70 = 0;
    return;
  }
  return;
}



/* =========================================================================
 * 0x0800F2AE  sub_0800f2ae  [control]
 * size=48 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_0800f2ae(void)

{
  DAT_20001304 = _DAT_20003c8a;
  DAT_20001306 = DAT_20003c8c - 1;
  DAT_20001308 = (DAT_20003c8c >> 1) - 1;
  DAT_2000130a = (undefined1)DAT_20003c8e;
  return;
}



/* =========================================================================
 * 0x0800F2DE  brake_input_tick_10ms  [control]
 * size=204 bytes
 * ========================================================================= */

/* Debounced brake/pedal input, error 0x03 [med] */

void brake_input_tick_10ms(void)

{
  byte bVar1;
  uint uVar2;
  uint uVar3;
  
  uVar2 = (uint)DAT_2000130a;
  g_bss_20001300._0_1_ = DAT_20003bc8;
  g_bss_20001300._1_1_ = DAT_20003b9f;
  uVar3 = g_bss_20001168;
  if (g_bss_20001168 != 0) {
    uVar3 = 1;
  }
  if (uVar2 != 0) {
    uVar2 = 1;
  }
  g_bss_20001300._2_2_ = (short)(uVar3 & uVar2);
  if (DAT_20003bc8 == '\x01') {
    DAT_2000130d = 0;
  }
  else {
    if ((uVar3 & uVar2) == 0) {
      DAT_20001312 = 0;
      DAT_2000130d = 0;
      goto LAB_0800f362;
    }
    bVar1 = DAT_2000130d._1_1_ + 1;
    DAT_2000130d = CONCAT11(bVar1,(char)DAT_2000130d);
    if (bVar1 < 0xc9) {
      DAT_20001312 = 0;
      goto LAB_0800f362;
    }
    bVar1 = (char)DAT_2000130d + 1;
    DAT_2000130d = CONCAT11(200,bVar1);
    if (0x31 < bVar1) {
      DAT_20001312 = 0;
      if (100 < bVar1) {
        DAT_2000130d = 0xc800;
      }
      goto LAB_0800f362;
    }
  }
  DAT_20001312 = 1;
LAB_0800f362:
  if (DAT_20003b9f == '\x01') {
    DAT_20001310 = DAT_20001310 + 1;
    if (DAT_20001306 < DAT_20001310) {
      DAT_20001310 = 0;
    }
    DAT_20001313 = DAT_20001310 <= DAT_20001308;
  }
  else {
    DAT_20001313 = false;
    DAT_20001310 = 0;
  }
  DAT_20003e19._0_1_ = (byte)DAT_20001304 | DAT_20001312;
  if ((byte)DAT_20003e19 != 0) {
    DAT_20003e19._0_1_ = 1;
  }
  DAT_20003e19._1_1_ = DAT_20001304._1_1_ | DAT_20001313;
  if (DAT_20003e19._1_1_ != 0) {
    DAT_20003e19._1_1_ = 1;
  }
  return;
}



/* =========================================================================
 * 0x0800F3AA  can_message_dispatch  [control]
 * size=228 bytes
 * ========================================================================= */

/* Dispatches CAN message by class/type [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void can_message_dispatch(int param_1)

{
  byte bVar1;
  undefined2 uVar2;
  undefined1 uVar3;
  int iVar4;
  undefined2 *puVar5;
  undefined4 uVar6;
  ushort uVar7;
  undefined2 *puVar8;
  
  uVar7 = *(ushort *)((int)*(undefined4 **)(param_1 + 5) + 2) & 7;
  if ((uVar7 < 5) || (uVar7 == 7)) {
    *(short *)(*(int *)(param_1 + 0xc) + 10) = (short)**(undefined4 **)(param_1 + 5);
    iVar4 = *(int *)(param_1 + 0xc);
    *(byte *)(iVar4 + 5) = *(byte *)(*(int *)(param_1 + 5) + 2) & 7;
    iVar4 = can_message_field_extract(iVar4,0,0);
    bVar1 = *(byte *)(*(int *)(param_1 + 0xc) + 6);
    *(char *)(param_1 + 10) = (char)iVar4;
    *(byte *)(param_1 + 0xb) = bVar1;
    if (iVar4 != 0xff) {
      *(char *)(param_1 + 0x19) = (char)iVar4;
      puVar5 = *(undefined2 **)(param_1 + 5);
      *(undefined1 *)(param_1 + 0x18) = 0;
      if ((puVar5[1] & 7) == 1) {
        if ((bVar1 & 1) != 0) {
          return;
        }
        *(undefined1 *)(param_1 + 0x18) = 2;
        g_data_20000174._0_1_ = 0x86;
        puVar8 = *(undefined2 **)(param_1 + 0x1a);
        uVar2 = *puVar5;
        puVar8[1] = ((ushort)puVar5[1] >> 5 & 0xf8) + (puVar8[1] & 0xe000) + 0x203;
        *puVar8 = uVar2;
        *(undefined4 *)((int)puVar8 + 5) = DAT_20000194;
        uVar6 = _DAT_20000198;
      }
      else {
        if ((puVar5[1] & 7) != 0) {
          return;
        }
        if ((int)((uint)bVar1 << 0x1e) < 0) {
          return;
        }
        *(undefined1 *)(param_1 + 0x18) = 2;
        g_data_20000174._0_1_ = 0x87;
        puVar8 = *(undefined2 **)(param_1 + 0x1a);
        uVar2 = *puVar5;
        puVar8[1] = ((ushort)puVar5[1] >> 5 & 0xf8) + (puVar8[1] & 0xe000) + 0x203;
        *puVar8 = uVar2;
        *(uint *)((int)puVar8 + 5) = CONCAT13(DAT_20000199._3_1_,(undefined3)DAT_20000199);
        uVar6 = DAT_2000019d;
      }
      *(undefined1 *)(puVar8 + 2) = 4;
      *(undefined4 *)((int)puVar8 + 9) = uVar6;
      return;
    }
    uVar3 = 0xff;
  }
  else {
    uVar3 = 0;
  }
  *(undefined1 *)(param_1 + 0x18) = uVar3;
  return;
}



/* =========================================================================
 * 0x0800F490  can_message_field_extract  [control]
 * size=426 bytes
 * ========================================================================= */

/* Extracts fields from CAN payload [med] */

uint can_message_field_extract(int param_1,int param_2,undefined4 param_3,int param_4)

{
  byte bVar1;
  ushort uVar2;
  uint uVar3;
  undefined1 uVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  uint uVar8;
  int iVar9;
  bool bVar10;
  
  uVar5 = (uint)*(byte *)(param_1 + 0xb);
  *(undefined1 *)(param_1 + 7) = 0;
  if ((uVar5 - 0xf2 < 2) || (uVar5 == 0x60)) {
    if (param_2 != 0) {
      return 0xff;
    }
    uVar5 = (uint)*(byte *)(param_1 + 1);
    iVar9 = *(int *)(*(int *)(param_1 + 0xc) + 0xc);
    uVar6 = 0;
    *(byte *)(param_1 + 8) = *(byte *)(param_1 + 1);
    do {
      uVar3 = (uVar6 & 0xff) + (uVar5 & 0xff) >> 1;
      iVar7 = uVar3 * 0x11 + iVar9;
      uVar2 = *(ushort *)(iVar7 + 1);
      bVar10 = uVar2 <= *(ushort *)(param_1 + 10);
      if (*(ushort *)(param_1 + 10) == uVar2) {
        *(char *)(param_1 + 9) = (char)uVar3;
        if ((*(ushort *)(param_4 + 2) & 0xf8) != 0x10) {
          return 0xff;
        }
        uVar4 = *(undefined1 *)(iVar7 + 3);
        goto LAB_0800f510;
      }
      if (bVar10) {
        uVar6 = uVar3 + 1;
      }
      if (bVar10) {
        *(char *)(param_1 + 7) = (char)uVar6;
      }
      else {
        uVar5 = uVar3 - 1;
      }
      if (!bVar10) {
        *(char *)(param_1 + 8) = (char)uVar5;
      }
    } while ((uVar6 & 0xff) <= (uVar5 & 0xff));
  }
  else {
    if (uVar5 - 0x11 < 0x1f) {
      if ((*(ushort *)(param_4 + 2) & 0xf8) != 0xf8) {
        return 0xff;
      }
      if (*(char *)(param_1 + 5) != '\a') {
        return 0xff;
      }
    }
    else {
      if (0x1f < uVar5 - 0x30) {
        if ((uVar5 != 0xf0) && ((char)*(byte *)(param_1 + 0xb) < 'a')) {
          return 0xff;
        }
        if ((*(ushort *)(param_4 + 2) & 0xf8) != 0x10) {
          return 0xff;
        }
        if (1 < *(byte *)(param_1 + 5)) {
          return 0xff;
        }
        uVar5 = (uint)*(byte *)(param_1 + 2);
        iVar9 = *(int *)(*(int *)(param_1 + 0xc) + 8);
        uVar6 = 0;
        *(byte *)(param_1 + 8) = *(byte *)(param_1 + 2);
        while( true ) {
          uVar3 = (uVar6 & 0xff) + (uVar5 & 0xff) >> 1;
          uVar2 = *(ushort *)(uVar3 * 0x13 + iVar9 + 1);
          bVar10 = uVar2 <= *(ushort *)(param_1 + 10);
          if (*(ushort *)(param_1 + 10) == uVar2) break;
          if (bVar10) {
            uVar6 = uVar3 + 1;
          }
          if (bVar10) {
            *(char *)(param_1 + 7) = (char)uVar6;
          }
          else {
            uVar5 = uVar3 - 1;
          }
          if (!bVar10) {
            *(char *)(param_1 + 8) = (char)uVar5;
          }
          if ((uVar5 & 0xff) < (uVar6 & 0xff)) {
            *(char *)(param_1 + 9) = (char)uVar3;
            return 0xff;
          }
        }
        *(char *)(param_1 + 9) = (char)uVar3;
        if ((*(ushort *)(param_4 + 2) & 0xf8) != 0x10) {
          return 0xff;
        }
        uVar5 = (uint)*(byte *)(uVar3 * 0x13 + iVar9 + 4);
        if (((uint)*(ushort *)(param_4 + 2) << 0x13) >> 0x1b == uVar5 || uVar5 == 0x20) {
          *(undefined1 *)(param_1 + 6) = *(undefined1 *)(uVar3 * 0x13 + iVar9 + 3);
          return uVar3;
        }
        return 0xff;
      }
      if ((*(ushort *)(param_4 + 2) & 0xf8) != 0xf8) {
        return 0xff;
      }
      if (*(char *)(param_1 + 5) != '\0') {
        return 0xff;
      }
    }
    uVar5 = (uint)*(byte *)(param_1 + 3);
    iVar9 = *(int *)(*(int *)(param_1 + 0xc) + 0x10);
    uVar6 = 0;
    *(byte *)(param_1 + 8) = *(byte *)(param_1 + 3);
    do {
      uVar8 = (uVar5 & 0xff) + (uVar6 & 0xff);
      uVar3 = uVar8 >> 1;
      uVar2 = *(ushort *)(iVar9 + (uVar3 * 8 - (uVar8 >> 1)) * 2 + 1);
      bVar10 = uVar2 <= *(ushort *)(param_1 + 10);
      if (*(ushort *)(param_1 + 10) == uVar2) {
        iVar9 = iVar9 + uVar3 * 0xe;
        bVar1 = *(byte *)(iVar9 + 4);
        *(char *)(param_1 + 9) = (char)uVar3;
        if ((bVar1 != 0x20) && ((*(byte *)(param_4 + 3) & 0x1f) != bVar1)) {
          return 0xff;
        }
        uVar4 = *(undefined1 *)(iVar9 + 3);
LAB_0800f510:
        *(undefined1 *)(param_1 + 6) = uVar4;
        return uVar3;
      }
      if (bVar10) {
        uVar6 = uVar3 + 1;
      }
      if (bVar10) {
        *(char *)(param_1 + 7) = (char)uVar6;
      }
      else {
        uVar5 = uVar3 - 1;
      }
      if (!bVar10) {
        *(char *)(param_1 + 8) = (char)uVar5;
      }
    } while ((uVar6 & 0xff) <= (uVar5 & 0xff));
  }
  *(char *)(param_1 + 9) = (char)uVar3;
  return 0xff;
}



/* =========================================================================
 * 0x0800F710  can_tx_error_count_get  [control]
 * size=8 bytes
 * ========================================================================= */

/* Returns CAN ESR[23:16], the 8-bit transmit error counter [high] */

uint can_tx_error_count_get(int param_1)

{
  return (uint)(*(int *)(param_1 + 0x18) << 8) >> 0x18;
}



/* =========================================================================
 * 0x0800F718  can_timing_init  [control]
 * size=258 bytes
 * ========================================================================= */

/* CAN MCR/BTR timing setup [high] */

uint can_timing_init(uint *param_1,ushort *param_2)

{
  uint uVar1;
  
  *param_1 = *param_1 & 0xfffffffd;
  *param_1 = *param_1 | 1;
  uVar1 = 0xffff;
  do {
    if (uVar1 <= uVar1 - 1) break;
    uVar1 = uVar1 - 1;
  } while ((param_1[1] & 1) == 0);
  if ((param_1[1] & 1) == 0) {
    return 0;
  }
  uVar1 = *param_1 & 0xffffff7f;
  if ((char)param_2[3] == '\x01') {
    uVar1 = *param_1 | 0x80;
  }
  *param_1 = uVar1;
  uVar1 = *param_1 & 0xffffffbf;
  if (*(char *)((int)param_2 + 7) == '\x01') {
    uVar1 = *param_1 | 0x40;
  }
  *param_1 = uVar1;
  uVar1 = *param_1 & 0xffffffdf;
  if ((char)param_2[4] == '\x01') {
    uVar1 = *param_1 | 0x20;
  }
  *param_1 = uVar1;
  uVar1 = *param_1 & 0xffffffef;
  if (*(char *)((int)param_2 + 9) == '\x01') {
    uVar1 = *param_1 | 0x10;
  }
  *param_1 = uVar1;
  uVar1 = *param_1 & 0xfffffff7;
  if ((char)param_2[5] == '\x01') {
    uVar1 = *param_1 | 8;
  }
  *param_1 = uVar1;
  uVar1 = *param_1 & 0xfffffffb;
  if (*(char *)((int)param_2 + 0xb) == '\x01') {
    uVar1 = *param_1 | 4;
  }
  *param_1 = uVar1;
  param_1[7] = *param_2 - 1 |
               (uint)*(byte *)((int)param_2 + 3) << 0x18 | (uint)(byte)param_2[1] << 0x1e |
               (uint)(byte)param_2[2] << 0x10 | (uint)*(byte *)((int)param_2 + 5) << 0x14;
  *param_1 = *param_1 & 0xfffffffe;
  uVar1 = 0xffff;
  do {
    if (uVar1 <= uVar1 - 1) break;
    uVar1 = uVar1 - 1;
  } while ((param_1[1] & 1) != 0);
  return ~param_1[1] & 1;
}



/* =========================================================================
 * 0x0800F81A  can_fifo_pending_get  [control]
 * size=24 bytes
 * ========================================================================= */

/* FIFO pending count [high] */

uint can_fifo_pending_get(int param_1,int param_2)

{
  uint *puVar1;
  
  if (param_2 == 1) {
    puVar1 = (uint *)(param_1 + 0x10);
  }
  else {
    if (param_2 != 0) {
      return 0;
    }
    puVar1 = (uint *)(param_1 + 0xc);
  }
  return *puVar1 & 3;
}



/* =========================================================================
 * 0x0800F832  can_receive_fifo  [control]
 * size=160 bytes
 * ========================================================================= */

/* Read FIFO mailbox to RX struct, release [high] */

void can_receive_fifo(int param_1,int param_2,uint *param_3)

{
  uint uVar1;
  int iVar2;
  bool bVar3;
  
  iVar2 = param_1 + param_2 * 0x10;
  uVar1 = *(uint *)(iVar2 + 0x1b0) & 4;
  bVar3 = uVar1 != 0;
  *(char *)(param_3 + 2) = (char)uVar1;
  if (bVar3) {
    uVar1 = *(uint *)(iVar2 + 0x1b0) >> 3;
  }
  if (bVar3) {
    param_3[1] = uVar1;
  }
  else {
    *param_3 = *(uint *)(iVar2 + 0x1b0) >> 0x15;
  }
  *(byte *)((int)param_3 + 9) = (byte)*(undefined4 *)(iVar2 + 0x1b0) & 2;
  *(byte *)((int)param_3 + 10) = (byte)*(undefined4 *)(iVar2 + 0x1b4) & 0xf;
  *(char *)((int)param_3 + 0x13) = (char)((uint)*(undefined4 *)(iVar2 + 0x1b4) >> 8);
  *(char *)((int)param_3 + 0xb) = (char)*(undefined4 *)(iVar2 + 0x1b8);
  *(char *)(param_3 + 3) = (char)((uint)*(undefined4 *)(iVar2 + 0x1b8) >> 8);
  *(char *)((int)param_3 + 0xd) = (char)((uint)*(undefined4 *)(iVar2 + 0x1b8) >> 0x10);
  *(char *)((int)param_3 + 0xe) = (char)((uint)*(undefined4 *)(iVar2 + 0x1b8) >> 0x18);
  *(char *)((int)param_3 + 0xf) = (char)*(undefined4 *)(iVar2 + 0x1bc);
  *(char *)(param_3 + 4) = (char)((uint)*(undefined4 *)(iVar2 + 0x1bc) >> 8);
  *(char *)((int)param_3 + 0x11) = (char)((uint)*(undefined4 *)(iVar2 + 0x1bc) >> 0x10);
  *(char *)((int)param_3 + 0x12) = (char)((uint)*(undefined4 *)(iVar2 + 0x1bc) >> 0x18);
  iVar2 = 0x10;
  if (param_2 == 0) {
    iVar2 = 0xc;
  }
  *(uint *)(param_1 + iVar2) = *(uint *)(param_1 + iVar2) | 0x20;
  return;
}



/* =========================================================================
 * 0x0800F8D2  can_timing_struct_init  [control]
 * size=20 bytes
 * ========================================================================= */

/* Default timing struct 0x203 [med] */

void can_timing_struct_init(undefined4 *param_1)

{
  *(undefined4 *)((int)param_1 + 6) = 0;
  *(undefined2 *)((int)param_1 + 10) = 0;
  *(undefined2 *)(param_1 + 1) = 0x203;
  *param_1 = 1;
  return;
}



/* =========================================================================
 * 0x0800F8E6  can_tx_transmit  [control]
 * size=156 bytes
 * ========================================================================= */

/* Loads TX mailbox 0/1/2 and transmits [high] */

int can_tx_transmit(int param_1,int *param_2)

{
  byte bVar1;
  int iVar2;
  uint uVar3;
  uint *puVar4;
  
  if (*(int *)(param_1 + 8) << 5 < 0) {
    iVar2 = 0;
  }
  else if (*(int *)(param_1 + 8) << 4 < 0) {
    iVar2 = 1;
  }
  else {
    if (-1 < *(int *)(param_1 + 8) << 3) {
      return 4;
    }
    iVar2 = 2;
  }
  param_1 = param_1 + iVar2 * 0x10;
  puVar4 = (uint *)(param_1 + 0x180);
  *(uint *)(param_1 + 0x180) = *(uint *)(param_1 + 0x180) & 1;
  if (*(byte *)(param_2 + 2) == 0) {
    uVar3 = *param_2 << 0x15;
  }
  else {
    uVar3 = (uint)*(byte *)(param_2 + 2) | param_2[1] << 3;
  }
  bVar1 = *(byte *)((int)param_2 + 10);
  *puVar4 = *(byte *)((int)param_2 + 9) | uVar3 | *puVar4;
  uVar3 = bVar1 & 0xf;
  *(char *)((int)param_2 + 10) = (char)uVar3;
  *(uint *)(param_1 + 0x184) = *(uint *)(param_1 + 0x184) & 0xfffffff0;
  *(uint *)(param_1 + 0x184) = uVar3 | *(uint *)(param_1 + 0x184);
  *(undefined4 *)(param_1 + 0x188) = *(undefined4 *)((int)param_2 + 0xb);
  *(undefined4 *)(param_1 + 0x18c) = *(undefined4 *)((int)param_2 + 0xf);
  *puVar4 = *puVar4 | 1;
  return iVar2;
}



/* =========================================================================
 * 0x0800F984  can_parser_decode  [control]
 * size=1144 bytes
 * ========================================================================= */

/* Decode ext-ID class/group/type/cmd [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void can_parser_decode(int param_1)

{
  char cVar1;
  ushort uVar2;
  undefined1 uVar3;
  byte bVar4;
  int iVar5;
  short *psVar6;
  byte *pbVar7;
  char *pcVar8;
  undefined4 *puVar9;
  undefined4 uVar10;
  uint uVar11;
  undefined2 *puVar12;
  uint uVar13;
  int iVar14;
  byte bVar15;
  short sVar16;
  undefined1 *puVar17;
  byte bVar18;
  undefined1 *puVar19;
  
  uVar11 = 0;
  *(undefined1 *)(param_1 + 0x1d0) = 0;
  bVar4 = *(byte *)(*(int *)(param_1 + 7) + 3);
  *(undefined1 *)(param_1 + 0x11) = 0;
  bVar4 = bVar4 & 0x1f;
  if (*(byte *)(*(int *)(param_1 + 0x27) + 1) != bVar4) {
    uVar13 = 0;
    do {
      uVar11 = uVar13 + 1;
      *(char *)(param_1 + 0x11) = (char)uVar11;
      if (uVar13 == 8) goto LAB_0800fa2a;
      pbVar7 = (byte *)(*(int *)(param_1 + 0x27) + 2 + uVar13);
      uVar13 = uVar11;
    } while (*pbVar7 != bVar4);
    uVar11 = uVar11 & 0xff;
  }
  if (uVar11 < 9) {
    *(undefined1 *)(param_1 + 0x2b) = (char)uVar11;
    can_message_dispatch((undefined1 *)(param_1 + 0x2b));
    cVar1 = *(char *)(param_1 + 0x43);
    *(char *)(param_1 + 0xe) = cVar1;
    *(undefined1 *)(param_1 + 0xf) = *(undefined1 *)(param_1 + 0x44);
    if (cVar1 != -1) {
      if (cVar1 == '\0') {
        iVar5 = *(int *)(param_1 + 7);
        uVar2 = *(ushort *)(iVar5 + 2);
        uVar13 = (uint)uVar2;
        uVar11 = (uVar13 << 0x18) >> 0x1b;
        if (uVar11 == 0x1f) {
          bVar4 = *(byte *)(param_1 + 0xf);
          iVar14 = *(int *)(*(int *)(param_1 + 0x23) + 0x10) + (uint)bVar4 * 0xe;
          bVar18 = *(byte *)(iVar14 + 5);
          bVar15 = *(byte *)(iVar5 + 4);
          if (bVar18 < *(byte *)(iVar5 + 4)) {
            bVar15 = bVar18;
          }
          *(byte *)(param_1 + 0xc) = bVar15;
          *(undefined1 *)(param_1 + 0xb) = 0;
          if (bVar15 != 0) {
            **(undefined1 **)(iVar14 + 6) = *(undefined1 *)(iVar5 + 5);
            while( true ) {
              bVar4 = *(char *)(param_1 + 0xb) + 1;
              *(byte *)(param_1 + 0xb) = bVar4;
              if (*(byte *)(param_1 + 0xc) <= bVar4) break;
              *(undefined1 *)
               (*(int *)(*(int *)(*(int *)(param_1 + 0x23) + 0x10) +
                         (uint)*(byte *)(param_1 + 0xf) * 0xe + 6) + (uint)bVar4) =
                   *(undefined1 *)(*(int *)(param_1 + 7) + (uint)bVar4 + 5);
            }
            bVar4 = *(byte *)(param_1 + 0xf);
          }
          pbVar7 = *(byte **)(param_1 + 0x1d1);
LAB_0800fd96:
          *pbVar7 = bVar4;
          return;
        }
        if (uVar11 != 2) {
          return;
        }
        if ((uVar2 & 7) == 0) {
          if ((*(byte *)(iVar5 + 1) != 0x60) && (*(byte *)(iVar5 + 1) < 0xf2)) {
            *(undefined1 *)(param_1 + 0x49) = *(undefined1 *)(param_1 + 0xf);
            can_handler_copy_tx((undefined1 *)(param_1 + 0x49));
            *(undefined1 *)(param_1 + 0x1d0) = *(undefined1 *)(param_1 + 0x59);
            return;
          }
        }
        else if ((((uVar13 & 7) == 1) && (*(byte *)(iVar5 + 1) != 0x60)) &&
                (*(byte *)(iVar5 + 1) < 0xf2)) {
          *(undefined1 *)(param_1 + 0x76) = *(undefined1 *)(param_1 + 0xf);
          can_handler_simple_reply((undefined1 *)(param_1 + 0x76));
          *(undefined2 *)(param_1 + 0x1cf) = *(undefined2 *)(param_1 + 0x85);
          return;
        }
        bVar4 = *(byte *)(param_1 + 0x11);
        if (*(char *)(param_1 + (uint)bVar4 + 0x12) != '\0') {
          return;
        }
        if ((((uVar2 & 7) == 0) && ((*(char *)(iVar5 + 1) == '`' || (*(char *)(iVar5 + 1) == -0xe)))
            ) || ((int)(uVar13 << 0x1d) < 0)) {
          *(undefined1 *)(param_1 + 0x8f) = *(undefined1 *)(param_1 + 0xf);
          *(byte *)(param_1 + 0x90) = bVar4;
          *(undefined2 *)(param_1 + 0x92) = *(undefined2 *)(param_1 + 1);
          *(undefined1 *)(param_1 + 0x91) = 1;
          can_handler_a_dispatch((undefined1 *)(param_1 + 0x8f));
          pcVar8 = *(char **)(param_1 + 3);
          cVar1 = *pcVar8;
          if ((cVar1 < '\0') || ((*(ushort *)(*(int *)(param_1 + 0x9c) + 2) & 7) == 6)) {
            puVar17 = *(undefined1 **)(param_1 + 0x1dd);
            uVar3 = *(undefined1 *)((uint)*(byte *)(param_1 + 0x90) + param_1 + 0xbf);
            puVar17[2] = cVar1;
            *puVar17 = uVar3;
            puVar17[1] = 0;
            *pcVar8 = '\0';
          }
          uVar3 = *(undefined1 *)(param_1 + 0x114);
        }
        else {
          if ((1 < *(byte *)(iVar5 + 1) - 0xf2) && (*(byte *)(iVar5 + 1) != 0x60)) {
            return;
          }
          if (2 < (uVar13 & 7) - 1) {
            return;
          }
          *(undefined2 *)(param_1 + 0x144) = *(undefined2 *)(param_1 + 1);
          *(undefined1 *)(param_1 + 0x141) = *(undefined1 *)(param_1 + 0xf);
          *(byte *)(param_1 + 0x142) = bVar4;
          *(undefined1 *)(param_1 + 0x143) = 1;
          can_handler_stream_process(param_1 + 0x141);
          pcVar8 = *(char **)(param_1 + 3);
          cVar1 = *pcVar8;
          if ((cVar1 < '\0') || ((*(ushort *)(*(int *)(param_1 + 0x14e) + 2) & 7) == 1)) {
            puVar17 = *(undefined1 **)(param_1 + 0x1dd);
            uVar3 = *(undefined1 *)(param_1 + 0x141);
            puVar17[2] = cVar1;
            *puVar17 = uVar3;
            puVar17[1] = 1;
            *pcVar8 = '\0';
          }
          uVar3 = *(undefined1 *)(param_1 + 0x1c2);
        }
      }
      else {
        uVar3 = 1;
      }
      *(undefined1 *)(param_1 + 0x1d0) = uVar3;
      return;
    }
  }
  else {
LAB_0800fa2a:
    *(undefined1 *)(param_1 + 0xe) = 0xff;
  }
  iVar5 = **(int **)(param_1 + 0x23);
  *(undefined1 *)(param_1 + 0xb) = 0;
  psVar6 = *(short **)(param_1 + 7);
  pbVar7 = (byte *)(iVar5 + 2);
  iVar5 = 1;
  do {
    sVar16 = *psVar6;
    if (sVar16 == *(short *)(pbVar7 + 2)) {
      uVar11 = (uint)(ushort)psVar6[1];
      if ((((pbVar7[-1] == 0x20) || ((uVar11 << 0x13) >> 0x1b == (uint)pbVar7[-1])) &&
          ((uVar11 << 0x18) >> 0x1b == (uint)*pbVar7)) && ((uVar11 & 7) == (uint)pbVar7[1])) {
        if ((sVar16 == 0x4000) || (sVar16 == 0x2000)) {
          *(undefined1 *)(param_1 + 0x1cf) = 1;
          sVar16 = *psVar6;
        }
        if (sVar16 == 0x3203) {
          if ((psVar6[1] & 7U) == 1) {
            _DAT_20004183 = DAT_20004691;
            DAT_20004187 = DAT_20004695;
            if ((DAT_20004147 != 0x2111) &&
               (_DAT_20004183 = DAT_20004b9f, DAT_20004187 = DAT_20004ba3, DAT_20004147 != -0x78ec))
            {
              if (DAT_20004147 == 0x4712) {
                iVar5 = 0x1029;
                DAT_20004187 = DAT_200050b1;
              }
              else {
                iVar5 = 0x1537;
                DAT_20004187 = DAT_200055bf;
              }
              _DAT_20004183 = *(undefined4 *)((int)&g_param_store + iVar5);
            }
          }
          else if ((psVar6[1] & 7U) == 0) {
            **(char **)(param_1 + 0x1e1) = **(char **)(param_1 + 0x1e1) + '\x01';
            if (DAT_20004147 == 0x2111) {
              puVar12 = &DAT_20004689;
            }
            else if (DAT_20004147 == -0x78ec) {
              puVar12 = &DAT_20004b97;
            }
            else {
              if (DAT_20004147 != 0x4712) {
                **(char **)(param_1 + 0x1e1) = **(char **)(param_1 + 0x1e1) + -1;
                **(char **)(param_1 + 0x1fd) = **(char **)(param_1 + 0x1fd) + '\x01';
                goto LAB_0800fc82;
              }
              puVar12 = &DAT_200050a5;
            }
            memcpy(&DAT_2000417b,puVar12,0x50e);
          }
        }
LAB_0800fc82:
        uVar11 = (uint)*(byte *)(param_1 + 0xb);
        iVar5 = **(int **)(param_1 + 0x23);
        cVar1 = *(char *)(uVar11 * 0x16 + iVar5 + 7);
        *(undefined1 *)(param_1 + 0xc) = 0;
        if (cVar1 != '\0') {
          uVar13 = 0;
          do {
            *(undefined1 *)(*(int *)(uVar11 * 0x16 + iVar5 + 8) + uVar13) =
                 *(undefined1 *)(*(int *)(param_1 + 7) + uVar13 + 5);
            uVar11 = (uint)*(byte *)(param_1 + 0xb);
            iVar5 = **(int **)(param_1 + 0x23);
            bVar18 = *(char *)(param_1 + 0xc) + 1;
            bVar4 = *(byte *)(uVar11 * 0x16 + iVar5 + 7);
            uVar13 = (uint)bVar18;
            *(byte *)(param_1 + 0xc) = bVar18;
          } while (uVar13 < bVar4);
        }
        puVar19 = *(undefined1 **)(param_1 + 0x1d5);
        puVar17 = *(undefined1 **)(param_1 + 3);
        *puVar19 = (char)uVar11;
        cVar1 = *(char *)(uVar11 * 0x16 + iVar5 + 0xc);
        puVar19[1] = *puVar17;
        if (cVar1 == '\x01') {
          **(undefined2 **)(param_1 + 0x205) = *(undefined2 *)(uVar11 * 0x16 + iVar5 + 4);
          *(ushort *)(*(int *)(param_1 + 0x205) + 2) =
               (*(ushort *)(*(int *)(param_1 + 0x205) + 2) & 0xe0ff) + 0x200;
          *(ushort *)(*(int *)(param_1 + 0x205) + 2) =
               *(ushort *)(*(int *)(param_1 + 0x205) + 2) & 0xff07 |
               (*(ushort *)(*(int *)(param_1 + 7) + 2) >> 8 & 0x1f) << 3;
          *(ushort *)(*(int *)(param_1 + 0x205) + 2) =
               *(ushort *)(*(int *)(param_1 + 0x205) + 2) & 0xfffa | 2;
          uVar11 = (uint)*(byte *)(param_1 + 0xb);
          iVar14 = **(int **)(param_1 + 0x23);
          iVar5 = *(int *)(uVar11 * 0x16 + iVar14 + 0xe);
          *(undefined1 *)(param_1 + 0x1d0) = 1;
          if (iVar5 == 0) {
            *(undefined1 *)(*(int *)(param_1 + 0x205) + 4) = 0;
          }
          else {
            if (0x7fffffff < (uint)(int)**(char **)(param_1 + 3)) {
              *(ushort *)(*(int *)(param_1 + 0x205) + 2) =
                   *(ushort *)(*(int *)(param_1 + 0x205) + 2) & 0xfffb | 3;
              uVar11 = (uint)*(byte *)(param_1 + 0xb);
              iVar14 = **(int **)(param_1 + 0x23);
            }
            iVar14 = uVar11 * 0x16 + iVar14;
            iVar5 = *(int *)(param_1 + 0x205);
            puVar9 = *(undefined4 **)(iVar14 + 0xe);
            *(undefined1 *)(iVar5 + 4) = *(undefined1 *)(iVar14 + 0xd);
            uVar10 = *puVar9;
            *(undefined4 *)(iVar5 + 9) = puVar9[1];
            *(undefined4 *)(iVar5 + 5) = uVar10;
          }
        }
        pbVar7 = *(byte **)(param_1 + 3);
        bVar4 = 0;
        goto LAB_0800fd96;
      }
    }
    *(char *)(param_1 + 0xb) = (char)iVar5;
    iVar5 = iVar5 + 1;
    pbVar7 = pbVar7 + 0x16;
    if (iVar5 == 8) {
      return;
    }
  } while( true );
}



/* =========================================================================
 * 0x0800FDFC  can_dispatch_retry  [control]
 * size=70 bytes
 * ========================================================================= */

/* Retry dispatch: parser or RR handlers [high] */

undefined1 can_dispatch_retry(int param_1)

{
  *(undefined1 *)(param_1 + 0x1d0) = 0;
  if (**(int **)(param_1 + 7) == 0) {
    if (*(int *)(*(int *)(param_1 + 0x1b) + 0x76) == 0) {
      if (*(int *)(*(int *)(param_1 + 0x1f) + 1) == 0) {
        return 0;
      }
      can_handler_rr_b(param_1);
    }
    else {
      can_handler_rr_a(param_1);
    }
  }
  else {
    can_parser_decode(param_1);
  }
  return *(undefined1 *)(param_1 + 0x1d0);
}



/* =========================================================================
 * 0x0800FE42  can_node_timeout_monitor  [control]
 * size=302 bytes
 * ========================================================================= */

/* 2000-tick node presence timeouts (classes 3,5,9 + 0x400/500/700/900) [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void can_node_timeout_monitor(void)

{
  uint uVar1;
  uint uVar2;
  
  uVar1 = (uint)DAT_200017a4;
  if ((int)(uVar1 << 0x1d) < 0) {
    uVar2 = *(byte *)(DAT_200017a8 + 3) & 0x1f;
    if ((uVar2 < 10) && ((1 << uVar2 & 0x228U) != 0)) {
      _DAT_200017ac = 0;
      DAT_200017b6 = DAT_200017b6 & 0xfffb;
    }
    else {
      _DAT_200017ac = _DAT_200017ac + 1;
      if ((ushort)g_bss_200017a0 <= _DAT_200017ac) {
        DAT_200017b6 = DAT_200017b6 | 4;
      }
    }
  }
  if ((int)(uVar1 << 0x1c) < 0) {
    if ((*(ushort *)(DAT_200017a8 + 2) & 0x1f00) == 0x400) {
      DAT_200017ae = 0;
      DAT_200017b6 = DAT_200017b6 & 0xfff7;
    }
    else {
      DAT_200017ae = DAT_200017ae + 1;
      if (g_bss_200017a0._2_2_ <= DAT_200017ae) {
        DAT_200017b6 = DAT_200017b6 | 8;
      }
    }
  }
  if ((*(ushort *)(DAT_200017a8 + 2) & 0x1f00) == 0x500) {
    _DAT_200017b0 = 0;
    DAT_200017b6 = DAT_200017b6 & 0xffef;
  }
  else {
    _DAT_200017b0 = _DAT_200017b0 + 1;
    if (1999 < _DAT_200017b0) {
      DAT_200017b6 = DAT_200017b6 | 0x10;
    }
  }
  if ((int)(uVar1 << 0x19) < 0) {
    if ((*(ushort *)(DAT_200017a8 + 2) & 0x1f00) == 0x700) {
      DAT_200017b2 = 0;
      DAT_200017b6 = DAT_200017b6 & 0xffbf;
    }
    else {
      DAT_200017b2 = DAT_200017b2 + 1;
      if (1999 < DAT_200017b2) {
        DAT_200017b6 = DAT_200017b6 | 0x40;
      }
    }
  }
  if ((int)(uVar1 << 0x17) < 0) {
    if ((*(ushort *)(DAT_200017a8 + 2) & 0x1f00) == 0x900) {
      _DAT_200017b4 = 0;
      DAT_200017b6 = DAT_200017b6 & 0xfeff;
    }
    else {
      _DAT_200017b4 = _DAT_200017b4 + 1;
      if (_DAT_200017b4 < 2000) {
        return;
      }
      _DAT_200017b4 = 2000;
      DAT_200017b6 = DAT_200017b6 | 0x100;
    }
  }
  return;
}



/* =========================================================================
 * 0x0800FF70  can_node_timeout_reset  [control]
 * size=18 bytes
 * ========================================================================= */

/* Zero timeout counters [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void can_node_timeout_reset(void)

{
  _DAT_200017ac = 0;
  _DAT_200017b0 = 0;
  _DAT_200017b4 = 0;
  return;
}



/* =========================================================================
 * 0x0800FFD0  can_frame_checksum_verify  [control]
 * size=66 bytes
 * ========================================================================= */

/* Sum-byte checksum verify [med] */

bool can_frame_checksum_verify(int *param_1)

{
  char *pcVar1;
  char cVar2;
  uint uVar3;
  uint uVar4;
  
  uVar4 = (uint)*(byte *)(param_1 + 1);
  cVar2 = '\0';
  *(undefined2 *)((int)param_1 + 5) = 0;
  if (uVar4 == 0) {
    uVar4 = 0;
  }
  else {
    cVar2 = '\0';
    uVar3 = 0;
    do {
      pcVar1 = (char *)(*param_1 + uVar3);
      uVar3 = uVar3 + 1;
      cVar2 = cVar2 + *pcVar1;
      *(char *)((int)param_1 + 6) = cVar2;
      *(char *)((int)param_1 + 5) = (char)uVar3;
    } while (uVar3 < uVar4);
  }
  return *(char *)(*param_1 + uVar4) == cVar2;
}



/* =========================================================================
 * 0x08010012  can_handler_a_dispatch  [control]
 * size=134 bytes
 * ========================================================================= */

/* Type1/2 dispatch to 10098/1080C [med] */

void can_handler_a_dispatch(int param_1)

{
  byte bVar1;
  
  *(undefined1 *)(param_1 + 0x85) = 0;
  if (*(char *)(param_1 + 2) == '\x02') {
    *(undefined1 *)(param_1 + 0x47) = *(undefined1 *)(param_1 + 1);
    *(undefined2 *)(param_1 + 0x48) = *(undefined2 *)(param_1 + 3);
    can_handler_retry_1000((undefined1 *)(param_1 + 0x47));
    if (*(char *)(*(int *)(param_1 + 0x86) + (uint)*(byte *)(param_1 + 0x56) + 5) == '\x03') {
      bVar1 = *(byte *)(param_1 + 1);
      *(undefined1 *)(param_1 + (uint)bVar1 + 0x66) = 0;
      *(ushort *)(*(int *)(param_1 + 0xae) + 2) =
           *(ushort *)(*(int *)(param_1 + 0xae) + 2) & 0xff07 |
           (*(byte *)((uint)bVar1 + *(int *)(param_1 + 0x86) + 0x20) & 0x1f) << 3;
      **(undefined2 **)(param_1 + 0xae) =
           *(undefined2 *)(param_1 + (uint)*(byte *)(param_1 + 1) * 2 + 0x6f);
    }
    *(undefined1 *)(param_1 + 0x85) = *(undefined1 *)(param_1 + 0x55);
    return;
  }
  if (*(char *)(param_1 + 2) != '\x01') {
    return;
  }
  can_handler_a_process(param_1);
  return;
}



/* =========================================================================
 * 0x08010098  can_handler_a_process  [control]
 * size=1188 bytes
 * ========================================================================= */

/* Large type-1 payload handler [low] */

void can_handler_a_process(byte *param_1)

{
  byte *pbVar1;
  byte *pbVar2;
  ushort uVar3;
  undefined2 uVar4;
  short sVar5;
  uint uVar6;
  char *pcVar7;
  byte *pbVar8;
  undefined2 *puVar9;
  char cVar10;
  short *psVar11;
  ushort *puVar12;
  ushort uVar13;
  int iVar14;
  uint uVar15;
  ushort *puVar16;
  byte bVar17;
  
  if ((*(ushort *)(*(int *)(param_1 + 0xd) + 2) & 7) == 0) {
    *(undefined1 *)(*(int *)(param_1 + 0x86) + (uint)param_1[1] + 5) = 0;
    param_1[param_1[1] + 0x66] = 0;
LAB_080100ce:
    if (DAT_20004147 == 0x2111) {
      puVar9 = &DAT_20004689;
LAB_08010214:
      memcpy(&DAT_2000417b,puVar9,0x50e);
    }
    else {
      if (DAT_20004147 == -0x78ec) {
        puVar9 = &DAT_20004b97;
        goto LAB_08010214;
      }
      if (DAT_20004147 == 0x4712) {
        iVar14 = 0x1021;
LAB_0801020e:
        puVar9 = (undefined2 *)((int)&g_param_store + iVar14);
        goto LAB_08010214;
      }
      if (DAT_20004162 == -0x56) {
        iVar14 = 0x152f;
        goto LAB_0801020e;
      }
    }
    puVar12 = *(ushort **)(param_1 + 0xd);
    uVar6 = (uint)param_1[1];
    *(ushort *)(param_1 + uVar6 * 2 + 0x6f) = *puVar12;
    if ((puVar12[1] & 7) == 0) {
      if ((char)puVar12[2] == '\x02') {
        uVar13 = *(ushort *)((int)puVar12 + 5);
LAB_0801024e:
        *(ushort *)(param_1 + 0x13) = uVar13;
      }
      else {
        if ((char)puVar12[2] == '\x01') {
          uVar13 = (ushort)*(byte *)((int)puVar12 + 5);
          goto LAB_0801024e;
        }
        uVar13 = 0xffff;
        param_1[0x13] = 0xff;
        param_1[0x14] = 0xff;
        **(undefined1 **)(param_1 + 9) = 0x8a;
      }
      uVar15 = (uint)*(ushort *)(param_1 + uVar6 * 2 + 0x6f);
      if ((uVar15 - 0x6000 < 6) || (uVar15 == 0x60e0)) {
        bVar17 = *param_1;
        puVar16 = *(ushort **)(*(int *)(*(int *)(param_1 + 0x81) + 0xc) + (uint)bVar17 * 0x11 + 5);
        if (0x40 < uVar13) {
          uVar13 = 0x40;
        }
LAB_080102bc:
        *puVar16 = uVar13;
      }
      else {
        if (uVar15 == 0x60e1) {
          bVar17 = *param_1;
          puVar16 = *(ushort **)(*(int *)(*(int *)(param_1 + 0x81) + 0xc) + (uint)bVar17 * 0x11 + 5)
          ;
          if (0x100 < uVar13) {
            uVar13 = 0x100;
          }
          goto LAB_080102bc;
        }
        bVar17 = *param_1;
        uVar13 = **(ushort **)(*(int *)(*(int *)(param_1 + 0x81) + 0xc) + (uint)bVar17 * 0x11 + 5);
      }
      uVar3 = *(ushort *)(param_1 + 0x13);
      if (uVar3 <= uVar13) {
        param_1[uVar6 + 0x15] = 0;
        param_1[uVar6 + 0x1e] = 0;
        param_1[uVar6 + 0x27] = (byte)uVar3;
        param_1[uVar6 + 0x30] = bVar17;
        param_1[uVar6 + 0x66] = 1;
        param_1[0x85] = 1;
        *(byte *)(*(int *)(param_1 + 0x3c) + uVar6 + 0x20) = *(byte *)((int)puVar12 + 3) & 0x1f;
        goto LAB_0801035c;
      }
      goto LAB_08010354;
    }
LAB_08010234:
    pcVar7 = *(char **)(param_1 + 9);
    cVar10 = -0x7e;
  }
  else {
    uVar6 = (uint)param_1[1];
    bVar17 = param_1[uVar6 + 0x66];
    if (bVar17 != 2) {
      if (bVar17 != 1) {
        if (bVar17 != 0) goto LAB_0801035c;
        goto LAB_080100ce;
      }
      psVar11 = *(short **)(param_1 + 0xd);
      if ((psVar11[1] & 7U) != 4) goto LAB_0801035c;
      if (*(short *)(param_1 + uVar6 * 2 + 0x6f) == *psVar11) {
        sVar5 = psVar11[2];
        bVar17 = 0;
        param_1[0x11] = 0;
        param_1[0x12] = 0;
        if ((char)sVar5 != '\0') {
          uVar6 = 0;
          do {
            *(undefined1 *)
             (*(int *)(*(int *)(*(int *)(param_1 + 0x81) + 0xc) + (uint)*param_1 * 0x11 + 9) + uVar6
             ) = *(undefined1 *)((int)psVar11 + uVar6 + 5);
            psVar11 = *(short **)(param_1 + 0xd);
            bVar17 = *(byte *)(psVar11 + 2);
            uVar6 = (uint)(ushort)(*(short *)(param_1 + 0x11) + 1U);
            *(ushort *)(param_1 + 0x11) = *(short *)(param_1 + 0x11) + 1U;
          } while (uVar6 < bVar17);
          uVar6 = (uint)param_1[1];
        }
        param_1[uVar6 + 0x1e] = bVar17 + param_1[uVar6 + 0x1e];
        param_1[uVar6 + 0x66] = 2;
LAB_080101de:
        param_1[0x85] = 1;
        *(undefined1 *)(uVar6 + *(int *)(param_1 + 5) + 5) = 1;
        goto LAB_0801035c;
      }
      goto LAB_08010234;
    }
    pbVar8 = *(byte **)(param_1 + 0xd);
    if ((*(ushort *)(pbVar8 + 2) & 7) == 6) {
      if ((param_1[uVar6 + 0x15] != *pbVar8) ||
         (bVar17 = pbVar8[4],
         (uint)param_1[uVar6 + 0x27] - (uint)param_1[uVar6 + 0x1e] != (uint)bVar17))
      goto LAB_08010354;
      param_1[0x11] = 0;
      param_1[0x12] = 0;
      if (bVar17 == 0) {
        bVar17 = 0;
      }
      else {
        uVar15 = 0;
        while( true ) {
          *(byte *)((uint)param_1[uVar6 + 0x1e] +
                    *(int *)(*(int *)(*(int *)(param_1 + 0x81) + 0xc) +
                             (uint)param_1[uVar6 + 0x30] * 0x11 + 9) + uVar15) = pbVar8[uVar15 + 5];
          pbVar8 = *(byte **)(param_1 + 0xd);
          bVar17 = pbVar8[4];
          uVar15 = (uint)(ushort)(*(short *)(param_1 + 0x11) + 1U);
          *(ushort *)(param_1 + 0x11) = *(short *)(param_1 + 0x11) + 1U;
          if (bVar17 <= uVar15) break;
          uVar6 = (uint)param_1[1];
        }
        uVar6 = (uint)param_1[1];
      }
      param_1[uVar6 + 0x66] = 0;
      param_1[uVar6 + 0x1e] = bVar17 + param_1[uVar6 + 0x1e];
      param_1[0x85] = 1;
      *(undefined1 *)(uVar6 + *(int *)(param_1 + 5) + 5) = 0;
      uVar15 = (uint)param_1[1];
      uVar6 = (uint)*(ushort *)(param_1 + uVar15 * 2 + 0x6f);
      if (uVar6 - 0x6011 < 2) {
        param_1[99] = param_1[uVar15 + 0x27] - 1;
        *(undefined4 *)(param_1 + 0x5f) =
             *(undefined4 *)
              ((uint)param_1[uVar15 + 0x30] * 0x11 + *(int *)(*(int *)(param_1 + 0x81) + 0xc) + 9);
        iVar14 = can_frame_checksum_verify(param_1 + 0x5f);
        if (iVar14 != 0) {
LAB_080104e0:
          pcVar7 = *(char **)(param_1 + 0x8a);
          goto LAB_080104e4;
        }
        pcVar7 = *(char **)(param_1 + 9);
        cVar10 = -0x7d;
      }
      else {
        if ((((uVar6 & 0xfffffff0) == 0x60f0) || (uVar6 - 0x600f < 4)) || (uVar6 - 0x60b0 < 0x30))
        goto LAB_080104e0;
        if (((2 < uVar6 - 0x6000) && (1 < uVar6 - 0x6004)) && (uVar6 != 0x60e0)) goto LAB_0801035c;
        pcVar7 = *(char **)(param_1 + 0x9a);
LAB_080104e4:
        cVar10 = *pcVar7 + '\x01';
      }
      goto LAB_0801035a;
    }
    if ((*(ushort *)(pbVar8 + 2) & 7) != 5) {
      *(undefined1 *)(uVar6 + *(int *)(param_1 + 5) + 5) = 0;
      goto LAB_08010234;
    }
    pbVar1 = param_1 + uVar6 + 0x15;
    if (*pbVar1 != *pbVar8) goto LAB_0801035c;
    pbVar2 = param_1 + uVar6 + 0x1e;
    uVar15 = (uint)*pbVar2;
    if ((8 < (int)(param_1[uVar6 + 0x27] - uVar15)) && (pbVar8[4] == 8)) {
      iVar14 = *(int *)((uint)param_1[uVar6 + 0x30] * 0x11 +
                        *(int *)(*(int *)(param_1 + 0x81) + 0xc) + 9);
      *(undefined4 *)(iVar14 + uVar15) = *(undefined4 *)(pbVar8 + 5);
      *(undefined4 *)(iVar14 + uVar15 + 4) = *(undefined4 *)(pbVar8 + 9);
      *pbVar2 = *pbVar2 + 8;
      *pbVar1 = *pbVar1 + 1;
      goto LAB_080101de;
    }
LAB_08010354:
    pcVar7 = *(char **)(param_1 + 9);
    cVar10 = -0x76;
  }
LAB_0801035a:
  *pcVar7 = cVar10;
LAB_0801035c:
  pbVar8 = *(byte **)(param_1 + 9);
  if ((int)((uint)*pbVar8 << 0x18) < 0) {
    puVar9 = *(undefined2 **)(param_1 + 0xae);
    uVar6 = *pbVar8 & 0x7f;
    uVar4 = *(undefined2 *)(param_1 + (uint)param_1[1] * 2 + 0x6f);
    puVar9[1] = (*(ushort *)(*(int *)(param_1 + 0xd) + 2) >> 5 & 0xf8) + (puVar9[1] & 0xe000) +
                0x203;
    *puVar9 = uVar4;
    *(undefined4 *)((int)puVar9 + 5) = *(undefined4 *)(pbVar8 + uVar6 * 5 + 2);
    bVar17 = param_1[1];
    *(undefined4 *)((int)puVar9 + 9) = *(undefined4 *)(pbVar8 + uVar6 * 5 + 6);
    param_1[0x85] = 1;
    *(undefined1 *)(puVar9 + 2) = 4;
    param_1[bVar17 + 0x66] = 0;
    return;
  }
  if (param_1[0x85] != 1) {
    return;
  }
  puVar9 = *(undefined2 **)(param_1 + 0xae);
  uVar4 = *(undefined2 *)(param_1 + (uint)param_1[1] * 2 + 0x6f);
  puVar9[1] = (*(ushort *)(*(int *)(param_1 + 0xd) + 2) >> 5 & 0xf8) + (puVar9[1] & 0xe000) + 0x202;
  *puVar9 = uVar4;
  param_1[0x39] = param_1[1];
  *(undefined1 *)(puVar9 + 2) = 0;
  *(undefined2 *)(param_1 + 0x3a) = *(undefined2 *)(param_1 + 3);
  uVar6 = (uint)param_1[0x39];
  if (8 < uVar6) {
    return;
  }
  cVar10 = *(char *)(*(int *)(param_1 + 0x3c) + uVar6 + 5);
  if (cVar10 != '\x03') {
    if (cVar10 == '\x01') {
      iVar14 = *(int *)(param_1 + 0x43);
      *(undefined2 *)(iVar14 + uVar6 * 2 + 0xe) = *(undefined2 *)(param_1 + 0x3a);
      *(uint *)(iVar14 + 1) = 1 << uVar6 | *(uint *)(iVar14 + 1);
      return;
    }
    if (cVar10 != '\0') {
      return;
    }
  }
  *(uint *)(*(int *)(param_1 + 0x43) + 1) = *(uint *)(*(int *)(param_1 + 0x43) + 1) & ~(1 << uVar6);
  return;
}



/* =========================================================================
 * 0x080104EC  can_handler_copy_tx  [control]
 * size=364 bytes
 * ========================================================================= */

/* Build TX reply, 0x6200/0xF000 flags [med] */

void can_handler_copy_tx(byte *param_1)

{
  byte bVar1;
  undefined1 uVar2;
  undefined1 *puVar3;
  byte *pbVar4;
  short *psVar5;
  undefined4 *puVar6;
  undefined4 uVar7;
  byte bVar8;
  ushort uVar9;
  int iVar10;
  int iVar11;
  uint uVar12;
  
  *(ushort *)(*(int *)(param_1 + 0x29) + 2) = *(ushort *)(*(int *)(param_1 + 0x29) + 2) & 0xfffa | 2
  ;
  *(ushort *)(*(int *)(param_1 + 0x29) + 2) =
       (*(ushort *)(*(int *)(param_1 + 0x29) + 2) & 0xe0ff) + 0x200;
  *(ushort *)(*(int *)(param_1 + 0x29) + 2) =
       *(ushort *)(*(int *)(param_1 + 0x29) + 2) & 0xff07 |
       (*(ushort *)(*(int *)(param_1 + 5) + 2) >> 8 & 0x1f) << 3;
  **(undefined2 **)(param_1 + 0x29) = **(undefined2 **)(param_1 + 5);
  uVar12 = (uint)*param_1;
  psVar5 = *(short **)(param_1 + 5);
  iVar11 = uVar12 * 0x13 + *(int *)(*(int *)(param_1 + 0xc) + 8);
  bVar1 = *(byte *)(iVar11 + 5);
  bVar8 = *(byte *)(psVar5 + 2);
  if (bVar1 < *(byte *)(psVar5 + 2)) {
    bVar8 = bVar1;
  }
  param_1[9] = bVar8;
  param_1[10] = 0;
  param_1[0xb] = 0;
  if (bVar8 != 0) {
    **(undefined1 **)(iVar11 + 6) = *(undefined1 *)((int)psVar5 + 5);
    uVar9 = *(short *)(param_1 + 10) + 1;
    *(ushort *)(param_1 + 10) = uVar9;
    if (uVar9 < param_1[9]) {
      do {
        *(undefined1 *)
         (*(int *)((uint)*param_1 * 0x13 + *(int *)(*(int *)(param_1 + 0xc) + 8) + 6) + (uint)uVar9)
             = *(undefined1 *)(*(int *)(param_1 + 5) + (uint)uVar9 + 5);
        uVar9 = *(short *)(param_1 + 10) + 1;
        *(ushort *)(param_1 + 10) = uVar9;
      } while (uVar9 < param_1[9]);
    }
    uVar12 = (uint)*param_1;
    psVar5 = *(short **)(param_1 + 5);
  }
  puVar3 = *(undefined1 **)(param_1 + 0x25);
  uVar2 = **(undefined1 **)(param_1 + 1);
  puVar3[1] = 0;
  *puVar3 = (char)uVar12;
  puVar3[2] = uVar2;
  if (*psVar5 == 0x6200) {
    *(undefined1 *)(*(int *)(uVar12 * 0x13 + *(int *)(*(int *)(param_1 + 0xc) + 8) + 0xb) + 3) = 1;
    psVar5 = *(short **)(param_1 + 5);
  }
  if (*psVar5 == -0x1000) {
    pbVar4 = *(byte **)((uint)*param_1 * 0x13 + *(int *)(*(int *)(param_1 + 0xc) + 8) + 6);
    *pbVar4 = *pbVar4 | 0x80;
  }
  iVar11 = *(int *)(param_1 + 0x29);
  uVar9 = *(ushort *)(iVar11 + 2) & 7;
  if (uVar9 == 3) {
    uVar7 = *(undefined4 *)(*(byte **)(param_1 + 1) + (**(byte **)(param_1 + 1) & 0x7f) * 5 + 2);
    *(undefined1 *)(iVar11 + 4) = 4;
  }
  else {
    if (uVar9 != 2) goto LAB_0801064a;
    iVar10 = (uint)*param_1 * 0x13 + *(int *)(*(int *)(param_1 + 0xc) + 8);
    puVar6 = *(undefined4 **)(iVar10 + 0xb);
    if (puVar6 == (undefined4 *)0x0) {
      *(undefined1 *)(iVar11 + 4) = 0;
      goto LAB_0801064a;
    }
    *(undefined1 *)(iVar11 + 4) = *(undefined1 *)(iVar10 + 10);
    uVar7 = *puVar6;
    *(undefined4 *)(iVar11 + 9) = puVar6[1];
  }
  *(undefined4 *)(iVar11 + 5) = uVar7;
LAB_0801064a:
  **(undefined1 **)(param_1 + 1) = 0;
  param_1[0x10] = 1;
  return;
}



/* =========================================================================
 * 0x08010658  can_handler_ack_update  [control]
 * size=124 bytes
 * ========================================================================= */

/* Ack state update, presence bitmask [med] */

void can_handler_ack_update(byte *param_1)

{
  byte bVar1;
  char cVar2;
  uint uVar3;
  int iVar4;
  
  uVar3 = (uint)*param_1;
  if (8 < uVar3) {
    return;
  }
  cVar2 = *(char *)(*(int *)(param_1 + 3) + uVar3 + 0x83);
  if (cVar2 != '\x03') {
    if (cVar2 == '\x01') {
      memcpy(uVar3 * 0xd + *(int *)(param_1 + 0xe),*(undefined4 *)(param_1 + 7),0xd);
      *(undefined1 *)(*(int *)(param_1 + 0xe) + (uint)*param_1 + 0x7a) = 1;
      iVar4 = *(int *)(param_1 + 0xe);
      bVar1 = *param_1;
      *(undefined2 *)(iVar4 + (uint)bVar1 * 2 + 0x8c) = *(undefined2 *)(param_1 + 1);
      *(uint *)(iVar4 + 0x76) = 1 << (uint)bVar1 | *(uint *)(iVar4 + 0x76);
      return;
    }
    if (cVar2 != '\0') {
      return;
    }
  }
  *(uint *)(*(int *)(param_1 + 0xe) + 0x76) =
       *(uint *)(*(int *)(param_1 + 0xe) + 0x76) & ~(1 << uVar3);
  return;
}



/* =========================================================================
 * 0x080106D4  can_handler_retry_400  [control]
 * size=224 bytes
 * ========================================================================= */

/* Retry threshold 400, max 3 [med] */

void can_handler_retry_400(byte *param_1)

{
  byte *pbVar1;
  byte bVar2;
  byte bVar3;
  ushort uVar4;
  int iVar5;
  int iVar6;
  uint uVar7;
  ushort uVar8;
  
  uVar7 = (uint)*param_1;
  param_1[0xe] = 0;
  switch(*(undefined1 *)(*(int *)(param_1 + 3) + uVar7 + 0x83)) {
  case 0:
  case 3:
    *(uint *)(*(int *)(param_1 + 0x10) + 0x76) =
         *(uint *)(*(int *)(param_1 + 0x10) + 0x76) & ~(1 << uVar7);
    return;
  case 1:
    *(undefined1 *)(*(int *)(param_1 + 0x10) + uVar7 + 0x83) = 2;
    return;
  case 2:
    uVar4 = *(ushort *)(*(int *)(param_1 + 0x10) + uVar7 * 2 + 0x8c);
    uVar8 = -uVar4;
    if (*(ushort *)(param_1 + 1) < uVar4) {
      uVar8 = ~uVar4;
    }
    uVar8 = *(ushort *)(param_1 + 1) + uVar8;
    *(ushort *)(param_1 + 8) = uVar8;
    if (uVar8 < 400) {
      return;
    }
    param_1[0xf] = *param_1;
    param_1[0xe] = 1;
    memcpy(*(undefined4 *)(param_1 + 0x14),uVar7 * 0xd + *(int *)(param_1 + 0x10),0xd);
    iVar6 = *(int *)(param_1 + 0x10);
    bVar2 = *param_1;
    pbVar1 = (byte *)(iVar6 + (uint)bVar2 + 0x7a);
    if (*pbVar1 < 3) {
      *pbVar1 = *pbVar1 + 1;
      *(undefined1 *)(*(int *)(param_1 + 0x10) + (uint)*param_1 + 0x83) = 1;
      *(undefined2 *)(*(int *)(param_1 + 0x10) + (uint)*param_1 * 2 + 0x8c) =
           *(undefined2 *)(param_1 + 1);
      return;
    }
    *pbVar1 = 0;
    iVar5 = *(int *)(param_1 + 0x10);
    bVar3 = *param_1;
    *(undefined2 *)(iVar6 + (uint)bVar2 * 2 + 0x8c) = 0;
    *(undefined1 *)(iVar5 + (uint)bVar3 + 0x83) = 3;
    iVar6 = *(int *)(param_1 + 0x14);
    *(undefined1 *)(iVar6 + 4) = 4;
    *(ushort *)(iVar6 + 2) = *(ushort *)(iVar6 + 2) & 0xfffb | 3;
    *(undefined4 *)(*(int *)(param_1 + 0x14) + 5) = DAT_2000017b;
  }
  return;
}



/* =========================================================================
 * 0x0801080C  can_handler_retry_1000  [control]
 * size=150 bytes
 * ========================================================================= */

/* Retry threshold 1000 [med] */

void can_handler_retry_1000(byte *param_1)

{
  ushort *puVar1;
  ushort uVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  ushort uVar7;
  
  uVar5 = (uint)*param_1;
  param_1[0xe] = 0;
  switch(*(undefined1 *)(*(int *)(param_1 + 3) + uVar5 + 5)) {
  case 0:
  case 3:
    *(uint *)(*(int *)(param_1 + 0x10) + 1) =
         *(uint *)(*(int *)(param_1 + 0x10) + 1) & ~(1 << uVar5);
    return;
  case 1:
    *(undefined1 *)(*(int *)(param_1 + 0x10) + uVar5 + 5) = 2;
    return;
  case 2:
    puVar1 = (ushort *)(*(int *)(param_1 + 0x10) + uVar5 * 2 + 0xe);
    uVar2 = *puVar1;
    uVar7 = -uVar2;
    if (*(ushort *)(param_1 + 1) < uVar2) {
      uVar7 = ~uVar2;
    }
    uVar7 = *(ushort *)(param_1 + 1) + uVar7;
    *(ushort *)(param_1 + 8) = uVar7;
    if (uVar7 < 1000) {
      return;
    }
    param_1[0xf] = *param_1;
    param_1[0xe] = 1;
    *(undefined1 *)(uVar5 + *(int *)(param_1 + 0x10) + 5) = 3;
    iVar6 = *(int *)(param_1 + 0x14);
    *puVar1 = 0;
    *(ushort *)(iVar6 + 2) = *(ushort *)(iVar6 + 2) & 0xfffb | 3;
    uVar3 = DAT_2000017b;
    iVar4 = *(int *)(param_1 + 0x14);
    *(undefined1 *)(iVar6 + 4) = 4;
    *(undefined4 *)(iVar4 + 5) = uVar3;
  }
  return;
}



/* =========================================================================
 * 0x080108A6  can_handler_stream_process  [control]
 * size=754 bytes
 * ========================================================================= */

/* Streaming/segmented TX, cmds 0x203-206 [med] */

void can_handler_stream_process(byte *param_1)

{
  ushort uVar1;
  short sVar2;
  undefined2 uVar3;
  byte bVar4;
  uint uVar5;
  ushort *puVar6;
  short *psVar7;
  byte bVar8;
  undefined2 *puVar9;
  undefined4 *puVar10;
  byte *pbVar11;
  undefined2 *puVar12;
  undefined1 uVar13;
  int iVar14;
  short *psVar15;
  undefined4 uVar16;
  uint uVar17;
  int iVar18;
  
  param_1[0x81] = 1;
  if (param_1[2] == 2) {
    param_1[0x5c] = param_1[1];
    *(undefined2 *)(param_1 + 0x5d) = *(undefined2 *)(param_1 + 3);
    can_handler_retry_400(param_1 + 0x5c);
    bVar4 = param_1[0x6b];
    if (*(char *)(*(int *)(param_1 + 0x82) + (uint)bVar4 + 0x83) == '\x03') {
      iVar14 = *(int *)(param_1 + 0x6c);
      param_1[param_1[1] + 0x74] = 0;
      *(undefined1 *)((uint)bVar4 + iVar14 + 0x83) = 0;
    }
    bVar4 = param_1[0x6a];
    goto LAB_08010a1c;
  }
  if (param_1[2] != 1) {
    return;
  }
  if ((*(ushort *)(*(int *)(param_1 + 0xd) + 2) & 7) == 1) {
    *(undefined1 *)(*(int *)(param_1 + 0x82) + (uint)param_1[1] + 0x83) = 0;
    uVar5 = (uint)param_1[1];
    param_1[uVar5 + 0x74] = 0;
LAB_08010934:
    puVar9 = *(undefined2 **)(param_1 + 0xd);
    if ((puVar9[1] & 7) != 1) {
LAB_08010a1a:
      bVar4 = 0;
LAB_08010a1c:
      param_1[0x81] = bVar4;
      return;
    }
    (param_1 + uVar5 * 2 + 0x14)[0] = 0;
    (param_1 + uVar5 * 2 + 0x14)[1] = 0;
    (param_1 + uVar5 * 2 + 0x26)[0] = 0;
    (param_1 + uVar5 * 2 + 0x26)[1] = 0;
    *(undefined2 *)(param_1 + uVar5 * 2 + 0x38) = *puVar9;
    bVar4 = *param_1;
    pbVar11 = *(byte **)(param_1 + 0x86);
    *pbVar11 = bVar4;
    pbVar11[1] = 1;
    uVar5 = (uint)*(ushort *)(param_1 + uVar5 * 2 + 0x38);
    if ((((uVar5 & 0xfffffff0) == 0x60f0) || (uVar5 - 0x600f < 4)) || (uVar5 - 0x60b0 < 0x30)) {
      pbVar11[3] = 0xa5;
    }
    puVar12 = *(undefined2 **)(param_1 + 0x8a);
    puVar6 = *(ushort **)((uint)bVar4 * 0x11 + *(int *)(*(int *)(param_1 + 0x7d) + 0xc) + 5);
    uVar3 = *puVar9;
    uVar1 = *puVar6;
    uVar13 = 1;
    puVar12[1] = ((ushort)puVar9[1] >> 5 & 0xf8) + (puVar12[1] & 0xe000) + 0x204;
    if (0xff < uVar1) {
      uVar13 = 2;
    }
    *puVar12 = uVar3;
    uVar16 = *(undefined4 *)puVar6;
    *(undefined1 *)(puVar12 + 2) = uVar13;
    *(undefined4 *)((int)puVar12 + 5) = uVar16;
    iVar14 = *(int *)(param_1 + 5);
    bVar4 = param_1[1];
    *(undefined4 *)((int)puVar12 + 9) = *(undefined4 *)(puVar6 + 2);
    *(undefined1 *)(iVar14 + (uint)bVar4 + 0x83) = 1;
    bVar4 = param_1[1];
    bVar8 = 2;
  }
  else {
    uVar5 = (uint)param_1[1];
    bVar4 = param_1[uVar5 + 0x74];
    if (bVar4 != 2) {
      if (bVar4 != 1) {
        if (bVar4 != 0) goto LAB_080109e6;
        goto LAB_08010934;
      }
      goto LAB_08010a1a;
    }
    psVar15 = *(short **)(param_1 + 0xd);
    uVar1 = psVar15[1];
    if ((uVar1 & 7) == 3) {
      iVar14 = *(int *)(param_1 + 0x82);
LAB_08010ab4:
      *(undefined1 *)(uVar5 + iVar14 + 0x83) = 0;
      param_1[param_1[1] + 0x74] = 0;
      param_1[0x81] = 0;
      return;
    }
    if ((uVar1 & 7) == 2) {
      sVar2 = *psVar15;
      if (*(short *)(param_1 + uVar5 * 2 + 0x38) == sVar2) {
        iVar14 = *(int *)(*(int *)(param_1 + 0x7d) + 0xc) + (uint)*param_1 * 0x11;
        uVar17 = (uint)*(ushort *)(param_1 + uVar5 * 2 + 0x26);
        iVar18 = **(ushort **)(iVar14 + 5) - uVar17;
        if (iVar18 < 9) {
          if (**(ushort **)(iVar14 + 5) == uVar17) {
            iVar14 = *(int *)(param_1 + 5);
            goto LAB_08010ab4;
          }
          puVar9 = *(undefined2 **)(param_1 + 0x8a);
          bVar4 = (byte)iVar18;
          param_1[0x11] = bVar4;
          iVar14 = *(int *)(iVar14 + 9);
          uVar3 = *(undefined2 *)(param_1 + uVar5 * 2 + 0x14);
          puVar9[1] = (puVar9[1] & 0xe000) + ((ushort)psVar15[1] >> 5 & 0xf8) + 0x206;
          *(byte *)(puVar9 + 2) = bVar4;
          *puVar9 = uVar3;
          if (iVar14 != 0) {
            puVar10 = (undefined4 *)(iVar14 + uVar17);
            *(undefined4 *)((int)puVar9 + 5) = *puVar10;
            *(undefined4 *)((int)puVar9 + 9) = puVar10[1];
          }
          uVar5 = (uint)param_1[1];
          iVar14 = *(int *)(param_1 + 5);
          *(ushort *)(param_1 + uVar5 * 2 + 0x26) =
               (ushort)param_1[0x11] + *(short *)(param_1 + uVar5 * 2 + 0x26);
        }
        else {
          puVar9 = *(undefined2 **)(param_1 + 0x8a);
          uVar3 = *(undefined2 *)(param_1 + uVar5 * 2 + 0x14);
          iVar14 = *(int *)(iVar14 + 9);
          puVar9[1] = (uVar1 >> 5 & 0xf8) + (puVar9[1] & 0xe000) + 0x205;
          *(undefined1 *)(puVar9 + 2) = 8;
          *puVar9 = uVar3;
          if (iVar14 != 0) {
            puVar10 = (undefined4 *)(iVar14 + uVar17);
            *(undefined4 *)((int)puVar9 + 5) = *puVar10;
            *(undefined4 *)((int)puVar9 + 9) = puVar10[1];
          }
          uVar5 = (uint)param_1[1];
          *(short *)(param_1 + uVar5 * 2 + 0x26) = *(short *)(param_1 + uVar5 * 2 + 0x26) + 8;
          iVar14 = *(int *)(param_1 + 5);
          *(short *)(param_1 + uVar5 * 2 + 0x14) = *(short *)(param_1 + uVar5 * 2 + 0x14) + 1;
        }
        *(undefined1 *)(uVar5 + iVar14 + 0x83) = 1;
        goto LAB_080109e6;
      }
      psVar7 = *(short **)(param_1 + 0x8a);
      iVar14 = *(int *)(param_1 + 9);
      psVar7[1] = (uVar1 >> 5 & 0xf8) + (psVar7[1] & 0xe000U) + 0x203;
      *psVar7 = sVar2;
      *(undefined4 *)((int)psVar7 + 5) = *(undefined4 *)(iVar14 + 0xc);
      *(undefined1 *)(psVar7 + 2) = 4;
      uVar16 = *(undefined4 *)(iVar14 + 0x10);
    }
    else {
      psVar7 = *(short **)(param_1 + 0x8a);
      sVar2 = *psVar15;
      iVar14 = *(int *)(param_1 + 9);
      psVar7[1] = (uVar1 >> 5 & 0xf8) + (psVar7[1] & 0xe000U) + 0x203;
      *psVar7 = sVar2;
      *(undefined4 *)((int)psVar7 + 5) = *(undefined4 *)(iVar14 + 0xc);
      *(undefined1 *)(psVar7 + 2) = 4;
      uVar16 = *(undefined4 *)(iVar14 + 0x10);
    }
    iVar14 = *(int *)(param_1 + 0x82);
    bVar4 = param_1[1];
    *(undefined4 *)((int)psVar7 + 9) = uVar16;
    bVar8 = 0;
    *(undefined1 *)(iVar14 + (uint)bVar4 + 0x83) = 0;
    bVar4 = param_1[1];
  }
  param_1[bVar4 + 0x74] = bVar8;
LAB_080109e6:
  if (param_1[0x81] != 1) {
    return;
  }
  if ((*(ushort *)(*(int *)(param_1 + 0x8a) + 2) & 7) != 3) {
    param_1[0x4a] = param_1[1];
    *(int *)(param_1 + 0x51) = *(int *)(param_1 + 0x8a);
    *(undefined2 *)(param_1 + 0x4b) = *(undefined2 *)(param_1 + 3);
    can_handler_ack_update(param_1 + 0x4a);
    return;
  }
  return;
}



/* =========================================================================
 * 0x08010B98  can_handler_simple_reply  [control]
 * size=154 bytes
 * ========================================================================= */

/* One-shot TX reply builder [med] */

void can_handler_simple_reply(byte *param_1)

{
  byte bVar1;
  byte *pbVar2;
  undefined4 *puVar3;
  undefined4 uVar4;
  int iVar5;
  byte *pbVar6;
  int iVar7;
  
  *(ushort *)(*(int *)(param_1 + 0x15) + 2) = *(ushort *)(*(int *)(param_1 + 0x15) + 2) & 0xfffa | 2
  ;
  *(ushort *)(*(int *)(param_1 + 0x15) + 2) =
       (*(ushort *)(*(int *)(param_1 + 0x15) + 2) & 0xe0ff) + 0x200;
  *(ushort *)(*(int *)(param_1 + 0x15) + 2) =
       *(ushort *)(*(int *)(param_1 + 0x15) + 2) & 0xff07 |
       (*(ushort *)(*(int *)(param_1 + 5) + 2) >> 8 & 0x1f) << 3;
  **(undefined2 **)(param_1 + 0x15) = **(undefined2 **)(param_1 + 5);
  pbVar6 = *(byte **)(param_1 + 0x11);
  iVar7 = (uint)*param_1 * 0x13 + *(int *)(*(int *)(param_1 + 0xb) + 8);
  pbVar2 = *(byte **)(param_1 + 1);
  *pbVar6 = *param_1;
  bVar1 = *pbVar2;
  iVar5 = *(int *)(param_1 + 0x15);
  pbVar6[1] = 1;
  pbVar6[2] = bVar1;
  *(undefined1 *)(iVar5 + 4) = *(undefined1 *)(iVar7 + 5);
  if ((*(ushort *)(iVar5 + 2) & 7) == 2) {
    puVar3 = *(undefined4 **)(iVar7 + 6);
    uVar4 = *puVar3;
    *(undefined4 *)(iVar5 + 9) = puVar3[1];
    *(undefined4 *)(iVar5 + 5) = uVar4;
    pbVar2 = *(byte **)(param_1 + 1);
  }
  param_1[0x10] = 1;
  *pbVar2 = 0;
  return;
}



/* =========================================================================
 * 0x08010C32  can_protocol_ptr_table_init  [control]
 * size=492 bytes
 * ========================================================================= */

/* Wire protocol ctx pointers [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void can_protocol_ptr_table_init(void)

{
  DAT_200017d3 = &g_bss_200019c1;
  DAT_200018fe = &g_bss_200019c1;
  DAT_20001946 = &g_bss_200019c1;
  DAT_20001951 = &g_bss_200019c1;
  DAT_20001958 = &g_bss_200019c1;
  DAT_20001965 = &g_bss_200019c1;
  DAT_2000197b = &g_bss_200019c1;
  DAT_200017d7 = &g_bss_20001a5f;
  DAT_2000184c = &g_bss_20001a5f;
  DAT_20001883 = &g_bss_20001a5f;
  DAT_2000188a = &g_bss_20001a5f;
  DAT_20001891 = &g_bss_20001a5f;
  DAT_2000189e = &g_bss_20001a5f;
  DAT_200018cd = &g_bss_20001a5f;
  ram0x200017bb = &g_data_20000174;
  DAT_20001850 = &g_data_20000174;
  DAT_20001902 = &g_data_20000174;
  DAT_20001802 = &g_data_20000174;
  DAT_2000182f = &g_data_20000174;
  ram0x20003ac3 = DAT_20003f0d;
  DAT_200017bf = &DAT_20003f1d;
  DAT_200017e8 = &DAT_20003f1d;
  DAT_20001806 = &DAT_20003f1d;
  DAT_20001833 = &DAT_20003f1d;
  DAT_20001854 = &DAT_20003f1d;
  DAT_20001906 = &DAT_20003f1d;
  DAT_2000194a = &DAT_20003f1d;
  DAT_200017e4 = &DAT_200017ca;
  DAT_20001989 = &DAT_20003f40;
  DAT_2000198d = &DAT_20003f41;
  DAT_20001991 = &DAT_20003f43;
  DAT_20001826 = &DAT_20003f43;
  DAT_2000183f = &DAT_20003f43;
  DAT_20001995 = &DAT_20003f46;
  DAT_200018f1 = &DAT_20003f46;
  DAT_2000197f = &DAT_20003f46;
  DAT_200019a1 = &DAT_20003f4e;
  DAT_2000181a = &DAT_20003f4e;
  DAT_200018d9 = &DAT_20003f4e;
  DAT_200019a9 = &DAT_20003f50;
  DAT_200018e1 = &DAT_20003f50;
  DAT_20003ad4 = &g_bss_20003b22;
  DAT_200018a2 = &DAT_20003f5a;
  DAT_20003ae5 = &DAT_20003f5a;
  DAT_20001969 = &DAT_20003f5a;
  DAT_20001983 = &DAT_20003f5a;
  DAT_200018f5 = &DAT_20003f5a;
  DAT_20001843 = &DAT_20003f5a;
  DAT_2000182a = &DAT_20003f5a;
  DAT_200017fd = &DAT_20003f5a;
  DAT_200019bd = &DAT_20003f5a;
  DAT_20003ac7 = DAT_20003f11;
  DAT_2000199d = &DAT_20003f4d;
  DAT_200019b5 = &DAT_20003f54;
  DAT_20001816 = &DAT_20003f4d;
  DAT_200018d5 = &DAT_20003f4d;
  DAT_20003ad8 = &DAT_20003aea;
  DAT_20001999 = &DAT_20003f4c;
  DAT_200019a5 = &DAT_20003f4f;
  DAT_200019ad = &DAT_20003f52;
  DAT_200019b1 = &DAT_20003f53;
  DAT_200019b9 = &DAT_20003f55;
  DAT_20001812 = &DAT_20003f4c;
  DAT_2000181e = &DAT_20003f4f;
  DAT_20001822 = &DAT_20003f52;
  DAT_200018d1 = &DAT_20003f4c;
  DAT_200018dd = &DAT_20003f4f;
  DAT_200018e5 = &DAT_20003f52;
  DAT_200018e9 = &DAT_20003f53;
  DAT_200018ed = &DAT_20003f55;
  DAT_20003adc = &g_data_20001080;
  DAT_20003ae0 = lut_end_descriptor;
  DAT_200017db = lut_end_descriptor;
  DAT_200017df = &g_data_20001076;
  DAT_200017ef = &g_data_20001080;
  DAT_200017f3 = &g_data_20001076;
  DAT_200017f7 = lut_end_descriptor;
  DAT_2000180d = lut_end_descriptor;
  DAT_20001839 = lut_end_descriptor;
  DAT_200018c8 = lut_end_descriptor;
  DAT_20001898 = lut_end_descriptor;
  DAT_20001976 = lut_end_descriptor;
  DAT_2000195f = lut_end_descriptor;
  return;
}



/* =========================================================================
 * 0x08010E20  can_handler_profile_lookup  [control]
 * size=744 bytes
 * ========================================================================= */

/* Profile/descriptor TX lookup [low] */

undefined1 can_handler_profile_lookup(int param_1)

{
  byte bVar1;
  undefined1 uVar2;
  undefined2 uVar3;
  short sVar4;
  uint uVar5;
  byte *pbVar6;
  int iVar7;
  undefined4 *puVar8;
  undefined4 uVar9;
  char *pcVar10;
  undefined1 *puVar11;
  uint uVar12;
  int iVar13;
  int iVar14;
  
  *(ushort *)(*(int *)(param_1 + 0x25) + 2) =
       (*(ushort *)(*(int *)(param_1 + 0x25) + 2) & 0xe0ff) + 0x200;
  uVar5 = (uint)*(byte *)(param_1 + 0xd);
  if (uVar5 < 0x12) {
    pcVar10 = *(char **)(*(int *)(*(int *)(param_1 + 0x20) + 4) + uVar5 * 0x12 + 0xe);
    if ((pcVar10 != (char *)0x0) && (*pcVar10 == '\x01')) {
      if (uVar5 == 0x10) {
        **(undefined4 **)(param_1 + 0x25) = 0x2296200;
      }
      else {
        puVar8 = *(undefined4 **)(param_1 + 0x25);
        if (uVar5 == 0x11) {
          *puVar8 = 0x22962db;
        }
        else {
          *(ushort *)((int)puVar8 + 2) = *(ushort *)((int)puVar8 + 2) | 0xf8;
          *(ushort *)(*(int *)(param_1 + 0x25) + 2) =
               *(ushort *)(*(int *)(param_1 + 0x25) + 2) & 0xfff8;
          **(undefined2 **)(param_1 + 0x25) =
               *(undefined2 *)
                (*(int *)(*(int *)(param_1 + 0x20) + 4) + (uint)*(byte *)(param_1 + 0xd) * 0x12 + 1)
          ;
        }
      }
      *(undefined1 *)(param_1 + 0x24) = 1;
LAB_080110dc:
      iVar7 = *(int *)(*(int *)(param_1 + 0x20) + 4) + (uint)*(byte *)(param_1 + 0xd) * 0x12;
      iVar13 = *(int *)(param_1 + 0x25);
      puVar8 = *(undefined4 **)(iVar7 + 10);
      *(undefined1 *)(iVar13 + 4) = *(undefined1 *)(iVar7 + 4);
      uVar9 = *puVar8;
      *(undefined4 *)(iVar13 + 9) = puVar8[1];
      *(undefined4 *)(iVar13 + 5) = uVar9;
      goto LAB_08011102;
    }
  }
  else {
    if (0x16 < uVar5) {
      iVar7 = *(int *)(*(int *)(param_1 + 0x20) + 8);
      uVar12 = (uint)*(byte *)(*(int *)(param_1 + 0x1c) + 2);
      if (uVar5 - 0x17 < 3) {
        if (**(char **)(uVar12 * 0x13 + iVar7 + -0x33) < '\0') {
          *(ushort *)(*(int *)(param_1 + 0x25) + 2) =
               *(ushort *)(*(int *)(param_1 + 0x25) + 2) | 0xf8;
          *(ushort *)(*(int *)(param_1 + 0x25) + 2) =
               *(ushort *)(*(int *)(param_1 + 0x25) + 2) & 0xfff8;
          uVar3 = *(undefined2 *)
                   (*(int *)(*(int *)(param_1 + 0x20) + 4) + (uint)*(byte *)(param_1 + 0xd) * 0x12 +
                   1);
          *(undefined1 *)(param_1 + 0x24) = 1;
          **(undefined2 **)(param_1 + 0x25) = uVar3;
          goto LAB_080110dc;
        }
      }
      else if (uVar5 == 0x1a) {
        if (0x7fffffff < (uint)(int)**(char **)(uVar12 * 0x13 + iVar7 + -0x33)) {
          *(ushort *)(*(int *)(param_1 + 0x25) + 2) =
               *(ushort *)(*(int *)(param_1 + 0x25) + 2) & 0xff2f | 0x28;
          *(ushort *)(*(int *)(param_1 + 0x25) + 2) =
               *(ushort *)(*(int *)(param_1 + 0x25) + 2) & 0xfff8;
          iVar7 = *(int *)(*(int *)(param_1 + 0x20) + 8);
          bVar1 = *(byte *)(*(int *)(param_1 + 0x1c) + 2);
          iVar13 = *(int *)(*(int *)(param_1 + 0x20) + 4);
          *(undefined1 *)(param_1 + 0x24) = 1;
          *(byte *)(*(int *)(param_1 + 0x25) + 1) =
               (**(byte **)((uint)bVar1 * 0x13 + iVar7 + -0x33) & 0x7f) +
               *(char *)(iVar13 + (uint)*(byte *)(param_1 + 0xd) * 0x12 + 2);
          **(undefined1 **)(param_1 + 0x25) = (char)(*(ushort *)(param_1 + 0x10) >> 3);
          iVar13 = *(int *)(param_1 + 0x25);
          iVar14 = *(int *)(param_1 + 3);
          *(undefined1 *)(iVar13 + 4) = 8;
          iVar7 = 0;
          *(undefined1 *)(param_1 + 0xb) = 0;
          do {
            *(undefined2 *)(iVar13 + 5 + iVar7 * 2) =
                 **(undefined2 **)(iVar14 + (uint)*(ushort *)(param_1 + 0x10) * 2 + iVar7 * 4);
            iVar7 = iVar7 + 1;
          } while (iVar7 != 4);
          *(undefined1 *)(param_1 + 0xb) = 4;
          if (*(ushort *)(param_1 + 0x10) < 0x38) {
            sVar4 = *(ushort *)(param_1 + 0x10) + 8;
          }
          else {
            sVar4 = 0;
          }
          *(short *)(param_1 + 0x10) = sVar4;
        }
        goto LAB_08011102;
      }
      if (**(char **)(uVar12 * 0x13 + iVar7 + -0xd) != '\0') {
        *(ushort *)(*(int *)(param_1 + 0x25) + 2) =
             *(ushort *)(*(int *)(param_1 + 0x25) + 2) & 0xff2f | 0x28;
        *(ushort *)(*(int *)(param_1 + 0x25) + 2) =
             *(ushort *)(*(int *)(param_1 + 0x25) + 2) & 0xfff8;
        uVar2 = *(undefined1 *)
                 (*(int *)(*(int *)(param_1 + 0x20) + 4) + (uint)*(byte *)(param_1 + 0xd) * 0x12 + 2
                 );
        *(undefined1 *)(param_1 + 0x24) = 1;
        *(undefined1 *)(*(int *)(param_1 + 0x25) + 1) = uVar2;
        **(byte **)(param_1 + 0x25) =
             (byte)*(undefined2 *)
                    (*(int *)(*(int *)(param_1 + 0x20) + 4) + (uint)*(byte *)(param_1 + 0xd) * 0x12
                    + 1) | (byte)(*(ushort *)(param_1 + 0x12) >> 3);
        iVar13 = *(int *)(param_1 + 0x25);
        iVar14 = *(int *)(param_1 + 7);
        *(undefined1 *)(iVar13 + 4) = 8;
        iVar7 = 0;
        *(undefined1 *)(param_1 + 0xb) = 0;
        do {
          *(undefined2 *)(iVar13 + 5 + iVar7 * 2) =
               **(undefined2 **)(iVar14 + (uint)*(ushort *)(param_1 + 0x12) * 2 + iVar7 * 4);
          iVar7 = iVar7 + 1;
        } while (iVar7 != 4);
        *(undefined1 *)(param_1 + 0xb) = 4;
        if (*(ushort *)(param_1 + 0x12) < 0x38) {
          sVar4 = *(ushort *)(param_1 + 0x12) + 8;
        }
        else {
          sVar4 = 0;
        }
        *(short *)(param_1 + 0x12) = sVar4;
      }
      goto LAB_08011102;
    }
    iVar7 = *(int *)(*(int *)(param_1 + 0x20) + 4) + uVar5 * 0x12;
    pbVar6 = *(byte **)(iVar7 + 0xe);
    if ((pbVar6 == (byte *)0x0) || ((*pbVar6 >> *(sbyte *)(iVar7 + 1) & 1) != 0)) {
      *(ushort *)(*(int *)(param_1 + 0x25) + 2) = *(ushort *)(*(int *)(param_1 + 0x25) + 2) | 0xf8;
      *(ushort *)(*(int *)(param_1 + 0x25) + 2) = *(ushort *)(*(int *)(param_1 + 0x25) + 2) | 7;
      uVar3 = *(undefined2 *)
               (*(int *)(*(int *)(param_1 + 0x20) + 4) + (uint)*(byte *)(param_1 + 0xd) * 0x12 + 1);
      *(undefined1 *)(param_1 + 0x24) = 1;
      **(undefined2 **)(param_1 + 0x25) = uVar3;
      iVar7 = *(int *)(param_1 + 0x25);
      puVar11 = *(undefined1 **)
                 (*(int *)(*(int *)(param_1 + 0x20) + 4) + (uint)*(byte *)(param_1 + 0xd) * 0x12 +
                 10);
      *(undefined1 *)(iVar7 + 4) = 1;
      *(undefined1 *)(iVar7 + 5) = *puVar11;
      goto LAB_08011102;
    }
  }
  *(undefined1 *)(param_1 + 0x24) = 0;
LAB_08011102:
  return *(undefined1 *)(param_1 + 0x24);
}



/* =========================================================================
 * 0x08011108  can_handler_scheduled_tx  [control]
 * size=106 bytes
 * ========================================================================= */

/* Counter-driven scheduled TX [med] */

void can_handler_scheduled_tx(int param_1)

{
  undefined1 uVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  uint *puVar5;
  
  uVar2 = (uint)*(byte *)(*(int *)(param_1 + 0x1c) + 4);
  *(undefined1 *)(param_1 + 0x24) = 0;
  *(undefined1 *)(param_1 + 0xb) = 0;
  if (uVar2 == 0) {
    *(undefined1 *)(param_1 + 0xd) = 0;
    return;
  }
  iVar4 = *(int *)(param_1 + 0x18);
  uVar3 = 0;
  do {
    *(short *)(iVar4 + uVar3 * 2) = *(short *)(iVar4 + uVar3 * 2) + 1;
    uVar3 = uVar3 + 1;
  } while (uVar3 < uVar2);
  *(char *)(param_1 + 0xb) = (char)uVar3;
  iVar4 = *(int *)(*(int *)(param_1 + 0x20) + 4);
  uVar3 = 0;
  *(undefined1 *)(param_1 + 0xd) = 0;
  puVar5 = (uint *)(iVar4 + 6);
  do {
    if (*puVar5 <= (uint)*(ushort *)(*(int *)(param_1 + 0x18) + uVar3 * 2)) {
      uVar1 = can_handler_profile_lookup(param_1);
      *(undefined1 *)(param_1 + 0xb) = uVar1;
      *(undefined2 *)(*(int *)(param_1 + 0x18) + (uint)*(byte *)(param_1 + 0xd) * 2) = 0;
      return;
    }
    uVar3 = uVar3 + 1;
    *(char *)(param_1 + 0xd) = (char)uVar3;
    puVar5 = (uint *)((int)puVar5 + 0x12);
  } while (uVar2 != uVar3);
  return;
}



/* =========================================================================
 * 0x08011172  can_handler_rr_a  [control]
 * size=70 bytes
 * ========================================================================= */

/* Round-robin counter<8 -> 108A6 [med] */

void can_handler_rr_a(int param_1)

{
  byte bVar1;
  byte bVar2;
  
  bVar2 = 0;
  bVar1 = *(byte *)(*(int *)(param_1 + 0x1b) + 0x75);
  if (bVar1 < 8) {
    bVar2 = bVar1 + 1;
  }
  *(byte *)(*(int *)(param_1 + 0x1b) + 0x75) = bVar2;
  if (*(char *)((uint)bVar2 + param_1 + 0x12) != '\0') {
    return;
  }
  *(undefined2 *)(param_1 + 0x144) = *(undefined2 *)(param_1 + 1);
  *(undefined1 *)(param_1 + 0x143) = 2;
  *(byte *)(param_1 + 0x142) = bVar2;
  can_handler_stream_process(param_1 + 0x141);
  *(undefined1 *)(param_1 + 0x1d0) = *(undefined1 *)(param_1 + 0x1c2);
  return;
}



/* =========================================================================
 * 0x080111B8  can_protocol_tick_1ms  [control]
 * size=158 bytes
 * ========================================================================= */

/* 1ms protocol tick wrapper [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void can_protocol_tick_1ms(void)

{
  g_bss_200017b8._1_2_ = DAT_20003f2c + 1;
  DAT_20003f2c = g_bss_200017b8._1_2_;
  DAT_20003f2b = can_dispatch_retry(&g_bss_200017b8);
  if (*g_bss_20003f02 == '\x01') {
    can_node_timeout_monitor();
  }
  else {
    can_node_timeout_reset();
  }
  DAT_20003f56 = DAT_200017b6;
  DAT_20003f1d = 0;
  if (DAT_20003f2b == '\0') {
    ram0x20003ac3 = DAT_20003f0d;
    g_bss_20003ac0._0_2_ = DAT_20003f2c;
    DAT_20003ac7 = DAT_20003f11;
    can_handler_scheduled_tx(&g_bss_20003ac0);
    DAT_20003f2b = DAT_20003ae4;
  }
  if (DAT_20003f3f != DAT_20001987) {
    DAT_20003f3f = DAT_20001987;
  }
  if (DAT_20003f2b != '\x01') {
    return;
  }
  DAT_20003f4a = DAT_20003f4a + 1;
  return;
}



/* =========================================================================
 * 0x08011258  can_handler_rr_b  [control]
 * size=84 bytes
 * ========================================================================= */

/* Round-robin counter<8 -> 10012 [med] */

void can_handler_rr_b(undefined1 *param_1)

{
  byte *pbVar1;
  uint uVar2;
  int iVar3;
  
  pbVar1 = *(byte **)(param_1 + 0x1f);
  if (*pbVar1 < 8) {
    uVar2 = *pbVar1 + 1;
    *pbVar1 = (byte)uVar2;
  }
  else {
    iVar3 = 5;
    *pbVar1 = 0;
    do {
      pbVar1[iVar3] = 0;
      pbVar1 = *(byte **)(param_1 + 0x1f);
      iVar3 = iVar3 + 1;
    } while (iVar3 != 0xe);
    uVar2 = (uint)*pbVar1;
  }
  if (param_1[uVar2 + 0x12] != '\0') {
    return;
  }
  *(undefined2 *)(param_1 + 0x92) = *(undefined2 *)(param_1 + 1);
  param_1[0x91] = 2;
  *param_1 = (char)uVar2;
  can_handler_a_dispatch(param_1 + 0x8f);
  param_1[0x1d0] = param_1[0x114];
  return;
}



/* =========================================================================
 * 0x08011310  foc_pid_coeff_calc  [control]
 * size=46 bytes
 * ========================================================================= */

/* PID coefficient calculation helper [med] */

void foc_pid_coeff_calc(short *param_1)

{
  param_1[3] = (short)((uint)(((*param_1 * 2 - (int)param_1[1]) - (int)param_1[2]) * 0x1555) >> 0xe)
  ;
  param_1[4] = (short)((uint)(((int)param_1[1] - (int)param_1[2]) * 0x24f3) >> 0xe);
  return;
}



/* =========================================================================
 * 0x0801133E  sub_0801133e  [control]
 * size=22 bytes
 * ========================================================================= */

void sub_0801133e(int param_1)

{
  sub_0801a684(param_1 + 0x10);
  sub_0801a684(param_1 + 0x40);
  return;
}



/* =========================================================================
 * 0x08011354  foc_state_clear  [control]
 * size=24 bytes
 * ========================================================================= */

/* Zeroes 10 selected words of an FOC state block [high] */

void foc_state_clear(undefined4 *param_1)

{
  param_1[4] = 0;
  param_1[0xc] = 0;
  param_1[0xd] = 0;
  param_1[0x10] = 0;
  param_1[0x18] = 0;
  param_1[0x19] = 0;
  param_1[0x1c] = 0;
  *param_1 = 0;
  param_1[1] = 0;
  param_1[2] = 0;
  return;
}



/* =========================================================================
 * 0x0801136C  foc_pid_pair_step  [control]
 * size=58 bytes
 * ========================================================================= */

/* Runs two PID steps on state block [med] */

void foc_pid_pair_step(short *param_1)

{
  param_1[8] = param_1[2] - *param_1;
  param_1[9] = param_1[4];
  foc_pi_step_c(param_1 + 8);
  param_1[0x20] = param_1[3] - param_1[1];
  param_1[0x38] = param_1[0x1e];
  param_1[0x21] = param_1[5];
  foc_pi_step_c(param_1 + 0x20);
  param_1[0x39] = param_1[0x36];
  return;
}



/* =========================================================================
 * 0x080113A6  sub_080113a6  [control]
 * size=16 bytes
 * ========================================================================= */

void sub_080113a6(uint param_1)

{
  *(uint *)((param_1 >> 0x1c & 1) << 10 | 0x40020004) = param_1;
  return;
}



/* =========================================================================
 * 0x080113B6  sub_080113b6  [control]
 * size=22 bytes
 * ========================================================================= */

void sub_080113b6(uint *param_1,int param_2)

{
  uint uVar1;
  
  uVar1 = *param_1 | 1;
  if (param_2 == 0) {
    uVar1 = *param_1 & 0xfffe;
  }
  *param_1 = uVar1;
  return;
}



/* =========================================================================
 * 0x080114CC  sub_080114cc  [control]
 * size=22 bytes
 * ========================================================================= */

uint sub_080114cc(uint param_1)

{
  param_1 = param_1 & *(uint *)((param_1 >> 0x1c & 1) << 10 | 0x40020000);
  if (param_1 != 0) {
    param_1 = 1;
  }
  return param_1;
}



/* =========================================================================
 * 0x080114E2  sub_080114e2  [control]
 * size=72 bytes
 * ========================================================================= */

void sub_080114e2(uint *param_1,uint *param_2)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  
  uVar3 = param_2[3];
  uVar1 = *param_2;
  uVar2 = param_2[1];
  *param_1 = param_2[7] |
             *param_1 & 0xffff800f | param_2[2] | param_2[8] | param_2[4] | param_2[5] | param_2[6]
             | param_2[9] | param_2[10];
  param_1[1] = uVar3;
  param_1[2] = uVar1;
  param_1[3] = uVar2;
  return;
}



/* =========================================================================
 * 0x0801152A  sub_0801152a  [control]
 * size=4 bytes
 * ========================================================================= */

void sub_0801152a(int param_1,undefined4 param_2)

{
  *(undefined4 *)(param_1 + 4) = param_2;
  return;
}



/* =========================================================================
 * 0x08011538  sub_08011538  [control]
 * size=460 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_08011538(void)

{
  if (((short)g_bss_20004000 != 0x4df) || (DAT_2000401e != 1)) {
    DAT_20004028 = 0;
    DAT_20001221 = 0;
    DAT_20001224 = 0;
    DAT_20001226._0_2_ = 0;
    DAT_20001226._2_2_ = 0;
    DAT_2000122a = 0;
    return;
  }
  switch(g_bss_20004000._2_2_) {
  case 1:
    DAT_20001221 = 1;
    DAT_20001222 = DAT_20004004;
    break;
  case 2:
    DAT_20001221 = 2;
    DAT_20001226._0_2_ = DAT_20004004;
    break;
  case 3:
    DAT_20001221 = 3;
    DAT_20001224 = DAT_20004004;
    break;
  case 4:
  case 5:
  case 6:
  case 7:
  case 8:
  case 9:
  case 0xe:
  case 0xf:
  case 0x10:
  case 0x11:
  case 0x12:
  case 0x13:
  case 0x14:
    break;
  case 10:
    DAT_20001221 = 10;
    DAT_20001224 = DAT_20004004;
    DAT_20001226._2_2_ = DAT_20004006;
    break;
  case 0xb:
    DAT_20001221 = 0xb;
    DAT_20001226._0_2_ = DAT_20004004;
    DAT_20001226._2_2_ = DAT_20004006;
    break;
  case 0xc:
    DAT_20001221 = 0xc;
    DAT_20001224 = DAT_20004004;
    goto LAB_08011660;
  case 0xd:
    DAT_20001221 = 0xd;
    goto LAB_08011656;
  case 0x15:
    DAT_20001221 = 0x15;
    break;
  case 0x16:
    DAT_20001221 = 0x16;
    break;
  case 0x17:
    DAT_20001221 = 0x17;
LAB_08011656:
    DAT_20001226._0_2_ = DAT_20004004;
LAB_08011660:
    DAT_2000122a = DAT_20004006;
    break;
  default:
    if ((g_bss_20004000._2_2_ != 0x29) && (g_bss_20004000._2_2_ != 0xff)) break;
  case 0:
    DAT_20001221 = 0;
  }
  switch(DAT_20004010) {
  case 3:
    DAT_200012b4 = CONCAT22((short)DAT_20004014,CONCAT11(uRam20004013,DAT_20004012));
    DAT_20001294 = CONCAT22((undefined2)DAT_20004018,DAT_20004014._2_2_);
    break;
  case 4:
    DAT_200016c4 = CONCAT11(uRam20004013,DAT_20004012);
    DAT_200016c2 = (short)DAT_20004014;
    DAT_200016c6 = (undefined2)(0x1000 / ((int)DAT_200016c4 - (int)(short)DAT_20004014));
    break;
  case 5:
    _DAT_20001664 = CONCAT22((short)DAT_20004014,CONCAT11(uRam20004013,DAT_20004012));
    DAT_2000160c = DAT_20004014._2_2_;
    DAT_20001612 = (undefined2)DAT_20004018;
    DAT_20001616 = DAT_20004018._2_2_;
    break;
  case 6:
    DAT_20001616 = -CONCAT11(uRam20004013,DAT_20004012);
    break;
  case 7:
    DAT_20003264 = CONCAT22(DAT_20004014._2_2_,(short)DAT_20004014);
    DAT_200030e4 = DAT_20004012;
    DAT_20002e80 = CONCAT22(DAT_20004018._2_2_,(undefined2)DAT_20004018);
    break;
  case 8:
    DAT_20001548 = CONCAT11(uRam20004013,DAT_20004012);
  }
  DAT_20004028 = 1;
  return;
}



/* =========================================================================
 * 0x08011722  foc_task_counter_step  [control]
 * size=82 bytes
 * ========================================================================= */

/* FOC ISR task counter, calls big step [med] */

void foc_task_counter_step(int param_1)

{
  byte bVar1;
  ushort uVar2;
  char cVar3;
  byte bVar4;
  char cVar5;
  
  uVar2 = *(short *)(param_1 + 0x2e) + 1;
  *(ushort *)(param_1 + 0x2e) = uVar2;
  if (uVar2 < *(ushort *)(param_1 + 3)) {
    return;
  }
  *(undefined2 *)(param_1 + 0x2e) = 0;
  foc_current_loop_step(&g_data_200001b6);
  cVar3 = *(char *)(param_1 + 0x32) + '\x01';
  bVar1 = *(byte *)(param_1 + 9);
  uVar2 = (ushort)bVar1;
  cVar5 = '\0';
  if ('\0' < cVar3) {
    cVar5 = cVar3;
  }
  bVar4 = *(char *)(param_1 + 0x30) + 1;
  *(char *)(param_1 + 0x32) = cVar5;
  *(byte *)(param_1 + 0x30) = bVar4;
  if (bVar1 <= bVar4) {
    uVar2 = 0x600;
  }
  if (bVar1 <= bVar4) {
    *(ushort *)(param_1 + 0x30) = uVar2;
  }
  return;
}



/* =========================================================================
 * 0x08011774  foc_task_counter_step_b  [control]
 * size=298 bytes
 * ========================================================================= */

/* FOC ISR task step variant, 632B [med] */

void foc_task_counter_step_b(int param_1)

{
  char cVar1;
  ushort uVar2;
  
  uVar2 = *(short *)(param_1 + 0x2e) + 1;
  *(ushort *)(param_1 + 0x2e) = uVar2;
  if (*(ushort *)(param_1 + 3) <= uVar2) {
    *(undefined2 *)(param_1 + 0x2e) = 0;
    foc_current_loop_step(&g_data_200001b6);
    cVar1 = *(char *)(param_1 + 0x32) + '\x01';
    *(char *)(param_1 + 0x32) = cVar1;
    if ((0x7fffffff < (uint)(int)cVar1) &&
       (*(undefined1 *)(param_1 + 0x32) = 0, *(char *)(param_1 + 1) == '\0')) {
      *(undefined1 *)(param_1 + 0x31) = 4;
    }
  }
  switch(*(char *)(param_1 + 1)) {
  case '\x02':
    if (*(char *)(param_1 + 0x11) != '\x02') {
      return;
    }
    goto LAB_080118c6;
  case '\x03':
    uVar2 = (ushort)*(byte *)(param_1 + 0x11);
    break;
  case '\x04':
    cVar1 = *(char *)(param_1 + 0x11);
    goto LAB_080118c0;
  case '\x05':
    if (*(char *)(param_1 + 0x12) == '\0') {
      return;
    }
    goto LAB_080118c6;
  case '\x06':
    uVar2 = (ushort)*(byte *)(param_1 + 0x13);
    break;
  case '\a':
    uVar2 = (ushort)*(byte *)(param_1 + 0x14);
    break;
  case '\b':
    uVar2 = (ushort)*(byte *)(param_1 + 0x15);
    break;
  case '\t':
    uVar2 = (ushort)*(byte *)(param_1 + 0x16);
    break;
  case '\n':
    uVar2 = (ushort)*(byte *)(param_1 + 0x17);
    break;
  case '\v':
    uVar2 = (ushort)*(byte *)(param_1 + 0x18);
    break;
  case '\f':
  case '\r':
  case '\x0e':
  case '\x0f':
  case '\x10':
  case '\x11':
  case '\x12':
  case '\x13':
  case '\x14':
  case '\x15':
  case '\x16':
  case '\x17':
  case '\x18':
  case '\x19':
  case '\x1a':
  case '\x1b':
  case '\x1c':
  case '\x1d':
    goto switchD_080117c0_caseD_c;
  case '\x1e':
    uVar2 = *(ushort *)(param_1 + 0x19);
    goto LAB_080118a4;
  case '\x1f':
    uVar2 = *(ushort *)(param_1 + 0x19);
    goto LAB_080118b2;
  case ' ':
    uVar2 = *(ushort *)(param_1 + 0x1b);
    goto LAB_080118a4;
  case '!':
    uVar2 = *(ushort *)(param_1 + 0x1b);
    goto LAB_080118b2;
  case '\"':
    uVar2 = *(ushort *)(param_1 + 0x1d);
    goto LAB_080118a4;
  case '#':
    uVar2 = *(ushort *)(param_1 + 0x1d);
    goto LAB_080118b2;
  case '$':
    uVar2 = *(ushort *)(param_1 + 0x1f);
    goto LAB_080118a4;
  case '%':
    uVar2 = *(ushort *)(param_1 + 0x1f);
    goto LAB_080118b2;
  case '&':
    if ((int)*(short *)(param_1 + 0x21) < (int)(uint)*(ushort *)(param_1 + 7)) {
      return;
    }
    goto LAB_080118c6;
  case '\'':
    if ((int)(uint)*(ushort *)(param_1 + 7) < (int)*(short *)(param_1 + 0x21)) {
      return;
    }
    goto LAB_080118c6;
  case '(':
    uVar2 = *(ushort *)(param_1 + 0x23);
    goto LAB_080118a4;
  case ')':
    uVar2 = *(ushort *)(param_1 + 0x23);
    goto LAB_080118b2;
  case '*':
    uVar2 = *(ushort *)(param_1 + 0x25);
    goto LAB_080118a4;
  case '+':
    uVar2 = *(ushort *)(param_1 + 0x25);
    goto LAB_080118b2;
  case ',':
    uVar2 = *(ushort *)(param_1 + 0x27);
    goto LAB_080118a4;
  case '-':
    uVar2 = *(ushort *)(param_1 + 0x27);
    goto LAB_080118b2;
  case '.':
    uVar2 = *(ushort *)(param_1 + 0x29);
LAB_080118a4:
    if (uVar2 < *(ushort *)(param_1 + 7)) {
      return;
    }
    goto LAB_080118c6;
  case '/':
    uVar2 = *(ushort *)(param_1 + 0x29);
LAB_080118b2:
    if (*(ushort *)(param_1 + 7) < uVar2) {
      return;
    }
    goto LAB_080118c6;
  case '0':
    cVar1 = *(char *)(param_1 + 0x2b);
LAB_080118c0:
    if (cVar1 != '\0') {
      return;
    }
    goto LAB_080118c6;
  default:
    if (*(char *)(param_1 + 1) != '\x7f') {
      return;
    }
    uVar2 = *(ushort *)(param_1 + 0x2c);
  }
  if (uVar2 != 1) {
switchD_080117c0_caseD_c:
    return;
  }
LAB_080118c6:
  *(undefined1 *)(param_1 + 0x31) = 5;
  return;
}



/* =========================================================================
 * 0x080119EC  foc_fault_flag_collect  [control]
 * size=236 bytes
 * ========================================================================= */

/* Collects FOC fault flags into context [med] */

void foc_fault_flag_collect(int param_1)

{
  undefined2 uVar1;
  undefined1 uVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 *puVar5;
  undefined1 uVar6;
  
  iVar3 = g_bss_20001168;
  uVar2 = DAT_20000cda;
  uVar6 = DAT_20000cd4;
  *(int *)(param_1 + 0xd) = g_bss_20001168;
  *(undefined1 *)(param_1 + 0x12) = uVar6;
  *(undefined1 *)(param_1 + 0x13) = uVar2;
  uVar2 = DAT_20000cee;
  uVar6 = DAT_20000ced;
  *(undefined2 *)(param_1 + 0x14) = DAT_20000cce._1_2_;
  *(undefined1 *)(param_1 + 0x16) = uVar2;
  uVar2 = DAT_20003a5d;
  *(undefined2 *)(param_1 + 0x19) = (undefined2)DAT_20000cf2;
  *(undefined1 *)(param_1 + 0x18) = uVar2;
  uVar1 = (undefined2)DAT_20000cbc;
  *(undefined1 *)(param_1 + 0x17) = uVar6;
  uVar4 = DAT_200034fc;
  *(undefined2 *)(param_1 + 0x1b) = uVar1;
  uVar1 = DAT_20000cf2._2_2_;
  *(undefined2 *)(param_1 + 0x1d) = uVar4;
  uVar4 = DAT_20003b86._2_2_;
  *(undefined2 *)(param_1 + 0x21) = uVar1;
  uVar1 = DAT_20000d08;
  *(undefined2 *)(param_1 + 0x1f) = uVar4;
  puVar5 = DAT_20003bec;
  *(undefined2 *)(param_1 + 0x23) = uVar1;
  uVar1 = (undefined2)DAT_20000ca8;
  *(undefined2 *)(param_1 + 0x25) = *puVar5;
  uVar6 = DAT_20003688;
  *(undefined2 *)(param_1 + 0x27) = uVar1;
  *(undefined1 *)(param_1 + 0x2b) = uVar6;
  if (iVar3 == 0) {
    if (DAT_2000406b == '\0') {
      uVar6 = 0;
    }
    else {
      uVar6 = 1;
    }
  }
  else {
    uVar6 = 2;
  }
  *(undefined1 *)(param_1 + 0x11) = uVar6;
  DAT_200001e2 = (ushort)(DAT_2000169a < 0x801);
  return;
}



/* =========================================================================
 * 0x08011AD8  foc_current_loop_step  [control]
 * size=1736 bytes
 * ========================================================================= */

/* FOC current-loop math, 1776B [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void foc_current_loop_step(int param_1)

{
  short sVar1;
  byte bVar2;
  short sVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  char cVar6;
  byte bVar7;
  byte *pbVar8;
  uint uVar9;
  undefined2 uVar10;
  ushort uVar11;
  int iVar12;
  ushort uVar13;
  int iVar14;
  
  bVar7 = DAT_200037dc;
  cVar6 = DAT_20003632;
  bVar2 = DAT_20000108;
  switch(*(undefined1 *)(param_1 + 2)) {
  case 0:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(ushort *)(iVar12 + 0x36) = (ushort)DAT_2000341c;
    *(undefined2 *)(iVar12 + 0x136) = DAT_2000341a;
    *(undefined2 *)(iVar12 + 0x236) = g_bss_20003414._2_2_;
    *(undefined2 *)(iVar12 + 0x336) = DAT_2000349a;
    *(undefined2 *)(iVar12 + 0x436) = DAT_20003498;
    *(undefined2 *)(iVar12 + 0x536) = DAT_20003504;
    uVar10 = DAT_2000349c;
    goto LAB_08011d54;
  case 1:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(undefined2 *)(iVar12 + 0x36) = DAT_20002ff0;
    *(undefined2 *)(iVar12 + 0x136) = DAT_20002fec;
    *(undefined2 *)(iVar12 + 0x236) = DAT_20002ff2;
    *(undefined2 *)(iVar12 + 0x336) = DAT_20002fee;
    *(undefined2 *)(iVar12 + 0x436) = DAT_2000305c;
    *(undefined2 *)(iVar12 + 0x536) = DAT_2000305e;
    *(undefined2 *)(iVar12 + 0x636) = DAT_20003080;
    uVar11 = DAT_20003082;
    break;
  case 2:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(ushort *)(iVar12 + 0x36) = (ushort)DAT_20000108;
    *(undefined2 *)(iVar12 + 0x136) = DAT_20000cfe;
    *(undefined2 *)(iVar12 + 0x236) = DAT_20000d00;
    uVar10 = DAT_20000d02;
    *(ushort *)(iVar12 + 0x436) = (ushort)(byte)g_bss_2000360c;
    *(undefined2 *)(iVar12 + 0x336) = uVar10;
    *(undefined2 *)(iVar12 + 0x536) = DAT_20002efa;
    *(undefined2 *)(iVar12 + 0x636) = DAT_2000001c;
    uVar11 = DAT_20000020;
    break;
  case 3:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(undefined2 *)(iVar12 + 0x36) = DAT_20003226;
    *(undefined2 *)(iVar12 + 0x136) = DAT_20003222;
    *(undefined2 *)(iVar12 + 0x236) = DAT_20003224;
    *(undefined2 *)(iVar12 + 0x336) = DAT_20003234;
    *(undefined2 *)(iVar12 + 0x436) = DAT_20003236;
    *(undefined2 *)(iVar12 + 0x536) = DAT_20003250;
    uVar13 = DAT_20003252;
    bVar2 = DAT_20003256;
    goto LAB_08011cbc;
  case 4:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(ushort *)(iVar12 + 0x36) = (ushort)DAT_20003630;
    *(short *)(iVar12 + 0x136) = (short)cVar6;
    bVar2 = DAT_200016fe;
    *(undefined2 *)(iVar12 + 0x236) = (undefined2)DAT_2000368c;
    *(ushort *)(iVar12 + 0x336) = (ushort)bVar2;
    bVar2 = (byte)DAT_20001748;
    *(undefined2 *)(iVar12 + 0x436) = DAT_20001722;
    uVar13 = (ushort)DAT_20001748._1_1_;
    *(undefined2 *)(iVar12 + 0x536) = DAT_20001750;
LAB_08011cbc:
    uVar11 = (ushort)bVar2;
    *(ushort *)(iVar12 + 0x636) = uVar13;
    break;
  case 5:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(undefined2 *)(iVar12 + 0x36) = DAT_2000325e;
    *(undefined2 *)(iVar12 + 0x136) = DAT_20003258;
    *(undefined2 *)(iVar12 + 0x236) = DAT_2000325a;
    *(undefined2 *)(iVar12 + 0x336) = DAT_2000325c;
    *(undefined2 *)(iVar12 + 0x436) = DAT_20003298;
    *(undefined2 *)(iVar12 + 0x536) = DAT_200032a0;
    *(undefined2 *)(iVar12 + 0x636) = DAT_200032a2;
    uVar11 = DAT_200032a4;
    break;
  case 6:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(undefined2 *)(iVar12 + 0x36) = DAT_200032de;
    *(undefined2 *)(iVar12 + 0x136) = g_bss_200032b4._2_2_;
    *(undefined2 *)(iVar12 + 0x236) = DAT_200032da;
    *(undefined2 *)(iVar12 + 0x336) = DAT_200032e0;
    *(undefined2 *)(iVar12 + 0x436) = DAT_200032e4;
    *(undefined2 *)(iVar12 + 0x536) = DAT_20003304;
    uVar10 = DAT_20003308;
LAB_08011d54:
    *(undefined2 *)(iVar12 + 0x636) = uVar10;
    uVar11 = DAT_20002cda;
    break;
  case 7:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(undefined2 *)(iVar12 + 0x36) = (undefined2)DAT_20002edc;
    *(undefined2 *)(iVar12 + 0x136) = g_bss_20002ed0._2_2_;
    *(undefined2 *)(iVar12 + 0x236) = _DAT_20002ed4;
    *(undefined2 *)(iVar12 + 0x336) = DAT_20002ed6;
    *(undefined2 *)(iVar12 + 0x436) = _DAT_20002ed8;
    *(undefined2 *)(iVar12 + 0x536) = DAT_200032a8;
    *(undefined2 *)(iVar12 + 0x636) = _DAT_200032aa;
    uVar11 = DAT_200032ac;
    break;
  case 8:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(undefined2 *)(iVar12 + 0x36) = DAT_20002ffc;
    *(undefined2 *)(iVar12 + 0x136) = DAT_20002ffe;
    uVar4 = DAT_20003020;
    *(short *)(iVar12 + 0x236) = (short)DAT_2000301c;
    *(short *)(iVar12 + 0x336) = (short)uVar4;
    *(undefined2 *)(iVar12 + 0x436) = DAT_20003028;
    *(undefined2 *)(iVar12 + 0x536) = DAT_20003004;
    *(undefined2 *)(iVar12 + 0x636) = DAT_20003000;
    uVar11 = DAT_20003008;
    break;
  case 9:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(undefined2 *)(iVar12 + 0x36) = DAT_2000302c;
    *(undefined2 *)(iVar12 + 0x136) = DAT_2000302e;
    uVar4 = DAT_20003050;
    *(short *)(iVar12 + 0x236) = (short)DAT_2000304c;
    *(short *)(iVar12 + 0x336) = (short)uVar4;
    *(undefined2 *)(iVar12 + 0x436) = DAT_20003058;
    *(undefined2 *)(iVar12 + 0x536) = DAT_20003034;
    *(undefined2 *)(iVar12 + 0x636) = DAT_20003030;
    uVar11 = DAT_20003038;
    break;
  case 10:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(undefined2 *)(iVar12 + 0x36) = (undefined2)DAT_20000cbc;
    *(undefined2 *)(iVar12 + 0x136) = DAT_20003e0c._2_2_;
    *(undefined2 *)(iVar12 + 0x236) = DAT_200012b2;
    *(undefined2 *)(iVar12 + 0x336) = DAT_200012b0;
    *(undefined2 *)(iVar12 + 0x436) = DAT_200012c8;
    uVar4 = DAT_200012d0;
    *(short *)(iVar12 + 0x536) = (short)DAT_200012cc;
    *(short *)(iVar12 + 0x636) = (short)uVar4;
    uVar11 = DAT_200012dc;
    break;
  case 0xb:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(ushort *)(iVar12 + 0x36) = (ushort)g_bss_2000360c._2_1_;
    *(undefined2 *)(iVar12 + 0x136) = DAT_20000148;
    *(undefined2 *)(iVar12 + 0x236) = DAT_2000014e;
    *(undefined2 *)(iVar12 + 0x336) = DAT_20000152;
    *(undefined2 *)(iVar12 + 0x436) = DAT_2000406c;
    *(undefined2 *)(iVar12 + 0x536) = DAT_20000018;
    *(undefined2 *)(iVar12 + 0x636) = DAT_2000001c;
    uVar11 = DAT_20000020;
    break;
  case 0xc:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(ushort *)(iVar12 + 0x36) = (ushort)DAT_20000a20;
    *(ushort *)(iVar12 + 0x136) = (ushort)bVar2;
    *(undefined2 *)(iVar12 + 0x236) = DAT_20000a0c;
    bVar2 = g_bss_2000360c._2_1_;
    *(undefined2 *)(iVar12 + 0x336) = DAT_20003604;
    *(ushort *)(iVar12 + 0x436) = (ushort)bVar2;
    *(undefined2 *)(iVar12 + 0x536) = DAT_20000018;
    *(undefined2 *)(iVar12 + 0x636) = DAT_20000cfe;
    uVar11 = (ushort)DAT_2000406e;
    break;
  case 0xd:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(undefined2 *)(iVar12 + 0x36) = DAT_20002f08;
    *(undefined2 *)(iVar12 + 0x136) = DAT_20002f0a;
    *(undefined2 *)(iVar12 + 0x236) = DAT_20003238;
    bVar2 = DAT_200032ae;
    *(undefined2 *)(iVar12 + 0x336) = DAT_2000323a;
    *(ushort *)(iVar12 + 0x436) = (ushort)bVar2;
    *(undefined2 *)(iVar12 + 0x536) = DAT_200032a8;
    *(undefined2 *)(iVar12 + 0x636) = _DAT_200032aa;
    uVar11 = DAT_200032ac;
    break;
  case 0xe:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(short *)(iVar12 + 0x36) = (short)DAT_20001644;
    uVar4 = DAT_2000167c;
    *(undefined2 *)(iVar12 + 0x136) = DAT_200015da;
    uVar5 = DAT_20001680;
    *(undefined2 *)(iVar12 + 0x236) = DAT_20001674._2_2_;
    uVar10 = (undefined2)DAT_20001674;
    *(short *)(iVar12 + 0x436) = (short)uVar4;
    *(undefined2 *)(iVar12 + 0x336) = uVar10;
    *(short *)(iVar12 + 0x536) = (short)uVar5;
    *(undefined2 *)(iVar12 + 0x636) = DAT_20001688;
    uVar11 = DAT_2000169a;
    break;
  case 0xf:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(undefined2 *)(iVar12 + 0x36) = (undefined2)g_bss_200035e4;
    bVar2 = DAT_200035f8;
    *(undefined2 *)(iVar12 + 0x136) = g_bss_200035e4._2_2_;
    *(undefined2 *)(iVar12 + 0x236) = DAT_200035e8;
    *(undefined2 *)(iVar12 + 0x336) = DAT_200035f4;
    uVar10 = DAT_200035f6;
    *(ushort *)(iVar12 + 0x636) = (ushort)bVar2;
    *(undefined2 *)(iVar12 + 0x436) = uVar10;
    uVar11 = (ushort)DAT_200035f9;
    *(ushort *)(iVar12 + 0x536) = (ushort)DAT_200035ea;
    break;
  case 0x10:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(undefined2 *)(iVar12 + 0x36) = DAT_2000368c._2_2_;
    pbVar8 = DAT_20003bf0;
    *(undefined2 *)(iVar12 + 0x136) = (undefined2)DAT_2000368c;
    *(ushort *)(iVar12 + 0x236) = (ushort)*pbVar8;
    *(undefined2 *)(iVar12 + 0x336) = DAT_20001722;
    *(undefined2 *)(iVar12 + 0x436) = DAT_20001750;
    *(undefined2 *)(iVar12 + 0x536) = DAT_2000155c;
    *(undefined2 *)(iVar12 + 0x636) = (undefined2)DAT_2000363e;
    uVar11 = DAT_20001260;
    break;
  case 0x11:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(undefined2 *)(iVar12 + 0x36) = DAT_2000147a;
    *(undefined2 *)(iVar12 + 0x136) = DAT_2000147c;
    *(undefined2 *)(iVar12 + 0x236) = DAT_2000155e;
    uVar11 = 0;
    *(undefined2 *)(iVar12 + 0x336) = 0;
    *(undefined2 *)(iVar12 + 0x436) = 0;
    *(undefined2 *)(iVar12 + 0x536) = 0;
    *(ushort *)(iVar12 + 0x636) = DAT_20001260;
    break;
  case 0x12:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(ushort *)(iVar12 + 0x36) = (ushort)g_bss_20003790._1_1_;
    *(ushort *)(iVar12 + 0x136) = (ushort)bVar7;
    *(undefined2 *)(iVar12 + 0x236) = DAT_200037e0;
    *(undefined2 *)(iVar12 + 0x336) = DAT_200037e2;
    *(undefined2 *)(iVar12 + 0x436) = DAT_200037e4;
    *(undefined2 *)(iVar12 + 0x536) = DAT_200037ec;
    *(undefined2 *)(iVar12 + 0x636) = DAT_200037ee;
    uVar11 = DAT_200037f0;
    break;
  case 0x13:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    if (uVar9 == 0) {
      *(undefined2 *)(param_1 + 0x36) = 0;
      *(undefined2 *)(param_1 + 0x136) = 0;
      *(undefined2 *)(param_1 + 0x236) = 0;
      *(undefined2 *)(param_1 + 0x336) = 0;
      *(undefined2 *)(param_1 + 0x436) = 0;
      *(undefined2 *)(param_1 + 0x536) = 0;
      *(undefined2 *)(param_1 + 0x636) = 0;
      uVar11 = 0;
    }
    else {
      iVar12 = uVar9 * 2 + -2;
      iVar14 = param_1 + 0x36;
      *(short *)(param_1 + 0x136 + uVar9 * 2) = *(short *)(param_1 + 0x136 + iVar12) + 2;
      *(short *)(param_1 + 0x236 + uVar9 * 2) = *(short *)(param_1 + 0x236 + iVar12) + 5;
      sVar3 = *(short *)(iVar14 + iVar12);
      *(short *)(param_1 + 0x336 + uVar9 * 2) = *(short *)(param_1 + 0x336 + iVar12) + 10;
      *(short *)(param_1 + 0x436 + uVar9 * 2) = *(short *)(param_1 + 0x436 + iVar12) + 0x32;
      sVar1 = *(short *)(param_1 + 0x536 + iVar12);
      *(short *)(iVar14 + uVar9 * 2) = sVar3 + 1;
      *(short *)(param_1 + 0x536 + uVar9 * 2) = sVar1 + 100;
      sVar1 = *(short *)(iVar12 + iVar14 + 0x700);
      *(short *)(param_1 + 0x636 + uVar9 * 2) = *(short *)(param_1 + 0x636 + iVar12) + 1000;
      uVar11 = sVar1 + 0xff;
    }
    break;
  default:
    uVar9 = (uint)*(byte *)(param_1 + 0x32);
    iVar12 = param_1 + uVar9 * 2;
    *(undefined2 *)(iVar12 + 0x36) = 0;
    *(undefined2 *)(iVar12 + 0x136) = 0;
    *(undefined2 *)(iVar12 + 0x236) = 0;
    *(undefined2 *)(iVar12 + 0x336) = 0;
    *(undefined2 *)(iVar12 + 0x436) = 0;
    *(undefined2 *)(iVar12 + 0x536) = 0;
    *(undefined2 *)(iVar12 + 0x636) = 0;
    uVar11 = 0;
  }
  *(ushort *)(param_1 + uVar9 * 2 + 0x736) = uVar11;
  return;
}



/* =========================================================================
 * 0x08012300  foc_sensor_fusion_step  [control]
 * size=100 bytes
 * ========================================================================= */

/* FOC sensor fusion step (ISR) [med] */

void foc_sensor_fusion_step(undefined2 *param_1)

{
  param_1[4] = *param_1;
  *(undefined4 *)(param_1 + 5) = *(undefined4 *)(param_1 + 1);
  foc_pid_coeff_calc(param_1 + 4);
  *(undefined4 *)(param_1 + 9) = *(undefined4 *)(param_1 + 7);
  param_1[0xb] = param_1[3];
  foc_rotation_step_b(param_1 + 9);
  param_1[0x14] = param_1[0x12];
  iir_filter_alpha_step(param_1 + 0x14);
  param_1[0x1c] = param_1[0x13];
  iir_filter_alpha_step(param_1 + 0x1c);
  param_1[0x24] = param_1[0x1a];
  param_1[0x25] = param_1[0x22];
  foc_vector_magnitude(param_1 + 0x24);
  *(undefined4 *)(param_1 + 0x2a) = 0x40004000;
  param_1[0x2c] = 0x4000;
  param_1[0x2d] = param_1[0x28];
  return;
}



/* =========================================================================
 * 0x08012364  foc_filter_init_all  [control]
 * size=124 bytes
 * ========================================================================= */

/* Initializes all FOC filter blocks [med] */

void foc_filter_init_all(int param_1)

{
  sub_080135f0(param_1 + 0x3c);
  sub_080135f0(param_1 + 0x4c);
  sub_08012fca(param_1 + 0x68);
  sub_080134ac(param_1 + 0xd4);
  sub_0801b044(param_1 + 0xec);
  sub_0801b044(param_1 + 0x104);
  sub_0801133e(param_1 + 0x11c);
  sub_0801a684(param_1 + 300);
  sub_08012f04(param_1 + 400);
  sub_080131de(param_1 + 0x1e4);
  sub_0801b044(param_1 + 0x1cc);
  sub_0801b044(param_1 + 0x1b4);
  sub_0801c1aa(param_1 + 0x318);
  *(undefined1 *)(param_1 + 0x350) = 1;
  return;
}



/* =========================================================================
 * 0x080123DA  foc_filter_clear_all  [control]
 * size=88 bytes
 * ========================================================================= */

/* Clears all FOC filter blocks [med] */

undefined1 * foc_filter_clear_all(undefined1 *param_1)

{
  *param_1 = 0;
  *(undefined4 *)(param_1 + 0x18) = 0x10003e80;
  sub_08012fe6(param_1 + 0x68);
  sub_080134b4(param_1 + 0xd4);
  foc_state_clear(param_1 + 0x11c);
  sub_08012f0a(param_1 + 400);
  sub_08013228(param_1 + 0x1e4);
  sub_0801c1b8(param_1 + 0x318);
  sub_0801aa12(param_1 + 0x348);
  return param_1 + 0x388;
}



/* =========================================================================
 * 0x08012430  foc_control_step_a  [control]
 * size=356 bytes
 * ========================================================================= */

/* FOC control step variant A [med] */

void foc_control_step_a(char *param_1)

{
  ushort uVar1;
  short sVar2;
  
  *(undefined2 *)(param_1 + 0x1c) = *(undefined2 *)(param_1 + 2);
  *(undefined4 *)(param_1 + 0x1e) = *(undefined4 *)(param_1 + 4);
  foc_pid_coeff_calc(param_1 + 0x1c);
  *(undefined4 *)(param_1 + 0x26) = *(undefined4 *)(param_1 + 0x22);
  *(undefined2 *)(param_1 + 0x2a) = *(undefined2 *)(param_1 + 8);
  foc_rotation_step_b(param_1 + 0x26);
  *(undefined2 *)(param_1 + 0x3c) = *(undefined2 *)(param_1 + 0x38);
  iir_filter_alpha_step(param_1 + 0x3c);
  *(undefined2 *)(param_1 + 0x4c) = *(undefined2 *)(param_1 + 0x3a);
  iir_filter_alpha_step(param_1 + 0x4c);
  *(undefined2 *)(param_1 + 0x5c) = *(undefined2 *)(param_1 + 0x48);
  *(undefined2 *)(param_1 + 0x5e) = *(undefined2 *)(param_1 + 0x58);
  foc_vector_magnitude(param_1 + 0x5c);
  *(undefined4 *)(param_1 + 0x68) = *(undefined4 *)(param_1 + 0x342);
  *(undefined2 *)(param_1 + 0x6c) = *(undefined2 *)(param_1 + 0x31e);
  *(undefined2 *)(param_1 + 0x6e) = *(undefined2 *)(param_1 + 0x12);
  *(undefined2 *)(param_1 + 0x70) = *(undefined2 *)(param_1 + 0xe);
  sub_08012ff0(param_1 + 0x68);
  *(short *)(param_1 + 0xd4) = *(short *)(param_1 + 0xcc) + *(short *)(param_1 + 0x10);
  *(short *)(param_1 + 0xd6) = *(short *)(param_1 + 0xce) + *(short *)(param_1 + 0x12);
  foc_abs_limit_step(param_1 + 0xd4);
  *(undefined2 *)(param_1 + 0xec) = *(undefined2 *)(param_1 + 0xe6);
  foc_slew_limit_step(param_1 + 0xec);
  *(undefined2 *)(param_1 + 0x11c) = *(undefined2 *)(param_1 + 0x48);
  *(undefined2 *)(param_1 + 0x124) = *(undefined2 *)(param_1 + 0x33e);
  uVar1 = *(ushort *)(param_1 + 0x1a);
  *(undefined2 *)(param_1 + 0x120) = *(undefined2 *)(param_1 + 0x100);
  *(short *)(param_1 + 0x130) = (short)((uint)uVar1 * (int)*(short *)(param_1 + 0x136) >> 0xc);
  *(ushort *)(param_1 + 0x128) = uVar1;
  *(undefined2 *)(param_1 + 0x1e4) = *(undefined2 *)(param_1 + 0x100);
  *(undefined2 *)(param_1 + 0x1e6) = *(undefined2 *)(param_1 + 0x118);
  *(undefined4 *)(param_1 + 0x1e8) = *(undefined4 *)(param_1 + 0x38);
  *(short *)(param_1 + 0x160) = (short)((int)*(short *)(param_1 + 0x166) * (uint)uVar1 >> 0xc);
  *(undefined2 *)(param_1 + 0x1ec) = *(undefined2 *)(param_1 + 8);
  *(undefined2 *)(param_1 + 0x1ee) = *(undefined2 *)(param_1 + 10);
  foc_transform_step(param_1 + 0x1e4);
  if (*param_1 == '\x02') {
    *(short *)(param_1 + 300) = *(short *)(param_1 + 0x120) - *(short *)(param_1 + 0x11c);
    *(undefined2 *)(param_1 + 0x12e) = *(undefined2 *)(param_1 + 0x124);
    foc_pi_step_c(param_1 + 300);
    *(undefined2 *)(param_1 + 0x18c) = *(undefined2 *)(param_1 + 0x158);
    *(undefined2 *)(param_1 + 0x1cc) = *(undefined2 *)(param_1 + 0x14);
    foc_slew_limit_step(param_1 + 0x1cc);
    sVar2 = *(short *)(param_1 + 0x1e0);
  }
  else {
    if (*param_1 != '\x01') {
      param_1[0x18c] = '\0';
      param_1[0x18d] = '\0';
      param_1[0x31a] = '\0';
      param_1[0x31b] = '\0';
      goto LAB_0801260c;
    }
    *(undefined2 *)(param_1 + 0x104) = *(undefined2 *)(param_1 + 0xe8);
    foc_slew_limit_step(param_1 + 0x104);
    *(undefined2 *)(param_1 + 0x11e) = *(undefined2 *)(param_1 + 0x58);
    *(undefined2 *)(param_1 + 0x126) = *(undefined2 *)(param_1 + 0x340);
    *(undefined2 *)(param_1 + 0x122) = *(undefined2 *)(param_1 + 0x118);
    foc_pid_pair_step(param_1 + 0x11c);
    *(undefined2 *)(param_1 + 0x192) = *(undefined2 *)(param_1 + 0x48);
    *(undefined2 *)(param_1 + 400) = *(undefined2 *)(param_1 + 0x100);
    *(undefined2 *)(param_1 + 0x196) = *(undefined2 *)(param_1 + 0x58);
    *(undefined2 *)(param_1 + 0x194) = *(undefined2 *)(param_1 + 0x118);
    *(undefined2 *)(param_1 + 0x198) = *(undefined2 *)(param_1 + 10);
    sub_08012f10(param_1 + 400);
    sVar2 = *(short *)(param_1 + 0x18e) + *(short *)(param_1 + 0x314) + *(short *)(param_1 + 0x1b2);
  }
  *(short *)(param_1 + 0x31a) = sVar2;
  *(undefined2 *)(param_1 + 0x1b4) = *(undefined2 *)(param_1 + 0x16);
  foc_slew_limit_step(param_1 + 0x1b4);
  *(undefined2 *)(param_1 + 0x31e) = *(undefined2 *)(param_1 + 0x1c8);
LAB_0801260c:
  *(short *)(param_1 + 0x318) =
       *(short *)(param_1 + 0x18c) + *(short *)(param_1 + 0x312) + *(short *)(param_1 + 0x1b0);
  *(undefined2 *)(param_1 + 0x31c) = *(undefined2 *)(param_1 + 0xc);
  foc_abs_sqrt_step(param_1 + 0x318);
  *(undefined2 *)(param_1 + 0x348) = *(undefined2 *)(param_1 + 0x346);
  sub_0801aa18(param_1 + 0x348);
  *(undefined4 *)(param_1 + 0x352) = *(undefined4 *)(param_1 + 0x33a);
  *(short *)(param_1 + 0x356) =
       *(short *)(param_1 + 8) +
       (short)((*(short *)(param_1 + 10) * 0x3d1d) / (int)(uint)*(ushort *)(param_1 + 0x18));
  foc_rotation_step(param_1 + 0x352);
  *(undefined4 *)(param_1 + 0x368) = *(undefined4 *)(param_1 + 0x364);
  param_1[0x36c] = param_1[0x350];
  foc_flux_observer_step(param_1 + 0x368);
  *(undefined2 *)(param_1 + 0x38e) = *(undefined2 *)(param_1 + 2);
  *(undefined2 *)(param_1 + 0x388) = *(undefined2 *)(param_1 + 0x380);
  *(undefined4 *)(param_1 + 0x390) = *(undefined4 *)(param_1 + 4);
  *(undefined4 *)(param_1 + 0x38a) = *(undefined4 *)(param_1 + 0x382);
  foc_filter_chain_step(param_1 + 0x388);
  *(undefined2 *)(param_1 + 0x3d8) = *(undefined2 *)(param_1 + 0x3d0);
  param_1[0x3de] = param_1[0x386];
  *(undefined4 *)(param_1 + 0x3da) = *(undefined4 *)(param_1 + 0x3d2);
  *(undefined2 *)(param_1 + 0x3e0) = *(undefined2 *)(param_1 + 100);
  *(undefined2 *)(param_1 + 0x3e2) = *(undefined2 *)(param_1 + 0x344);
  return;
}



/* =========================================================================
 * 0x08012594  foc_control_step_b  [control]
 * size=244 bytes
 * ========================================================================= */

/* FOC control step variant B [med] */

void foc_control_step_b(undefined4 param_1,undefined2 param_2)

{
  int unaff_r4;
  
  *(undefined2 *)(unaff_r4 + 0x198) = param_2;
  sub_08012f10();
  *(short *)(unaff_r4 + 0x31a) =
       *(short *)(unaff_r4 + 0x18e) + *(short *)(unaff_r4 + 0x314) + *(short *)(unaff_r4 + 0x1b2);
  *(undefined2 *)(unaff_r4 + 0x1b4) = *(undefined2 *)(unaff_r4 + 0x16);
  foc_slew_limit_step(unaff_r4 + 0x1b4);
  *(undefined2 *)(unaff_r4 + 0x31e) = *(undefined2 *)(unaff_r4 + 0x1c8);
  *(short *)(unaff_r4 + 0x318) =
       *(short *)(unaff_r4 + 0x18c) + *(short *)(unaff_r4 + 0x312) + *(short *)(unaff_r4 + 0x1b0);
  *(undefined2 *)(unaff_r4 + 0x31c) = *(undefined2 *)(unaff_r4 + 0xc);
  foc_abs_sqrt_step();
  *(undefined2 *)(unaff_r4 + 0x348) = *(undefined2 *)(unaff_r4 + 0x346);
  sub_0801aa18(unaff_r4 + 0x348);
  *(undefined4 *)(unaff_r4 + 0x352) = *(undefined4 *)(unaff_r4 + 0x33a);
  *(short *)(unaff_r4 + 0x356) =
       *(short *)(unaff_r4 + 8) +
       (short)((*(short *)(unaff_r4 + 10) * 0x3d1d) / (int)(uint)*(ushort *)(unaff_r4 + 0x18));
  foc_rotation_step(unaff_r4 + 0x352);
  *(undefined4 *)(unaff_r4 + 0x368) = *(undefined4 *)(unaff_r4 + 0x364);
  *(undefined1 *)(unaff_r4 + 0x36c) = *(undefined1 *)(unaff_r4 + 0x350);
  foc_flux_observer_step(unaff_r4 + 0x368);
  *(undefined2 *)(unaff_r4 + 0x38e) = *(undefined2 *)(unaff_r4 + 2);
  *(undefined2 *)(unaff_r4 + 0x388) = *(undefined2 *)(unaff_r4 + 0x380);
  *(undefined4 *)(unaff_r4 + 0x390) = *(undefined4 *)(unaff_r4 + 4);
  *(undefined4 *)(unaff_r4 + 0x38a) = *(undefined4 *)(unaff_r4 + 0x382);
  foc_filter_chain_step(unaff_r4 + 0x388);
  *(undefined2 *)(unaff_r4 + 0x3d8) = *(undefined2 *)(unaff_r4 + 0x3d0);
  *(undefined1 *)(unaff_r4 + 0x3de) = *(undefined1 *)(unaff_r4 + 0x386);
  *(undefined4 *)(unaff_r4 + 0x3da) = *(undefined4 *)(unaff_r4 + 0x3d2);
  *(undefined2 *)(unaff_r4 + 0x3e0) = *(undefined2 *)(unaff_r4 + 100);
  *(undefined2 *)(unaff_r4 + 0x3e2) = *(undefined2 *)(unaff_r4 + 0x344);
  return;
}



/* =========================================================================
 * 0x080126F8  foc_mode_step  [control]
 * size=674 bytes
 * ========================================================================= */

/* FOC mode/state step, 676B [med] */

void foc_mode_step(char *param_1)

{
  ushort *puVar1;
  byte bVar2;
  ushort uVar3;
  int iVar4;
  char cVar5;
  short sVar6;
  uint uVar7;
  char *pcVar8;
  uint uVar9;
  int iVar10;
  
  bVar2 = param_1[0x21];
  if (bVar2 < 0x28) {
    if (bVar2 < 0x14) {
      if (bVar2 == 0) {
        param_1[0x24] = '\0';
        param_1[0x25] = '\0';
        param_1[0x84] = '\0';
        param_1[0x85] = '\0';
        param_1[0x86] = '\0';
        param_1[0x87] = '\0';
        param_1[0x8a] = '\0';
        param_1[0x8b] = '\0';
        param_1[0x8c] = '\0';
        param_1[0x94] = '\0';
        param_1[0x95] = '\0';
        param_1[0x80] = '\0';
        param_1[0x81] = '\0';
        param_1[0x82] = '\0';
        *(undefined2 *)(param_1 + 0x88) = *(undefined2 *)(param_1 + 0xc);
        param_1[0x21] = '\n';
        param_1[0x22] = '\0';
        goto LAB_0801297a;
      }
      if (bVar2 != 10) goto LAB_0801297a;
      param_1[0x80] = '\x02';
      param_1[0x82] = '\x04';
      param_1[0x86] = '\0';
      param_1[0x87] = '\0';
      *(undefined2 *)(param_1 + 0x40) = *(undefined2 *)(param_1 + 8);
      foc_slew_limit_step(param_1 + 0x40);
      *(short *)(param_1 + 0x84) = *(short *)(param_1 + 0x54);
      puVar1 = (ushort *)(param_1 + (uint)(byte)param_1[0x22] * 2 + 0xc);
      uVar3 = *(ushort *)(param_1 + 0x88);
      sVar6 = *puVar1 - uVar3;
      iVar10 = (int)*(short *)(param_1 + 0x1a);
      *(short *)(param_1 + 0x26) = sVar6;
      if (iVar10 <= sVar6) {
        uVar3 = *puVar1;
      }
      uVar9 = (uint)uVar3;
      if (sVar6 < iVar10) {
        uVar9 = uVar9 + iVar10;
      }
      *(short *)(param_1 + 0x88) = (short)uVar9;
      if ((*(short *)(param_1 + 0x54) != *(short *)(param_1 + 8)) ||
         ((uVar9 & 0xffff) != (uint)*puVar1)) goto LAB_0801297a;
      if ((byte)param_1[0x22] == 0) {
        sVar6 = (short)uVar9 - *(short *)(param_1 + 2);
        *(short *)(param_1 + 0x28) = sVar6;
        *(short *)(param_1 + 0x8a) = sVar6;
      }
      cVar5 = '\x14';
    }
    else if (bVar2 == 0x14) {
      uVar9 = (uint)*(ushort *)(param_1 + 0x1c);
      uVar7 = (uint)(ushort)(*(short *)(param_1 + 0x24) + 1U);
      *(ushort *)(param_1 + 0x24) = *(short *)(param_1 + 0x24) + 1U;
      if ((uVar7 <= uVar9) && ((int)(uVar9 - 0x40) < (int)uVar7)) {
        iVar10 = (int)(short)(*(short *)(param_1 + 0x88) - *(short *)(param_1 + 2)) +
                 *(int *)(param_1 + 0x2c);
LAB_08012926:
        *(int *)(param_1 + 0x2c) = iVar10;
        goto LAB_0801297a;
      }
      if (uVar7 <= uVar9) goto LAB_0801297a;
      uVar9 = (uint)(byte)param_1[0x22];
      cVar5 = param_1[1];
      *(short *)(param_1 + uVar9 * 2 + 0x30) = (short)(*(uint *)(param_1 + 0x2c) >> 6);
      param_1[0x2c] = '\0';
      param_1[0x2d] = '\0';
      param_1[0x2e] = '\0';
      param_1[0x2f] = '\0';
      param_1[0x24] = '\0';
      param_1[0x25] = '\0';
      pcVar8 = param_1;
      if (uVar9 != 0) {
        pcVar8 = param_1 + (6 - uVar9);
      }
      pcVar8[0x8d] = cVar5;
      cVar5 = '\x1e';
    }
    else {
      if (bVar2 != 0x1e) goto LAB_0801297a;
      cVar5 = param_1[0x22];
      param_1[0x22] = cVar5 + 1U;
      if ((byte)(cVar5 + 1U) < 6) {
        cVar5 = '\n';
      }
      else {
        cVar5 = '(';
      }
    }
  }
  else if (bVar2 < 100) {
    if (bVar2 == 0x28) {
      uVar9 = (uint)(byte)param_1[0x22];
      if (uVar9 == 0) {
        uVar9 = 0;
      }
      else {
        iVar10 = *(int *)(param_1 + 0x2c);
        uVar7 = 0;
        do {
          iVar4 = uVar7 * 2;
          uVar7 = uVar7 + 1;
          iVar10 = iVar10 + *(short *)(param_1 + iVar4 + 0x30);
        } while (uVar7 < uVar9);
        *(int *)(param_1 + 0x2c) = iVar10;
      }
      if (param_1[6] == '\0') {
        sVar6 = *(short *)(param_1 + 0x18);
      }
      else {
        sVar6 = (short)(*(int *)(param_1 + 0x2c) / (int)uVar9) + *(short *)(param_1 + 0x28);
      }
      *(short *)(param_1 + 0x3c) = sVar6;
      param_1[0x2c] = '\0';
      param_1[0x2d] = '\0';
      param_1[0x2e] = '\0';
      param_1[0x2f] = '\0';
      *(short *)(param_1 + 0x8a) = sVar6;
      cVar5 = '2';
    }
    else {
      if (bVar2 != 0x32) goto LAB_0801297a;
      pcVar8 = param_1 + 0x40;
      pcVar8[0] = '\0';
      pcVar8[1] = '\0';
      foc_slew_limit_step(pcVar8);
      *(short *)(param_1 + 0x84) = *(short *)(param_1 + 0x54);
      if (*(short *)(param_1 + 0x54) != 0) goto LAB_0801297a;
      sVar6 = *(short *)(param_1 + 0x24);
      *(undefined2 *)(param_1 + 0x88) = *(undefined2 *)(param_1 + 0xc);
      param_1[0x80] = '\0';
      param_1[0x82] = '\0';
      *(ushort *)(param_1 + 0x24) = sVar6 + 1U;
      if ((ushort)(sVar6 + 1U) < 0x4a) goto LAB_0801297a;
      param_1[0x24] = '\0';
      param_1[0x25] = '\0';
      cVar5 = 'd';
    }
  }
  else if (bVar2 == 100) {
    *(undefined2 *)(param_1 + 0x40) = *(undefined2 *)(param_1 + 10);
    *(short *)(param_1 + 0x24) = *(short *)(param_1 + 0x24) + 1;
    param_1[0x80] = '\x01';
    param_1[0x81] = '\x01';
    param_1[0x84] = '\0';
    param_1[0x85] = '\0';
    foc_slew_limit_step(param_1 + 0x40);
    *(undefined2 *)(param_1 + 0x86) = *(undefined2 *)(param_1 + 0x54);
    if ((uint)*(ushort *)(param_1 + 0x24) < *(ushort *)(param_1 + 0x1e) / 3) goto LAB_0801297a;
    pcVar8 = param_1 + 0x58;
    pcVar8[0] = '\0';
    pcVar8[1] = '\0';
    *(undefined2 *)(param_1 + 0x5a) = *(undefined2 *)(param_1 + 4);
    foc_pi_step_b(pcVar8);
    uVar9 = (uint)*(ushort *)(param_1 + 0x24);
    uVar7 = (uint)*(ushort *)(param_1 + 0x1e);
    *(short *)(param_1 + 0x8a) = *(short *)(param_1 + 0x3c) + *(short *)(param_1 + 0x7c);
    if ((uVar9 <= uVar7) && ((int)(uVar7 - 0x100) < (int)uVar9)) {
      iVar10 = *(int *)(param_1 + 0x2c) + (int)*(short *)(param_1 + 0x7c);
      goto LAB_08012926;
    }
    if (uVar9 <= uVar7) goto LAB_0801297a;
    *(short *)(param_1 + 0x94) =
         *(short *)(param_1 + 0x3c) + (short)((uint)*(undefined4 *)(param_1 + 0x2c) >> 8);
    param_1[0x2c] = '\0';
    param_1[0x2d] = '\0';
    param_1[0x2e] = '\0';
    param_1[0x2f] = '\0';
    param_1[0x24] = '\0';
    param_1[0x25] = '\0';
    cVar5 = -1;
  }
  else {
    if (bVar2 != 0xff) goto LAB_0801297a;
    pcVar8 = param_1 + 0x40;
    pcVar8[0] = '\0';
    pcVar8[1] = '\0';
    foc_slew_limit_step(pcVar8);
    *(short *)(param_1 + 0x86) = *(short *)(param_1 + 0x54);
    if (*(short *)(param_1 + 0x54) == 0) {
      param_1[0x8c] = '\x01';
      param_1[0x80] = '\0';
      param_1[0x81] = '\0';
      sub_0801a600(param_1 + 0x58);
    }
    if ((param_1[0x20] == '\x15') || (*param_1 != '\x15')) goto LAB_0801297a;
    cVar5 = '\0';
  }
  param_1[0x21] = cVar5;
LAB_0801297a:
  param_1[0x20] = *param_1;
  return;
}



/* =========================================================================
 * 0x0801299C  foc_pi_step  [control]
 * size=202 bytes
 * ========================================================================= */

/* FOC PI calculations + filter call [med] */

void foc_pi_step(short *param_1)

{
  uint uVar1;
  
  param_1[0xe] = (short)((uint)((int)param_1[0xb] * (int)param_1[4] * 100) >> 0xe);
  iir_filter_alpha_step(param_1 + 0xe);
  param_1[0x26] = param_1[0x14];
  param_1[0x27] = (short)((uint)(param_1[0x14] * 0x2d41) >> 0xe);
  param_1[0x28] = (short)((uint)((int)param_1[5] * (int)param_1[10] * 100) >> 0xe);
  param_1[0x16] =
       (short)((uint)((int)param_1[3] * (int)param_1[1]) >> 0xe) +
       (short)((uint)((int)param_1[2] * (int)*param_1) >> 0xe);
  iir_filter_alpha_step(param_1 + 0x16);
  param_1[0x1e] = (short)((int)param_1[9] * (int)param_1[3] * (uint)*(byte *)(param_1 + 7) >> 0xe);
  param_1[0x29] = (short)((uint)((int)param_1[0x1c] * (int)param_1[0xc] * 5) >> 0xd);
  iir_filter_alpha_step(param_1 + 0x1e);
  uVar1 = (int)param_1[0xd] * (uint)(ushort)param_1[8] * (int)param_1[0x24];
  param_1[0x2b] = (short)(uVar1 >> 0xe);
  param_1[0x2a] =
       (short)((((int)param_1[6] * ((int)(uVar1 * 4) >> 0x10) * 10) /
               (int)(uint)*(byte *)(param_1 + 7)) / (int)(uint)(ushort)param_1[8]);
  return;
}



/* =========================================================================
 * 0x08012A66  sub_08012a66  [control]
 * size=20 bytes
 * ========================================================================= */

void sub_08012a66(undefined1 *param_1)

{
  *(undefined2 *)(param_1 + 10) = 1;
  *param_1 = 0;
  param_1[0x16] = 0;
  param_1[200] = 0;
  *(undefined4 *)(param_1 + 0xcc) = 0;
  return;
}



/* =========================================================================
 * 0x08012A7C  foc_mode_dispatch  [control]
 * size=472 bytes
 * ========================================================================= */

/* Dispatches FOC mode, calls step [med] */

void foc_mode_dispatch(byte *param_1)

{
  byte *pbVar1;
  byte bVar2;
  byte bVar3;
  undefined2 uVar4;
  
  pbVar1 = param_1 + 0x16;
  switch(*pbVar1) {
  case 0:
    bVar2 = *param_1;
    param_1[200] = 0;
    param_1[0xc9] = 0;
    param_1[0xca] = 0;
    if (bVar2 < 0x15) {
      switch(bVar2) {
      case 2:
        goto switchD_08012ad6_caseD_2;
      case 3:
        bVar3 = 3;
        break;
      default:
        goto switchD_08012a8a_caseD_4;
      case 10:
        bVar3 = 10;
        break;
      case 0xb:
        bVar3 = 0xb;
        break;
      case 0xc:
        bVar3 = 0xc;
        break;
      case 0xd:
        bVar3 = 0xd;
      }
      goto LAB_08012c74;
    }
    if (bVar2 == 0x15) {
      bVar3 = 0x15;
      goto LAB_08012c74;
    }
    if (bVar2 == 0x17) {
      bVar3 = 0x17;
      goto LAB_08012c74;
    }
    if (bVar2 != 0x1e) {
      return;
    }
    goto LAB_08012c72;
  case 1:
    bVar2 = *param_1;
    param_1[200] = 1;
    param_1[0xc9] = 1;
    param_1[0xcc] = 0;
    param_1[0xcd] = 0;
    param_1[0xce] = 0;
    param_1[0xcf] = 0;
    break;
  case 2:
    param_1[200] = 1;
    param_1[0xc9] = 1;
    *(undefined2 *)(param_1 + 0x18) = *(undefined2 *)(param_1 + 4);
    *(undefined2 *)(param_1 + 0x1a) = *(undefined2 *)(param_1 + 0x12);
    foc_trig_lut_dispatch(param_1 + 0x18);
    bVar2 = *param_1;
    *(undefined4 *)(param_1 + 0xcc) = *(undefined4 *)(param_1 + 0x2c);
    if (bVar2 != 0x1e) goto joined_r0x08012c5c;
LAB_08012c72:
    bVar3 = 0x1e;
    goto LAB_08012c74;
  case 3:
    bVar2 = *param_1;
    param_1[200] = 1;
    param_1[0xc9] = 2;
    param_1[0xcc] = 0;
    param_1[0xcd] = 0;
    *(undefined2 *)(param_1 + 0xd2) = *(undefined2 *)(param_1 + 6);
    break;
  case 4:
  case 5:
  case 6:
  case 7:
  case 8:
  case 9:
  case 0xe:
  case 0xf:
  case 0x10:
  case 0x11:
  case 0x12:
  case 0x13:
  case 0x14:
  case 0x16:
    goto switchD_08012a8a_caseD_4;
  case 10:
    *(undefined2 *)(param_1 + 0xd0) = *(undefined2 *)(param_1 + 6);
    bVar2 = *param_1;
    param_1[200] = 2;
    uVar4 = *(undefined2 *)(param_1 + 8);
    param_1[0xca] = 1;
    param_1[0xd2] = 0;
    param_1[0xd3] = 0;
    goto LAB_08012ba6;
  case 0xb:
    *(undefined2 *)(param_1 + 0xcc) = *(undefined2 *)(param_1 + 4);
    bVar2 = *param_1;
    param_1[200] = 2;
    param_1[0xca] = 3;
    uVar4 = *(undefined2 *)(param_1 + 8);
    param_1[0xce] = 0;
    param_1[0xcf] = 0;
LAB_08012ba6:
    *(undefined2 *)(param_1 + 0xd6) = uVar4;
    break;
  case 0xc:
    *(undefined2 *)(param_1 + 0xd0) = *(undefined2 *)(param_1 + 6);
    bVar2 = *param_1;
    param_1[200] = 2;
    uVar4 = *(undefined2 *)(param_1 + 0x14);
    param_1[0xca] = 2;
    param_1[0xd2] = 0;
    param_1[0xd3] = 0;
    goto LAB_08012bec;
  case 0xd:
    *(undefined2 *)(param_1 + 0xcc) = *(undefined2 *)(param_1 + 4);
    bVar2 = *param_1;
    param_1[200] = 2;
    param_1[0xca] = 4;
    uVar4 = *(undefined2 *)(param_1 + 0x14);
    param_1[0xce] = 0;
    param_1[0xcf] = 0;
LAB_08012bec:
    *(undefined2 *)(param_1 + 0xd4) = uVar4;
    if (bVar2 == 0) {
      *pbVar1 = 0;
    }
    return;
  case 0x15:
    param_1[0x30] = *param_1;
    param_1[0x31] = param_1[0xe];
    *(undefined2 *)(param_1 + 0x32) = *(undefined2 *)(param_1 + 0x10);
    *(undefined2 *)(param_1 + 0x34) = *(undefined2 *)(param_1 + 0xc);
    foc_mode_step(param_1 + 0x30);
    param_1[200] = param_1[0xb0];
    *(undefined2 *)(param_1 + 0xc9) = *(undefined2 *)(param_1 + 0xb1);
    bVar2 = *param_1;
    *(undefined4 *)(param_1 + 0xcc) = *(undefined4 *)(param_1 + 0xb4);
    *(undefined2 *)(param_1 + 0xd4) = *(undefined2 *)(param_1 + 0xb8);
    goto joined_r0x08012c5c;
  case 0x17:
    param_1[200] = 1;
    param_1[0xc9] = 1;
    *(undefined2 *)(param_1 + 0x18) = *(undefined2 *)(param_1 + 4);
    *(undefined2 *)(param_1 + 0x1a) = *(undefined2 *)(param_1 + 0x12);
    foc_trig_lut_dispatch(param_1 + 0x18);
    bVar2 = *param_1;
    *(undefined4 *)(param_1 + 0xcc) = *(undefined4 *)(param_1 + 0x2c);
    goto joined_r0x08012c5c;
  default:
    if (*pbVar1 != 0x1e) {
      return;
    }
    param_1[200] = 3;
    param_1[0xc9] = 0;
    bVar2 = *param_1;
    param_1[0xca] = 0;
    if (bVar2 == 2) {
switchD_08012ad6_caseD_2:
      bVar3 = 2;
      goto LAB_08012c74;
    }
joined_r0x08012c5c:
    if (bVar2 != 0) {
      return;
    }
    bVar3 = 0;
    goto LAB_08012c74;
  }
  bVar3 = 0;
  if (bVar2 != 0) {
switchD_08012a8a_caseD_4:
    return;
  }
LAB_08012c74:
  *pbVar1 = bVar3;
  return;
}



/* =========================================================================
 * 0x08012C90  sub_08012c90  [control]
 * size=80 bytes
 * ========================================================================= */

void sub_08012c90(int param_1)

{
  sub_080135f0(param_1 + 0x58);
  sub_080135f0(param_1 + 0x68);
  sub_080134ac(param_1 + 0x84);
  sub_0801b044(param_1 + 0x20);
  sub_0801b044(param_1 + 0x9c);
  sub_0801b044(param_1 + 0xb4);
  sub_0801b044(param_1 + 0x140);
  sub_0801b044(param_1 + 0x158);
  sub_0801133e(param_1 + 0xcc);
  *(undefined4 *)(param_1 + 0x1c) = 0;
  return;
}



/* =========================================================================
 * 0x08012CE0  sub_08012ce0  [control]
 * size=48 bytes
 * ========================================================================= */

void sub_08012ce0(undefined1 *param_1)

{
  *param_1 = 0;
  *(undefined4 *)(param_1 + 0x16) = 0x10003e80;
  sub_080134b4(param_1 + 0x84);
  foc_state_clear(param_1 + 0xcc);
  sub_0801c1b8(param_1 + 0x170);
  return;
}



/* =========================================================================
 * 0x08012D10  foc_control_step_c  [control]
 * size=494 bytes
 * ========================================================================= */

/* FOC control step variant C, 500B [med] */

void foc_control_step_c(byte *param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int iVar3;
  uint uVar4;
  byte *pbVar5;
  
  uVar1 = 0;
  switch(*param_1) {
  case 0:
    break;
  case 1:
  case 3:
    *(undefined2 *)(param_1 + 0x20) = *(undefined2 *)(param_1 + 0xc);
    foc_slew_limit_step(param_1 + 0x20);
    iVar3 = (0x28f5c28 / *(ushort *)(param_1 + 0x16)) * (int)*(short *)(param_1 + 0x34) +
            *(int *)(param_1 + 0x1c);
    *(int *)(param_1 + 0x1c) = iVar3;
    uVar1 = (undefined2)((uint)iVar3 >> 0x10);
    break;
  case 2:
  case 4:
    uVar1 = *(undefined2 *)(param_1 + 10);
    break;
  default:
    goto switchD_08012d1c_default;
  }
  *(undefined2 *)(param_1 + 0x46) = uVar1;
switchD_08012d1c_default:
  *(undefined2 *)(param_1 + 0x38) = *(undefined2 *)(param_1 + 0x10);
  *(undefined4 *)(param_1 + 0x3a) = *(undefined4 *)(param_1 + 0x12);
  foc_pid_coeff_calc(param_1 + 0x38);
  *(undefined4 *)(param_1 + 0x42) = *(undefined4 *)(param_1 + 0x3e);
  foc_rotation_step_b(param_1 + 0x42);
  *(undefined2 *)(param_1 + 0x58) = *(undefined2 *)(param_1 + 0x54);
  iir_filter_alpha_step(param_1 + 0x58);
  *(undefined2 *)(param_1 + 0x68) = *(undefined2 *)(param_1 + 0x56);
  iir_filter_alpha_step(param_1 + 0x68);
  *(undefined2 *)(param_1 + 0x78) = *(undefined2 *)(param_1 + 100);
  *(undefined2 *)(param_1 + 0x7a) = *(undefined2 *)(param_1 + 0x74);
  foc_vector_magnitude(param_1 + 0x78);
  *(undefined4 *)(param_1 + 0x84) = *(undefined4 *)(param_1 + 6);
  foc_abs_limit_step(param_1 + 0x84);
  *(undefined2 *)(param_1 + 0x9c) = *(undefined2 *)(param_1 + 0x96);
  foc_slew_limit_step(param_1 + 0x9c);
  *(undefined2 *)(param_1 + 0xb4) = *(undefined2 *)(param_1 + 0x98);
  foc_slew_limit_step(param_1 + 0xb4);
  *(undefined2 *)(param_1 + 0xcc) = *(undefined2 *)(param_1 + 100);
  *(undefined2 *)(param_1 + 0xd0) = *(undefined2 *)(param_1 + 0xb0);
  *(undefined4 *)(param_1 + 0xd4) = *(undefined4 *)(param_1 + 0x196);
  *(undefined2 *)(param_1 + 0xce) = *(undefined2 *)(param_1 + 0x74);
  *(undefined2 *)(param_1 + 0xd2) = *(undefined2 *)(param_1 + 200);
  *(ushort *)(param_1 + 0xd8) = *(ushort *)(param_1 + 0x18);
  pbVar5 = param_1 + 0x170;
  uVar1 = (undefined2)((int)*(short *)(param_1 + 0xe6) * (uint)*(ushort *)(param_1 + 0x18) >> 0xc);
  *(undefined2 *)(param_1 + 0xe0) = uVar1;
  *(undefined2 *)(param_1 + 0x110) = uVar1;
  foc_pid_pair_step(param_1 + 0xcc);
  *(undefined2 *)(param_1 + 0x140) = *(undefined2 *)(param_1 + 2);
  foc_slew_limit_step(param_1 + 0x140);
  *(undefined2 *)(param_1 + 0x158) = *(undefined2 *)(param_1 + 4);
  foc_slew_limit_step(param_1 + 0x158);
  uVar4 = (uint)*param_1;
  if (uVar4 - 1 < 2) {
    uVar1 = *(undefined2 *)(param_1 + 0x154);
    uVar2 = *(undefined2 *)(param_1 + 0x16c);
LAB_08012e60:
    *(undefined2 *)(param_1 + 0x170) = uVar1;
  }
  else {
    if (uVar4 - 3 < 2) {
      uVar1 = *(undefined2 *)(param_1 + 0x13c);
      uVar2 = *(undefined2 *)(param_1 + 0x13e);
      goto LAB_08012e60;
    }
    if (uVar4 != 0) goto LAB_08012e70;
    uVar2 = 0;
    pbVar5[0] = 0;
    pbVar5[1] = 0;
  }
  *(undefined2 *)(param_1 + 0x172) = uVar2;
LAB_08012e70:
  param_1[0x176] = 0;
  param_1[0x177] = 0x10;
  *(undefined2 *)(param_1 + 0x174) = *(undefined2 *)(param_1 + 0xe);
  foc_abs_sqrt_step(pbVar5);
  *(undefined4 *)(param_1 + 0x1a0) = *(undefined4 *)(param_1 + 0x192);
  *(undefined2 *)(param_1 + 0x1a4) = *(undefined2 *)(param_1 + 0x46);
  foc_rotation_step(param_1 + 0x1a0);
  *(undefined4 *)(param_1 + 0x1c0) = *(undefined4 *)(param_1 + 0x1b2);
  param_1[0x1c4] = param_1[0x1b9];
  foc_flux_observer_step(param_1 + 0x1c0);
  *(undefined2 *)(param_1 + 0x1e6) = *(undefined2 *)(param_1 + 0x10);
  *(undefined4 *)(param_1 + 0x1e8) = *(undefined4 *)(param_1 + 0x12);
  *(undefined2 *)(param_1 + 0x1e0) = *(undefined2 *)(param_1 + 0x1d8);
  *(undefined4 *)(param_1 + 0x1e2) = *(undefined4 *)(param_1 + 0x1da);
  foc_filter_chain_step(param_1 + 0x1e0);
  *(undefined2 *)(param_1 + 0x230) = *(undefined2 *)(param_1 + 0x228);
  param_1[0x236] = param_1[0x1de];
  *(undefined4 *)(param_1 + 0x232) = *(undefined4 *)(param_1 + 0x22a);
  *(undefined2 *)(param_1 + 0x238) = *(undefined2 *)(param_1 + 0x80);
  *(undefined2 *)(param_1 + 0x23a) = *(undefined2 *)(param_1 + 0x19c);
  return;
}



/* =========================================================================
 * 0x08012F04  sub_08012f04  [control]
 * size=6 bytes
 * ========================================================================= */

void sub_08012f04(int param_1)

{
  *(undefined4 *)(param_1 + 0x20) = 0;
  return;
}



/* =========================================================================
 * 0x08012F0A  sub_08012f0a  [control]
 * size=6 bytes
 * ========================================================================= */

void sub_08012f0a(int param_1)

{
  *(undefined4 *)(param_1 + 0x20) = 0;
  return;
}



/* =========================================================================
 * 0x08012F10  sub_08012f10  [control]
 * size=186 bytes
 * ========================================================================= */

void sub_08012f10(short *param_1)

{
  char cVar1;
  short sVar2;
  short sVar3;
  short sVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  
  cVar1 = (char)param_1[0xc];
  sVar4 = (short)(((int)param_1[4] << 0xe) / (int)(uint)(ushort)param_1[9]);
  param_1[0xd] = sVar4;
  if (cVar1 == '\x03') {
    uVar6 = (0x4000 - (uint)(ushort)param_1[10]) * (int)*param_1 +
            (uint)(ushort)param_1[10] * (int)param_1[1];
    uVar7 = (0x4000 - (uint)(ushort)param_1[0xb]) * (int)param_1[2] +
            (uint)(ushort)param_1[0xb] * (int)param_1[3];
    param_1[0xe] = (short)(uVar6 >> 0xe);
    param_1[0xf] = (short)(uVar7 >> 0xe);
    iVar5 = (int)sVar4;
    param_1[0x10] =
         -(short)((uint)(ushort)param_1[6] * (iVar5 * ((int)(uVar7 * 4) >> 0x10) >> 0xe) >> 0xe);
    uVar6 = iVar5 * (uint)(ushort)param_1[8] +
            (uint)(ushort)param_1[5] * (iVar5 * ((int)(uVar6 * 4) >> 0x10) >> 0xe);
  }
  else {
    if (cVar1 == '\x02') {
      sVar2 = param_1[2];
      sVar3 = *param_1;
    }
    else {
      if (cVar1 != '\x01') {
        sVar4 = 0;
        param_1[0x10] = 0;
        goto LAB_08012fc6;
      }
      sVar2 = param_1[3];
      sVar3 = param_1[1];
    }
    iVar5 = (int)sVar4;
    uVar6 = (iVar5 * sVar3 >> 0xe) * (uint)(ushort)param_1[5] + (uint)(ushort)param_1[8] * iVar5;
    param_1[0x10] = -(short)((uint)(ushort)param_1[6] * (iVar5 * sVar2 >> 0xe) >> 0xe);
  }
  sVar4 = (short)(uVar6 >> 0xe);
LAB_08012fc6:
  param_1[0x11] = sVar4;
  return;
}



/* =========================================================================
 * 0x08012FCA  sub_08012fca  [control]
 * size=28 bytes
 * ========================================================================= */

void sub_08012fca(int param_1)

{
  sub_0801a600(param_1 + 0x14);
  sub_0801a600(param_1 + 0x3c);
  *(undefined1 *)(param_1 + 0x68) = 0;
  *(undefined4 *)(param_1 + 100) = 0;
  return;
}



/* =========================================================================
 * 0x08012FE6  sub_08012fe6  [control]
 * size=10 bytes
 * ========================================================================= */

void sub_08012fe6(int param_1)

{
  *(undefined1 *)(param_1 + 0x68) = 0;
  *(undefined4 *)(param_1 + 100) = 0;
  return;
}



/* =========================================================================
 * 0x08012FF0  sub_08012ff0  [control]
 * size=144 bytes
 * ========================================================================= */

void sub_08012ff0(ushort *param_1)

{
  ushort uVar1;
  
  if ((((char)param_1[5] != '\0') && (param_1[3] == 0)) && (param_1[2] == 0x1000)) {
    uVar1 = param_1[7];
    if ((int)((uint)*param_1 * (uint)param_1[6] * 0x10) >> 0x10 <= (int)(short)uVar1) {
      uVar1 = (ushort)((uint)*param_1 * (uint)param_1[6] >> 0xc);
    }
    param_1[10] = uVar1;
    param_1[0xb] = param_1[1];
    foc_pi_step_b(param_1 + 10);
    param_1[0x1e] = param_1[8];
    uVar1 = param_1[0x1c];
    param_1[0x32] = uVar1 & (ushort)((uint)(int)(short)uVar1 >> 0xf);
    *(byte *)(param_1 + 0x34) = (byte)(uVar1 >> 0xf);
    param_1[0x1f] = param_1[4];
    if ((short)uVar1 < 0) {
      foc_pi_step_b();
      uVar1 = param_1[0x30];
    }
    else {
      sub_0801a600();
      uVar1 = 0;
    }
    param_1[0x33] = uVar1;
    return;
  }
  sub_0801a600(param_1 + 10);
  sub_0801a600(param_1 + 0x1e);
  *(undefined1 *)(param_1 + 0x34) = 0;
  param_1[0x32] = 0;
  param_1[0x33] = 0;
  return;
}



/* =========================================================================
 * 0x08013080  hal_gpio_config_apply  [control]
 * size=172 bytes
 * ========================================================================= */

/* Applies GPIO pin config struct [med] */

void hal_gpio_config_apply(uint *param_1,ushort *param_2)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  
  uVar2 = (uint)*(byte *)((int)param_2 + 3);
  uVar7 = uVar2 & 0xf;
  if ((int)(uVar2 << 0x1b) < 0) {
    uVar7 = uVar7 | (byte)param_2[1];
  }
  uVar1 = (uint)*param_2;
  if ((*param_2 & 0xff) != 0) {
    uVar4 = *param_1;
    uVar3 = 0;
    uVar5 = 0;
    do {
      uVar6 = 1 << (uVar5 & 0xff);
      if ((uVar6 & uVar1) != 0) {
        uVar4 = uVar7 << (uVar3 & 0xff) | uVar4 & ~(0xf << (uVar3 & 0xff));
        if (uVar2 == 0x48) {
          param_1[4] = uVar6;
        }
        else if (uVar2 == 0x28) {
          param_1[5] = uVar6;
        }
      }
      uVar5 = uVar5 + 1;
      uVar3 = uVar3 + 4;
    } while (uVar5 != 8);
    *param_1 = uVar4;
  }
  if (uVar1 < 0x100) {
    return;
  }
  uVar4 = param_1[1];
  uVar3 = 0;
  uVar5 = 0;
  do {
    uVar6 = 0x100 << (uVar5 & 0xff);
    if ((uVar6 & uVar1) == uVar6) {
      uVar4 = uVar4 & ~(0xf << (uVar3 & 0xff)) | uVar7 << (uVar3 & 0xff);
      if (uVar2 == 0x48) {
        param_1[4] = uVar6;
      }
      else if (uVar2 == 0x28) {
        param_1[5] = uVar6;
      }
    }
    uVar5 = uVar5 + 1;
    uVar3 = uVar3 + 4;
  } while (uVar5 != 8);
  param_1[1] = uVar4;
  return;
}



/* =========================================================================
 * 0x0801312C  sub_0801312c  [control]
 * size=16 bytes
 * ========================================================================= */

undefined8 sub_0801312c(int param_1,int param_2)

{
  *(int *)(param_1 + 0x18) = param_2 + 0x10000;
  *(int *)(param_1 + 0x18) = param_2;
  *(int *)(param_1 + 0x18) = param_2 + 0x10000;
  return CONCAT44(*(undefined4 *)(param_1 + 0x18),*(undefined4 *)(param_1 + 0x18));
}



/* =========================================================================
 * 0x0801313C  afio_pin_remap_config  [control]
 * size=110 bytes
 * ========================================================================= */

/* Writes AFIO MAPR/MAPR2 pin-remap fields [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void afio_pin_remap_config(uint param_1,int param_2)

{
  uint *puVar1;
  uint uVar2;
  
  puVar1 = (uint *)&DAT_40010004;
  if ((int)param_1 < 0) {
    puVar1 = (uint *)&DAT_4001001c;
  }
  if ((param_1 & 0x300000) == 0x300000) {
    uVar2 = *puVar1 & 0xf0ffffff;
    _DAT_40010004 = _DAT_40010004 & 0xf0ffffff;
  }
  else {
    if ((int)(param_1 << 0xb) < 0) {
      uVar2 = 3 << ((param_1 << 0xc) >> 0x1c);
    }
    else {
      uVar2 = (param_1 & 0xffff) << (param_1 >> 0x11 & 0xf0);
    }
    uVar2 = *puVar1 & ~uVar2 | 0xf000000;
  }
  if (param_2 != 0) {
    uVar2 = uVar2 | (param_1 & 0xffff) << (param_1 >> 0x11 & 0xf0);
  }
  puVar1 = (uint *)&DAT_40010004;
  if ((int)param_1 < 0) {
    puVar1 = (uint *)&DAT_4001001c;
  }
  *puVar1 = uVar2;
  return;
}



/* =========================================================================
 * 0x080131AA  hal_gpio_level_test  [control]
 * size=10 bytes
 * ========================================================================= */

/* Tests GPIO input bit, returns bool [high] */

uint hal_gpio_level_test(int param_1,uint param_2)

{
  param_2 = *(uint *)(param_1 + 8) & param_2;
  if (param_2 != 0) {
    param_2 = 1;
  }
  return param_2;
}



/* =========================================================================
 * 0x080131B4  sub_080131b4  [control]
 * size=10 bytes
 * ========================================================================= */

uint sub_080131b4(int param_1,uint param_2)

{
  param_2 = *(uint *)(param_1 + 0xc) & param_2;
  if (param_2 != 0) {
    param_2 = 1;
  }
  return param_2;
}



/* =========================================================================
 * 0x080131BE  sub_080131be  [control]
 * size=4 bytes
 * ========================================================================= */

void sub_080131be(int param_1,undefined4 param_2)

{
  *(undefined4 *)(param_1 + 0x14) = param_2;
  return;
}



/* =========================================================================
 * 0x080131C2  sub_080131c2  [control]
 * size=4 bytes
 * ========================================================================= */

void sub_080131c2(int param_1,undefined4 param_2)

{
  *(undefined4 *)(param_1 + 0x10) = param_2;
  return;
}



/* =========================================================================
 * 0x080131C6  sub_080131c6  [control]
 * size=12 bytes
 * ========================================================================= */

void sub_080131c6(undefined4 *param_1)

{
  *param_1 = 0x402ffff;
  return;
}



/* =========================================================================
 * 0x080131D2  hal_gpio_output_write  [control]
 * size=12 bytes
 * ========================================================================= */

/* Writes GPIO output, selects offset 0x10/0x14 [med] */

void hal_gpio_output_write(int param_1,undefined4 param_2,int param_3)

{
  int iVar1;
  
  iVar1 = 0x10;
  if (param_3 == 0) {
    iVar1 = 0x14;
  }
  *(undefined4 *)(param_1 + iVar1) = param_2;
  return;
}



/* =========================================================================
 * 0x080131DE  sub_080131de  [control]
 * size=74 bytes
 * ========================================================================= */

void sub_080131de(int param_1)

{
  sub_080135f0(param_1 + 0x3c);
  sub_080135f0(param_1 + 0x4c);
  sub_080135f0(param_1 + 0x5c);
  sub_080135f0(param_1 + 0x6c);
  sub_0801a600(param_1 + 0x84);
  sub_0801a600(param_1 + 0xac);
  sub_0801a600(param_1 + 0xd4);
  sub_0801a600(param_1 + 0xfc);
  *(undefined4 *)(param_1 + 0x12e) = 0;
  return;
}



/* =========================================================================
 * 0x08013228  sub_08013228  [control]
 * size=12 bytes
 * ========================================================================= */

void sub_08013228(int param_1)

{
  *(undefined1 *)(param_1 + 300) = 0;
  *(undefined4 *)(param_1 + 0x12e) = 0;
  return;
}



/* =========================================================================
 * 0x08013234  foc_transform_step  [control]
 * size=510 bytes
 * ========================================================================= */

/* FOC transform/rotation step, 510B [med] */

void foc_transform_step(short *param_1)

{
  short *psVar1;
  short *psVar2;
  short *psVar3;
  short *psVar4;
  short sVar5;
  short sVar6;
  uint uVar7;
  uint uVar8;
  
  param_1[0x12] = param_1[2] - *param_1;
  param_1[0x13] = param_1[3] - param_1[1];
  param_1[6] = param_1[4] * 6;
  foc_sincos_lut_step(param_1 + 6);
  psVar1 = param_1 + 0x1e;
  sVar5 = (short)((uint)((int)param_1[0xb] * (int)param_1[0x12] -
                        (int)param_1[10] * (int)param_1[0x13]) >> 0xf);
  *psVar1 = sVar5;
  param_1[0x15] =
       (short)((uint)((int)param_1[10] * (int)param_1[0x12] + (int)param_1[0x13] * (int)param_1[0xb]
                     ) >> 0xf);
  param_1[0x14] = sVar5;
  iir_filter_alpha_step(psVar1);
  psVar2 = param_1 + 0x26;
  *psVar2 = param_1[0x15];
  iir_filter_alpha_step(psVar2);
  psVar3 = param_1 + 0x2e;
  sVar5 = (short)((uint)((int)param_1[10] * (int)param_1[0x13] +
                        (int)param_1[0xb] * (int)param_1[0x12]) >> 0xf);
  *psVar3 = sVar5;
  param_1[0x17] =
       (short)((uint)((int)param_1[0x13] * (int)param_1[0xb] - (int)param_1[10] * (int)param_1[0x12]
                     ) >> 0xf);
  param_1[0x16] = sVar5;
  iir_filter_alpha_step(psVar3);
  psVar4 = param_1 + 0x36;
  *psVar4 = param_1[0x17];
  iir_filter_alpha_step(psVar4);
  param_1[0x3e] = param_1[0x24];
  param_1[0x40] = param_1[0x34];
  param_1[0x3f] = param_1[0x2c];
  param_1[0x41] = param_1[0x3c];
  if ((char)param_1[0x18] == '\x01') {
    if (param_1[0x19] < param_1[5]) {
      *(undefined1 *)(param_1 + 0x96) = 1;
LAB_08013366:
      param_1[0xc] = param_1[0x1b] + param_1[4] * 6;
      foc_sincos_lut_step(param_1 + 0xc);
      param_1[0x42] = 0;
      param_1[0x43] = param_1[0x3e];
      foc_pi_step_b(param_1 + 0x42);
      param_1[0x56] = 0;
      param_1[0x57] = param_1[0x3f];
      foc_pi_step_b(param_1 + 0x56);
      param_1[0x93] =
           (short)((uint)((int)param_1[0x68] * (int)param_1[0x11] -
                         (int)param_1[0x10] * (int)param_1[0x54]) >> 0xf);
      param_1[0x6a] = 0;
      param_1[0x92] =
           (short)((uint)((int)param_1[0x10] * (int)param_1[0x68] +
                         (int)param_1[0x11] * (int)param_1[0x54]) >> 0xf);
      param_1[0x6b] = param_1[0x40];
      foc_pi_step_b(param_1 + 0x6a);
      param_1[0x7e] = 0;
      param_1[0x7f] = param_1[0x41];
      foc_pi_step_b(param_1 + 0x7e);
      uVar8 = (int)param_1[0x11] * (int)param_1[0x7c] - (int)param_1[0x10] * (int)param_1[0x90];
      uVar7 = (int)param_1[0x10] * (int)param_1[0x7c] + (int)param_1[0x90] * (int)param_1[0x11];
      param_1[0x95] = (short)(uVar7 >> 0xf);
      param_1[0x94] = (short)(uVar8 >> 0xf);
      sVar5 = param_1[0x92] + (short)(uVar8 >> 0xf);
      sVar6 = param_1[0x93] + (short)(uVar7 >> 0xf);
      goto LAB_08013426;
    }
    if (param_1[5] < param_1[0x1a]) goto LAB_08013312;
    if ((char)param_1[0x96] == '\x01') goto LAB_08013366;
  }
  else {
LAB_08013312:
    *(undefined1 *)(param_1 + 0x96) = 0;
  }
  sub_080135f0(psVar1);
  sub_080135f0(psVar2);
  sub_080135f0(psVar3);
  sub_080135f0(psVar4);
  sub_0801a600(param_1 + 0x42);
  sub_0801a600(param_1 + 0x56);
  sub_0801a600(param_1 + 0x6a);
  sub_0801a600(param_1 + 0x7e);
  sVar5 = 0;
  sVar6 = 0;
LAB_08013426:
  param_1[0x97] = sVar5;
  param_1[0x98] = sVar6;
  return;
}



/* =========================================================================
 * 0x08013432  foc_rotation_step  [control]
 * size=54 bytes
 * ========================================================================= */

/* FOC rotation + LUT step [med] */

void foc_rotation_step(short *param_1)

{
  param_1[3] = param_1[2];
  foc_sincos_lut_step(param_1 + 3);
  param_1[9] = (short)((uint)((int)param_1[8] * (int)*param_1 - (int)param_1[7] * (int)param_1[1])
                      >> 0xf);
  param_1[10] = (short)((uint)((int)param_1[7] * (int)*param_1 + (int)param_1[8] * (int)param_1[1])
                       >> 0xf);
  return;
}



/* =========================================================================
 * 0x080134AC  sub_080134ac  [control]
 * size=8 bytes
 * ========================================================================= */

void sub_080134ac(int param_1)

{
  *(undefined4 *)(param_1 + 0x12) = 0;
  return;
}



/* =========================================================================
 * 0x080134B4  sub_080134b4  [control]
 * size=8 bytes
 * ========================================================================= */

void sub_080134b4(int param_1)

{
  *(undefined4 *)(param_1 + 0x12) = 0;
  return;
}



/* =========================================================================
 * 0x080134BC  foc_abs_limit_step  [control]
 * size=126 bytes
 * ========================================================================= */

/* FOC abs + limit step [med] */

void foc_abs_limit_step(short *param_1)

{
  short sVar1;
  int iVar2;
  short sVar3;
  int iVar4;
  
  sVar1 = *param_1;
  if (sVar1 < 0) {
    *(undefined1 *)(param_1 + 5) = 1;
    sVar1 = -sVar1;
  }
  else {
    *(undefined1 *)(param_1 + 5) = 0;
  }
  sVar3 = param_1[1];
  param_1[3] = sVar1;
  if (sVar3 < 0) {
    *(undefined1 *)((int)param_1 + 0xb) = 1;
    sVar3 = -sVar3;
  }
  else {
    *(undefined1 *)((int)param_1 + 0xb) = 0;
  }
  iVar4 = (int)param_1[2];
  iVar2 = (int)sVar1;
  param_1[4] = sVar3;
  if (iVar4 < iVar2) {
    sVar3 = 0;
    sVar1 = param_1[8];
    param_1[3] = param_1[2];
    param_1[4] = 0;
  }
  else {
    *(int *)(param_1 + 6) = iVar4 * iVar4 - iVar2 * iVar2;
    sVar1 = foc_sqrt_approx();
    sVar3 = param_1[4];
    param_1[8] = sVar1;
  }
  if (sVar1 < sVar3) {
    param_1[4] = sVar1;
    sVar3 = sVar1;
  }
  sVar1 = param_1[3];
  if ((char)param_1[5] == '\x01') {
    sVar1 = -sVar1;
  }
  param_1[9] = sVar1;
  if (*(char *)((int)param_1 + 0xb) == '\x01') {
    sVar3 = -sVar3;
  }
  param_1[10] = sVar3;
  return;
}



/* =========================================================================
 * 0x0801353C  lut_interp_u16  [control]
 * size=180 bytes
 * ========================================================================= */

/* Linear interpolates u16 LUT (SOC/level) [high] */

int lut_interp_u16(uint param_1,short param_2,ushort *param_3)

{
  short sVar1;
  ushort uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  short sVar6;
  int iVar7;
  short sVar8;
  uint uVar9;
  
  iVar5 = (int)(short)(param_2 + -1);
  uVar9 = (uint)*param_3;
  uVar3 = (uint)param_3[iVar5 * 2];
  iVar4 = iVar5;
  if (uVar3 < uVar9) {
    if (uVar3 < param_1) {
      if (uVar9 <= param_1) {
LAB_080135b0:
        uVar2 = param_3[1];
        goto LAB_080135e6;
      }
      uVar3 = 1;
      sVar8 = -1;
LAB_0801356e:
      iVar4 = 0;
      if (0 < iVar5) {
        do {
          iVar7 = iVar4 + ((uint)((short)iVar5 - iVar4) >> 1);
          sVar6 = (short)iVar7;
          sVar1 = sVar8 * ((short)param_1 - param_3[sVar6 * 2]);
          if (0 < sVar1) {
            iVar4 = iVar7 + 1;
          }
          iVar4 = (int)(short)iVar4;
          if (0 < sVar1) {
            sVar6 = (short)iVar5;
          }
          iVar5 = (int)sVar6;
        } while (iVar4 < iVar5);
        uVar9 = (uint)param_3[iVar4 * 2];
      }
      if (param_1 <= uVar9 && uVar9 != param_1) {
        iVar4 = iVar4 + uVar3;
        iVar5 = iVar4 + -1;
      }
      else {
        if (param_1 <= uVar9) goto LAB_080135ac;
        iVar5 = iVar4 - uVar3;
        iVar4 = iVar4 + (uVar3 ^ 1);
      }
      uVar2 = (short)((int)(((int)(short)param_3[iVar4 * 2 + 1] - (int)(short)param_3[iVar5 * 2 + 1]
                            ) * (param_1 - (int)(short)param_3[iVar5 * 2])) /
                     ((int)(short)param_3[iVar4 * 2] - (int)(short)param_3[iVar5 * 2])) +
              param_3[iVar5 * 2 + 1];
      goto LAB_080135e6;
    }
  }
  else if (param_1 < uVar3) {
    if (param_1 <= uVar9) goto LAB_080135b0;
    uVar3 = 0;
    sVar8 = 1;
    goto LAB_0801356e;
  }
LAB_080135ac:
  uVar2 = param_3[iVar4 * 2 + 1];
LAB_080135e6:
  return (int)(short)uVar2;
}



/* =========================================================================
 * 0x080135F0  sub_080135f0  [control]
 * size=10 bytes
 * ========================================================================= */

void sub_080135f0(undefined2 *param_1)

{
  *param_1 = 0;
  *(undefined4 *)(param_1 + 4) = 0;
  param_1[6] = 0;
  return;
}



/* =========================================================================
 * 0x080135FA  iir_filter_alpha_step  [control]
 * size=46 bytes
 * ========================================================================= */

/* IIR step with shift alpha [high] */

void iir_filter_alpha_step(short *param_1)

{
  int iVar1;
  
  iVar1 = (((int)*param_1 - (int)param_1[6]) * (int)param_1[1] >> ((ushort)param_1[2] & 0xff)) +
          *(int *)(param_1 + 4);
  *(int *)(param_1 + 4) = iVar1;
  param_1[6] = (short)(iVar1 >> (0xeU - (int)param_1[2] & 0xff));
  return;
}



/* =========================================================================
 * 0x08013D52  sub_08013d52  [control]
 * size=20 bytes
 * ========================================================================= */

void sub_08013d52(void)

{
  DAT_200032d2 = 0;
  DAT_200032b8 = 0;
  DAT_200032c2 = 0x10;
  return;
}



/* =========================================================================
 * 0x08013D66  foc_hw_load_params  [control]
 * size=86 bytes
 * ========================================================================= */

/* Loads FOC HW timing params [med] */

void foc_hw_load_params(void)

{
  DAT_200032ee = 0xb0c10;
  DAT_200032c6 = DAT_20000ac2;
  DAT_200032c4 = DAT_20000ac7;
  DAT_200032c8 = DAT_20000ac4 * 0xab;
  DAT_200032cc = (short)(0xeff1 / ((uint)DAT_20000ac7 * 0x168));
  DAT_200032ce = 0xfff - DAT_200032cc;
  DAT_200032ca = 0x100;
  DAT_200032d0 = 0;
  return;
}



/* =========================================================================
 * 0x08013DBC  sub_08013dbc  [control]
 * size=20 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_08013dbc(void)

{
  DAT_200000c6 = 0;
  _DAT_20000156 = 0;
  return;
}



/* =========================================================================
 * 0x08013DD0  adc_hw_load_params  [control]
 * size=684 bytes
 * ========================================================================= */

/* Loads ADC HW conversion params [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void adc_hw_load_params(void)

{
  ushort uVar1;
  ushort uVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  ushort uVar8;
  uint uVar9;
  
  uVar5 = ((uint)DAT_20000a80 + (uint)_DAT_20000a7e) * 0x1000;
  uVar6 = ((uint)_DAT_20000a7e - (uint)DAT_20000a80) * 0x1000;
  DAT_20000050 = DAT_20000a80;
  DAT_20000052 = DAT_20000a88;
  DAT_20000058 = DAT_20000a8e + DAT_20000a92;
  DAT_2000005c = DAT_20000a92;
  DAT_20000056 = (short)(0xa000 / (int)DAT_20000a8c);
  DAT_2000005a = DAT_20000a90 - DAT_20000a92;
  DAT_20000054 = (short)(0xa000 / (int)_DAT_20000a8a);
  DAT_20000048 = _DAT_20000a7e;
  DAT_2000005e = (short)((((int)DAT_20000056 - (int)DAT_20000054) * 0x1000) /
                        ((int)DAT_2000005a - (int)DAT_20000058));
  DAT_20000060 = _DAT_20000a94;
  DAT_20000062 = DAT_20000a96;
  uVar3 = 82500000 / ((uint)DAT_20000a96 * (uint)_DAT_20000a94);
  DAT_20000044 = _DAT_20000a7a;
  DAT_20000046 = DAT_20000a7c;
  DAT_20000078 = (short)uVar3;
  DAT_2000004a = DAT_20000a82;
  _DAT_2000004c = _DAT_20000a84;
  DAT_2000004e = DAT_20000a86;
  DAT_20000064 = _DAT_20000a98;
  DAT_20000068 = DAT_20000a9a;
  DAT_20000066 = DAT_20000a9c;
  DAT_20000072 = (short)(82500000 / ((uint)DAT_20000a7c * (uint)_DAT_20000a7a));
  uVar7 = (uint)((int)((ulonglong)uVar5 * 0x634c0635 >> 0x20) << 9) >> 0x10;
  DAT_2000007c = (short)(uVar5 / 0x14a);
  uVar5 = (uint)((int)((ulonglong)uVar6 * 0x634c0635 >> 0x20) << 9) >> 0x10;
  DAT_2000007e = (short)(uVar6 / 0x14a);
  uVar8 = (ushort)((uint)((int)((ulonglong)_DAT_20000a7e * 0x634c0635000 >> 0x20) << 9) >> 0x10);
  DAT_2000007a = (short)(((ulonglong)_DAT_20000a7e * 0x1000) / 0x14a);
  uVar1 = uVar8;
  uVar2 = uVar8;
  if ((((uVar5 <= DAT_20000a82) && (DAT_20000a82 <= uVar7)) && (uVar5 <= _DAT_20000a84)) &&
     (((_DAT_20000a84 <= uVar7 && (uVar5 <= DAT_20000a86)) && (DAT_20000a86 <= uVar7)))) {
    uVar8 = DAT_2000004a;
    uVar1 = _DAT_2000004c;
    uVar2 = DAT_2000004e;
  }
  DAT_2000004e = uVar2;
  _DAT_2000004c = uVar1;
  DAT_2000004a = uVar8;
  uVar6 = ((uint)DAT_20000a9a + (uint)_DAT_20000a98) * 0x1000;
  uVar4 = ((uint)_DAT_20000a98 - (uint)DAT_20000a9a) * 0x1000;
  DAT_200000d8 = DAT_2000004a;
  _DAT_200000da = _DAT_2000004c;
  DAT_200000dc = DAT_2000004e;
  uVar9 = (uint)((int)((ulonglong)uVar6 * 0x634c0635 >> 0x20) << 9) >> 0x10;
  DAT_20000082 = (short)(uVar6 / 0x14a);
  uVar6 = (uint)((int)((ulonglong)uVar4 * 0x634c0635 >> 0x20) << 9) >> 0x10;
  DAT_20000084 = (short)(uVar4 / 0x14a);
  DAT_20000080 = (short)(((ulonglong)_DAT_20000a98 * 0x1000) / 0x14a);
  if ((DAT_20000a9c < uVar6) || (uVar9 < DAT_20000a9c)) {
    DAT_20000066 = (ushort)((uint)((int)((ulonglong)_DAT_20000a98 * 0x634c0635000 >> 0x20) << 9) >>
                           0x10);
  }
  DAT_200000e4 = DAT_20000066;
  DAT_20000074 = (ushort)DAT_20000a9e;
  DAT_2000006a = DAT_20000aa4;
  DAT_20000086 = DAT_20000ab6;
  DAT_20000088 = DAT_20000ab8;
  DAT_2000008e = _DAT_20000aa6;
  DAT_2000008a = -DAT_20000ab8;
  DAT_200000ea = DAT_20000a9e._2_2_;
  DAT_200000ec = _DAT_20000aa2;
  DAT_200000fa = DAT_20000a9e._2_2_;
  DAT_200000fc = _DAT_20000aa2;
  DAT_2000006e = DAT_20000aa8;
  DAT_20000070 = _DAT_20000aaa;
  DAT_2000006c = DAT_20000aac;
  DAT_20000076 = DAT_20000aae;
  DAT_2000008c = DAT_20000aba;
  if (((((int)DAT_20000058 < (int)DAT_2000005a) && ((int)DAT_20000056 < (int)DAT_20000054)) &&
      (uVar6 < uVar9)) &&
     ((((uVar5 < uVar7 && (4 < DAT_20000aac)) &&
       (((_DAT_20000aa2 != 0 && ((DAT_20000a9e._2_2_ != 0 && (4 < _DAT_20000aaa)))) &&
        (4 < DAT_20000072)))) &&
      ((((4 < (uVar3 & 0xffff) && (4 < (ushort)DAT_20000a9e)) && (4 < DAT_20000aa8)) &&
       (4 < DAT_20000aae)))))) {
    DAT_20000090 = 0;
    DAT_20000d16 = DAT_20000d16 & 0xfffd;
  }
  else {
    DAT_20000090 = 1;
    DAT_20000d16 = DAT_20000d16 | 2;
  }
  return;
}



/* =========================================================================
 * 0x0801407C  sub_0801407c  [control]
 * size=24 bytes
 * ========================================================================= */

void sub_0801407c(void)

{
  g_bss_20003310._2_1_ = DAT_20000af6;
  return;
}



/* =========================================================================
 * 0x08014094  brake_input_tick_1ms  [control]
 * size=200 bytes
 * ========================================================================= */

/* Debounced GPIO brake state machine [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void brake_input_tick_1ms(void)

{
  byte bVar1;
  int iVar2;
  byte bVar3;
  
  iVar2 = hal_gpio_level_test(DAT_20000b84,DAT_20000b88);
  g_bss_20003310._0_1_ = (undefined1)iVar2;
  if (g_bss_20003310._1_1_ == '\x02') {
    if (iVar2 == 0) {
      DAT_20003318 = 0;
      DAT_20003316 = 0;
    }
    else if (DAT_20003316 < 0x28) {
      DAT_20003316 = DAT_20003316 + 1;
    }
    else {
      DAT_20003318 = 1;
    }
  }
  else {
    if (g_bss_20003310._1_1_ == '\x01') {
      if (iVar2 == 0) {
        if (g_bss_20003310._3_1_ < 5) {
          g_bss_20003310._3_1_ = g_bss_20003310._3_1_ + 1;
        }
        else {
          DAT_20003317 = 1;
        }
        if (DAT_20003314 != 0) {
          DAT_20003314 = DAT_20003314 - 1;
        }
      }
      else {
        g_bss_20003310._3_1_ = 0;
        DAT_20003317 = 0;
        if (DAT_20003314 < 0x19) {
          DAT_20003314 = DAT_20003314 + 1;
        }
        else {
          DAT_20003314 = 0;
          hal_gpio_output_write(DAT_20000c4c,_DAT_20000c50,DAT_20000c53);
          g_bss_20003310._1_1_ = '\x02';
        }
      }
      goto LAB_08014120;
    }
    if (g_bss_20003310._1_1_ != '\0') {
      g_bss_20003310._1_1_ = '\0';
      goto LAB_08014120;
    }
  }
  hal_gpio_output_write(DAT_20000c4c,_DAT_20000c50,DAT_20000c53 == '\0');
  g_bss_20003310._1_1_ = '\x01';
LAB_08014120:
  bVar3 = DAT_20003318;
  if (DAT_20003318 != 0) {
    bVar3 = 1;
  }
  bVar1 = g_bss_20003310._2_1_;
  if (g_bss_20003310._2_1_ != 0) {
    bVar1 = 1;
  }
  DAT_20000cdb = bVar3 & bVar1;
  bVar3 = DAT_20003317;
  if (DAT_20003317 != 0) {
    bVar3 = 1;
  }
  DAT_20000cda = bVar1 & bVar3;
  return;
}



/* =========================================================================
 * 0x0801415C  sub_0801415c  [control]
 * size=18 bytes
 * ========================================================================= */

void sub_0801415c(int param_1)

{
  *(undefined2 *)(param_1 + 0x20) = 4;
  *(undefined4 *)(param_1 + 0x1c) = 0x2f80000;
  *(undefined4 *)(param_1 + 0x22) = 0;
  return;
}



/* =========================================================================
 * 0x0801424E  sub_0801424e  [control]
 * size=14 bytes
 * ========================================================================= */

void sub_0801424e(void)

{
  g_bss_2000360c._2_1_ = 7;
  return;
}



/* =========================================================================
 * 0x080142DA  torque_adc_validate_tick  [control]
 * size=246 bytes
 * ========================================================================= */

/* Validates torque ADC via LUT interpolation [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void torque_adc_validate_tick(void)

{
  int iVar1;
  int iVar2;
  
  torque_adc_range_check_a();
  DAT_2000013c = lut_interp_u16(*DAT_20000030,_DAT_2000369e,DAT_200036a4);
  torque_adc_range_check_b();
  if (DAT_2000369c == '\0') {
    DAT_20000140 = 0;
  }
  else {
    DAT_20000140 = lut_interp_u16(*DAT_20000034,DAT_200036a0,DAT_200036a8);
  }
  DAT_20000114 = DAT_2000013c;
  iir_filter_step(&DAT_20000114);
  DAT_20000d0a = DAT_20000120;
  DAT_20000124 = DAT_20000140;
  iir_filter_step(&DAT_20000124);
  iVar2 = (int)DAT_20000d0a;
  iVar1 = (int)DAT_20000130;
  DAT_200036bf = iVar1 + 200 < 0 != SCARRY4(iVar1,200) && 0 < iVar2;
  DAT_20000d0c = DAT_20000130;
  DAT_200036bd = 0 < iVar1 && iVar2 + 200 < 0 != SCARRY4(iVar2,200);
  *DAT_20000c88 =
       ((char)(uint)((ulonglong)((longlong)iVar2 * 0x66666667) >> 0x22) -
       (char)((longlong)iVar2 * 0x66666667 >> 0x3f)) + '(';
  *DAT_20000c8c =
       ((char)(uint)((ulonglong)((longlong)(int)DAT_20000d0c * 0x66666667) >> 0x22) -
       (char)((longlong)(int)DAT_20000d0c * 0x66666667 >> 0x3f)) + '(';
  return;
}



/* =========================================================================
 * 0x0801453E  sub_0801453e  [control]
 * size=22 bytes
 * ========================================================================= */

void sub_0801453e(void)

{
  DAT_2000336e = 0xb0851;
  return;
}



/* =========================================================================
 * 0x08014554  motor_speed_filter_tick_100ms  [control]
 * size=148 bytes
 * ========================================================================= */

/* Motor-speed IIR filter at 100ms [med] */

void motor_speed_filter_tick_100ms(void)

{
  ulonglong uVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  
  iVar2 = (int)DAT_20000cf2._2_2_;
  uVar1 = (longlong)(int)((uint)(ushort)DAT_20000cf2 * iVar2) * 0x10624dd3;
  g_bss_20003364._2_2_ = (ushort)DAT_20000cf2;
  uVar3 = (uint)(uVar1 >> 0x26) - ((int)((uint)(ushort)DAT_20000cf2 * iVar2) >> 0x1f);
  g_bss_20003364._0_2_ = DAT_20000cf2._2_2_;
  DAT_20003368 = (undefined2)uVar3;
  if ((iVar2 < 0x15) || (uVar3 = (uint)DAT_20000a21, uVar3 != 1)) {
    DAT_20003380 = 0;
    DAT_2000337c = 0;
    DAT_20003384 = 0;
  }
  else {
    uVar4 = DAT_2000337c + 1;
    DAT_2000337c = (ushort)uVar4;
    uVar1 = CONCAT44(uVar4,uVar4) & 0xffffffffffff;
    if ((uVar4 & 0xffff) < 6) {
      uVar3 = DAT_20003380 + iVar2;
      uVar1 = CONCAT44(uVar4,uVar4) & 0xffffffffffff;
      DAT_20003380 = uVar3;
    }
    else {
      uVar3 = 0;
      DAT_20003384 = (undefined2)(DAT_20003380 / 5);
      DAT_20003380 = 0;
      DAT_2000337c = 0;
    }
  }
  DAT_2000336c = DAT_20003384;
  iir_filter_step(&DAT_2000336c,uVar3,(int)uVar1);
  *DAT_20000c80 = DAT_20003378;
  DAT_20000cf6 = DAT_20003368;
  return;
}



/* =========================================================================
 * 0x080145E8  motor_threshold_guard_tick_100ms  [control]
 * size=66 bytes
 * ========================================================================= */

/* Threshold guard, clears fault after ticks [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void motor_threshold_guard_tick_100ms(void)

{
  if (((DAT_20000cef == '\x01') && (DAT_20003390 <= (ushort)g_bss_20003388)) &&
     ((ushort)g_bss_20003388 <= _DAT_2000338e)) {
    if (9 < DAT_20003394) {
      DAT_20003396 = 0;
      DAT_20000cef = 0;
      DAT_20003392 = 0;
      return;
    }
    DAT_20003394 = DAT_20003394 + 1;
  }
  else {
    DAT_20003394 = 0;
  }
  return;
}



/* =========================================================================
 * 0x080146A4  sub_080146a4  [control]
 * size=38 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_080146a4(void)

{
  DAT_2000338c = DAT_20000aae;
  _DAT_2000338e = DAT_20000ab0;
  g_bss_20003388._2_1_ = (undefined1)DAT_20000ab4;
  return;
}



/* =========================================================================
 * 0x08015AC4  param_apply_rodata_defaults_and_clamp  [control]
 * size=842 bytes
 * ========================================================================= */

/* Iterate 778-entry .rodata parameter descriptor tables: overwrite (flags & 3)==0 params from
   defaults and clamp all params to [min..max] */

void param_apply_rodata_defaults_and_clamp(void)

{
  char *pcVar1;
  char *pcVar2;
  byte bVar3;
  int iVar4;
  int iVar5;
  ushort *puVar6;
  byte *pbVar7;
  undefined2 *puVar8;
  undefined2 *puVar9;
  int iVar10;
  int iVar11;
  byte unaff_r5;
  char cVar12;
  
  iVar4 = 0xc;
  cVar12 = -0x68;
  do {
    iVar5 = g_data_2000109c;
    iVar11 = g_data_20001094;
    if ((*(byte *)(g_data_2000109c + iVar4) & 3) == 0) {
      iVar10 = g_data_2000109c + iVar4;
      if ((*(byte *)(g_data_2000109c + iVar4) & 0xc0) == 0x80) {
        **(undefined2 **)(iVar10 + -10) = *(undefined2 *)(iVar10 + -2);
        iVar10 = g_data_20001098;
        **(undefined2 **)(iVar11 + iVar4 + -10) = *(undefined2 *)(iVar11 + iVar4 + -2);
        iVar11 = g_data_200010a0;
        **(undefined2 **)(iVar10 + iVar4 + -10) = *(undefined2 *)(iVar10 + iVar4 + -2);
        **(undefined2 **)(iVar11 + iVar4 + -10) = *(undefined2 *)(iVar11 + iVar4 + -2);
      }
      else {
        **(undefined1 **)(iVar10 + -10) = (char)*(undefined2 *)(iVar10 + -2);
        **(undefined1 **)(g_data_20001094 + iVar4 + -10) =
             *(undefined1 *)(g_data_20001094 + iVar4 + -2);
        **(undefined1 **)(g_data_20001098 + iVar4 + -10) =
             *(undefined1 *)(g_data_20001098 + iVar4 + -2);
        **(undefined1 **)(g_data_200010a0 + iVar4 + -10) =
             *(undefined1 *)(g_data_200010a0 + iVar4 + -2);
        iVar5 = g_data_2000109c;
      }
    }
    iVar11 = iVar5 + iVar4;
    puVar6 = *(ushort **)(iVar11 + -10);
    if ((*(byte *)(iVar5 + iVar4) & 0xc0) == 0x80) {
      if (*puVar6 < *(ushort *)(iVar11 + -4)) {
        if (*puVar6 <= *(ushort *)(iVar11 + -6)) {
          *puVar6 = *(ushort *)(iVar11 + -6);
        }
      }
      else {
        *puVar6 = *(ushort *)(iVar11 + -4);
      }
      iVar11 = g_data_20001094 + iVar4;
      puVar6 = *(ushort **)(iVar11 + -10);
      if (*puVar6 < *(ushort *)(iVar11 + -4)) {
        if (*puVar6 <= *(ushort *)(iVar11 + -6)) {
          *puVar6 = *(ushort *)(iVar11 + -6);
        }
      }
      else {
        *puVar6 = *(ushort *)(iVar11 + -4);
      }
      iVar11 = g_data_20001098 + iVar4;
      puVar6 = *(ushort **)(iVar11 + -10);
      if (*puVar6 < *(ushort *)(iVar11 + -4)) {
        if (*puVar6 <= *(ushort *)(iVar11 + -6)) {
          *puVar6 = *(ushort *)(iVar11 + -6);
        }
      }
      else {
        *puVar6 = *(ushort *)(iVar11 + -4);
      }
      iVar11 = g_data_200010a0 + iVar4;
      puVar6 = *(ushort **)(iVar11 + -10);
      if (*puVar6 < *(ushort *)(iVar11 + -4)) {
        if (*puVar6 <= *(ushort *)(iVar11 + -6)) {
          *puVar6 = *(ushort *)(iVar11 + -6);
        }
      }
      else {
        *puVar6 = *(ushort *)(iVar11 + -4);
      }
    }
    else {
      if ((byte)*puVar6 < *(byte *)(iVar11 + -4)) {
        if ((byte)*puVar6 <= *(byte *)(iVar11 + -6)) {
          *(byte *)puVar6 = *(byte *)(iVar11 + -6);
        }
      }
      else {
        *(byte *)puVar6 = *(byte *)(iVar11 + -4);
      }
      iVar11 = g_data_20001094 + iVar4;
      pbVar7 = *(byte **)(iVar11 + -10);
      if (*pbVar7 < *(byte *)(iVar11 + -4)) {
        if (*pbVar7 <= *(byte *)(iVar11 + -6)) {
          *pbVar7 = *(byte *)(iVar11 + -6);
        }
      }
      else {
        *pbVar7 = *(byte *)(iVar11 + -4);
      }
      iVar11 = g_data_20001098 + iVar4;
      pbVar7 = *(byte **)(iVar11 + -10);
      if (*pbVar7 < *(byte *)(iVar11 + -4)) {
        if (*pbVar7 <= *(byte *)(iVar11 + -6)) {
          *pbVar7 = *(byte *)(iVar11 + -6);
        }
      }
      else {
        *pbVar7 = *(byte *)(iVar11 + -4);
      }
      iVar11 = g_data_200010a0 + iVar4;
      pbVar7 = *(byte **)(iVar11 + -10);
      unaff_r5 = (byte)*(undefined2 *)(iVar11 + -4);
      if (*pbVar7 < unaff_r5) {
        bVar3 = (byte)*(undefined2 *)(iVar11 + -6);
        if (*pbVar7 <= bVar3) {
          *pbVar7 = bVar3;
        }
      }
      else {
        *pbVar7 = unaff_r5;
      }
    }
    iVar4 = iVar4 + 0xd;
  } while (iVar4 != 0x278e);
  iwdg_feed_thunk();
  iVar4 = 0x26;
  iVar11 = 0x308;
  do {
    if ((*(byte *)(g_data_2000109c + iVar4) & 0x3c) == 8) {
      puVar8 = *(undefined2 **)(g_data_2000109c + iVar4 + -10);
      if ((*(byte *)(g_data_2000109c + iVar4) & 0xc0) == 0x80) {
        **(undefined2 **)(g_data_20001094 + iVar4 + -10) = *puVar8;
        **(undefined2 **)(g_data_20001098 + iVar4 + -10) = *puVar8;
        **(undefined2 **)(g_data_200010a0 + iVar4 + -10) = *puVar8;
      }
      else {
        **(undefined1 **)(g_data_20001094 + iVar4 + -10) = *(undefined1 *)puVar8;
        **(undefined1 **)(g_data_20001098 + iVar4 + -10) =
             **(undefined1 **)(g_data_2000109c + iVar4 + -10);
        **(undefined1 **)(g_data_200010a0 + iVar4 + -10) =
             **(undefined1 **)(g_data_2000109c + iVar4 + -10);
      }
    }
    if ((*(byte *)(g_data_20001094 + iVar4) & 0x3c) == 0xc) {
      puVar8 = *(undefined2 **)(g_data_20001094 + iVar4 + -10);
      if ((*(byte *)(g_data_2000109c + iVar4) & 0xc0) == 0x80) {
        **(undefined2 **)(g_data_20001098 + iVar4 + -10) = *puVar8;
        **(undefined2 **)(g_data_200010a0 + iVar4 + -10) = *puVar8;
      }
      else {
        **(undefined1 **)(g_data_20001098 + iVar4 + -10) = *(undefined1 *)puVar8;
        **(undefined1 **)(g_data_200010a0 + iVar4 + -10) =
             **(undefined1 **)(g_data_20001094 + iVar4 + -10);
      }
    }
    puVar8 = (undefined2 *)(*(byte *)(g_data_20001098 + iVar4) & 0x3c);
    if (puVar8 == (undefined2 *)0x10) {
      puVar9 = *(undefined2 **)(g_data_20001098 + iVar4 + -10);
      if ((*(byte *)(g_data_2000109c + iVar4) & 0xc0) == 0x80) {
        puVar8 = *(undefined2 **)(g_data_200010a0 + iVar4 + -10);
        *puVar8 = *puVar9;
      }
      else {
        puVar8 = *(undefined2 **)(g_data_200010a0 + iVar4 + -10);
        *(undefined1 *)puVar8 = *(undefined1 *)puVar9;
      }
    }
    iVar11 = iVar11 + -1;
    iVar4 = iVar4 + 0xd;
  } while (iVar11 != 0);
  iVar4 = 0;
  DAT_200056c0 = '\0';
  do {
    unaff_r5 = unaff_r5 + (&DAT_20004c65)[iVar4];
    pcVar1 = &DAT_20004ca5 + iVar4;
    puVar8 = (undefined2 *)((int)puVar8 + (uint)*(byte *)((int)&DAT_20004756 + iVar4 + 1));
    pcVar2 = &DAT_20005681 + iVar4;
    iVar4 = iVar4 + 1;
    cVar12 = cVar12 + *pcVar1;
    DAT_200056c0 = DAT_200056c0 + *pcVar2;
  } while (iVar4 != 0x3f);
  DAT_20004ca4 = unaff_r5;
  DAT_20004ce4 = cVar12;
  DAT_20004796 = (char)puVar8;
  DAT_200047d6 = (char)puVar8;
  DAT_20005700 = DAT_200056c0;
  return;
}



/* =========================================================================
 * 0x08015E54  battery_current_tick_1s  [control]
 * size=190 bytes
 * ========================================================================= */

/* Battery current/energy update at 1s [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void battery_current_tick_1s(void)

{
  int iVar1;
  uint uVar2;
  
  if (DAT_2000016a == 0) {
    _DAT_20000a0a = 0xd2f;
    DAT_20000a12 = 0x51;
    DAT_20000cb8 = 0x1000;
    return;
  }
  iVar1 = (int)DAT_2000013c;
  if (iVar1 < (int)(uint)DAT_200036b4) {
    uVar2 = (uint)(ushort)g_data_20000164;
  }
  else if (((int)(uint)DAT_200036b6 < iVar1) && (iVar1 < (int)(uint)DAT_200036ba)) {
    uVar2 = (uint)g_data_20000164._2_2_;
  }
  else {
    if (iVar1 <= (int)(uint)DAT_200036b8) {
      uVar2 = (uint)DAT_2000016e;
      goto LAB_08015eb8;
    }
    uVar2 = (uint)DAT_20000168;
  }
  DAT_2000016e = (ushort)uVar2;
LAB_08015eb8:
  DAT_2000016c = (undefined2)(108000000 / (uVar2 << 1));
  DAT_20000172 = (undefined2)(0xc7ff38 / (uVar2 * 10));
  DAT_20000cb6 = (short)(uVar2 / 1000);
  DAT_20000cb4 = (short)uVar2;
  DAT_20000cb8 = (short)(0x3e80000 / uVar2);
  _DAT_20000a0a = DAT_2000016c;
  DAT_20000a12 = DAT_20000172;
  return;
}



/* =========================================================================
 * 0x08016230  pedal_switch_tick_10ms  [control]
 * size=90 bytes
 * ========================================================================= */

/* Pedal-switch debounce at 10ms [med] */

void pedal_switch_tick_10ms(void)

{
  int iVar1;
  byte bVar2;
  
  iVar1 = hal_gpio_level_test(DAT_20000b8c,DAT_20000b90);
  g_bss_20003410._3_1_ = (char)iVar1;
  if (iVar1 == 1) {
    g_bss_20003410._0_1_ = (byte)g_bss_20003410 + 1;
    if (4 < (byte)g_bss_20003410) {
      g_bss_20003410._0_1_ = 0;
      g_bss_20003410._2_1_ = 0;
    }
    g_bss_20003410._1_1_ = '\0';
  }
  else {
    g_bss_20003410._0_1_ = 0;
    bVar2 = g_bss_20003410._1_1_ + 1;
    g_bss_20003410._1_1_ = g_bss_20003410._1_1_ + '\x01';
    if (4 < bVar2) {
      g_bss_20003410._1_1_ = '\0';
      g_bss_20003410._2_1_ = 1;
    }
  }
  DAT_20000cd3 = g_bss_20003410._2_1_;
  return;
}



/* =========================================================================
 * 0x0801628A  sub_0801628a  [control]
 * size=46 bytes
 * ========================================================================= */

void sub_0801628a(void)

{
  if ((DAT_20000d62 < 0x3235) || (*(short *)(DAT_20000d48 + 2) == 0)) {
    DAT_20000d64 = 8;
  }
  else {
    if (*(short *)(DAT_20000d48 + 2) != 1) {
      return;
    }
    DAT_20000d64 = 0x17;
  }
  return;
}



/* =========================================================================
 * 0x08016448  sub_08016448  [control]
 * size=36 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_08016448(void)

{
  DAT_200035da = _DAT_20000b04 << 2;
  DAT_200035dc = _DAT_20000b04 * -4;
  DAT_200035e2 = 0;
  return;
}



/* =========================================================================
 * 0x0801646C  adc_diff_fault_check  [control]
 * size=90 bytes
 * ========================================================================= */

/* Compares 3 ADC signals, sets fault [high] */

void adc_diff_fault_check(void)

{
  g_bss_200035d4._0_2_ = DAT_20000018;
  DAT_200035de = DAT_20000018 - DAT_2000001c;
  g_bss_200035d4._2_2_ = DAT_2000001c;
  DAT_200035e0 = DAT_20000020 - DAT_2000001c;
  DAT_200035d8 = DAT_20000020;
  if ((((DAT_200035da < DAT_200035de) || (DAT_200035e0 < DAT_200035dc)) ||
      (DAT_200035da < DAT_200035e0)) || (DAT_200035de < DAT_200035dc)) {
    DAT_200035e2 = 1;
  }
  DAT_20000cde = DAT_200035e2;
  return;
}



/* =========================================================================
 * 0x0801660C  sensor_scale_tick_1ms  [control]
 * size=124 bytes
 * ========================================================================= */

/* Scales sensor ADC values/proportions [med] */

void sensor_scale_tick_1ms(void)

{
  DAT_20000136 = (undefined2)((uint)DAT_2000006e * (uint)*DAT_20000028 >> 0xc);
  DAT_20000134 = (short)((uint)DAT_2000006c * (uint)*DAT_20000024 >> 0xc);
  DAT_20000cfc = DAT_20000136;
  DAT_20000d04 = (short)((uint)DAT_20000d04 * 3 +
                         ((uint)DAT_2000006c * (uint)*DAT_20000024 * 0x10 >> 0x10) >> 2);
  DAT_20000d12 = (short)((0x6d0 - (uint)*DAT_2000003c) * 0x1ca5 >> 0xc) + 0xfa;
  DAT_20000d14 = (short)((uint)*DAT_20000038 * 0x14a >> 0xc);
  return;
}



/* =========================================================================
 * 0x08016708  speed_pulse_debounce  [control]
 * size=84 bytes
 * ========================================================================= */

/* Debounces speed pulse input [med] */

undefined1 speed_pulse_debounce(void)

{
  int iVar1;
  
  iVar1 = hal_gpio_level_test(DAT_20000bac,DAT_20000bb0);
  g_bss_20003abc._3_1_ = (char)iVar1;
  if (iVar1 == 1) {
    g_bss_20003abc._1_1_ = 0;
    g_bss_20003abc._0_1_ = (byte)g_bss_20003abc + 1;
    if (0x31 < (byte)g_bss_20003abc) {
      g_bss_20003abc._0_1_ = 0;
      g_bss_20003abc._1_1_ = 0;
      g_bss_20003abc._2_1_ = 1;
    }
  }
  else {
    g_bss_20003abc._0_1_ = 0;
    g_bss_20003abc._1_1_ = g_bss_20003abc._1_1_ + 1;
    if (1 < g_bss_20003abc._1_1_) {
      g_bss_20003abc._1_1_ = 0;
      g_bss_20003abc._2_1_ = 0;
    }
  }
  return g_bss_20003abc._2_1_;
}



/* =========================================================================
 * 0x0801675C  speed_rider_power_tick_10ms  [control]
 * size=122 bytes
 * ========================================================================= */

/* Speed/rider-power IIR filter at 10ms [med] */

void speed_rider_power_tick_10ms(void)

{
  if ((ushort)DAT_20003838 == 0) {
    DAT_20003834 = 0;
  }
  else {
    DAT_20003834 = (ushort)(((uint)DAT_20000cb4 * (uint)DAT_20003838._2_2_ * 10) /
                           (uint)(ushort)DAT_20003838);
  }
  DAT_20003836 = (undefined2)(((uint)DAT_20003834 * 0x3c) / (uint)DAT_200037ba);
  DAT_20003a4c = DAT_20003836;
  iir_filter_step(&DAT_20003a4c);
  DAT_20003a68 = DAT_20003a58;
  DAT_20003a6a = (short)(((uint)DAT_20003a58 * (uint)DAT_200037bc * 6) / 10000);
  return;
}



/* =========================================================================
 * 0x080167D6  speed_timeout_check  [control]
 * size=142 bytes
 * ========================================================================= */

/* Speed timeout / cadence-valid check [med] */

undefined1 speed_timeout_check(void)

{
  ushort uVar1;
  
  uVar1 = *DAT_20000034;
  if (200 < uVar1) {
    DAT_2000010d = DAT_2000010d + 1;
    DAT_2000010e = 0;
    DAT_2000015b = 0;
    if (9 < DAT_2000010d) {
      DAT_2000015a = 1;
      if ((DAT_2000010d < 0xfa) && (DAT_2000010f != '\x01')) {
        if (DAT_2000015c == 0) {
          DAT_2000015c = uVar1;
        }
      }
      else {
        DAT_2000010d = 0;
        DAT_2000010f = '\0';
        DAT_2000015c = uVar1;
      }
      return 1;
    }
    return DAT_2000015a;
  }
  DAT_2000010e = DAT_2000010e + 1;
  DAT_2000015a = 0;
  DAT_2000010d = 0;
  DAT_2000010f = 1;
  if (DAT_2000010e < 0xfa) {
    return 0;
  }
  DAT_2000010e = 0;
  DAT_2000015b = 1;
  return 0;
}



/* =========================================================================
 * 0x08016C5A  gpio_input_debounce_tick_1ms  [control]
 * size=166 bytes
 * ========================================================================= */

/* Dual GPIO debounce/state at 1ms [med] */

void gpio_input_debounce_tick_1ms(void)

{
  int iVar1;
  
  g_bss_2000350c._0_1_ = hal_gpio_level_test(DAT_20000bbc,DAT_20000bc0);
  iVar1 = sub_080131b4(DAT_20000c3c,DAT_20000c40);
  g_bss_2000350c._1_1_ = (undefined1)iVar1;
  if ((g_bss_2000350c._2_1_ == '\x01') && ((char)g_bss_2000350c == '\0')) {
    DAT_20003514 = 0;
    if ((iVar1 != 0) && (DAT_20003510 <= DAT_20003513)) {
      hal_gpio_output_write(DAT_20000c3c,DAT_20000c40,DAT_20000c43 == '\0');
      DAT_20003512 = DAT_20003512 + 1;
      return;
    }
    DAT_20003513 = DAT_20003513 + 1;
    return;
  }
  if (g_bss_2000350c._3_1_ <= DAT_20003512) {
    DAT_20000ce6 = 1;
    return;
  }
  DAT_20003513 = 0;
  if ((iVar1 != 1) && (DAT_20003511 <= DAT_20003514)) {
    hal_gpio_output_write(DAT_20000c3c,DAT_20000c40,DAT_20000c43);
    return;
  }
  DAT_20003514 = DAT_20003514 + 1;
  return;
}



/* =========================================================================
 * 0x08016D00  iwdg_feed_thunk  [control]
 * size=4 bytes
 * ========================================================================= */

/* Tail-jumps to iwdg_feed (0x08013478) [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void iwdg_feed_thunk(void)

{
  _DAT_40003000 = 0xaaaa;
  return;
}



/* =========================================================================
 * 0x08016D04  iwdg_init  [control]
 * size=36 bytes
 * ========================================================================= */

/* Inits watchdog prescaler/reload/enable [high] */

void iwdg_init(void)

{
  iwdg_write_access_cmd(0x5555);
  iwdg_set_prescaler(3);
  iwdg_set_reload(0x500);
  iwdg_feed();
  iwdg_enable();
  return;
}



/* =========================================================================
 * 0x08016D28  sub_08016d28  [control]
 * size=46 bytes
 * ========================================================================= */

void sub_08016d28(void)

{
  int iVar1;
  
  iVar1 = hal_gpio_level_test(DAT_20000b8c,DAT_20000b90);
  g_bss_20003410._3_1_ = (char)iVar1;
  iVar1 = iVar1 + -1;
  if (iVar1 != 0) {
    iVar1 = 1;
  }
  g_bss_20003410._2_1_ = (char)iVar1;
  DAT_20000cd3 = (char)iVar1;
  return;
}



/* =========================================================================
 * 0x08016D56  sub_08016d56  [control]
 * size=44 bytes
 * ========================================================================= */

void sub_08016d56(void)

{
  int iVar1;
  
  iVar1 = hal_gpio_level_test(DAT_20000bac,DAT_20000bb0);
  g_bss_20003abc._3_1_ = (char)iVar1;
  g_bss_20003abc._2_1_ = iVar1 == 1;
  return;
}



/* =========================================================================
 * 0x08016D82  sub_08016d82  [control]
 * size=26 bytes
 * ========================================================================= */

void sub_08016d82(void)

{
  DAT_2000015a = 200 < *DAT_20000034;
  return;
}



/* =========================================================================
 * 0x08016D9C  sensor_params_load_params  [control]
 * size=304 bytes
 * ========================================================================= */

/* Loads sensor calibration params block [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sensor_params_load_params(void)

{
  ushort uVar1;
  uint uVar2;
  
  DAT_2000353e = _DAT_20000ad6;
  DAT_2000353a = DAT_20000ac8;
  DAT_20003538 = _DAT_20000aca;
  DAT_20003532 = DAT_20000acc;
  DAT_20003530 = _DAT_20000ace;
  DAT_20003536 = DAT_20000ad0;
  DAT_20003534 = _DAT_20000ad2;
  DAT_2000353c = DAT_20000ad4;
  DAT_20003544 = _DAT_20000d4c;
  uVar1 = *DAT_20000d48;
  DAT_20003584 = _DAT_20000d4c;
  DAT_2000355c = (char)uVar1;
  DAT_20003542 = DAT_20000ae0;
  DAT_2000354a = DAT_20000ae6;
  if ((((char)uVar1 != '\0') &&
      (DAT_20003542 = DAT_20000d4e, DAT_2000354a = DAT_20000ade, DAT_20000d52 == -0x5a5b)) &&
     (DAT_20000d50 < 0x3e9)) {
    DAT_20003542 = ((uVar1 & 0xff) + (uVar1 & 0xff) * 4) * 2;
    DAT_20003584 = DAT_20000d50 >> 1;
  }
  DAT_20003546 = DAT_20000ae2;
  DAT_20003540 = DAT_20000ad8;
  DAT_2000354c = DAT_20000ae8;
  DAT_20003550 = DAT_20000ada;
  DAT_2000355b = DAT_20000af0;
  uVar2 = DAT_20000aee / 0x1a;
  DAT_20003558 = (short)uVar2;
  uVar2 = (uint)DAT_20000aee + uVar2 * -2;
  DAT_20003554 = DAT_20000aec;
  if (((_DAT_20000aca < DAT_20000ac8 || _DAT_20000ace < DAT_20000acc) ||
      (_DAT_20000ad2 < DAT_20000ad0 || DAT_20000ad4 < 10)) ||
     ((uVar2 & 0xffff) < (uint)DAT_20000aec)) {
    DAT_2000355a = 1;
    DAT_20000d16 = DAT_20000d16 | 0x10;
  }
  else {
    DAT_2000355a = 0;
    DAT_20000d16 = DAT_20000d16 & 0xffef;
  }
  DAT_20003556 = (short)uVar2 - DAT_20000aec;
  return;
}



/* =========================================================================
 * 0x08016ECC  bootloader_magic_check_tick  [control]
 * size=124 bytes
 * ========================================================================= */

/* Checks 0xBBBB magic, counts faults [med] */

void bootloader_magic_check_tick(void)

{
  sensor_scale_tick_1ms();
  g_bss_20003518._0_2_ = DAT_20000cfc;
  if ((DAT_20003530 < DAT_20000cfc) && ((uint)DAT_20000d5c[1] + (uint)*DAT_20000d5c != 0xbbbb)) {
    DAT_20003586 = DAT_20003586 + 1;
    if (DAT_20003586 < 0x1f) {
      DAT_20003582 = DAT_20003582 + 1;
      DAT_20003588 = 0;
    }
    else {
      DAT_20003582 = 0;
      DAT_20003586 = 0x1e;
      DAT_20003588 = 1;
    }
  }
  else {
    DAT_20003582 = DAT_20003582 + 1;
    DAT_20003588 = 0;
    DAT_20003586 = 0;
  }
  DAT_20000cd2 = DAT_20003588;
  return;
}



/* =========================================================================
 * 0x08017572  gpio_output_load_params  [control]
 * size=166 bytes
 * ========================================================================= */

/* Loads GPIO output config params [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void gpio_output_load_params(void)

{
  uint uVar1;
  char cVar2;
  ushort uVar3;
  
  g_bss_20003594._2_1_ = DAT_20000af7;
  cVar2 = DAT_20000c6b;
  if (DAT_20000af7 < 7) {
    cVar2 = DAT_20000c6b == '\0';
  }
  hal_gpio_output_write(DAT_20000c64,_DAT_20000c68,cVar2);
  uVar1 = (uint)DAT_20000afc;
  DAT_2000359a = _DAT_20000afa;
  if (DAT_20000af8 == '\0') {
    DAT_2000359a = DAT_20000afc;
  }
  g_bss_20003594._3_1_ = DAT_20000af8;
  uVar3 = DAT_20000d16 | 0x20;
  if (DAT_2000359a <= uVar1) {
    uVar3 = DAT_20000d16 & 0xffdf;
  }
  DAT_2000359c = DAT_20000afc;
  if (uVar1 == 0) {
    uVar3 = DAT_20000d16 | 0x20;
  }
  DAT_20000d16 = uVar3;
  DAT_2000359e = (short)((uVar1 * 0x1b20) / 100) + 1;
  DAT_200035a0 = (short)(((uint)DAT_2000359a * 0x1b20) / 100) + 1;
  return;
}



/* =========================================================================
 * 0x08017618  gpio_output_tick_10ms  [control]
 * size=208 bytes
 * ========================================================================= */

/* Drives GPIO outputs at 10ms [med] */

void gpio_output_tick_10ms(void)

{
  bool bVar1;
  char cVar2;
  undefined1 uVar3;
  
  g_bss_20003594._1_1_ = g_hw_state._3_1_;
  g_bss_20003594._0_1_ = g_hw_state._2_1_;
  if (g_hw_state._2_1_ == '\0' && g_hw_state._3_1_ == '\0') {
    hal_gpio_output_write(DAT_20000c5c,DAT_20000c60,DAT_20000c63 == '\0');
    hal_gpio_output_write(DAT_20000c6c,DAT_20000c70,DAT_20000c73 == '\0');
    uVar3 = 0;
    (*g_bss_20003690)(DAT_20000c74,0);
    *DAT_20000c98 = 0;
    *DAT_20000c9c = 0;
  }
  else {
    hal_gpio_output_write(DAT_20000c5c,DAT_20000c60,DAT_20000c63);
    *DAT_20000c9c = 1;
    bVar1 = (char)g_bss_20003594 == '\x01';
    cVar2 = DAT_20000c73;
    if ((char)g_bss_20003594 != '\x01') {
      cVar2 = DAT_20000c73 == '\0';
    }
    hal_gpio_output_write(DAT_20000c6c,DAT_20000c70,cVar2);
    *DAT_20000c98 = bVar1;
    if (g_bss_20003594._1_1_ == '\x01') {
      (*g_bss_20003690)(DAT_20000c74,DAT_2000359e);
      uVar3 = 1;
    }
    else {
      (*g_bss_20003690)(DAT_20000c74,DAT_200035a0);
      uVar3 = 0;
    }
  }
  *DAT_20000ca0 = uVar3;
  return;
}



/* =========================================================================
 * 0x080176E8  sub_080176e8  [control]
 * size=24 bytes
 * ========================================================================= */

void sub_080176e8(void)

{
  g_bss_200035a4._0_2_ = 0x303;
  DAT_200035b3 = 0;
  DAT_200035ac = 0;
  DAT_200035b0 = 0;
  return;
}



/* =========================================================================
 * 0x08017700  sub_08017700  [control]
 * size=92 bytes
 * ========================================================================= */

void sub_08017700(void)

{
  g_bss_200035a4._2_1_ = DAT_20000af1;
  g_bss_200035a4._3_1_ = DAT_20000af2;
  DAT_200035a8 = DAT_20000af3;
  DAT_200035a9 = DAT_20000af4;
  if ((DAT_20000af2 < DAT_20000af1) || (DAT_20000af3 == '\0')) {
    DAT_200035ab = 1;
    DAT_20000d16 = DAT_20000d16 | 4;
  }
  else {
    DAT_20000d16 = DAT_20000d16 & 0xfffb;
    DAT_200035ab = 0;
  }
  return;
}



/* =========================================================================
 * 0x0801775C  gpio_output_tick_100ms  [control]
 * size=390 bytes
 * ========================================================================= */

/* GPIO output state machine at 100ms [med] */

void gpio_output_tick_100ms(void)

{
  ushort uVar1;
  byte bVar2;
  
  uVar1 = DAT_200035b0;
  g_bss_200035a4._1_1_ = g_hw_state._1_1_;
  g_bss_200035a4._0_1_ = (char)g_hw_state;
  switch((undefined1)DAT_200035ac) {
  case 0:
    DAT_200035b3 = 0;
    if ((char)g_hw_state == '\0' && g_hw_state._1_1_ == 0) {
      g_bss_200035a4._0_1_ = (char)g_hw_state;
      g_bss_200035a4._1_1_ = g_hw_state._1_1_;
      DAT_200035b3 = 0;
      return;
    }
    DAT_200035ac._2_1_ = (char)g_hw_state;
    DAT_200035ac._3_1_ = g_hw_state._1_1_;
    DAT_200035b0 = 0;
    DAT_200035b2 = 1;
    DAT_200035ac._1_1_ = 0;
    if (g_hw_state._1_1_ < 0x14) {
      DAT_200035ac._0_1_ = 2;
    }
    else {
      DAT_200035ac._0_1_ = 1;
    }
    return;
  case 1:
    if (g_hw_state._1_1_ < 0x14) {
      DAT_200035b3 = 1;
      DAT_200035ac._0_1_ = 0;
      return;
    }
    g_bss_200035a4._0_1_ = (char)g_hw_state;
    g_bss_200035a4._1_1_ = g_hw_state._1_1_;
    DAT_200035b3 = 1;
    return;
  case 2:
    if ((byte)(DAT_200035b2 + 1) < DAT_200035a9._1_1_) {
      g_bss_200035a4._0_1_ = (char)g_hw_state;
      g_bss_200035a4._1_1_ = g_hw_state._1_1_;
      DAT_200035b2 = DAT_200035b2 + 1;
      DAT_200035b3 = 0;
      return;
    }
    if (DAT_200035ac._2_1_ == 0) {
      g_bss_200035a4._0_1_ = (char)g_hw_state;
      g_bss_200035a4._1_1_ = g_hw_state._1_1_;
      DAT_200035ac._0_1_ = 5;
      DAT_200035ac._1_1_ = 0;
      DAT_200035b2 = 0;
      DAT_200035b3 = 0;
      return;
    }
    g_bss_200035a4._0_1_ = (char)g_hw_state;
    g_bss_200035a4._1_1_ = g_hw_state._1_1_;
    DAT_200035ac._0_1_ = 3;
    DAT_200035ac._1_1_ = 0;
    DAT_200035b2 = 0;
    DAT_200035b3 = 0;
    return;
  case 3:
    if (DAT_200035ac._1_1_ == '\x01') {
      if ((byte)(DAT_200035b2 + 1) < g_bss_200035a4._2_1_) {
        g_bss_200035a4._0_1_ = (char)g_hw_state;
        g_bss_200035a4._1_1_ = g_hw_state._1_1_;
        DAT_200035b2 = DAT_200035b2 + 1;
        DAT_200035b3 = 1;
        return;
      }
      bVar2 = (char)DAT_200035b0 + 1;
      DAT_200035b0 = CONCAT11(DAT_200035b0._1_1_,bVar2);
      if (DAT_200035ac._2_1_ <= bVar2) {
        DAT_200035b0 = (ushort)DAT_200035b0._1_1_ << 8;
        if (DAT_200035ac._3_1_ == 0) {
          g_bss_200035a4._0_1_ = (char)g_hw_state;
          g_bss_200035a4._1_1_ = g_hw_state._1_1_;
          DAT_200035ac._0_1_ = 0;
          DAT_200035ac._1_1_ = 0;
          DAT_200035b2 = 0;
          DAT_200035b3 = 1;
          return;
        }
        g_bss_200035a4._0_1_ = (char)g_hw_state;
        g_bss_200035a4._1_1_ = g_hw_state._1_1_;
        DAT_200035ac._0_1_ = 4;
        DAT_200035ac._1_1_ = 0;
        DAT_200035b2 = 0;
        DAT_200035b3 = 1;
        return;
      }
      g_bss_200035a4._0_1_ = (char)g_hw_state;
      g_bss_200035a4._1_1_ = g_hw_state._1_1_;
      DAT_200035ac._1_1_ = 0;
      DAT_200035b2 = 0;
      DAT_200035b3 = 1;
      return;
    }
    break;
  case 4:
    DAT_200035b2 = DAT_200035b2 + 1;
    DAT_200035b3 = 0;
    if ((byte)DAT_200035a9 <= DAT_200035b2) {
      g_bss_200035a4._0_1_ = (char)g_hw_state;
      g_bss_200035a4._1_1_ = g_hw_state._1_1_;
      DAT_200035ac._0_1_ = 5;
      DAT_200035b2 = 0;
      DAT_200035b3 = 0;
      return;
    }
    return;
  case 5:
    if (DAT_200035ac._1_1_ == '\x01') {
      if ((byte)(DAT_200035b2 + 1) < g_bss_200035a4._3_1_) {
        g_bss_200035a4._0_1_ = (char)g_hw_state;
        g_bss_200035a4._1_1_ = g_hw_state._1_1_;
        DAT_200035b2 = DAT_200035b2 + 1;
        DAT_200035b3 = 1;
        return;
      }
      bVar2 = DAT_200035b0._1_1_ + 1;
      DAT_200035b0 = CONCAT11(bVar2,(char)DAT_200035b0);
      if (DAT_200035ac._3_1_ <= bVar2) {
        DAT_200035b0 = uVar1 & 0xff;
        g_bss_200035a4._0_1_ = (char)g_hw_state;
        g_bss_200035a4._1_1_ = g_hw_state._1_1_;
        DAT_200035ac._0_1_ = 0;
        DAT_200035ac._1_1_ = 0;
        DAT_200035b2 = 0;
        DAT_200035b3 = 1;
        return;
      }
      g_bss_200035a4._0_1_ = (char)g_hw_state;
      g_bss_200035a4._1_1_ = g_hw_state._1_1_;
      DAT_200035ac._1_1_ = 0;
      DAT_200035b2 = 0;
      DAT_200035b3 = 1;
      return;
    }
    break;
  default:
    goto switchD_08017782_default;
  }
  DAT_200035b2 = DAT_200035b2 + 1;
  if (DAT_200035ac._1_1_ != '\0') {
    DAT_200035ac._1_1_ = 0;
    DAT_200035b3 = 0;
    return;
  }
  DAT_200035b3 = 0;
  if (DAT_200035a8 <= DAT_200035b2) {
    DAT_200035b2 = 0;
    DAT_200035ac._1_1_ = 1;
    return;
  }
switchD_08017782_default:
  return;
}



/* =========================================================================
 * 0x080178E8  sub_080178e8  [control]
 * size=14 bytes
 * ========================================================================= */

void sub_080178e8(void)

{
  DAT_200035c2 = 0;
  return;
}



/* =========================================================================
 * 0x080178F6  adc_scale_load_params  [control]
 * size=154 bytes
 * ========================================================================= */

/* Loads ADC scale factors [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void adc_scale_load_params(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  
  iVar2 = ((int)_DAT_20000a76 << 0xc) / 0x14a;
  iVar3 = ((int)DAT_20000a78 << 0xc) / 0x14a;
  DAT_200035be = (short)iVar3;
  iVar3 = iVar3 * 0x10000;
  DAT_200035bc = (short)iVar2;
  iVar1 = iVar3 + iVar2 * -0x10000;
  DAT_200035ba = DAT_20000a74;
  DAT_200035bb = DAT_20000a75;
  DAT_200035c0 = ((iVar1 != 0 && iVar1 < 0 == SBORROW4(iVar3,iVar2 * 0x10000) ||
                  DAT_20000a75 == '\0') || 0x1c < ((int)_DAT_20000a76 - 0x119U & 0xffff)) ||
                 0x12 < ((int)DAT_20000a78 - 0xabU & 0xffff);
  DAT_20000d16 = (ushort)(DAT_200035c0 & DAT_20000a74) + (DAT_20000d16 & 0xfffe);
  return;
}



/* =========================================================================
 * 0x08017E02  torque_adc_range_check_a  [control]
 * size=74 bytes
 * ========================================================================= */

/* Range-checks torque ADC channel A [med] */

void torque_adc_range_check_a(void)

{
  if ((*DAT_20000030 < DAT_200036ae) || (DAT_200036ac < *DAT_20000030)) {
    if ((byte)g_bss_20003694 < 10) {
      g_bss_20003694._0_1_ = (byte)g_bss_20003694 + 1;
    }
    else {
      DAT_200036bc = 1;
    }
  }
  else {
    DAT_200036bc = 0;
    g_bss_20003694._0_1_ = 0;
  }
  DAT_20000cea._0_1_ = DAT_200036bc;
  return;
}



/* =========================================================================
 * 0x08017E4C  torque_adc_range_check_b  [control]
 * size=82 bytes
 * ========================================================================= */

/* Range-checks torque ADC channel B [med] */

void torque_adc_range_check_b(void)

{
  if ((*DAT_20000034 < DAT_200036b2) || (DAT_200036b0 < *DAT_20000034)) {
    if (g_bss_20003694._1_1_ < 10) {
      g_bss_20003694._1_1_ = g_bss_20003694._1_1_ + 1;
    }
    else {
      DAT_200036be = 1;
    }
  }
  else {
    DAT_200036be = 0;
    g_bss_20003694._1_1_ = 0;
  }
  DAT_20000cea._1_1_ = DAT_200036be;
  if (DAT_2000369c == '\0') {
    DAT_20000cea._1_1_ = 0;
  }
  return;
}



/* =========================================================================
 * 0x08017E9E  hw_context_init_pointers  [control]
 * size=464 bytes
 * ========================================================================= */

/* Initializes HW context default pointers [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void hw_context_init_pointers(void)

{
  g_hw_state._0_2_ = 0;
  DAT_20000a20 = 0;
  _DAT_20000a0a = 0x1000d2f;
  _DAT_20000cb4 = 0x103e80;
  DAT_20000cb8 = 0x1000;
  DAT_20000a12 = 0x51;
  DAT_200009fc = &DAT_2000412e;
  DAT_20000c78 = &DAT_20004099;
  DAT_20000a04 = &DAT_200040f4;
  _DAT_20000a0e = 0x800200;
  DAT_20000ca4 = &DAT_20008c48;
  DAT_20000d6c = &DAT_20008bd4;
  DAT_20000d70 = &DAT_20008c68;
  DAT_20000d74 = &DAT_20008cb4;
  DAT_20000d78 = &DAT_20008cb8;
  DAT_20000d7c = &DAT_20008cbc;
  DAT_20000d80 = &DAT_20008c6c;
  DAT_20000d84 = &DAT_20008c0c;
  DAT_20000d88 = &DAT_20008c0a;
  DAT_20000d8c = &DAT_20008c0e;
  DAT_20000d90 = &DAT_20008cf8;
  DAT_20000d94 = &DAT_20008d28;
  DAT_20000d98 = &DAT_20008d24;
  DAT_20000d9c = &DAT_20008cd4;
  DAT_20000da0 = &DAT_20008d20;
  DAT_20000da4 = &DAT_20008d1c;
  DAT_20000da8 = &DAT_20008c70;
  DAT_20000dac = &DAT_20008c94;
  DAT_20000db0 = &DAT_20008c98;
  DAT_20000db4 = &DAT_20008be6;
  DAT_20000db8 = &DAT_20008c60;
  DAT_20000c7c = &DAT_200040a0;
  DAT_20000c80 = &DAT_200040a2;
  DAT_20000c84 = &DAT_200040a4;
  DAT_20000c88 = &DAT_200040a6;
  DAT_20000c8c = &DAT_200040a7;
  DAT_20000c90 = &DAT_200040a9;
  DAT_20000c98 = &DAT_200040ad;
  DAT_20000c9c = &DAT_200040ae;
  DAT_20000ca0 = &DAT_200040af;
  DAT_20000c94 = &DAT_200040bc;
  DAT_20000a00 = &DAT_20004120;
  DAT_20000a68 = &DAT_200063cd;
  DAT_20000dbc = &DAT_20008c64;
  DAT_20000a54 = &DAT_200062cb;
  DAT_20000a50 = &DAT_200062c1;
  DAT_20000a58 = g_bootloader_str;
  DAT_20000a5c = &DAT_20008bd4;
  DAT_20000a60 = &g_data_20000dc4;
  DAT_20000a64 = &DAT_20006bd4;
  DAT_20000a30 = &DAT_200063d4;
  DAT_20000a34 = &DAT_2000417b;
  DAT_20000a38 = &DAT_20004689;
  DAT_20000a3c = &DAT_20004b97;
  DAT_20000a40 = &DAT_200050a5;
  DAT_20000a44 = g_hw_model_str;
  DAT_20000a48 = &DAT_20004183;
  DAT_20000a4c = g_sample_id_str;
  DAT_20000a6c = &DAT_200063ce;
  DAT_20000a70 = &DAT_20005ac1;
  return;
}



/* =========================================================================
 * 0x080181C2  sub_080181c2  [control]
 * size=80 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_080181c2(void)

{
  DAT_200035ec = DAT_20000b02;
  DAT_200035ee = _DAT_20000b04;
  DAT_200035f0 = DAT_20000b06;
  if ((_DAT_20000b04 - 0xf < 0x3f2) && (0x31 < DAT_20000b06)) {
    DAT_200035f2 = 0;
    DAT_20000d16 = DAT_20000d16 & 0xf7ff;
  }
  else {
    DAT_200035f2 = 1;
    DAT_20000d16 = DAT_20000d16 | 0x800;
  }
  return;
}



/* =========================================================================
 * 0x08018212  adc_consistency_tick_1ms  [control]
 * size=178 bytes
 * ========================================================================= */

/* Compares 3 ADC/FOC signals, error 0x09 [high] */

void adc_consistency_tick_1ms(void)

{
  byte bVar1;
  int iVar2;
  byte bVar3;
  int iVar4;
  int iVar5;
  
  DAT_200035ea = DAT_20000cd4;
  g_bss_200035e4._0_2_ = DAT_20000018;
  g_bss_200035e4._2_2_ = DAT_2000001c;
  DAT_200035e8 = DAT_20000020;
  DAT_200035eb = DAT_20000a21;
  DAT_200035f4 = DAT_20000018 - DAT_2000001c;
  DAT_200035f6 = DAT_20000020 - DAT_2000001c;
  if (DAT_20000cd4 == '\0' && DAT_20000a21 == '\0') {
    iVar2 = (int)DAT_200035ee;
    iVar4 = (int)(short)(DAT_20000018 - DAT_2000001c);
    if (iVar4 <= iVar2) {
      iVar5 = (int)(short)(DAT_20000020 - DAT_2000001c);
      if (((iVar5 + iVar2 < 0 == SBORROW4(iVar5,-iVar2)) && (iVar5 <= iVar2)) &&
         (iVar4 + iVar2 < 0 == SBORROW4(iVar4,-iVar2))) {
        if (DAT_200035f8 == 0) {
          bVar3 = 0;
        }
        else {
          DAT_200035f8 = DAT_200035f8 - 1;
          bVar3 = DAT_200035f8;
        }
        goto LAB_08018296;
      }
    }
    if (DAT_200035f8 == 0xff) {
      bVar3 = 0xff;
    }
    else {
      DAT_200035f8 = DAT_200035f8 + 1;
      bVar3 = DAT_200035f8;
    }
  }
  else {
    bVar3 = DAT_200035f8;
    if (DAT_200035f9 == 0) {
      DAT_200035f8 = 0;
      bVar3 = DAT_200035f8;
    }
  }
LAB_08018296:
  if (bVar3 < DAT_200035f0) {
    if (bVar3 == 0) {
      bVar3 = 0;
      DAT_200035f9 = bVar3;
    }
    else {
      bVar3 = DAT_200035f9;
      if (DAT_200035f9 != 0) {
        bVar3 = 1;
      }
    }
  }
  else {
    bVar3 = 1;
    DAT_200035f9 = bVar3;
  }
  bVar1 = DAT_200035ec;
  if (DAT_200035ec != 0) {
    bVar1 = 1;
  }
  DAT_20000cd7 = bVar1 & bVar3;
  return;
}



/* =========================================================================
 * 0x0801842A  hal_gpio_config_all  [control]
 * size=930 bytes
 * ========================================================================= */

/* Configures all GPIO pins via HAL helper [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void hal_gpio_config_all(void)

{
  undefined2 local_14;
  undefined1 local_12;
  undefined1 local_11;
  
  local_14 = DAT_20000b88;
  local_11 = DAT_20000b8a;
  hal_gpio_config_apply(DAT_20000b84,&local_14);
  local_14 = DAT_20000b90;
  local_11 = DAT_20000b92;
  hal_gpio_config_apply(DAT_20000b8c,&local_14);
  local_14 = DAT_20000b98;
  local_11 = DAT_20000b9a;
  hal_gpio_config_apply(DAT_20000b94,&local_14);
  local_14 = DAT_20000ba0;
  local_11 = DAT_20000ba2;
  hal_gpio_config_apply(DAT_20000b9c,&local_14);
  local_14 = DAT_20000ba8;
  local_11 = DAT_20000baa;
  hal_gpio_config_apply(DAT_20000ba4,&local_14);
  local_14 = DAT_20000bb0;
  local_11 = DAT_20000bb2;
  hal_gpio_config_apply(DAT_20000bac,&local_14);
  local_14 = DAT_20000bb8;
  local_11 = DAT_20000bba;
  hal_gpio_config_apply(DAT_20000bb4,&local_14);
  local_14 = DAT_20000bc0;
  local_11 = DAT_20000bc2;
  hal_gpio_config_apply(DAT_20000bbc,&local_14);
  local_14 = DAT_20000bc8;
  local_11 = DAT_20000bca;
  hal_gpio_config_apply(DAT_20000bc4,&local_14);
  local_14 = DAT_20000c40;
  local_11 = DAT_20000c42;
  local_12 = 3;
  hal_gpio_config_apply(DAT_20000c3c,&local_14);
  local_11 = DAT_20000c4a;
  local_14 = DAT_20000c48;
  local_12 = 3;
  hal_gpio_output_write(DAT_20000c44,DAT_20000c48,DAT_20000c4b == '\0');
  hal_gpio_config_apply(DAT_20000c44,&local_14);
  local_11 = DAT_20000c52;
  local_14 = _DAT_20000c50;
  local_12 = 3;
  hal_gpio_output_write(DAT_20000c4c,_DAT_20000c50,DAT_20000c53 == '\0');
  hal_gpio_config_apply(DAT_20000c4c,&local_14);
  local_11 = DAT_20000c5a;
  local_14 = _DAT_20000c58;
  local_12 = 3;
  hal_gpio_output_write(DAT_20000c54,_DAT_20000c58,DAT_20000c5b == '\0');
  hal_gpio_config_apply(DAT_20000c54,&local_14);
  local_11 = DAT_20000c62;
  local_14 = DAT_20000c60;
  local_12 = 3;
  hal_gpio_output_write(DAT_20000c5c,DAT_20000c60,DAT_20000c63 == '\0');
  hal_gpio_config_apply(DAT_20000c5c,&local_14);
  local_14 = _DAT_20000c68;
  local_12 = 3;
  local_11 = DAT_20000c6a;
  hal_gpio_output_write(DAT_20000c64,_DAT_20000c68,DAT_20000c6b);
  hal_gpio_config_apply(DAT_20000c64,&local_14);
  local_11 = DAT_20000c72;
  local_12 = 3;
  local_14 = DAT_20000c70;
  hal_gpio_output_write(DAT_20000c6c,DAT_20000c70,DAT_20000c73 == '\0');
  hal_gpio_config_apply(DAT_20000c6c,&local_14);
  local_14 = DAT_20000bd0;
  local_11 = DAT_20000bd2;
  hal_gpio_config_apply(DAT_20000bcc,&local_14);
  local_14 = DAT_20000bd8;
  local_11 = DAT_20000bda;
  hal_gpio_config_apply(DAT_20000bd4,&local_14);
  local_14 = DAT_20000be0;
  local_11 = DAT_20000be2;
  hal_gpio_config_apply(DAT_20000bdc,&local_14);
  local_14 = DAT_20000be8;
  local_11 = DAT_20000bea;
  hal_gpio_config_apply(DAT_20000be4,&local_14);
  local_14 = DAT_20000bf0;
  local_11 = DAT_20000bf2;
  hal_gpio_config_apply(DAT_20000bec,&local_14);
  local_14 = DAT_20000bf8;
  local_11 = DAT_20000bfa;
  hal_gpio_config_apply(DAT_20000bf4,&local_14);
  local_14 = DAT_20000c00;
  local_11 = DAT_20000c02;
  hal_gpio_config_apply(DAT_20000bfc,&local_14);
  local_14 = DAT_20000c38;
  local_11 = DAT_20000c3a;
  hal_gpio_config_apply(DAT_20000c34,&local_14);
  local_14 = DAT_20000c08;
  local_11 = DAT_20000c0a;
  hal_gpio_config_apply(DAT_20000c04,&local_14);
  local_14 = DAT_20000c10;
  local_11 = DAT_20000c12;
  hal_gpio_config_apply(DAT_20000c0c,&local_14);
  local_14 = DAT_20000c18;
  local_11 = DAT_20000c1a;
  hal_gpio_config_apply(DAT_20000c14,&local_14);
  local_14 = DAT_20000c20;
  local_11 = DAT_20000c22;
  hal_gpio_config_apply(DAT_20000c1c,&local_14);
  local_14 = DAT_20000c28;
  local_11 = DAT_20000c2a;
  hal_gpio_config_apply(DAT_20000c24,&local_14);
  local_14 = DAT_20000c30;
  local_11 = DAT_20000c32;
  hal_gpio_config_apply(DAT_20000c2c,&local_14);
  return;
}



/* =========================================================================
 * 0x080187CC  cadence_sensor_init_state  [control]
 * size=102 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Initialize PAS cadence decoder state (min_rpm=6, GPIO quadrature baseline) */

void cadence_sensor_init_state(void)

{
  DAT_2000365e = 6;
  DAT_20003631 = DAT_20003630;
  DAT_20003632 = (&DAT_2000361a)[DAT_20003630];
  DAT_20003635 = DAT_20003634;
  DAT_2000367c = DAT_2000367a;
  DAT_20003676 = 0;
  _DAT_20003682 = 0;
  DAT_20003633 = DAT_20003632;
  g_cadence_ctx._0_1_ = hal_gpio_level_test(DAT_20000b9c,DAT_20000ba0);
  g_cadence_ctx._1_1_ = hal_gpio_level_test(DAT_20000ba4,DAT_20000ba8);
  return;
}



/* =========================================================================
 * 0x08018834  cadence_sensor_load_params  [control]
 * size=340 bytes
 * ========================================================================= */

/* Load PAS magnet count (72 -> 144 edges/rev), Gray-code LUT, filter & stop-delay params into
   g_cadence_ctx */

void cadence_sensor_load_params(void)

{
  char cVar1;
  ushort uVar2;
  int iVar3;
  int iVar4;
  short sVar5;
  uint uVar6;
  int iVar7;
  
  if (DAT_20000b24 == '\x02') {
    DAT_20003688 = 0;
    DAT_20000ca8 = 0;
    DAT_20003629 = 0;
    return;
  }
  iVar7 = (int)DAT_20000b69;
  DAT_20003617 = DAT_20000b6a;
  uVar6 = 0;
  DAT_20003616 = DAT_20000b69;
  DAT_20003618 = DAT_20000b6b;
  if (iVar7 < 4) {
    iVar4 = 0;
    iVar3 = iVar7;
    do {
      uVar6 = iVar3 + uVar6 & 0xff;
      if (iVar4 == 3) goto LAB_080188ac;
      iVar3 = (int)(&DAT_20003617)[iVar4];
      iVar4 = iVar4 + 1;
    } while (iVar3 < 4);
  }
  DAT_20003628 = 1;
  DAT_20000d16 = DAT_20000d16 | 0x1000;
LAB_080188ac:
  if (uVar6 != 6) {
    DAT_20003628 = 1;
    DAT_20000d16 = DAT_20000d16 | 0x1000;
  }
  (&DAT_2000361a)[iVar7] = 1;
  (&DAT_2000361a)[DAT_20003617] = 2;
  (&DAT_2000361a)[(char)DAT_20003618] = 3;
  cVar1 = DAT_20000b66;
  (&DAT_2000361a)[DAT_20003618._1_1_] = 4;
  DAT_2000361e = cVar1 << 1;
  DAT_2000362e = (undefined2)(36000 / DAT_2000361e);
  DAT_20003626 = (undefined2)(180000 / ((uint)DAT_2000365e * (uint)DAT_2000361e + 1));
  DAT_2000361f = 3;
  DAT_20003620 = 0x28;
  DAT_20003656 = 3;
  iVar7 = 0;
  DAT_2000365c = DAT_20003626;
  DAT_20003686 = DAT_2000362e;
  do {
    uVar2 = (ushort)(byte)(&DAT_20000b75)[iVar7];
    if (uVar2 == 0) {
      sVar5 = 0x15e;
    }
    else if (uVar2 < 9) {
      sVar5 = (8 - uVar2) * 0x32;
    }
    else {
      sVar5 = 0;
    }
    iVar3 = iVar7 + 1;
    (&DAT_20003660)[iVar7] = sVar5;
    iVar7 = iVar3;
  } while (iVar3 != 10);
  DAT_20003646 = DAT_20000b6e;
  DAT_20003629 = CONCAT11(DAT_20000b74,1);
  DAT_2000362c = DAT_20000b67;
  if (DAT_20000b67 == '\0') {
    DAT_2000362c = '\x01';
  }
  DAT_2000362b = DAT_20000b68;
  if (DAT_20000b68 == '\x01') {
    DAT_20003624 = DAT_20000b72 + 1;
  }
  else {
    DAT_20003624 = 100;
  }
  return;
}



/* =========================================================================
 * 0x0801898A  cadence_sensor_tick_1ms  [control]
 * size=782 bytes
 * ========================================================================= */

/* 1ms dual-GPIO quadrature PAS decoder: direction, forward_edge_count, cadence RPM, timeout,
   oscillation lockout */

void cadence_sensor_tick_1ms(void)

{
  ushort uVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  short sVar5;
  ushort uVar6;
  int iVar7;
  byte *pbVar8;
  bool bVar9;
  
  pbVar8 = (byte *)&g_cadence_ctx;
  if ((char)DAT_20003629 == '\0') {
    return;
  }
  g_cadence_ctx._3_1_ = DAT_200009fb;
  DAT_20003614 = DAT_200009f3;
  if (DAT_2000362c == '\x02') {
    g_cadence_ctx._0_1_ = hal_gpio_level_test(DAT_20000b9c,DAT_20000ba0);
    uVar2 = hal_gpio_level_test(DAT_20000ba4,DAT_20000ba8);
    g_cadence_ctx._1_1_ = (undefined1)uVar2;
  }
  else {
    uVar2 = (uint)DAT_20003683;
    pbVar8 = &DAT_20003682;
  }
  DAT_20003684 = *pbVar8;
  DAT_20003685 = (undefined1)uVar2;
  uVar2 = (uint)DAT_20003684 + uVar2 * 2 & 3;
  uVar1 = DAT_20003636 + 1;
  DAT_20003630 = (undefined1)uVar2;
  if (uVar2 == DAT_20003631) {
    DAT_20003638 = DAT_20003638 + 1;
    DAT_20003636 = uVar1;
    if (DAT_20003674 <= DAT_20003638) {
      DAT_20003638 = DAT_20003674;
      DAT_20003656 = DAT_2000361f;
      DAT_20003676 = 0x20;
      DAT_20003688 = 0;
      DAT_20003636 = 0;
      DAT_2000363a = 0;
      DAT_2000363e = 0;
      DAT_2000368c = 0;
      DAT_2000363c = '\0';
      iir_filter_reset(&DAT_20003644);
    }
    goto LAB_08018c0c;
  }
  DAT_20003688 = 1;
  DAT_20003638 = 0;
  DAT_20003632 = (&DAT_2000361a)[uVar2];
  DAT_20003634 = DAT_20003632 - DAT_20003633;
  if (DAT_20003634 < 0xfd) {
    if (DAT_20003634 == 1) {
LAB_08018a84:
      DAT_2000368a = '\x01';
      sVar5 = DAT_2000368c._2_2_ + 1;
      goto LAB_08018a92;
    }
    if (DAT_20003634 == 3) goto LAB_08018a8e;
LAB_08018be6:
    DAT_2000368a = DAT_2000363c;
  }
  else {
    if (DAT_20003634 != 0xff) {
      if (DAT_20003634 != 0xfd) goto LAB_08018be6;
      goto LAB_08018a84;
    }
LAB_08018a8e:
    DAT_2000368a = -1;
    sVar5 = 0;
LAB_08018a92:
    DAT_2000368c = CONCAT22(sVar5,(undefined2)DAT_2000368c);
  }
  DAT_20003633 = DAT_20003632;
  if ((DAT_2000368a == DAT_2000363c) && (DAT_20003689 != 1)) {
    uVar6 = (ushort)DAT_20003656;
    bVar9 = DAT_20003636 != -1;
    DAT_20003636 = uVar1;
    sVar5 = DAT_2000363a + 1;
    if ((bVar9) && (uVar6 <= (ushort)(DAT_2000363a + 1U))) {
      sVar5 = (short)(((ulonglong)((uint)DAT_20003686 * 5) / (ulonglong)uVar1) / 3);
      DAT_2000363e = CONCAT22(DAT_2000368a * sVar5,sVar5);
      DAT_2000363a = 0;
      DAT_20003636 = 0;
      sVar5 = DAT_2000363a;
    }
  }
  else {
    DAT_2000363e = 0;
    DAT_2000363a = 0;
    DAT_20003636 = 0;
    iir_filter_reset(&DAT_20003644);
    uVar6 = (ushort)DAT_20003656;
    sVar5 = DAT_2000363a;
  }
  DAT_2000363a = sVar5;
  DAT_20003644 = DAT_2000363e._2_2_;
  DAT_20003654 = uVar6 * 0x10 - 8;
  uVar2 = DAT_2000363e & 0xffff;
  iVar7 = (DAT_2000363e >> 4 & 0xfff) + 1;
  iVar4 = (uVar2 + 8 >> 4) + 1;
  DAT_20003657 = (undefined1)iVar7;
  DAT_20003658 = (undefined1)iVar4;
  uVar1 = (ushort)iVar7;
  if (uVar2 < DAT_20003654) {
    uVar1 = (ushort)iVar4;
  }
  if (uVar2 < DAT_20003620) {
    uVar1 = (ushort)DAT_2000361f;
  }
  DAT_20003656 = (byte)uVar1;
  DAT_20003686 = (uVar1 & 0xff) * DAT_2000362e;
  DAT_2000363c = DAT_2000368a;
  iir_filter_step(&DAT_20003644);
  uVar2 = 180000 / ((uint)DAT_2000361e * (DAT_2000363e & 0xffff) + 1);
  DAT_2000365c = (ushort)uVar2;
  uVar2 = uVar2 & 0xffff;
  if (uVar2 < 0x19) {
    DAT_2000365c = 0x19;
  }
  else if (DAT_20003626 < uVar2) {
    DAT_2000365c = DAT_20003626;
  }
  if (((int)(char)DAT_20003634 + (int)(char)DAT_20003635 == 0) || (DAT_2000368a == '\0')) {
    if ((0x1e < (ushort)(DAT_20003650 + 0xfU)) || (uVar2 = (uint)DAT_2000367a, uVar2 == 1)) {
      DAT_20003676 = DAT_20003676 + 2;
      uVar3 = (uint)DAT_20003678 + (uint)(DAT_2000361e >> 1);
      uVar2 = 1;
      DAT_2000367a = 1;
      if (uVar3 < DAT_20003676) {
        DAT_20003676 = (ushort)uVar3;
        goto LAB_08018bf4;
      }
    }
  }
  else {
    uVar2 = 0;
    DAT_2000367a = 0;
    if (DAT_20003676 == 0) {
      DAT_20003678 = 0;
LAB_08018bf4:
      DAT_20003689 = (byte)uVar2;
    }
    else {
      DAT_20003676 = DAT_20003676 - 1;
      uVar2 = 0;
    }
  }
  if (uVar2 - DAT_2000367c == 1) {
    DAT_20003678 = DAT_20003676 - 2;
  }
LAB_08018c0c:
  uVar2 = (DAT_20003650 * 100) / (int)(uint)DAT_20003624;
  DAT_20000ca8._0_2_ = (undefined2)uVar2;
  DAT_2000368c = CONCAT22(DAT_2000368c._2_2_,(undefined2)DAT_20000ca8);
  if (g_cadence_ctx._3_1_ == '\x01') {
    DAT_2000368c = uVar2 & 0xffff;
  }
  if ('\0' < (char)DAT_20003614) {
    DAT_20003674 = (&DAT_20003660)[DAT_20003614] + DAT_2000365c;
  }
  DAT_20000ca8._2_2_ = DAT_2000368c._2_2_;
  DAT_2000367c = DAT_2000367a;
  DAT_20003635 = DAT_20003634;
  DAT_20003631 = DAT_20003630;
  DAT_20000cb2 = DAT_20003626;
  DAT_20000cb0 = DAT_20003638;
  DAT_20000cae = DAT_2000365c;
  DAT_20000cad = DAT_20003629._1_1_ & DAT_20003689;
  DAT_20000cac = DAT_20003688;
  return;
}



/* =========================================================================
 * 0x08018DA4  foc_fault_clear_tick_100ms  [control]
 * size=86 bytes
 * ========================================================================= */

/* Clears transient FOC fault after ticks [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void foc_fault_clear_tick_100ms(void)

{
  if (((DAT_20000cee == '\x01') && ((short)DAT_20000cbc < 1)) && (DAT_200009fa == '\x01')) {
    if (0x13 < DAT_20000112) {
      _DAT_20000156 = 0;
      DAT_20000cee = 0;
      _DAT_20000110 = 0;
      return;
    }
    DAT_20000112 = DAT_20000112 + 1;
    return;
  }
  DAT_20000112 = 0;
  return;
}



/* =========================================================================
 * 0x08018F84  sub_08018f84  [control]
 * size=2 bytes
 * ========================================================================= */

void sub_08018f84(void)

{
  return;
}



/* =========================================================================
 * 0x08018F86  torque_adc_lut_load_params  [control]
 * size=266 bytes
 * ========================================================================= */

/* Selects torque ADC LUTs by type [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void torque_adc_lut_load_params(void)

{
  bool bVar1;
  bool bVar2;
  
  _DAT_2000369e = 0x170011;
  DAT_2000369c = DAT_20000b0c;
  DAT_200036a8 = rodata_0802b132;
  if (DAT_20000b0c == '\x02') {
    DAT_200036a8 = rodata_0802b18e;
  }
  DAT_200036a4 = rodata_0802b1ea;
  DAT_20000116 = _DAT_20000b12;
  DAT_20000126 = _DAT_20000b12;
  DAT_200036ba = _DAT_20000b1a - 0x32;
  DAT_200036ac = DAT_20000b0a;
  DAT_200036ae = _DAT_20000b08;
  DAT_200036b0 = DAT_20000b10;
  DAT_200036b2 = _DAT_20000b0e;
  DAT_20000118 = DAT_20000b14;
  DAT_20000128 = DAT_20000b14;
  DAT_200036b4 = _DAT_20000b16;
  DAT_200036b6 = DAT_20000b18;
  DAT_200036b8 = _DAT_20000b1a;
  g_data_20000164._0_2_ = DAT_20000b1c;
  g_data_20000164._2_2_ = _DAT_20000b1e;
  DAT_20000168 = DAT_20000b20;
  DAT_2000016a = DAT_20000b22;
  if ((((DAT_20000b0a >> 0xc == 0) && (_DAT_20000b08 <= DAT_20000b0a)) &&
      (_DAT_20000b0e <= DAT_20000b10)) && ((DAT_20000b1c < 0x3e81 && (7999 < DAT_20000b20)))) {
    bVar2 = DAT_20000b1c <= _DAT_20000b1e;
    bVar1 = _DAT_20000b1e == DAT_20000b1c;
    if (!bVar2 || bVar1) {
      bVar2 = _DAT_20000b1e <= DAT_20000b20;
      bVar1 = DAT_20000b20 == _DAT_20000b1e;
    }
    if (((!bVar2 || bVar1) && (_DAT_20000b16 < DAT_20000b18)) && (DAT_20000b18 < DAT_200036ba)) {
      DAT_20000d16 = DAT_20000d16 & 0xffbf;
      DAT_2000369c = DAT_20000b0c;
      _DAT_2000369e = 0x170011;
      DAT_200036a4 = rodata_0802b1ea;
      DAT_200036ac = DAT_20000b0a;
      DAT_200036ae = _DAT_20000b08;
      DAT_200036b0 = DAT_20000b10;
      DAT_200036b2 = _DAT_20000b0e;
      DAT_200036b4 = _DAT_20000b16;
      DAT_200036b6 = DAT_20000b18;
      DAT_200036b8 = _DAT_20000b1a;
      return;
    }
  }
  DAT_20000d16 = DAT_20000d16 | 0x40;
  return;
}



/* =========================================================================
 * 0x08019090  sub_08019090  [control]
 * size=36 bytes
 * ========================================================================= */

void sub_08019090(void)

{
  DAT_200036c4 = DAT_20000b4a;
  DAT_200036c8 = DAT_20000b4c;
  DAT_200036c6 = DAT_20000b4e;
  return;
}



/* =========================================================================
 * 0x080190B4  throttle_adc_state_tick  [control]
 * size=228 bytes
 * ========================================================================= */

/* Throttle ADC state machine (boot) [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void throttle_adc_state_tick(void)

{
  undefined1 uVar1;
  
  g_bss_200036c0._2_2_ = DAT_20000d04;
  uVar1 = (undefined1)g_bss_200036c0;
  switch((undefined1)g_bss_200036c0) {
  case 0:
    if ((DAT_200036dc == '\x01') && (DAT_200036c4 == '\x01')) {
      hal_gpio_output_write(DAT_20000c54,_DAT_20000c58,DAT_20000c5b == '\0');
      uVar1 = 1;
      g_bss_200036c0._0_1_ = uVar1;
    }
    else {
      hal_gpio_output_write(DAT_20000c54,_DAT_20000c58,DAT_20000c5b);
      DAT_200036d2 = DAT_200036dc == '\x01';
      uVar1 = 0xff;
      g_bss_200036c0._0_1_ = uVar1;
    }
    break;
  case 1:
    if (DAT_200036ca < 0x40) {
      DAT_200036ca = DAT_200036ca + 1;
      DAT_200036cc = DAT_200036cc + DAT_20000d04;
      uVar1 = 1;
    }
    else {
      DAT_200036ce = DAT_200036cc >> 6;
      DAT_200036cc = 0;
      DAT_200036ca = 0;
      hal_gpio_output_write(DAT_20000c54,_DAT_20000c58,DAT_20000c5b);
      uVar1 = 2;
      g_bss_200036c0._0_1_ = uVar1;
    }
    break;
  case 2:
    if (DAT_200036ca < 0x40) {
      DAT_200036ca = DAT_200036ca + 1;
      DAT_200036cc = DAT_200036cc + DAT_20000d04;
      uVar1 = 2;
    }
    else {
      DAT_200036d0 = DAT_200036cc >> 6;
      DAT_200036cc = 0;
      DAT_200036ca = 0;
      uVar1 = 3;
      g_bss_200036c0._0_1_ = uVar1;
    }
    break;
  case 3:
    if ((DAT_200036ce < DAT_200036c8) && (DAT_200036c6 < DAT_200036d0)) {
      DAT_200036d2 = 1;
    }
    else {
      DAT_200036d2 = 0;
    }
    uVar1 = 10;
    g_bss_200036c0._0_1_ = uVar1;
  }
  DAT_20000ce8 = uVar1;
  DAT_20000ce9 = DAT_200036d2;
  return;
}



/* =========================================================================
 * 0x0801919C  sub_0801919c  [control]
 * size=16 bytes
 * ========================================================================= */

void sub_0801919c(void)

{
  DAT_20003706 = 0;
  return;
}



/* =========================================================================
 * 0x080191AC  throttle_curve_load_params  [control]
 * size=282 bytes
 * ========================================================================= */

/* Loads throttle voltage curve params [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void throttle_curve_load_params(void)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  bool bVar12;
  bool bVar13;
  
  if (DAT_20000b24 - 2 < 3) {
    uVar10 = (uint)_DAT_20000b32;
    uVar8 = (uint)DAT_20000b34;
    uVar9 = (uint)DAT_20000b2a;
    DAT_200036e0 = DAT_20000b2e;
    DAT_200036de = DAT_20000b2a - 10;
    iVar1 = (int)(uVar8 - uVar10) / 7;
    uVar7 = (uint)DAT_20000b28;
    uVar6 = (uint)DAT_20000b26;
    uVar11 = (uint)DAT_20000b2c;
    DAT_200036e2 = DAT_20000b30;
    _DAT_200036dc = 1;
    DAT_200036e6 = DAT_20000b28;
    DAT_200036e4 = DAT_20000b26;
    DAT_200036ea = DAT_20000b2c;
    DAT_200036e8 = DAT_20000b2a;
    DAT_200036ee = _DAT_20000b32;
    DAT_200036f0 = DAT_20000b34;
    iVar4 = 0;
    do {
      uVar2 = (uint)(ushort)(&DAT_20000b36)[iVar4];
      uVar3 = uVar2;
      if (7 < uVar2) {
        uVar3 = 8;
      }
      if (uVar2 == 0) {
        uVar3 = 1;
      }
      iVar5 = iVar4 + 1;
      (&DAT_200036f2)[iVar4] = (short)(0xa000 / ((uVar8 + iVar1) - uVar3 * iVar1 & 0xffff));
      iVar4 = iVar5;
    } while (iVar5 != 10);
    if (uVar11 < uVar7) {
      bVar13 = uVar9 <= uVar11;
      bVar12 = uVar11 == uVar9;
      if (bVar13 && !bVar12) {
        bVar13 = uVar6 <= uVar9;
        bVar12 = uVar9 == uVar6;
      }
      if ((bVar13 && !bVar12) && (uVar10 < uVar8)) {
        _DAT_200036dc = _DAT_200036dc & 0xff;
        DAT_20000d16 = DAT_20000d16 & 0xff7f;
        DAT_200036ec = (short)(0x1000 / (int)(uVar11 - uVar9));
        return;
      }
    }
    DAT_200036ec = 0;
    _DAT_200036dc = CONCAT11(1,DAT_200036dc);
    DAT_20000d16 = DAT_20000d16 | 0x80;
  }
  else {
    _DAT_200036dc = 0;
    DAT_20000d08 = 0;
    _DAT_20000ce2 = 0;
    DAT_20000ce7 = 0;
    DAT_20000d16 = DAT_20000d16 & 0xff7f;
  }
  return;
}



/* =========================================================================
 * 0x080192C8  throttle_proc_tick_10ms  [control]
 * size=526 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* 10ms throttle voltage state machine and output ramp */

void throttle_proc_tick_10ms(void)

{
  short sVar1;
  ushort uVar2;
  ushort uVar3;
  
  DAT_200036d8 = DAT_20000d04;
  DAT_200036da = DAT_200009f3;
  g_bss_200036d4._0_2_ = CONCAT11(DAT_200009f1 & DAT_200036e2,DAT_200009f0);
  g_bss_200036d4._2_1_ = DAT_200009f7;
  if (DAT_200009f0 == '\x01' || (DAT_200009f1 & DAT_200036e2) == 1) {
    _DAT_20003708 = _DAT_20003708 & 0xffff;
    g_bss_200036d4._0_2_ = 0;
    if (DAT_20003706 == '\x04') {
      DAT_20003706 = '\x05';
    }
  }
  if ((char)DAT_200009f3 < '\x01') {
    DAT_20003718 = 0;
  }
  else {
    DAT_20003718 = (&DAT_200036f2)[DAT_200009f3];
  }
  switch(DAT_20003706) {
  case '\0':
    _DAT_20003708 = 0;
    DAT_2000370c = 0;
    DAT_20003721 = 0;
    DAT_2000371f = 0;
    DAT_20003706 = '\x01';
    goto LAB_08019438;
  case '\x01':
    if (DAT_200036e8 < DAT_20000d04) {
      if ((_DAT_20003708 & 0xffff) < (uint)DAT_200036e0) {
        sVar1 = 10;
LAB_080193b2:
        _DAT_20003708 = CONCAT22(DAT_2000370a,_DAT_20003708 + sVar1);
      }
      else {
        _DAT_20003708 = CONCAT22(DAT_2000370a,DAT_200036e0);
        DAT_2000371f = 1;
      }
    }
    else {
      if ((_DAT_20003708 & 0xffff) != 0) {
        sVar1 = -10;
        goto LAB_080193b2;
      }
      DAT_2000371f = 0;
      DAT_20003706 = '\x02';
    }
    break;
  case '\x02':
    if (DAT_200036e6 < DAT_20000d04) {
      DAT_20003706 = '\x03';
    }
    else if (DAT_200036e8 < DAT_20000d04) {
      DAT_20003706 = '\x04';
      DAT_2000370e = 10;
      DAT_2000371e = 1;
    }
    break;
  case '\x03':
    if (DAT_200036e8 < DAT_20000d04) {
      if (DAT_2000370c < 0x19) {
        DAT_2000370c = DAT_2000370c + 1;
      }
      else {
        DAT_2000371a = 0;
        DAT_20003721 = 1;
      }
      goto LAB_08019438;
    }
    DAT_20003721 = 0;
    DAT_2000370c = 0;
    goto LAB_080193de;
  case '\x04':
    if (DAT_200036e6 < DAT_20000d04) {
      DAT_20003706 = '\x03';
      goto LAB_08019438;
    }
    if (DAT_200036e8 <= DAT_20000d04) {
      if (DAT_20000d04 < DAT_200036ea) {
        DAT_20003710 = DAT_20000d04 - DAT_200036e8;
        sVar1 = DAT_200036ec * DAT_20003710;
      }
      else {
        sVar1 = 0x1000;
      }
      DAT_2000371a = CONCAT22(sVar1,(short)DAT_2000371a);
      goto LAB_08019438;
    }
LAB_080193de:
    DAT_20003706 = '\x02';
    goto LAB_08019438;
  case '\x05':
    if (DAT_200036de < DAT_20000d04) {
      uVar3 = DAT_2000370a + 10;
      _DAT_20003708 = CONCAT22(uVar3,_DAT_20003708);
      if (DAT_200036e0 < uVar3) {
        _DAT_20003708 = CONCAT22(DAT_200036e0,_DAT_20003708);
        DAT_20003720 = 1;
      }
    }
    else if (DAT_2000370a == 0) {
      DAT_20003706 = '\x02';
      DAT_20003720 = 0;
    }
    else {
      _DAT_20003708 = CONCAT22(DAT_2000370a + -10,_DAT_20003708);
    }
    break;
  default:
    DAT_20003706 = '\0';
    goto LAB_08019438;
  }
  DAT_2000371a = 0;
LAB_08019438:
  if (DAT_2000370e == 0) {
    DAT_2000371e = 0;
  }
  else {
    DAT_2000370e = DAT_2000370e + -1;
  }
  uVar2 = DAT_2000371a._2_2_ * 10;
  DAT_20003714 = (uint)uVar2 - (DAT_2000371a & 0xffff);
  uVar3 = uVar2;
  if (DAT_20003718 < DAT_20003714) {
    uVar3 = (short)DAT_2000371a + DAT_20003718;
  }
  DAT_2000371a = CONCAT22(uVar2,uVar3);
  if ((DAT_200036dc == '\x01') && (DAT_20000ce9 == '\x01')) {
    DAT_20000d08 = uVar3 / 10;
    DAT_20000ce7 = DAT_2000371e;
    _DAT_20000ce2 = CONCAT11(DAT_20003721,DAT_2000371f);
    DAT_20000ce3._1_1_ = DAT_20003720;
  }
  else {
    DAT_20000ce3._1_1_ = 0;
    DAT_20000d08 = 0;
    _DAT_20000ce2 = 0;
    DAT_20000ce7 = 0;
  }
  if (DAT_200009f7 == '\x01' && DAT_200009f3 == 9) {
    DAT_20000d08 = 0x1000;
  }
  return;
}



/* =========================================================================
 * 0x0801979E  sub_0801979e  [control]
 * size=82 bytes
 * ========================================================================= */

void sub_0801979e(void)

{
  DAT_20003728 = DAT_20000b62;
  DAT_2000372a = DAT_20000b64;
  if (DAT_20000b62 != '\x01') {
    return;
  }
  tim3_pwm_input_init();
  if (DAT_2000372a < 0xce5) {
    DAT_20000d16 = DAT_20000d16 & 0xdfff;
  }
  else {
    DAT_20000d16 = DAT_20000d16 | 0x2000;
  }
  DAT_2000372c = DAT_2000372a >= 0xce5;
  return;
}



/* =========================================================================
 * 0x08019DA0  sub_08019da0  [control]
 * size=80 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_08019da0(void)

{
  DAT_20003a60 = 0;
  DAT_2000379a = hal_gpio_level_test(DAT_20000bac,DAT_20000bb0);
  DAT_20003822 = DAT_2000379a;
  DAT_20003825 = DAT_2000379a;
  DAT_20003838 = 0x10000;
  DAT_2000383e = 0x10000;
  _DAT_20003823 = 0;
  DAT_20003828 = 0;
  DAT_20003830 = 0;
  DAT_20003842 = 0x20002;
  return;
}



/* =========================================================================
 * 0x08019DF0  speed_sensor_load_params  [control]
 * size=546 bytes
 * ========================================================================= */

/* Loads wheel/cadence speed params [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void speed_sensor_load_params(void)

{
  uint uVar1;
  uint uVar2;
  
  uVar2 = (uint)DAT_20000cb6;
  DAT_200037c4 = DAT_20000cb6 * 0xfa;
  DAT_200037c0 = (char)(DAT_20000cb6 >> 1) + -1;
  DAT_2000379e = DAT_20000b50 << 1;
  DAT_200037c6 = 0x100;
  uVar1 = (uVar2 * 30000) / (uint)DAT_2000379e;
  DAT_200037c8 = uVar2 * 0x9c4;
  DAT_200037b9 = DAT_20000b51;
  DAT_200037ba = DAT_20000b50;
  DAT_200037bc = DAT_20000b52;
  DAT_200037be = DAT_20000b54;
  if (uVar1 < DAT_200037c8) {
    DAT_200037cc = 2;
    DAT_200037c8 = uVar1;
  }
  else {
    DAT_200037cc = (undefined4)
                   (((ulonglong)(uVar2 * 60000) / (ulonglong)(uint)DAT_2000379e) /
                   (ulonglong)DAT_200037c8);
  }
  DAT_20003a4e = 0xd27ae;
  DAT_2000379c = 0;
  DAT_200037ae = DAT_20000b58;
  DAT_200037b0 = _DAT_20000b5e * 10;
  DAT_200037b2 = DAT_20000b60 * 10;
  DAT_200037a2 = (ushort)(DAT_2000379e | 1);
  DAT_2000379d = DAT_20000b50;
  DAT_200037aa = (ushort)DAT_20000ac7;
  uVar1 = ((uint)DAT_20000b52 * 0x168) / (uint)DAT_20000b56;
  DAT_200037a0 = DAT_20000b52;
  DAT_2000379f = DAT_20000b51;
  DAT_200037ac = DAT_20000b54;
  DAT_200037b4 = _DAT_20000b5a;
  DAT_200037b6 = DAT_20000b5c;
  DAT_200037a4 = DAT_20000b56;
  DAT_200037a6 = (undefined2)uVar1;
  DAT_200037c1 = DAT_200037c0;
  DAT_200037c2 = DAT_2000379e;
  if (DAT_20000b51 == '\x01') {
    DAT_200037a6 = (undefined2)(((uVar1 & 0xffff) * 100) / (uint)DAT_20000b5c);
    DAT_200037a8 = (ushort)(((uint)DAT_20000b56 * (uint)DAT_20000b5c) / (uint)_DAT_20000b5a);
    DAT_20003806 = ram0x20000aa0;
    DAT_200037ec = 15000;
    g_bss_20003790._1_1_ = hal_gpio_level_test(DAT_20000bac,DAT_20000bb0);
    g_bss_20003790._0_1_ = sub_08016d56();
  }
  else {
    DAT_200037a8 = DAT_20000b56;
    DAT_20003806 = ram0x20000aa0;
    DAT_200037ec = 15000;
    g_bss_20003790._0_1_ = sub_08016d82();
  }
  DAT_200037d8 = (undefined1)g_bss_20003790;
  DAT_200037d9 = g_bss_20003790._1_1_;
  if ((DAT_200037a0 == 0) || (DAT_200037ac == 0)) {
    DAT_200037b8 = 1;
    DAT_20000d16 = DAT_20000d16 | 0x200;
  }
  else {
    DAT_200037b8 = 0;
    DAT_20000d16 = DAT_20000d16 & 0xfdff;
  }
  DAT_20003a64 = *DAT_20000d6c;
  DAT_20003a6c = DAT_20000d70;
  DAT_20003a70 = DAT_20000d80;
  DAT_20003a74 = DAT_20000d84;
  DAT_20003a78 = DAT_20000d88;
  DAT_20003a7c = DAT_20000d8c;
  DAT_20003a80 = DAT_20000d74;
  DAT_20003a84 = DAT_20000d78;
  DAT_20003a88 = DAT_20000d7c;
  DAT_20003a8c = DAT_20000d90;
  DAT_20003a90 = DAT_20000d94;
  DAT_20003a94 = DAT_20000d98;
  DAT_20003a98 = DAT_20000d9c;
  DAT_20003a9c = DAT_20000da0;
  DAT_20003aa0 = DAT_20000da4;
  DAT_20003aa4 = DAT_20000da8;
  DAT_20003aa8 = DAT_20000dac;
  DAT_20003aac = DAT_20000db0;
  DAT_20003ab0 = DAT_20000db4;
  DAT_20003ab4 = DAT_20000db8;
  DAT_20003ab8 = DAT_20000dbc;
  return;
}



/* =========================================================================
 * 0x0801A014  speed_calc_tick_1ms  [control]
 * size=1214 bytes
 * ========================================================================= */

/* Wheel speed + rider power estimator [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void speed_calc_tick_1ms(void)

{
  byte bVar1;
  short *psVar2;
  char cVar3;
  ushort uVar4;
  char cVar5;
  int *piVar6;
  uint *puVar7;
  undefined4 *puVar8;
  undefined4 *puVar9;
  uint uVar10;
  int iVar11;
  int iVar12;
  int *piVar13;
  undefined2 *puVar14;
  short sVar15;
  int *piVar16;
  ushort *puVar17;
  uint uVar18;
  int iVar19;
  bool bVar20;
  
  if (DAT_2000379f == '\x01') {
    g_bss_20003790._1_1_ = hal_gpio_level_test(DAT_20000bac,DAT_20000bb0);
    if (DAT_2000379d < 7) {
      uVar10 = speed_pulse_debounce();
    }
    else {
      uVar10 = hal_gpio_level_test(DAT_20000bac,DAT_20000bb0);
    }
  }
  else {
    uVar10 = speed_timeout_check();
  }
  piVar6 = DAT_20003a70;
  bVar1 = DAT_200009f3;
  g_bss_20003790._0_1_ = (byte)uVar10;
  DAT_20003796 = DAT_200009f3;
  DAT_20003798 = (short)DAT_20000cbc;
  g_bss_20003790._2_1_ = DAT_200009f2;
  g_bss_20003790._3_1_ = DAT_20000cd4;
  DAT_20003794 = *DAT_20000a00;
  DAT_20003795 = DAT_200009f9;
  puVar17 = &DAT_200037a8;
  if (DAT_20000cd4 != '\x01') {
    puVar17 = &DAT_200037a4;
  }
  if (DAT_200009f2 == '\x01') {
    puVar17 = &DAT_200037a8;
  }
  DAT_200037ea = *puVar17;
  if (g_bss_20003790._1_1_ == DAT_200037d9) {
    if (DAT_200037da == '\x01') goto LAB_0801a0ea;
    DAT_200037e2 = 0;
  }
  else {
    DAT_200037d9 = g_bss_20003790._1_1_;
    if (DAT_200037da == '\x01') {
      sVar15 = DAT_200037e2 + 1;
      if (g_bss_20003790._1_1_ != DAT_2000379c) {
        _DAT_200037e4 = CONCAT22(DAT_200037e6,DAT_200037e2 + 1);
        DAT_200037db = '\x01';
        sVar15 = DAT_200037e8;
      }
      DAT_200037e8 = sVar15;
      DAT_200037e2 = 0;
    }
    else {
      DAT_200037da = '\x01';
    }
LAB_0801a0ea:
    DAT_200037e2 = DAT_200037e2 + 1;
  }
  if (DAT_200037db == '\x01') {
    uVar18 = _DAT_200037e4 & 0xffff;
    bVar20 = 200 < uVar18;
    if (bVar20) {
      uVar18 = 200;
    }
    if (bVar20) {
      _DAT_200037e4 = CONCAT22(DAT_200037e6,(short)uVar18);
    }
    if (((DAT_200037f6 != 0) && ((ushort)(DAT_200037f2 + 9U) < 0x13)) && (DAT_200037dc == 1)) {
      DAT_200037ec = (short)((_DAT_200037e4 >> 0x10) + uVar18 >> 1) * DAT_200037f6;
    }
    _DAT_200037e4 = CONCAT22((short)uVar18,DAT_200037e4);
    DAT_200037f8 = (ushort)(DAT_200037ec / uVar18);
    _DAT_200037ee = CONCAT22(DAT_200037f0,DAT_200037f8);
    DAT_200037db = '\0';
  }
  if (uVar10 == DAT_200037d8) {
    if (DAT_20003a5d == '\x01') goto LAB_0801a18c;
    DAT_200037e0 = 0;
  }
  else {
    DAT_200037dc = DAT_200037dc + 1;
    DAT_20003a5d = '\x01';
    DAT_200037d8 = (byte)g_bss_20003790;
    if (DAT_200037de != -1) {
      DAT_200037de = DAT_200037de + 1;
    }
LAB_0801a18c:
    DAT_200037e0 = DAT_200037e0 + 1;
  }
  if ((DAT_200037dc < DAT_200037a2) || (DAT_2000379e == '\0')) {
    if (DAT_200037ea <= DAT_200037e0) {
      DAT_200037dc = 0;
      DAT_200037de = 0;
      _DAT_200037f4 = 0;
      _DAT_200037e4 = 0;
      DAT_200037e8 = 0;
      _DAT_200037ee = 0;
      DAT_200037f8 = 0;
      DAT_200037da = '\0';
      DAT_20003a5d = '\0';
    }
  }
  else {
    sVar15 = (short)(600000 / DAT_200037e0);
    DAT_200037f2 = sVar15 - DAT_200037f4;
    _DAT_200037ee = CONCAT22(sVar15,DAT_200037ee);
    if (DAT_200037b0 < DAT_200037f2) {
      _DAT_200037ee = CONCAT22(DAT_200037f4,DAT_200037ee);
      sVar15 = DAT_200037f4;
    }
    else {
      DAT_200037f4 = sVar15;
      if (DAT_200037b2 < DAT_200037f2) {
        DAT_200037f4 = DAT_200037f6 + DAT_200037b2;
      }
    }
    _DAT_200037f4 = CONCAT22(DAT_200037f4,sVar15);
    DAT_200037fe = DAT_200037fe + DAT_200037a0;
    if (10000 < DAT_200037fe) {
      DAT_20003a60 = DAT_20003a60 + 1;
      DAT_20003a64 = DAT_20003a64 + 1;
      *DAT_20003a6c = *DAT_20003a6c + 1;
      piVar13 = DAT_20003a88;
      *piVar6 = *piVar6 + 1;
      *piVar13 = *piVar13 + 1;
      iVar11 = DAT_20003aa4;
      DAT_200037fe = DAT_200037fe + 0xd8f0;
      if ((char)bVar1 < '\x01') {
        piVar13 = DAT_20003aa8;
        piVar16 = DAT_20003a90;
        if (bVar1 != 0) {
          piVar13 = DAT_20003ab8;
          piVar16 = DAT_20003a94;
        }
        *piVar16 = *piVar16 + 1;
      }
      else {
        iVar12 = (uint)bVar1 * 4 + -4;
        *(int *)(DAT_20003a8c + iVar12) = *(int *)(DAT_20003a8c + iVar12) + 1;
        piVar13 = (int *)(iVar12 + iVar11);
      }
      puVar7 = DAT_20003a7c;
      *piVar13 = *piVar13 + 1;
      if ((*puVar7 == 0) || (*piVar6 == 0)) {
        DAT_20003818 = 0;
      }
      else {
        uVar10 = (uint)(*piVar6 * 0xe10) / *puVar7;
        DAT_20003818 = (ushort)uVar10;
        if ((uint)*DAT_20003a74 < (uVar10 & 0xffff)) {
          *DAT_20003a78 = *DAT_20003a74;
          goto LAB_0801a2f0;
        }
      }
      *DAT_20003a78 = DAT_20003818;
    }
LAB_0801a2f0:
    DAT_200037dc = 1;
    DAT_200037e0 = 0;
  }
  iVar11 = (uint)DAT_200037a0 * 6;
  DAT_20003800 = (undefined2)((iVar11 * DAT_20003798) / (int)((uint)DAT_200037ac * 10));
  DAT_200037fa = (ushort)((iVar11 * (_DAT_200037f4 >> 0x10)) / 10000);
  DAT_200037fc = (undefined2)(((uint)DAT_200037f8 * iVar11) / 10000);
  DAT_20003804 = DAT_20003800;
  iir_filter_step(&DAT_20003804);
  puVar17 = DAT_20003a74;
  uVar10 = (int)DAT_20003810 >> 0xf;
  uVar10 = (int)DAT_20003810 + uVar10 ^ uVar10;
  DAT_20003814 = DAT_20003810;
  DAT_20003816 = (ushort)uVar10;
  DAT_20003a5e = DAT_20003816;
  if ((uVar10 & 0xffff) < (uint)DAT_200037fa) {
    DAT_20003a5e = DAT_200037fa;
  }
  if (*DAT_20003a74 < DAT_20003a5e) {
    *DAT_20003a74 = DAT_20003a5e;
  }
  puVar8 = DAT_20003a80;
  puVar7 = DAT_20003a7c;
  piVar6 = DAT_20003a70;
  cVar5 = DAT_2000381a;
  cVar3 = DAT_20003795;
  if (DAT_200037a6 < DAT_20003816) {
    bVar20 = DAT_200037ea <= DAT_2000381c;
    if (bVar20) {
      DAT_2000381a = '\x01';
    }
    else {
      DAT_2000381c = DAT_2000381c + 1;
    }
    if ((((bVar20 || cVar5 == '\x01') && (DAT_200037de == 0)) && (DAT_2000379e != '\0')) &&
       (DAT_20003828 == 0)) {
      DAT_20003a5c = 1;
      goto LAB_0801a3e0;
    }
  }
  else {
    DAT_2000381c = 0;
    DAT_2000381a = '\0';
  }
  if (DAT_200037de != 0) {
    DAT_20003a5c = 0;
  }
LAB_0801a3e0:
  if ((DAT_20003794 == '\0') || (DAT_20003795 == -0x5b)) {
    DAT_20003a60 = 0;
    *DAT_20003a78 = 0;
    *puVar17 = 0;
    puVar9 = DAT_20003a84;
    *piVar6 = 0;
    *puVar7 = 0;
    *puVar8 = 0;
    *puVar9 = 0;
    puVar8 = DAT_20003aa0;
    iVar19 = 0;
    *DAT_20003a9c = 0;
    *puVar8 = 0;
    iVar12 = DAT_20003a98;
    iVar11 = DAT_20003a8c;
    do {
      *(undefined4 *)(iVar11 + iVar19 * 4) = 0;
      *(undefined4 *)(iVar12 + iVar19 * 4) = 0;
      piVar6 = DAT_20003ab8;
      iVar19 = iVar19 + 1;
    } while (iVar19 != 9);
    if (cVar3 == -0x5b) {
      *DAT_20003ab4 = 0;
      *piVar6 = 0;
      iVar12 = DAT_20003ab0;
      iVar11 = DAT_20003aa4;
      piVar6 = DAT_20003a94;
      *DAT_20003aa8 = 0;
      *piVar6 = 0;
      iVar19 = 0;
      DAT_200009f9 = '\0';
      do {
        *(undefined4 *)(iVar11 + iVar19 * 4) = 0;
        *(undefined4 *)(iVar12 + iVar19 * 4) = 0;
        iVar19 = iVar19 + 1;
      } while (iVar19 != 9);
    }
  }
  iVar11 = DAT_20003a64;
  bVar1 = DAT_2000379d;
  psVar2 = DAT_20000c78;
  puVar14 = &DAT_200037fa;
  if (6 < DAT_2000379d) {
    puVar14 = &DAT_20003a6a;
  }
  *DAT_20000c7c = *puVar14;
  *psVar2 = DAT_20003a60;
  _DAT_20000cc4 = DAT_20003a5e;
  uVar4 = DAT_200037f6;
  DAT_20000cec = DAT_20003a5c;
  *DAT_20000d6c = iVar11;
  DAT_20000cca = DAT_20003816;
  DAT_20000cc6 = DAT_20003a6a;
  if (bVar1 < 7) {
    DAT_20000cc6 = DAT_200037fa;
  }
  DAT_20000cc8 = DAT_200037fa;
  DAT_20000ccc = uVar4 / 10;
  return;
}



/* =========================================================================
 * 0x0801A4D4  foc_vector_magnitude  [control]
 * size=74 bytes
 * ========================================================================= */

/* Vector magnitude via sqrt approx [med] */

void foc_vector_magnitude(short *param_1)

{
  int iVar1;
  int iVar2;
  byte bVar3;
  uint uVar4;
  
  uVar4 = (int)param_1[1] * (int)param_1[1] + (int)*param_1 * (int)*param_1;
  *(uint *)(param_1 + 2) = uVar4;
  if (uVar4 == 0) {
    iVar2 = 0;
  }
  else {
    bVar3 = 0;
    iVar1 = 0x2000;
    if (uVar4 < 0x200001) {
      iVar1 = 0x80;
    }
    do {
      bVar3 = bVar3 + 1;
      iVar2 = (int)uVar4 / iVar1 + iVar1 >> 1;
      if (iVar1 == iVar2) {
        bVar3 = 6;
      }
      iVar1 = iVar2;
    } while (bVar3 < 6);
  }
  param_1[4] = (short)iVar2;
  return;
}



/* =========================================================================
 * 0x0801A600  sub_0801a600  [control]
 * size=8 bytes
 * ========================================================================= */

void sub_0801a600(int param_1)

{
  *(undefined4 *)(param_1 + 0x1c) = 0;
  *(undefined2 *)(param_1 + 0x24) = 0;
  return;
}



/* =========================================================================
 * 0x0801A608  foc_pi_step_b  [control]
 * size=124 bytes
 * ========================================================================= */

/* FOC PI step variant (clamped integral) [med] */

void foc_pi_step_b(short *param_1)

{
  short sVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  
  sVar1 = *param_1 - param_1[1];
  param_1[10] = sVar1;
  uVar2 = *(uint *)(param_1 + 4);
  uVar6 = (int)param_1[2] * (int)sVar1;
  *(uint *)(param_1 + 0xc) = uVar6;
  uVar3 = uVar2;
  if ((uVar6 - uVar2 != 0 && (int)uVar2 <= (int)uVar6) ||
     (uVar3 = *(uint *)(param_1 + 6), (int)uVar6 < (int)uVar3)) {
    *(uint *)(param_1 + 0xc) = uVar3;
    uVar6 = uVar3;
  }
  uVar3 = (int)param_1[3] * (int)sVar1 + *(int *)(param_1 + 0xe);
  *(uint *)(param_1 + 0xe) = uVar3;
  uVar4 = uVar2;
  if (((int)uVar2 < (int)uVar3) || (uVar4 = *(uint *)(param_1 + 6), (int)uVar3 < (int)uVar4)) {
    *(uint *)(param_1 + 0xe) = uVar4;
    uVar3 = uVar4;
  }
  uVar3 = uVar3 + uVar6;
  *(uint *)(param_1 + 0x10) = uVar3;
  if (((int)uVar2 < (int)uVar3) || (uVar2 = *(uint *)(param_1 + 6), (int)uVar3 < (int)uVar2)) {
    *(uint *)(param_1 + 0x10) = uVar2;
    uVar3 = uVar2;
  }
  param_1[0x12] = (short)(uVar3 >> 0xe);
  iVar5 = (int)(uVar3 << 2) >> 0x10;
  sVar1 = param_1[8];
  if ((iVar5 <= sVar1) && (sVar1 = param_1[9], sVar1 <= iVar5)) {
    return;
  }
  param_1[0x12] = sVar1;
  return;
}



/* =========================================================================
 * 0x0801A684  sub_0801a684  [control]
 * size=8 bytes
 * ========================================================================= */

void sub_0801a684(int param_1)

{
  *(undefined4 *)(param_1 + 0x24) = 0;
  *(undefined2 *)(param_1 + 0x2c) = 0;
  return;
}



/* =========================================================================
 * 0x0801A68C  foc_pi_step_c  [control]
 * size=142 bytes
 * ========================================================================= */

/* FOC PI step variant C [med] */

void foc_pi_step_c(short *param_1)

{
  short sVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  
  uVar6 = (int)*param_1 * (int)param_1[4];
  uVar2 = *(uint *)(param_1 + 8);
  *(uint *)(param_1 + 0x10) = uVar6;
  uVar3 = uVar2;
  if ((uVar6 - uVar2 != 0 && (int)uVar2 <= (int)uVar6) ||
     (uVar3 = *(uint *)(param_1 + 10), (int)uVar6 < (int)uVar3)) {
    *(uint *)(param_1 + 0x10) = uVar3;
    uVar6 = uVar3;
  }
  sVar1 = (short)((uint)((int)param_1[6] * (int)param_1[1]) >> 8);
  param_1[0xf] = sVar1;
  sVar1 = *param_1 - sVar1;
  uVar3 = (int)sVar1 * (int)param_1[2] + *(int *)(param_1 + 0x12);
  param_1[0xe] = sVar1;
  *(uint *)(param_1 + 0x12) = uVar3;
  uVar4 = uVar2;
  if (((int)uVar2 < (int)uVar3) || (uVar4 = *(uint *)(param_1 + 10), (int)uVar3 < (int)uVar4)) {
    *(uint *)(param_1 + 0x12) = uVar4;
    uVar3 = uVar4;
  }
  uVar3 = uVar3 + uVar6;
  *(uint *)(param_1 + 0x14) = uVar3;
  if (((int)uVar2 < (int)uVar3) || (uVar2 = *(uint *)(param_1 + 10), (int)uVar3 < (int)uVar2)) {
    *(uint *)(param_1 + 0x14) = uVar2;
    uVar3 = uVar2;
  }
  param_1[0x16] = (short)(uVar3 >> 0xe);
  iVar5 = (int)(uVar3 << 2) >> 0x10;
  sVar1 = param_1[0xc];
  if ((iVar5 <= sVar1) && (sVar1 = param_1[0xd], sVar1 <= iVar5)) {
    return;
  }
  param_1[0x16] = sVar1;
  return;
}



/* =========================================================================
 * 0x0801A71C  crc16_calc  [control]
 * size=36 bytes
 * ========================================================================= */

/* CRC16 (poly 0xA001, MODBUS) calculator [high] */

uint crc16_calc(uint param_1,uint param_2)

{
  uint uVar1;
  uint uVar2;
  bool bVar3;
  
  param_2 = param_2 ^ param_1;
  uVar2 = 0;
  do {
    uVar1 = param_2 >> 1 ^ 0xa001;
    if ((param_2 & 1) == 0) {
      uVar1 = param_2 >> 1;
    }
    param_2 = uVar1;
    bVar3 = uVar2 < 7;
    uVar2 = uVar2 + 1;
  } while (bVar3);
  return param_2 & 0xffff;
}



/* =========================================================================
 * 0x0801A740  iir_filter_reset  [control]
 * size=10 bytes
 * ========================================================================= */

/* Zero fixed-point 1st-order IIR filter state */

void iir_filter_reset(undefined2 *param_1)

{
  *param_1 = 0;
  *(undefined4 *)(param_1 + 4) = 0;
  param_1[6] = 0;
  return;
}



/* =========================================================================
 * 0x0801A74A  iir_filter_step  [control]
 * size=46 bytes
 * ========================================================================= */

/* Fixed-point 1st-order IIR filter step: acc += ((in - out) * alpha) >> shift; out = acc >> (14 -
   shift) */

void iir_filter_step(short *param_1)

{
  int iVar1;
  
  iVar1 = (((int)*param_1 - (int)param_1[6]) * (int)param_1[1] >> ((ushort)param_1[2] & 0xff)) +
          *(int *)(param_1 + 4);
  *(int *)(param_1 + 4) = iVar1;
  param_1[6] = (short)(iVar1 >> (0xeU - (int)param_1[2] & 0xff));
  return;
}



/* =========================================================================
 * 0x0801A778  iir_filter_reset_inline  [control]
 * size=10 bytes
 * ========================================================================= */

/* Resets IIR filter state [high] */

void iir_filter_reset_inline(int param_1)

{
  *(undefined4 *)(param_1 + 0x20) = 0;
  *(undefined4 *)(param_1 + 0x24) = 0;
  *(undefined2 *)(param_1 + 0x28) = 0;
  return;
}



/* =========================================================================
 * 0x0801A782  foc_pi_step_d  [control]
 * size=128 bytes
 * ========================================================================= */

/* FOC PI step variant D [med] */

void foc_pi_step_d(short *param_1)

{
  short sVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  
  sVar1 = *param_1 - param_1[1];
  uVar6 = (int)param_1[3] * (int)sVar1 + *(int *)(param_1 + 0x10);
  uVar2 = *(uint *)(param_1 + 6);
  param_1[0xc] = sVar1;
  *(uint *)(param_1 + 0x10) = uVar6;
  uVar3 = uVar2;
  if (((int)uVar2 < (int)uVar6) || (uVar3 = *(uint *)(param_1 + 8), (int)uVar6 < (int)uVar3)) {
    *(uint *)(param_1 + 0x10) = uVar3;
    uVar6 = uVar3;
  }
  param_1[0xc] = sVar1 - param_1[4];
  uVar3 = (int)(short)(sVar1 - param_1[4]) * (int)param_1[2];
  *(uint *)(param_1 + 0xe) = uVar3;
  uVar4 = uVar2;
  if ((uVar3 - uVar2 != 0 && (int)uVar2 <= (int)uVar3) ||
     (uVar4 = *(uint *)(param_1 + 8), (int)uVar3 < (int)uVar4)) {
    *(uint *)(param_1 + 0xe) = uVar4;
    uVar3 = uVar4;
  }
  uVar3 = uVar3 + uVar6;
  *(uint *)(param_1 + 0x12) = uVar3;
  if (((int)uVar2 < (int)uVar3) || (uVar2 = *(uint *)(param_1 + 8), (int)uVar3 < (int)uVar2)) {
    *(uint *)(param_1 + 0x12) = uVar2;
    uVar3 = uVar2;
  }
  param_1[0x14] = (short)(uVar3 >> 0xc);
  iVar5 = (int)(uVar3 << 4) >> 0x10;
  sVar1 = param_1[10];
  if ((iVar5 <= sVar1) && (sVar1 = param_1[0xb], sVar1 <= iVar5)) {
    return;
  }
  param_1[0x14] = sVar1;
  return;
}



/* =========================================================================
 * 0x0801A802  foc_rotation_step_b  [control]
 * size=54 bytes
 * ========================================================================= */

/* FOC rotation step variant B [med] */

void foc_rotation_step_b(short *param_1)

{
  param_1[3] = param_1[2];
  foc_sincos_lut_step(param_1 + 3);
  param_1[9] = (short)((uint)((int)param_1[8] * (int)*param_1 + (int)param_1[7] * (int)param_1[1])
                      >> 0xf);
  param_1[10] = (short)((uint)((int)param_1[8] * (int)param_1[1] - (int)*param_1 * (int)param_1[7])
                       >> 0xf);
  return;
}



/* =========================================================================
 * 0x0801A8E0  foc_filter_chain_step  [control]
 * size=300 bytes
 * ========================================================================= */

/* Chains multiple IIR steps [med] */

void foc_filter_chain_step(short *param_1)

{
  short sVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  short sVar5;
  short sVar6;
  
  param_1[8] = param_1[3];
  iir_filter_alpha_step(param_1 + 8);
  param_1[0x20] = param_1[0xe];
  param_1[0x10] = param_1[4];
  iir_filter_alpha_step(param_1 + 0x10);
  param_1[0x18] = param_1[5];
  param_1[0x21] = param_1[0x16];
  iir_filter_alpha_step(param_1 + 0x18);
  iVar4 = (int)param_1[0x20];
  iVar2 = (int)param_1[6];
  iVar3 = (int)param_1[0x1e];
  param_1[0x22] = param_1[0x1e];
  if (iVar2 < iVar4) {
    sVar1 = param_1[7];
    sVar6 = *param_1 - sVar1;
  }
  else if (iVar4 + iVar2 < 0 == SBORROW4(iVar4,-iVar2)) {
    sVar1 = param_1[7];
    sVar6 = (short)((sVar1 * iVar4) / (iVar2 + 1));
    param_1[0x23] = sVar6;
    sVar6 = *param_1 - sVar6;
  }
  else {
    sVar1 = param_1[7];
    sVar6 = sVar1 + *param_1;
  }
  iVar4 = (int)param_1[0x21];
  param_1[0x24] = sVar6;
  if (iVar2 < iVar4) {
    sVar5 = param_1[1] - sVar1;
  }
  else if (iVar4 + iVar2 < 0 == SBORROW4(iVar4,-iVar2)) {
    sVar5 = (short)((iVar4 * sVar1) / (iVar2 + 1));
    param_1[0x23] = sVar5;
    sVar5 = param_1[1] - sVar5;
  }
  else {
    sVar5 = sVar1 + param_1[1];
  }
  param_1[0x25] = sVar5;
  if (iVar2 < iVar3) {
    sVar1 = param_1[2] - sVar1;
  }
  else if (iVar3 + iVar2 < 0 == SBORROW4(iVar3,-iVar2)) {
    sVar1 = (short)((sVar1 * iVar3) / (iVar2 + 1));
    param_1[0x23] = sVar1;
    sVar1 = param_1[2] - sVar1;
  }
  else {
    sVar1 = param_1[2] + sVar1;
  }
  param_1[0x26] = sVar1;
  if (sVar6 < 0x4001) {
    if (0x7fffffff < (uint)(int)sVar6) {
      sVar6 = 0;
      goto LAB_0801a9d0;
    }
  }
  else {
    sVar6 = 0x4000;
LAB_0801a9d0:
    param_1[0x24] = sVar6;
  }
  if (sVar5 < 0x4001) {
    if ((uint)(int)sVar5 < 0x80000000) goto LAB_0801a9ee;
    sVar6 = 0;
  }
  else {
    sVar6 = 0x4000;
  }
  param_1[0x25] = sVar6;
LAB_0801a9ee:
  if (sVar1 < 0x4001) {
    if (-1 < sVar1) {
      return;
    }
    sVar1 = 0;
  }
  else {
    sVar1 = 0x4000;
  }
  param_1[0x26] = sVar1;
  return;
}



/* =========================================================================
 * 0x0801AA12  sub_0801aa12  [control]
 * size=6 bytes
 * ========================================================================= */

void sub_0801aa12(int param_1)

{
  *(undefined1 *)(param_1 + 8) = 1;
  return;
}



/* =========================================================================
 * 0x0801AA18  sub_0801aa18  [control]
 * size=36 bytes
 * ========================================================================= */

void sub_0801aa18(ushort *param_1)

{
  undefined1 uVar1;
  
  if ((char)param_1[1] == '\x01') {
    if (param_1[2] < *param_1) {
      uVar1 = 0;
    }
    else {
      if (param_1[3] <= *param_1) {
        return;
      }
      uVar1 = 1;
    }
  }
  else {
    uVar1 = *(undefined1 *)((int)param_1 + 3);
  }
  *(undefined1 *)(param_1 + 4) = uVar1;
  return;
}



/* =========================================================================
 * 0x0801ABC6  comms_poll_tick  [control]
 * size=14 bytes
 * ========================================================================= */

/* Polls CAN + USART3 RX [high] */

void comms_poll_tick(void)

{
  can_rx_poll_1ms();
  usart3_rx_poll_1ms();
  return;
}



/* =========================================================================
 * 0x0801ABD4  main_state_machine_tick  [control]
 * size=1088 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Main 24-state controller dispatcher (tbh jump table at 0x0801AC0C) */

void main_state_machine_tick(void)

{
  uint uVar1;
  
  uVar1 = (uint)g_main_state_ctx[8];
  if (uVar1 - 9 < 6) {
    bootloader_magic_check_tick();
    if ((DAT_20000cd2 != '\x01') || (*DAT_20000d48 != '\0')) {
      uVar1 = (uint)g_main_state_ctx[8];
      goto LAB_0801ac06;
    }
    g_main_state_ctx[8] = 0x17;
switchD_0801ac0c_caseD_17:
    sensor_scale_tick_1ms();
    speed_timeout_check();
    torque_adc_validate_tick();
    speed_calc_tick_1ms();
    cadence_sensor_tick_1ms();
    torque_sensor_hw_read();
    hal_gpio_output_write(DAT_20000c5c,DAT_20000c60,DAT_20000c63 == '\0');
    hal_gpio_output_write(DAT_20000c6c,DAT_20000c70,DAT_20000c73 == '\0');
    (*g_bss_20003690)(DAT_20000c74,0);
    foc_cmd_report_tick();
    sub_08022828();
    can_to_usart3_router();
    can_local_tick_and_report();
    uart_can_bridge_boot_handshake();
    param_to_ctrl_sync();
    hw_to_ctrl_sync_1ms();
    foc_to_ctrl_sync_tick();
    ride_control_scheduler_1ms();
    ctrl_to_foc_sync_1ms();
    if (DAT_20003bcf == '\0') {
      sub_0801ef28();
    }
    foc_cmd_sync_tick();
    can_tx_poll_1ms();
    usart3_tx_frame();
    can_config_apply_flash_cmd();
    flash_param_service_state_machine();
    iwdg_feed_thunk();
    if ((*DAT_20000dc0 == -1) && (DAT_20000a2e == '\0')) {
      sub_080131be(0x40010c00,0x10);
    }
    else {
      sub_080131c2(0x40010c00,0x10);
    }
    goto switchD_0801ac0c_caseD_3;
  }
LAB_0801ac06:
  switch(uVar1) {
  case 0:
    g_main_state_ctx[8] = 1;
    break;
  case 1:
    sub_080131c2(0x40010c00,0x10);
    g_main_state_ctx[8] = 2;
    break;
  case 2:
    hw_context_init_pointers();
    flash_param_boot_load_verify();
    g_main_state_ctx[8] = 6;
    break;
  case 4:
    foc_context_clear_all();
    hw_subsystem_init_all();
    param_store_init_defaults();
    ctrl_subsystem_init_all();
    can_ring_init();
    foc_context_init();
    iwdg_feed_thunk();
    g_main_state_ctx[8] = 8;
    break;
  case 6:
    foc_adc_channel_map_select();
    g_main_state_ctx[8] = 4;
    enableIRQinterrupts();
    break;
  case 8:
    ctrl_load_all_params();
    foc_startup_calc();
    hw_load_all_params();
    DAT_20003c02 = DAT_20000d16;
    DAT_20003c00 = DAT_2000407a;
    g_main_state_ctx[8] = 10;
    DAT_20003c04 = DAT_20003f58;
    break;
  case 10:
    gpio_input_state_machine_b();
    iwdg_feed_thunk();
    if (DAT_20000cdd < 0x28) break;
    g_main_state_ctx[0xf] = DAT_20000cdc;
    if (DAT_20000cdc == '\0') {
      g_main_state_ctx[8] = 0xc;
      break;
    }
    goto LAB_0801ae4e;
  case 0xc:
    gpio_input_monitor_tick_a();
    iwdg_feed_thunk();
    if (DAT_20000cdf < 0x14) break;
    g_main_state_ctx[0x10] = DAT_20000ce0;
    g_main_state_ctx[0x11] = DAT_20000ce1;
    if ((DAT_20000cdf == 0x14) && (DAT_20000ce1 == '\0' && DAT_20000ce0 == '\0')) {
      _DAT_20008c58 = DAT_200000d8;
      DAT_20008c5a = _DAT_200000da;
      DAT_20008c5e = DAT_200000e4;
    }
LAB_0801ae4e:
    g_main_state_ctx[8] = 0xd;
    break;
  case 0xd:
    gpioa_timer_pin_init();
    g_main_state_ctx[8] = 0xe;
    break;
  case 0xe:
    sensor_scale_tick_1ms();
    throttle_adc_state_tick();
    if (9 < DAT_20000ce8) {
      g_main_state_ctx[8] = 0xf;
    }
    break;
  case 0xf:
    sensor_scale_tick_1ms();
    iwdg_feed_thunk();
    gpio_input_state_machine_a();
    if (DAT_20000cd8 != '\x05') {
      if (DAT_20000cd8 == '\x01') {
        g_main_state_ctx[8] = 0x10;
      }
      break;
    }
    goto LAB_0801afcc;
  case 0x10:
    hal_gpio_output_write(DAT_20000c3c,DAT_20000c40,DAT_20000c43);
    g_main_state_ctx[8] = 0x14;
    break;
  case 0x14:
    foc_cmd_report_tick();
    sub_08022828();
    can_to_usart3_router();
    can_local_tick_and_report();
    uart_can_bridge_boot_handshake();
    hw_sensor_comms_scheduler_1ms();
    param_to_ctrl_sync();
    sub_08022810();
    hw_to_ctrl_sync_1ms();
    foc_to_ctrl_sync_tick();
    ride_control_scheduler_1ms();
    ctrl_to_foc_sync_1ms();
    can_config_apply_flash_cmd();
    ctrl_to_param_sync();
    foc_cmd_sync_tick();
    if (((DAT_20000d3f == -0x56) && (g_main_state_ctx[0xe] == '\0')) && (DAT_20003bb2 == 0)) {
      ctrl_load_all_params();
      foc_startup_calc();
      sub_0801f8b6();
      hw_load_all_params();
      DAT_20000d3f = '\0';
    }
    if (DAT_20000cd8 == '\x04') {
      g_main_state_ctx[8] = 0x15;
    }
    break;
  case 0x15:
    hal_gpio_output_write(DAT_20000c3c,DAT_20000c40,DAT_20000c43 == '\0');
    hal_gpio_output_write(DAT_20000c5c,DAT_20000c60,DAT_20000c63 == '\0');
    hal_gpio_output_write(DAT_20000c6c,DAT_20000c70,DAT_20000c73 == '\0');
    (*g_bss_20003690)(DAT_20000c74,0);
    sub_0801ef28();
    foc_cmd_sync_tick();
    foc_to_ctrl_sync_tick();
    g_main_state_ctx[8] = 0x16;
    break;
  case 0x16:
    param_service_tick_1ms();
    can_config_apply_flash_cmd();
    flash_param_service_state_machine();
    iwdg_feed_thunk();
    if (*DAT_20000dc0 != -1) break;
LAB_0801afcc:
    g_main_state_ctx[8] = 0x17;
    break;
  case 0x17:
    goto switchD_0801ac0c_caseD_17;
  }
switchD_0801ac0c_caseD_3:
  g_main_state_ctx._0_2_ = g_main_state_ctx._0_2_ + 1;
  if (999 < (ushort)g_main_state_ctx._0_2_) {
    g_main_state_ctx[4] = g_main_state_ctx[4] + 1;
    g_main_state_ctx._0_2_ = 0;
    if (g_main_state_ctx[4] < 0x3c) {
      if (0x1c71c71c < (uint)g_main_state_ctx[4] * 0x38e38e39) {
        return;
      }
      DAT_20004094 = DAT_20004094 + 1;
    }
    else {
      g_main_state_ctx[4] = 0;
      DAT_20004094 = DAT_20004094 + 1;
      g_main_state_ctx._2_2_ = g_main_state_ctx._2_2_ + 1;
      g_main_state_ctx[5] = g_main_state_ctx[5] + 1;
      if (0x3b < g_main_state_ctx[5]) {
        g_main_state_ctx[5] = 0;
        g_main_state_ctx[6] = g_main_state_ctx[6] + '\x01';
        return;
      }
    }
  }
  return;
}



/* =========================================================================
 * 0x0801B044  sub_0801b044  [control]
 * size=14 bytes
 * ========================================================================= */

void sub_0801b044(undefined2 *param_1)

{
  *param_1 = 0;
  *(undefined4 *)(param_1 + 4) = 0;
  *(undefined4 *)(param_1 + 6) = 0;
  *(undefined4 *)(param_1 + 8) = 0;
  param_1[10] = 0;
  return;
}



/* =========================================================================
 * 0x0801B052  foc_slew_limit_step  [control]
 * size=52 bytes
 * ========================================================================= */

/* Symmetric slew limiter [med] */

void foc_slew_limit_step(short *param_1)

{
  int iVar1;
  int iVar2;
  
  iVar1 = (int)*param_1;
  iVar2 = *(int *)(param_1 + 6);
  *(int *)(param_1 + 4) = iVar1;
  if (iVar2 < iVar1) {
    *(int *)(param_1 + 8) = iVar1 - iVar2;
    if ((int)param_1[1] < iVar1 - iVar2) {
      iVar1 = iVar2 + param_1[1];
    }
  }
  else {
    *(int *)(param_1 + 8) = iVar2 - iVar1;
    if ((int)param_1[2] < iVar2 - iVar1) {
      iVar1 = iVar2 - param_1[2];
    }
  }
  *(int *)(param_1 + 6) = iVar1;
  param_1[10] = (short)iVar1;
  return;
}



/* =========================================================================
 * 0x0801B088  foc_sqrt_approx  [control]
 * size=54 bytes
 * ========================================================================= */

/* Integer sqrt approximation [med] */

int foc_sqrt_approx(int param_1)

{
  int iVar1;
  int iVar2;
  byte bVar3;
  
  if (param_1 < 1) {
    iVar2 = 0;
  }
  else {
    bVar3 = 0;
    iVar1 = 0x2000;
    if (param_1 < 0x200001) {
      iVar1 = 0x80;
    }
    do {
      bVar3 = bVar3 + 1;
      iVar2 = param_1 / iVar1 + iVar1 >> 1;
      if (iVar1 == iVar2) {
        bVar3 = 6;
      }
      iVar1 = iVar2;
    } while (bVar3 < 6);
  }
  return (int)(short)iVar2;
}



/* =========================================================================
 * 0x0801B0C0  foc_flux_observer_step  [control]
 * size=776 bytes
 * ========================================================================= */

/* FOC flux observer/main step [med] */

void foc_flux_observer_step(short *param_1)

{
  ushort uVar1;
  short sVar2;
  uint uVar3;
  short sVar4;
  short sVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  char cVar9;
  short sVar10;
  int iVar11;
  
  sVar10 = param_1[1];
  uVar3 = (uint)sVar10;
  uVar6 = *param_1 * 0x6ed9;
  iVar7 = (int)uVar3 >> 1;
  sVar4 = (short)(uVar6 >> 0xf) - (short)iVar7;
  iVar8 = iVar7 + (uVar6 >> 0xf);
  param_1[4] = sVar4;
  sVar2 = (short)iVar8;
  sVar5 = -sVar2;
  iVar11 = (int)sVar5;
  param_1[5] = sVar5;
  cVar9 = '\x02';
  param_1[3] = sVar10;
  if (0 < (int)uVar3) {
    cVar9 = '\x03';
  }
  if (sVar4 < 1) {
    cVar9 = 0 < (int)uVar3;
  }
  if (0 < iVar11) {
    cVar9 = cVar9 + '\x04';
  }
  iVar7 = iVar7 - (uVar6 >> 0xf);
  *(char *)(param_1 + 0xf) = cVar9;
  param_1[6] = sVar10;
  param_1[7] = sVar2;
  sVar4 = (short)iVar7;
  param_1[8] = sVar4;
  switch(cVar9) {
  case '\x01':
    param_1[9] = sVar4;
    param_1[10] = sVar2;
    param_1[0xb] = (short)(uVar3 & 0xfffffffe);
    if (0x4000 < (int)(uVar3 & 0xfffffffe)) {
      iVar7 = ((int)sVar4 << 0xe) / (int)(uVar3 & 0xfffe);
      iVar8 = ((int)sVar2 << 0xe) / (int)(uVar3 & 0xfffe);
      param_1[9] = (short)iVar7;
      param_1[10] = (short)iVar8;
    }
    uVar6 = 0x4000 - ((int)(short)iVar7 + (int)(short)iVar8);
    if ((char)param_1[2] == '\x01') {
      iVar7 = iVar7 + (uVar6 >> 1);
      sVar5 = (short)iVar7;
      uVar6 = uVar6 >> 1;
      uVar3 = iVar7 + iVar8;
      param_1[0xd] = (short)uVar6;
    }
    else {
      sVar5 = (short)iVar7 + (short)uVar6;
      uVar3 = 0x4000;
      param_1[0xd] = (short)uVar6;
    }
    sVar10 = (short)uVar6;
    param_1[0xc] = sVar5;
    goto LAB_0801b31c;
  case '\x02':
    uVar1 = sVar2 - sVar10;
    sVar10 = -sVar10;
    param_1[9] = sVar2;
    param_1[10] = sVar10;
    param_1[0xb] = uVar1;
    if (0x4000 < (short)uVar1) {
      iVar8 = ((int)sVar2 << 0xe) / (int)(uint)uVar1;
      param_1[9] = (short)iVar8;
      sVar10 = (short)(((int)sVar10 << 0xe) / (int)(uint)uVar1);
      param_1[10] = sVar10;
    }
    uVar6 = 0x4000 - ((int)(short)iVar8 + (int)sVar10);
    if ((char)param_1[2] == '\x01') {
      uVar3 = iVar8 + (uVar6 >> 1);
      sVar10 = sVar10 + (short)uVar3;
      sVar5 = (short)(uVar6 >> 1);
      param_1[0xc] = sVar5;
      param_1[0xe] = (short)uVar3;
LAB_0801b2f8:
      param_1[0xd] = sVar10;
    }
    else {
      uVar3 = iVar8 + uVar6;
      sVar10 = 0x4000;
      param_1[0xc] = (short)uVar6;
      param_1[0xe] = (short)uVar3;
      param_1[0xd] = 0x4000;
LAB_0801b346:
      sVar5 = (short)uVar6;
    }
    break;
  case '\x03':
    uVar1 = sVar10 - sVar4;
    iVar7 = -iVar7;
    param_1[9] = (short)iVar7;
    param_1[10] = sVar10;
    param_1[0xb] = uVar1;
    if (0x4000 < (short)uVar1) {
      iVar7 = ((int)(short)iVar7 << 0xe) / (int)(uint)uVar1;
      uVar3 = (int)(uVar3 << 0xe) / (int)(uint)uVar1;
      param_1[9] = (short)iVar7;
      param_1[10] = (short)uVar3;
    }
    uVar6 = 0x4000 - ((int)(short)iVar7 + (int)(short)uVar3);
    if ((char)param_1[2] != '\x01') {
      sVar10 = (short)iVar7 + (short)uVar6;
      uVar3 = 0x4000;
      param_1[0xc] = (short)uVar6;
      param_1[0xd] = sVar10;
      param_1[0xe] = 0x4000;
      goto LAB_0801b346;
    }
    iVar7 = iVar7 + (uVar6 >> 1);
    uVar3 = uVar3 + iVar7;
    sVar5 = (short)(uVar6 >> 1);
    param_1[0xc] = sVar5;
    sVar10 = (short)iVar7;
    param_1[0xd] = sVar10;
LAB_0801b31c:
    param_1[0xe] = (short)uVar3;
    break;
  case '\x04':
    uVar1 = sVar4 - sVar10;
    sVar10 = -sVar10;
    param_1[9] = sVar10;
    param_1[10] = sVar4;
    param_1[0xb] = uVar1;
    if (0x4000 < (short)uVar1) {
      sVar10 = (short)(((int)sVar10 << 0xe) / (int)(uint)uVar1);
      param_1[9] = sVar10;
      sVar4 = (short)(((int)sVar4 << 0xe) / (int)(uint)uVar1);
      param_1[10] = sVar4;
    }
    uVar3 = 0x4000 - ((int)sVar10 + (int)sVar4);
    if ((char)param_1[2] == '\x01') {
      sVar10 = sVar10 + (short)(uVar3 >> 1);
      uVar3 = uVar3 >> 1;
      sVar5 = sVar4 + sVar10;
      param_1[0xe] = (short)uVar3;
      param_1[0xd] = sVar10;
LAB_0801b2a4:
      param_1[0xc] = sVar5;
      break;
    }
    sVar10 = sVar10 + (short)uVar3;
    param_1[0xe] = (short)uVar3;
    param_1[0xd] = sVar10;
    param_1[0xc] = 0x4000;
    goto LAB_0801b398;
  case '\x05':
    uVar1 = sVar10 - sVar2;
    param_1[9] = sVar10;
    param_1[10] = sVar5;
    param_1[0xb] = uVar1;
    if (0x4000 < (short)uVar1) {
      uVar3 = (int)(uVar3 << 0xe) / (int)(uint)uVar1;
      param_1[9] = (short)uVar3;
      sVar5 = (short)((iVar11 << 0xe) / (int)(uint)uVar1);
      param_1[10] = sVar5;
    }
    uVar6 = 0x4000 - ((int)(short)uVar3 + (int)sVar5);
    if ((char)param_1[2] == '\x01') {
      uVar3 = uVar3 + (uVar6 >> 1);
      sVar5 = (short)uVar3 + sVar5;
      sVar10 = (short)(uVar6 >> 1);
      param_1[0xd] = sVar10;
      param_1[0xe] = (short)uVar3;
      goto LAB_0801b2a4;
    }
    uVar3 = uVar3 + uVar6;
    sVar10 = (short)uVar6;
    param_1[0xd] = sVar10;
    param_1[0xe] = (short)uVar3;
    param_1[0xc] = 0x4000;
    goto LAB_0801b398;
  case '\x06':
    sVar10 = -sVar4;
    sVar4 = (short)-(uVar3 & 0xfffffffe);
    param_1[9] = sVar5;
    param_1[10] = sVar10;
    param_1[0xb] = sVar4;
    if (0x4000 < sVar4) {
      uVar3 = -(uVar3 & 0xfffffffe) & 0xffff;
      sVar5 = (short)((iVar11 << 0xe) / (int)uVar3);
      param_1[9] = sVar5;
      sVar10 = (short)(((int)sVar10 << 0xe) / (int)uVar3);
      param_1[10] = sVar10;
    }
    uVar3 = 0x4000 - ((int)sVar5 + (int)sVar10);
    if ((char)param_1[2] == '\x01') {
      sVar5 = sVar5 + (short)(uVar3 >> 1);
      uVar3 = uVar3 >> 1;
      sVar10 = sVar5 + sVar10;
      param_1[0xe] = (short)uVar3;
      param_1[0xc] = sVar5;
      goto LAB_0801b2f8;
    }
    sVar5 = sVar5 + (short)uVar3;
    sVar10 = 0x4000;
    param_1[0xe] = (short)uVar3;
    param_1[0xc] = sVar5;
    param_1[0xd] = 0x4000;
    break;
  default:
    param_1[9] = 0;
    param_1[10] = 0;
    *(undefined4 **)(param_1 + 0xc) = &DAT_20002000;
    sVar10 = 0x2000;
    goto LAB_0801b3ca;
  }
  if (sVar5 < 0x4001) {
    if (0x7fffffff < (uint)(int)sVar5) {
      sVar5 = 0;
      goto LAB_0801b396;
    }
  }
  else {
    sVar5 = 0x4000;
LAB_0801b396:
    param_1[0xc] = sVar5;
  }
LAB_0801b398:
  if (sVar10 < 0x4001) {
    if (0x7fffffff < (uint)(int)sVar10) {
      sVar10 = 0;
      goto LAB_0801b3b0;
    }
  }
  else {
    sVar10 = 0x4000;
LAB_0801b3b0:
    param_1[0xd] = sVar10;
  }
  if ((short)uVar3 < 0x4001) {
    if (-1 < (short)uVar3) {
      return;
    }
    sVar10 = 0;
  }
  else {
    sVar10 = 0x4000;
  }
LAB_0801b3ca:
  param_1[0xe] = sVar10;
  return;
}



/* =========================================================================
 * 0x0801B700  sub_0801b700  [control]
 * size=18 bytes
 * ========================================================================= */

void sub_0801b700(ushort *param_1,int param_2)

{
  ushort uVar1;
  
  uVar1 = *param_1 | 0x80;
  if (param_2 == 0) {
    uVar1 = *param_1 & 0xff7f;
  }
  *param_1 = uVar1;
  return;
}



/* =========================================================================
 * 0x0801B712  sub_0801b712  [control]
 * size=40 bytes
 * ========================================================================= */

void sub_0801b712(int param_1,ushort *param_2)

{
  *(ushort *)(param_1 + 0x44) =
       param_2[6] | param_2[4] | param_2[3] | param_2[1] | *param_2 | param_2[2] | param_2[5];
  return;
}



/* =========================================================================
 * 0x0801B73A  sub_0801b73a  [control]
 * size=12 bytes
 * ========================================================================= */

void sub_0801b73a(undefined4 *param_1)

{
  *(undefined2 *)(param_1 + 3) = 0;
  param_1[2] = 0;
  param_1[1] = 0;
  *param_1 = 0;
  return;
}



/* =========================================================================
 * 0x0801B74C  sub_0801b74c  [control]
 * size=6 bytes
 * ========================================================================= */

void sub_0801b74c(int param_1,ushort param_2)

{
  *(ushort *)(param_1 + 0x10) = ~param_2;
  return;
}



/* =========================================================================
 * 0x0801B752  sub_0801b752  [control]
 * size=18 bytes
 * ========================================================================= */

void sub_0801b752(ushort *param_1,int param_2)

{
  ushort uVar1;
  
  uVar1 = *param_1 | 1;
  if (param_2 == 0) {
    uVar1 = *param_1 & 0xfffe;
  }
  *param_1 = uVar1;
  return;
}



/* =========================================================================
 * 0x0801B764  tim_main_output_cmd  [control]
 * size=24 bytes
 * ========================================================================= */

/* BDTR.MOE (bit 15): arg1 != 0 ENABLES TIM1 motor outputs, arg1 == 0 disables them [high] */

void tim_main_output_cmd(int param_1,int param_2)

{
  ushort uVar1;
  
  uVar1 = *(ushort *)(param_1 + 0x44) & 0x7fff;
  if (param_2 != 0) {
    uVar1 = *(ushort *)(param_1 + 0x44) | 0x8000;
  }
  *(ushort *)(param_1 + 0x44) = uVar1;
  return;
}



/* =========================================================================
 * 0x0801B9AC  sub_0801b9ac  [control]
 * size=48 bytes
 * ========================================================================= */

void sub_0801b9ac(int param_1,ushort param_2,ushort param_3,short param_4)

{
  *(ushort *)(param_1 + 8) = param_2 | *(ushort *)(param_1 + 8) & 0xfff8;
  *(ushort *)(param_1 + 0x18) = (*(ushort *)(param_1 + 0x18) & 0xfcfc) + 0x101;
  *(ushort *)(param_1 + 0x20) = param_3 | param_4 << 4 | *(ushort *)(param_1 + 0x20) & 0xffdd;
  return;
}



/* =========================================================================
 * 0x0801B9DC  sub_0801b9dc  [control]
 * size=4 bytes
 * ========================================================================= */

void sub_0801b9dc(int param_1,undefined2 param_2)

{
  *(undefined2 *)(param_1 + 0x14) = param_2;
  return;
}



/* =========================================================================
 * 0x0801B9E0  sub_0801b9e0  [control]
 * size=4 bytes
 * ========================================================================= */

undefined2 sub_0801b9e0(int param_1)

{
  return *(undefined2 *)(param_1 + 0x34);
}



/* =========================================================================
 * 0x0801B9E4  sub_0801b9e4  [control]
 * size=4 bytes
 * ========================================================================= */

undefined2 sub_0801b9e4(int param_1)

{
  return *(undefined2 *)(param_1 + 0x38);
}



/* =========================================================================
 * 0x0801B9E8  sub_0801b9e8  [control]
 * size=4 bytes
 * ========================================================================= */

undefined2 sub_0801b9e8(int param_1)

{
  return *(undefined2 *)(param_1 + 0x24);
}



/* =========================================================================
 * 0x0801B9EC  sub_0801b9ec  [control]
 * size=8 bytes
 * ========================================================================= */

uint sub_0801b9ec(ushort *param_1)

{
  return ((uint)*param_1 << 0x1b) >> 0x1f;
}



/* =========================================================================
 * 0x0801BB84  sub_0801bb84  [control]
 * size=12 bytes
 * ========================================================================= */

void sub_0801bb84(undefined4 *param_1)

{
  *param_1 = 0;
  param_1[1] = 1;
  *(undefined2 *)(param_1 + 2) = 0;
  return;
}



/* =========================================================================
 * 0x0801BB90  sub_0801bb90  [control]
 * size=16 bytes
 * ========================================================================= */

void sub_0801bb90(int param_1,ushort param_2,int param_3)

{
  if (param_3 == 0) {
    param_2 = *(ushort *)(param_1 + 0xc) & ~param_2;
  }
  else {
    param_2 = param_2 | *(ushort *)(param_1 + 0xc);
  }
  *(ushort *)(param_1 + 0xc) = param_2;
  return;
}



/* =========================================================================
 * 0x0801BBA0  sub_0801bba0  [control]
 * size=118 bytes
 * ========================================================================= */

void sub_0801bba0(int param_1,ushort *param_2)

{
  uint uVar1;
  ushort uVar2;
  ushort uVar3;
  ushort uVar4;
  
  *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & 0xfffe;
  uVar4 = *(ushort *)(param_1 + 4);
  uVar2 = *param_2;
  uVar1 = param_1 + 0xbffed400U >> 10;
  uVar3 = param_2[4] | *(ushort *)(param_1 + 0x20) & 0xfffd | param_2[1];
  if (((uVar1 | param_1 << 0x16) < 8) && ((1 << (uVar1 & 0xff) & 0xe5U) != 0)) {
    uVar3 = uVar3 & 0xfff3 | param_2[5] & 0xfffb | param_2[2];
    uVar4 = param_2[6] | uVar4 & 0xfcff | param_2[7];
  }
  *(ushort *)(param_1 + 4) = uVar4;
  *(ushort *)(param_1 + 0x18) = *(ushort *)(param_1 + 0x18) & 0xff8c | uVar2;
  *(ushort *)(param_1 + 0x34) = param_2[3];
  *(ushort *)(param_1 + 0x20) = uVar3;
  return;
}



/* =========================================================================
 * 0x0801BC16  sub_0801bc16  [control]
 * size=12 bytes
 * ========================================================================= */

void sub_0801bc16(int param_1,ushort param_2)

{
  *(ushort *)(param_1 + 0x18) = param_2 | *(ushort *)(param_1 + 0x18) & 0xfff7;
  return;
}



/* =========================================================================
 * 0x0801BC9C  sub_0801bc9c  [control]
 * size=14 bytes
 * ========================================================================= */

void sub_0801bc9c(int param_1,short param_2)

{
  *(ushort *)(param_1 + 0x18) = *(ushort *)(param_1 + 0x18) & 0xf7ff | param_2 << 8;
  return;
}



/* =========================================================================
 * 0x0801BD24  sub_0801bd24  [control]
 * size=12 bytes
 * ========================================================================= */

void sub_0801bd24(int param_1,ushort param_2)

{
  *(ushort *)(param_1 + 0x1c) = param_2 | *(ushort *)(param_1 + 0x1c) & 0xfff7;
  return;
}



/* =========================================================================
 * 0x0801BD8E  sub_0801bd8e  [control]
 * size=14 bytes
 * ========================================================================= */

void sub_0801bd8e(int param_1,short param_2)

{
  *(ushort *)(param_1 + 0x1c) = *(ushort *)(param_1 + 0x1c) & 0xf7ff | param_2 << 8;
  return;
}



/* =========================================================================
 * 0x0801BD9C  sub_0801bd9c  [control]
 * size=12 bytes
 * ========================================================================= */

void sub_0801bd9c(undefined4 *param_1)

{
  param_1[3] = 0;
  param_1[2] = 0;
  param_1[1] = 0;
  *param_1 = 0;
  return;
}



/* =========================================================================
 * 0x0801BDA8  tim_pwm_input_config  [control]
 * size=132 bytes
 * ========================================================================= */

/* Configures paired CH1/CH2 PWM-input capture (not ADC/DMA) [high] */

void tim_pwm_input_config(int param_1,short *param_2)

{
  ushort *puVar1;
  short sVar2;
  ushort uVar3;
  undefined4 uVar4;
  int iVar5;
  
  uVar4 = 1;
  if (param_2[2] == 1) {
    uVar4 = 2;
  }
  iVar5 = (uint)(param_2[1] == 0) << 1;
  if (*param_2 != 0) {
    tim_ti2_config();
    sVar2 = param_2[3];
    puVar1 = (ushort *)(param_1 + 0x18);
    *puVar1 = *puVar1 & 0xf3ff;
    *puVar1 = *puVar1 | sVar2 << 8;
    tim_ti1_config(param_1,iVar5,uVar4,param_2[4]);
    sub_0801be2c(param_2[3],*puVar1 & 0xfff3);
    return;
  }
  tim_ti1_config(param_1,param_2[1],param_2[2],param_2[4]);
  uVar3 = param_2[3];
  puVar1 = (ushort *)(param_1 + 0x18);
  *puVar1 = *puVar1 & 0xfff3;
  *puVar1 = uVar3 | *puVar1;
  tim_ti2_config(param_1,iVar5,uVar4,param_2[4]);
  sVar2 = param_2[3];
  *puVar1 = *puVar1 & 0xf3ff;
  *puVar1 = sVar2 << 8 | *puVar1;
  return;
}



/* =========================================================================
 * 0x0801BE2C  sub_0801be2c  [control]
 * size=12 bytes
 * ========================================================================= */

void sub_0801be2c(ushort param_1,ushort param_2)

{
  ushort *unaff_r5;
  
  *unaff_r5 = param_2;
  *unaff_r5 = param_1 | *unaff_r5;
  return;
}



/* =========================================================================
 * 0x0801BE38  sub_0801be38  [control]
 * size=12 bytes
 * ========================================================================= */

void sub_0801be38(int param_1,ushort param_2)

{
  *(ushort *)(param_1 + 8) = param_2 | *(ushort *)(param_1 + 8) & 0xff8f;
  return;
}



/* =========================================================================
 * 0x0801BE44  sub_0801be44  [control]
 * size=16 bytes
 * ========================================================================= */

void sub_0801be44(int param_1,ushort param_2)

{
  *(ushort *)(param_1 + 8) = *(ushort *)(param_1 + 8) & 0xff7f;
  *(ushort *)(param_1 + 8) = param_2 | *(ushort *)(param_1 + 8);
  return;
}



/* =========================================================================
 * 0x0801BE54  sub_0801be54  [control]
 * size=16 bytes
 * ========================================================================= */

void sub_0801be54(int param_1,ushort param_2)

{
  *(ushort *)(param_1 + 4) = *(ushort *)(param_1 + 4) & 0xff8f;
  *(ushort *)(param_1 + 4) = param_2 | *(ushort *)(param_1 + 4);
  return;
}



/* =========================================================================
 * 0x0801BE64  sub_0801be64  [control]
 * size=16 bytes
 * ========================================================================= */

void sub_0801be64(int param_1,ushort param_2)

{
  *(ushort *)(param_1 + 8) = *(ushort *)(param_1 + 8) & 0xfff8;
  *(ushort *)(param_1 + 8) = param_2 | *(ushort *)(param_1 + 8);
  return;
}



/* =========================================================================
 * 0x0801BE74  sub_0801be74  [control]
 * size=4 bytes
 * ========================================================================= */

void sub_0801be74(int param_1,undefined2 param_2)

{
  *(undefined2 *)(param_1 + 0x2c) = param_2;
  return;
}



/* =========================================================================
 * 0x0801BE78  sub_0801be78  [control]
 * size=4 bytes
 * ========================================================================= */

void sub_0801be78(int param_1,undefined2 param_2)

{
  *(undefined2 *)(param_1 + 0x34) = param_2;
  return;
}



/* =========================================================================
 * 0x0801BE7C  sub_0801be7c  [control]
 * size=4 bytes
 * ========================================================================= */

void sub_0801be7c(int param_1,undefined2 param_2)

{
  *(undefined2 *)(param_1 + 0x38) = param_2;
  return;
}



/* =========================================================================
 * 0x0801BE80  sub_0801be80  [control]
 * size=4 bytes
 * ========================================================================= */

void sub_0801be80(int param_1,undefined2 param_2)

{
  *(undefined2 *)(param_1 + 0x3c) = param_2;
  return;
}



/* =========================================================================
 * 0x0801BE8A  sub_0801be8a  [control]
 * size=4 bytes
 * ========================================================================= */

void sub_0801be8a(int param_1,undefined2 param_2)

{
  *(undefined2 *)(param_1 + 0x24) = param_2;
  return;
}



/* =========================================================================
 * 0x0801BF34  sub_0801bf34  [control]
 * size=20 bytes
 * ========================================================================= */

void sub_0801bf34(undefined2 *param_1)

{
  *param_1 = 0;
  param_1[3] = 0;
  *(undefined4 *)(param_1 + 1) = 0xffff0000;
  *(undefined1 *)(param_1 + 4) = 0;
  return;
}



/* =========================================================================
 * 0x0801BF48  sub_0801bf48  [control]
 * size=18 bytes
 * ========================================================================= */

void sub_0801bf48(ushort *param_1,int param_2)

{
  ushort uVar1;
  
  uVar1 = *param_1 | 4;
  if (param_2 == 0) {
    uVar1 = *param_1 & 0xfffb;
  }
  *param_1 = uVar1;
  return;
}



/* =========================================================================
 * 0x0801BF5C  foc_sincos_lut_step  [control]
 * size=34 bytes
 * ========================================================================= */

/* Sin/cos LUT dispatch step [med] */

void foc_sincos_lut_step(ushort *param_1)

{
  ushort uVar1;
  
  uVar1 = *param_1;
  param_1[1] = uVar1 >> 6;
  *(char *)(param_1 + 3) = (char)(uVar1 >> 6);
  *(byte *)((int)param_1 + 7) = ~(byte)(uVar1 >> 6);
  param_1[2] = uVar1 >> 6 & 0xff00;
                    /* WARNING: Could not recover jumptable at 0x0801bf7a. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)(&DAT_0801bf7e + (uint)(byte)(&DAT_0801bf7e)[uVar1 >> 0xe] * 2))();
  return;
}



/* =========================================================================
 * 0x0801BFF4  sub_0801bff4  [control]
 * size=18 bytes
 * ========================================================================= */

void sub_0801bff4(int param_1,int param_2)

{
  ushort uVar1;
  
  uVar1 = *(ushort *)(param_1 + 0xc) | 0x2000;
  if (param_2 == 0) {
    uVar1 = *(ushort *)(param_1 + 0xc) & 0xdfff;
  }
  *(ushort *)(param_1 + 0xc) = uVar1;
  return;
}



/* =========================================================================
 * 0x0801C006  sub_0801c006  [control]
 * size=16 bytes
 * ========================================================================= */

void sub_0801c006(int param_1,ushort param_2,int param_3)

{
  if (param_3 == 0) {
    param_2 = *(ushort *)(param_1 + 0x14) & ~param_2;
  }
  else {
    param_2 = param_2 | *(ushort *)(param_1 + 0x14);
  }
  *(ushort *)(param_1 + 0x14) = param_2;
  return;
}



/* =========================================================================
 * 0x0801C016  sub_0801c016  [control]
 * size=10 bytes
 * ========================================================================= */

ushort sub_0801c016(ushort *param_1,ushort param_2)

{
  param_2 = *param_1 & param_2;
  if (param_2 != 0) {
    param_2 = 1;
  }
  return param_2;
}



/* =========================================================================
 * 0x0801C020  usart_it_config  [control]
 * size=46 bytes
 * ========================================================================= */

/* Sets/clears a USART interrupt enable bit in CR1/CR2/CR3 [high] */

void usart_it_config(int param_1,uint param_2,int param_3)

{
  int iVar1;
  uint uVar2;
  
  uVar2 = (param_2 << 0x18) >> 0x1d;
  iVar1 = 0x14;
  if (uVar2 == 2) {
    iVar1 = 0x10;
  }
  if (uVar2 == 1) {
    iVar1 = 0xc;
  }
  uVar2 = 1 << (param_2 & 0x1f);
  if (param_3 == 0) {
    uVar2 = *(uint *)(param_1 + iVar1) & ~uVar2;
  }
  else {
    uVar2 = uVar2 | *(uint *)(param_1 + iVar1);
  }
  *(uint *)(param_1 + iVar1) = uVar2;
  return;
}



/* =========================================================================
 * 0x0801C100  sub_0801c100  [control]
 * size=8 bytes
 * ========================================================================= */

ushort sub_0801c100(int param_1)

{
  return *(ushort *)(param_1 + 4) & 0x1ff;
}



/* =========================================================================
 * 0x0801C108  foc_trig_lut_dispatch  [control]
 * size=34 bytes
 * ========================================================================= */

/* Trig LUT jump-table dispatch [med] */

void foc_trig_lut_dispatch(int param_1)

{
  ushort uVar1;
  
  uVar1 = *(ushort *)(param_1 + 2);
  *(ushort *)(param_1 + 4) = uVar1 >> 6;
  *(char *)(param_1 + 8) = (char)(uVar1 >> 6);
  *(byte *)(param_1 + 9) = ~(byte)(uVar1 >> 6);
  *(ushort *)(param_1 + 6) = uVar1 >> 6 & 0xff00;
                    /* WARNING: Could not recover jumptable at 0x0801c126. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)(&DAT_0801c12a + (uint)(byte)(&DAT_0801c12a)[uVar1 >> 0xe] * 2))();
  return;
}



/* =========================================================================
 * 0x0801C1AA  sub_0801c1aa  [control]
 * size=14 bytes
 * ========================================================================= */

void sub_0801c1aa(int param_1)

{
  *(undefined2 *)(param_1 + 6) = 0;
  *(undefined4 *)(param_1 + 0x2a) = 0;
  *(undefined4 *)(param_1 + 0x26) = 0;
  return;
}



/* =========================================================================
 * 0x0801C1B8  sub_0801c1b8  [control]
 * size=8 bytes
 * ========================================================================= */

void sub_0801c1b8(int param_1)

{
  *(undefined2 *)(param_1 + 6) = 0x1000;
  return;
}



/* =========================================================================
 * 0x0801C1C0  foc_abs_sqrt_step  [control]
 * size=340 bytes
 * ========================================================================= */

/* FOC abs + sqrt step [med] */

void foc_abs_sqrt_step(short *param_1)

{
  short sVar1;
  ushort uVar2;
  int iVar3;
  short sVar4;
  uint uVar5;
  short sVar6;
  bool bVar7;
  
  sVar6 = *param_1;
  if (sVar6 < 0) {
    *(undefined1 *)(param_1 + 6) = 1;
    sVar6 = -sVar6;
  }
  else {
    *(undefined1 *)(param_1 + 6) = 0;
  }
  sVar4 = param_1[1];
  param_1[0xf] = sVar6;
  if (sVar4 < 0) {
    *(undefined1 *)((int)param_1 + 0xd) = 1;
    sVar4 = -sVar4;
  }
  else {
    *(undefined1 *)((int)param_1 + 0xd) = 0;
  }
  uVar5 = (uint)(ushort)param_1[5] * (uint)(ushort)param_1[3] >> 0xc;
  *(uint *)(param_1 + 8) = uVar5;
  uVar5 = uVar5 * ((uint)(ushort)param_1[2] * 0x24f3 >> 0xe) >> 0xe;
  param_1[0x10] = sVar4;
  sVar1 = (short)uVar5;
  param_1[0xe] = sVar1;
  param_1[0x15] = sVar1;
  if ((char)param_1[4] == '\x01') {
    iVar3 = (int)sVar6;
    uVar5 = uVar5 & 0xffff;
    if (iVar3 < (int)uVar5) {
      *(uint *)(param_1 + 8) = uVar5 * uVar5 - iVar3 * iVar3;
      iVar3 = foc_sqrt_approx();
      param_1[0xb] = (short)iVar3;
      if (iVar3 < param_1[0x10]) {
        param_1[0x10] = (short)iVar3;
      }
      goto LAB_0801c2aa;
    }
    sVar6 = 0;
    param_1[0xf] = sVar1;
  }
  else {
    if ((char)param_1[4] != '\0') {
      iVar3 = (int)sVar4;
      uVar5 = uVar5 & 0xffff;
      if (iVar3 < (int)uVar5) {
        *(uint *)(param_1 + 8) = uVar5 * uVar5 - iVar3 * iVar3;
        iVar3 = foc_sqrt_approx();
        param_1[10] = (short)iVar3;
        if (iVar3 < param_1[0xf]) {
          param_1[0xf] = (short)iVar3;
        }
      }
      else {
        param_1[0x10] = sVar1;
        param_1[0xf] = 0;
      }
      goto LAB_0801c2aa;
    }
    *(int *)(param_1 + 8) = (int)sVar4 * (int)sVar4 + (int)sVar6 * (int)sVar6;
    uVar2 = foc_sqrt_approx();
    param_1[0xc] = uVar2;
    if ((uint)uVar2 <= (uint)(ushort)param_1[0xe]) goto LAB_0801c2aa;
    uVar2 = (ushort)(((ulonglong)(ushort)param_1[0xe] << 0xe) / (ulonglong)(uint)uVar2);
    param_1[0xd] = uVar2;
    param_1[0xf] = (short)((uint)uVar2 * (int)param_1[0xf] >> 0xe);
    sVar6 = (short)((int)param_1[0x10] * (uint)uVar2 >> 0xe);
  }
  param_1[0x10] = sVar6;
LAB_0801c2aa:
  *(int *)(param_1 + 8) =
       (int)param_1[0x10] * (int)param_1[0x10] + (int)param_1[0xf] * (int)param_1[0xf];
  uVar2 = foc_sqrt_approx();
  param_1[0x16] = uVar2;
  uVar5 = (uint)(ushort)param_1[2];
  param_1[0x17] = (short)(((uint)uVar2 * 0x6ed9) / uVar5);
  if ((char)param_1[6] == '\x01') {
    param_1[0xf] = -param_1[0xf];
  }
  sVar6 = param_1[0x10];
  bVar7 = *(char *)((int)param_1 + 0xd) == '\x01';
  if (bVar7) {
    sVar6 = -sVar6;
  }
  if (bVar7) {
    param_1[0x10] = sVar6;
  }
  param_1[0x14] = param_1[1] - sVar6;
  param_1[0x13] = *param_1 - param_1[0xf];
  param_1[0x11] = (short)((param_1[0xf] * 0x6ed9) / (int)uVar5);
  param_1[0x12] = (short)((sVar6 * 0x6ed9) / (int)uVar5);
  return;
}



/* =========================================================================
 * 0x0801C314  ride_control_scheduler_1ms  [control]
 * size=238 bytes
 * ========================================================================= */

/* 1ms/10ms/100ms/1000ms cooperative scheduler for ride assist, torque, PAS, and motor arbiter */

void ride_control_scheduler_1ms(void)

{
  uint uVar1;
  
  pedal_input_tick_1ms();
  rider_power_derate_tick_1ms();
  sub_0800c9c2();
  efficiency_tick_1ms();
  torque_iir_filter_tick_1ms();
  motor_arbiter_tick_1ms();
  model_dispatch_tick_1ms();
  param_service_tick_1ms();
  freewheel_guard_tick_1ms();
  switch((uint)(ushort)g_main_state_ctx._10_2_ % 10) {
  case 0:
    torque_proc_tick_10ms();
    pas_assist_tick_10ms();
    rider_power_energy_tick_10ms();
    break;
  case 2:
    torque_autozero_tick_10ms();
    break;
  case 3:
    speed_limiter_tick_10ms();
    break;
  case 4:
    brake_input_tick_10ms();
    break;
  case 5:
    rider_power_tick_1ms();
  }
  uVar1 = (uint)(ushort)g_main_state_ctx._10_2_ % 100;
  if (uVar1 < 0x31) {
    if (uVar1 == 9) {
      battery_voltage_hysteresis_tick_100ms();
    }
    else if (uVar1 == 0x13) {
      integral_overload_guard_tick_100ms();
    }
    else if (uVar1 == 0x27) {
      battery_soc_tick_100ms();
    }
  }
  else if (uVar1 == 0x31) {
    pas_torque_fusion_tick_100ms();
  }
  else if (uVar1 == 0x4f) {
    fault_bitfield_tick_100ms();
  }
  else if (uVar1 == 0x59) {
    fault_aggregator_tick_100ms();
  }
  g_main_state_ctx._10_2_ = g_main_state_ctx._10_2_ + 1;
  if ((ushort)g_main_state_ctx._10_2_ < 1000) {
    return;
  }
  g_main_state_ctx._10_2_ = 0;
  walk_assist_tick_1s();
  odometer_energy_tick_1s();
  derate_tick_1s();
  speed_derate_tick_1s();
  return;
}



/* =========================================================================
 * 0x0801C408  ctrl_load_all_params  [control]
 * size=2026 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Copy active profile params from g_param_store (0x20004084) into g_ctrl_ctx (0x20003B68) and
   invoke subsystem loaders */

void ctrl_load_all_params(void)

{
  longlong lVar1;
  undefined4 uVar2;
  undefined4 *puVar3;
  
  DAT_20003d1e = (ushort)DAT_20004249 * 100;
  DAT_20003c58 = DAT_20004250;
  DAT_20003c5a = DAT_20004253;
  DAT_20003c5c = DAT_20004651;
  battery_soc_lut_load_params();
  DAT_20003dd6 = DAT_20004261;
  DAT_20003dd8 = _DAT_20004355;
  DAT_20003dda = DAT_20004351;
  DAT_20003dde = DAT_20004357;
  DAT_20003de2 = DAT_2000435b;
  efficiency_load_params();
  _DAT_20003c5e = _DAT_200042c9;
  DAT_20003c60 = DAT_200042cb;
  DAT_20003c64 = DAT_200042cf;
  DAT_20003c68 = DAT_200042d3;
  DAT_20003c6c = (ushort)DAT_2000424a * 100;
  DAT_20003c6e = (ushort)DAT_20004252 * 100;
  DAT_20003c70 = (ushort)DAT_200042c4 * 100;
  DAT_20003d52 = _DAT_20004379;
  DAT_20003dec = DAT_200043a9 * DAT_200043a1 * 100;
  rider_power_load_params();
  DAT_20003c72 = DAT_20004653;
  fault_aggregator_load_params();
  DAT_20003c74 = DAT_200041e8;
  DAT_20003c73 = DAT_20004257;
  DAT_20003c76 = (short)(uint)((ulonglong)((longlong)(int)_DAT_200042e7 * 0x66666667) >> 0x22) -
                 (short)((longlong)(int)_DAT_200042e7 * 0x66666667 >> 0x3f);
  DAT_20003c78 = DAT_200042e9 * 100;
  DAT_20003c7c = _DAT_200042eb * 100;
  DAT_20003c7e = DAT_200042ed * 100;
  DAT_20003c80 = (short)(uint)((ulonglong)((longlong)(int)DAT_200042f1 * 0x66666667) >> 0x22) -
                 (short)((longlong)(int)DAT_200042f1 * 0x66666667 >> 0x3f);
  DAT_20003c82 = (short)(uint)((ulonglong)((longlong)(int)_DAT_200042f3 * 0x66666667) >> 0x22) -
                 (short)((longlong)(int)_DAT_200042f3 * 0x66666667 >> 0x3f);
  DAT_20003c84 = DAT_200042f5 * 100;
  DAT_20003c86 = DAT_200042f7;
  DAT_20003c7a = DAT_200041db;
  puVar3 = (undefined4 *)&DAT_20004557;
  DAT_20003d36 = DAT_2000425b;
  if (DAT_2000425b == '\x01') {
    puVar3 = &DAT_200062c1;
  }
  DAT_20003c88 = *(undefined2 *)puVar3;
  motor_arbiter_load_params();
  DAT_20003c8a = DAT_20004284;
  DAT_20003c8b = DAT_200041eb;
  DAT_20003c8c = (ushort)DAT_200041ed * 10;
  DAT_20003c8e = DAT_200042ff;
  sub_0800f2ae();
  DAT_20003c90 = DAT_20004309;
  DAT_20003c91 = DAT_2000430b * '\n';
  DAT_20003c94 = _DAT_20004311 * 10;
  DAT_20003c96 = DAT_20004313 * 10;
  DAT_20003c98 = _DAT_20004315 * 10;
  DAT_20003c9a = DAT_20004317 * 10;
  DAT_20003c92 = DAT_2000430d;
  DAT_20003c93 = DAT_2000430f;
  assist_curve_load_params();
  DAT_20003ca8 = DAT_20004323;
  DAT_20003cac = (ushort)DAT_20004272;
  DAT_20003caa = (ushort)DAT_20004271;
  DAT_20003cb2 = (ushort)DAT_20004275;
  DAT_20003cb6 = (ushort)DAT_20004277;
  DAT_20003cb4 = (ushort)DAT_20004276;
  DAT_20003cb8 = (ushort)DAT_20004278;
  DAT_20003cba = (ushort)DAT_20004279;
  DAT_20003cbe = (ushort)DAT_2000427a;
  DAT_20003cc6 = (ushort)DAT_2000427e;
  DAT_20003cc0 = (ushort)DAT_2000427b;
  DAT_20003cc8 = (ushort)DAT_2000427f;
  DAT_20003cca = (ushort)DAT_20004280;
  DAT_20003ccc = (ushort)DAT_20004281;
  DAT_20003cce = (ushort)DAT_20004282;
  DAT_20003cd2 = (ushort)DAT_200041c9;
  DAT_20003cd4 = (ushort)DAT_200041ca;
  DAT_20003cda = (ushort)DAT_200041cd;
  DAT_20003cdc = (ushort)DAT_200041ce;
  DAT_20003cde = (ushort)DAT_200041cf;
  DAT_20003ce0 = (ushort)DAT_200041d0;
  DAT_20003ce2 = (ushort)DAT_200041d1;
  DAT_20003ce6 = (ushort)DAT_200041d2;
  DAT_20003ce8 = (ushort)DAT_200041d3;
  DAT_20003cea = (ushort)DAT_200041d4;
  DAT_20003cec = (ushort)DAT_200041d5;
  DAT_20003cae = (ushort)DAT_20004273;
  DAT_20003cb0 = (ushort)DAT_20004274;
  DAT_20003cee = (ushort)DAT_200041d6;
  DAT_20003cf0 = (ushort)DAT_200041d7;
  DAT_20003cc2 = (ushort)DAT_2000427c;
  DAT_20003cc4 = (ushort)DAT_2000427d;
  DAT_20003cf2 = (ushort)DAT_200041d8;
  DAT_20003cf4 = (ushort)DAT_200041d9;
  DAT_20003cbc = 0;
  DAT_20003cd0 = 0;
  DAT_20003cd6 = (ushort)DAT_200041cb;
  DAT_20003cd8 = (ushort)DAT_200041cc;
  DAT_20003ce4 = 0;
  DAT_20003cf6 = (ushort)DAT_200041da;
  DAT_20003ca7 = DAT_20004283;
  sub_0800dd7a();
  DAT_20003cf8 = DAT_2000425f;
  DAT_20003cfa = DAT_2000431b;
  freewheel_guard_load_params();
  DAT_20003cfc = DAT_20004256;
  if ((DAT_20004256 != '\0') && (DAT_20004256 != '\x03')) {
    DAT_2000408a = 0;
    DAT_2000408d._0_1_ = 0;
  }
  DAT_20003cfd = DAT_2000432b;
  DAT_20003cfe = _DAT_2000432d;
  DAT_20003d00 = DAT_2000432f;
  DAT_20003d01 = DAT_20004331;
  DAT_20003d02 = DAT_20004333;
  DAT_20003d03 = DAT_20004335;
  DAT_20003d05 = DAT_20004339;
  DAT_20003d04 = DAT_20004337;
  DAT_20003d06 = DAT_200045e3 / 10 + 1;
  DAT_20003d08 = DAT_2000433b;
  DAT_20003d0a = _DAT_2000433d;
  DAT_20003d0c = DAT_2000433f;
  torque_proc_load_params();
  DAT_20003d0e = ((ushort)DAT_200042c2 + (ushort)DAT_200042c2 * 4) * 2;
  DAT_20003d12 = DAT_2000425e;
  DAT_20003d10 = ((ushort)DAT_200042c3 + (ushort)DAT_200042c3 * 4) * 2;
  DAT_20003d16 = ((ushort)DAT_200042c0 + (ushort)DAT_200042c0 * 4) * 2;
  DAT_20003d18 = (ushort)DAT_200042c1 * 10;
  DAT_20003d13 = DAT_200042c5;
  walk_assist_load_params();
  DAT_20003d22 = _DAT_2000424c / 10;
  DAT_20003d20 = DAT_2000424e / 10;
  DAT_20003d24 = (undefined2)DAT_2000434d;
  DAT_20003d26 = _DAT_20004349;
  DAT_20003d1a = (ushort)DAT_2000424b * 100;
  DAT_20003d1c = DAT_2000434b;
  DAT_20003d28 = DAT_200043fd;
  battery_voltage_load_params();
  DAT_20003d2c = DAT_20004183;
  DAT_20003d2e = DAT_200041dd;
  DAT_20003d30 = DAT_2000426d;
  DAT_20003d32 = (undefined2)DAT_20004325;
  DAT_20003d34 = DAT_20004187;
  DAT_20003d38 = DAT_2000435f;
  DAT_20003d3a = _DAT_20004361;
  _DAT_20003d3c = DAT_20004363;
  DAT_20003d40 = DAT_20004367;
  _DAT_20003d42 = _DAT_20004369;
  DAT_20003d44 = DAT_2000436b;
  _DAT_20003d46 = DAT_2000436d;
  _DAT_20003d4a = DAT_20004371;
  _DAT_20003d4e = DAT_20004375;
  _DAT_20003d54 = DAT_200045e5;
  DAT_20003d58 = DAT_200042f5 * 100;
  DAT_20003d5a = DAT_2000437b;
  DAT_20003d5c = _DAT_2000437d;
  DAT_20003d37 = DAT_2000425d;
  DAT_20003d5e = DAT_2000437f;
  DAT_20003d5f = DAT_20004381;
  DAT_20003d60 = DAT_20004383;
  _DAT_20003d62 = DAT_20004385;
  speed_limiter_load_params();
  DAT_20003d68 = DAT_20004258;
  DAT_20003d6a = (ushort)DAT_20004209;
  DAT_20003d73 = _DAT_2000420a;
  DAT_20003d77 = DAT_2000420e;
  DAT_20003d6c = _DAT_20004343;
  DAT_20003d66 = (undefined1)(((uint)DAT_20004258 * (uint)DAT_20004341) / 0xb4);
  DAT_20003d7e = _DAT_20004213;
  DAT_20003d78 = DAT_2000420f;
  DAT_20003d67 = DAT_200042bf;
  DAT_20003d6e = DAT_20004345;
  DAT_20003d72 = 0;
  DAT_20003d75 = DAT_2000420c;
  DAT_20003d76 = DAT_2000420d;
  DAT_20003d7c = 1;
  DAT_20003d80 = DAT_20004215;
  DAT_20003d84 = DAT_20004219;
  DAT_20003d88 = DAT_2000421d;
  DAT_20003d8c = DAT_20004221;
  DAT_20003d90 = (ushort)DAT_20004227;
  DAT_20003d92 = (ushort)DAT_20004228;
  DAT_20003d96 = (ushort)DAT_20004229;
  DAT_20003d98 = (ushort)DAT_2000422a;
  DAT_20003d9e = (ushort)DAT_2000422d;
  DAT_20003da0 = (ushort)DAT_2000422e;
  DAT_20003da2 = (ushort)DAT_2000422f;
  DAT_20003da4 = (ushort)DAT_20004230;
  DAT_20003da6 = (ushort)DAT_20004231;
  DAT_20003da8 = DAT_200043b9;
  DAT_20003daa = DAT_200043bb;
  DAT_20003dac = (ushort)DAT_20004232;
  DAT_20003dae = (ushort)DAT_20004233;
  DAT_20003db0 = (ushort)DAT_20004234;
  DAT_20003db2 = (ushort)DAT_20004235;
  DAT_20003db4 = (ushort)DAT_20004236;
  DAT_20003db6 = (ushort)DAT_20004237;
  DAT_20003db8 = (ushort)DAT_20004238;
  DAT_20003dba = (ushort)DAT_20004239;
  DAT_20003dbc = (ushort)DAT_2000423a;
  DAT_20003dbe = (ushort)DAT_2000423b;
  DAT_20003dc0 = _DAT_2000423c;
  DAT_20003dc2 = DAT_2000423e;
  _DAT_20003dc4 = (ushort)DAT_2000423f;
  DAT_20003dc8 = DAT_20004242;
  _DAT_20003dca = _DAT_20004244;
  DAT_20003dcc = DAT_20004246;
  DAT_20003dc6 = _DAT_20004240;
  DAT_20003dce = DAT_20004248;
  DAT_20003dd0 = DAT_200043c5;
  DAT_20003dd2 = DAT_200043c7;
  DAT_20003dee = _DAT_200043ab;
  DAT_20003d94 = 0;
  DAT_20003d9a = (ushort)DAT_2000422b;
  DAT_20003d9c = (ushort)DAT_2000422c;
  DAT_20003df2 = DAT_200043af;
  DAT_20003df0 = DAT_200043ad;
  pas_assist_load_params();
  DAT_20003c9c = DAT_200041f0;
  DAT_20003c9d = DAT_200041f1;
  DAT_20003c9e = DAT_200041f1;
  DAT_20003ca0 = _DAT_200041f3;
  DAT_20003c9f = DAT_200041f2;
  DAT_20003ca2 = DAT_200041f5;
  DAT_20003ca6 = DAT_200041f9;
  pas_ramp_load_params_full();
  DAT_20003dd4 = DAT_2000464f;
  derate_load_params();
  DAT_20003de6 = (undefined1)DAT_200043a1;
  DAT_20003de7 = DAT_200043a3;
  DAT_20003de8 = DAT_200043a5 * 10;
  DAT_20003dea = _DAT_200043a7 * 10;
  speed_derate_load_params();
  DAT_20003df4 = DAT_200043c9;
  DAT_20003df6 = DAT_200043cb;
  uVar2 = DAT_20003df6;
  DAT_20003dfa = DAT_200042f5 * 100;
  DAT_20003df6._0_2_ = (short)DAT_200043cb;
  lVar1 = (longlong)((int)(short)DAT_20003df6 << 0xc) * 0x51eb851f;
  DAT_2000110c = DAT_200043c9;
  DAT_2000110e = (short)(uint)((ulonglong)lVar1 >> 0x25) - (short)(lVar1 >> 0x3f);
  DAT_20003df6._2_2_ = (undefined2)((uint)DAT_200043cb >> 0x10);
  DAT_20001116 = 0x700cd;
  DAT_20001110 = DAT_20003df6._2_2_;
  DAT_20001112 = DAT_200042f5 * -100;
  DAT_20003df6 = uVar2;
  return;
}



/* =========================================================================
 * 0x0801CBA6  ctrl_subsystem_init_all  [control]
 * size=56 bytes
 * ========================================================================= */

/* Inits all ctrl subsystems (reset/load) [high] */

void ctrl_subsystem_init_all(void)

{
  ctrl_context_init_pointers();
  sub_0800e84c();
  rider_power_filter_reset();
  sub_0800df08();
  sub_0800ea82();
  rider_power_reset_state();
  sub_0800cacc();
  motor_arbiter_reset_state();
  sub_0800e000();
  sub_0800eee0();
  sub_0800ca2e();
  return;
}



/* =========================================================================
 * 0x0801CBDC  odometer_energy_tick_1s  [control]
 * size=120 bytes
 * ========================================================================= */

/* Odometer/energy counters at 1s [med] */

void odometer_energy_tick_1s(void)

{
  DAT_20003e8c._0_2_ = (ushort)DAT_20003e8c + 1;
  if (0x3b < (ushort)DAT_20003e8c) {
    DAT_20003e88._2_2_ = DAT_20003e88._2_2_ + 1;
    DAT_20003e8c._0_2_ = 0;
    if (0x3b < DAT_20003e88._2_2_) {
      DAT_20003e88._2_2_ = 0;
      DAT_20003e88._0_2_ = (short)DAT_20003e88 + 1;
    }
  }
  if ((DAT_20003c40 != '\0') &&
     (DAT_20003e90._2_2_ = DAT_20003e90._2_2_ + 1, 0x3b < DAT_20003e90._2_2_)) {
    DAT_20003e90._0_2_ = (ushort)DAT_20003e90 + 1;
    DAT_20003e90._2_2_ = 0;
    if (0x3b < (ushort)DAT_20003e90) {
      DAT_20003e90._0_2_ = 0;
      DAT_20003e8c._2_2_ = DAT_20003e8c._2_2_ + 1;
    }
  }
  return;
}



/* =========================================================================
 * 0x0801CC54  sub_0801cc54  [control]
 * size=186 bytes
 * ========================================================================= */

void sub_0801cc54(void)

{
  switch((undefined1)g_bss_2000179c) {
  case 0:
    if (g_bss_20003eec._1_1_ != '\x01') {
      DAT_20003ef1 = 0;
      DAT_20003ef4 = 0;
      DAT_20003efe = 0;
      return;
    }
    break;
  case 1:
    if (DAT_20003ef3 < 5) {
      DAT_20003ef3 = DAT_20003ef3 + 1;
      return;
    }
    DAT_20003ef3 = 0;
    DAT_20003ef1 = 1;
    DAT_20003efe = 1;
    g_bss_2000179c._0_1_ = 3;
    if (9 < DAT_20003ef2) {
      g_bss_2000179c._0_1_ = 2;
      DAT_20003ef1 = 1;
      DAT_20003ef3 = 0;
      DAT_20003efe = 1;
      return;
    }
    DAT_20003ef2 = DAT_20003ef2 + 1;
    return;
  case 2:
    if (DAT_20003ef6 < 100) {
      DAT_20003ef6 = DAT_20003ef6 + 1;
      return;
    }
    g_bss_2000179c._0_1_ = 3;
    DAT_20003ef4 = 1;
    DAT_20003ef6 = 0;
    DAT_20003efe = 1;
    return;
  case 3:
    if (DAT_20003ef9 < 5) {
      DAT_20003ef9 = DAT_20003ef9 + 1;
      return;
    }
    DAT_20003ef9 = 0;
    if (g_bss_20003eec._1_1_ != '\x01') {
      g_bss_2000179c._0_1_ = 0;
      DAT_20003ef1 = 0;
      DAT_20003ef4 = 0;
      DAT_20003efe = 0;
      return;
    }
    if (DAT_20003ef1 == '\0') {
      if (DAT_20003ef4 != '\0') {
        g_bss_2000179c._0_1_ = 2;
        DAT_20003ef9 = 0;
        return;
      }
      return;
    }
    break;
  default:
    return;
  }
  g_bss_2000179c._0_1_ = 1;
  return;
}



/* =========================================================================
 * 0x0801CD12  can_local_tick_and_report  [control]
 * size=66 bytes
 * ========================================================================= */

/* CAN tick + periodic report dispatch [med] */

void can_local_tick_and_report(void)

{
  uint uVar1;
  
  can_protocol_tick_1ms();
  uVar1 = (uint)g_bss_20003f00;
  if ((uVar1 * -0x33333333 >> 1 | uVar1 * -0x80000000) < 0x1999999a) {
    sub_0801cc54();
    uVar1 = (uint)g_bss_20003f00;
  }
  g_bss_20003f00 = (ushort)(uVar1 + 1);
  if (9999 < (uVar1 + 1 & 0xffff)) {
    g_bss_20003f00 = 0;
  }
  return;
}



/* =========================================================================
 * 0x0801CD54  can_ring_init  [control]
 * size=144 bytes
 * ========================================================================= */

/* Inits CAN RX ring buffer (10 entries) [high] */

void can_ring_init(void)

{
  sub_0801cd96(&g_bss_20003f68,10);
  DAT_20003f4a = 0;
  DAT_20003f19 = &g_bss_20003f68;
  DAT_20003f3f = 0;
  can_protocol_ptr_table_init();
  DAT_200017a8 = &DAT_20003f1d;
  g_bss_200017a0._0_2_ = DAT_20003f08;
  g_bss_200017a0._2_2_ = DAT_20003f0a;
  DAT_200017a4 = DAT_20003f06;
  DAT_200017b6 = DAT_200017b6 | 8;
  if (DAT_20003f08 - 1000 < 0x2329) {
    DAT_20003f58 = DAT_20003f58 & 0xfffe;
  }
  else {
    g_bss_200017a0._0_2_ = 2000;
    DAT_20003f58 = DAT_20003f58 | 1;
  }
  return;
}



/* =========================================================================
 * 0x0801CD96  sub_0801cd96  [control]
 * size=18 bytes
 * ========================================================================= */

bool sub_0801cd96(undefined2 *param_1,undefined1 param_2)

{
  bool bVar1;
  
  bVar1 = param_1 != (undefined2 *)0x0;
  if (bVar1) {
    *param_1 = 0;
  }
  if (bVar1) {
    *(undefined1 *)(param_1 + 1) = param_2;
  }
  return bVar1;
}



/* =========================================================================
 * 0x0801CDA8  global_ptr_table_init  [control]
 * size=5684 bytes
 * ========================================================================= */

/* Global pointer-table initializer 0x20001AB8..0x20002A84 (NOT ADC/FOC) [high] */

void global_ptr_table_init(void)

{
  g_bss_20001a88 = 0x20003b62;
  DAT_20001a98 = 0x20003b5c;
  DAT_20001a9c = 0x20003b5e;
  DAT_20001aa0 = &DAT_20003e19;
  DAT_20001aa4 = &DAT_20000cda;
  DAT_20001aa8 = &DAT_200015be;
  DAT_20001aac = &DAT_200011fc;
  DAT_20001ab0 = &DAT_200011fe;
  DAT_20001ab4 = &DAT_20001200;
  DAT_20001ac4 = &DAT_20000a21;
  DAT_20001ac8 = &g_bss_20001168;
  DAT_20001acc = 0x2000116a;
  DAT_20001ad0 = 0x20003b69;
  DAT_20001ad4 = &DAT_20003c02;
  DAT_20001ad8 = &DAT_20003c00;
  DAT_20001adc = &DAT_20003e78;
  DAT_20001af0 = &DAT_20003a5e;
  DAT_20001af4 = &DAT_20003a60;
  DAT_20001af8 = DAT_20003e38;
  DAT_20001afc = DAT_20000c8c;
  DAT_20001b04 = 0x2000127c;
  DAT_20001b10 = &DAT_2000404a;
  DAT_20001b14 = &DAT_20004048;
  DAT_20001b1c = &DAT_20004042;
  DAT_20001b2c = &DAT_20000cf6;
  DAT_20001b30 = &DAT_2000406e;
  DAT_20001b38 = &DAT_20004074;
  DAT_20001b3c = &DAT_20004078;
  DAT_20001b40 = &DAT_20004076;
  DAT_20001b48 = &DAT_20002fd0;
  DAT_20001b4c = &DAT_20002f18;
  DAT_20001b50 = &DAT_20002fe8;
  DAT_20001b54 = &DAT_20002f28;
  DAT_20001b58 = &DAT_20003206;
  DAT_20001b5c = 0x20003208;
  DAT_20001b60 = &DAT_20003204;
  DAT_20001b64 = &DAT_200031fe;
  DAT_20001b68 = &DAT_2000320a;
  DAT_20001b6c = &DAT_2000320c;
  DAT_20001b70 = &DAT_2000320e;
  DAT_20001b74 = &DAT_20003210;
  DAT_20001b78 = &DAT_20003256;
  DAT_20001b7c = &DAT_200032a8;
  DAT_20001b80 = &DAT_200032aa;
  DAT_20001b84 = &DAT_200032ac;
  DAT_20001b88 = &DAT_20001490;
  DAT_20001b8c = &DAT_2000147e;
  DAT_20001b98 = 0x200016fa;
  DAT_20001b9c = &DAT_2000147a;
  DAT_20001ba0 = &DAT_2000151a;
  DAT_20001ba4 = &DAT_20001532;
  DAT_20001ba8 = &DAT_20001534;
  DAT_20001bb0 = &DAT_20001540;
  DAT_20001bb4 = &DAT_20001544;
  DAT_20001bb8 = &DAT_2000154a;
  DAT_20001bbc = &DAT_20001550;
  DAT_20001bc0 = &DAT_2000155e;
  DAT_20001bc4 = &DAT_20001260;
  DAT_20001bc8 = &DAT_20001488;
  DAT_20001bcc = &DAT_20001748;
  DAT_20001bd0 = &DAT_20001734;
  DAT_20001bd4 = 0x20001749;
  DAT_20001bd8 = &DAT_20003a5e;
  DAT_20001bdc = &DAT_200015c2;
  DAT_20001be4 = &DAT_200011fc;
  DAT_20001bec = DAT_20003bdc;
  DAT_20001bf0 = &DAT_20001542;
  DAT_20001bf4 = &DAT_20001478;
  DAT_20001bf8 = &DAT_20001546;
  DAT_20001c48 = &g_bss_200016ec;
  DAT_20001c4c = &DAT_200016f6;
  DAT_20001c68 = &DAT_20000157;
  DAT_20001c30 = (uint)DAT_2000001e;
  DAT_20001c70 = &DAT_20000ced;
  DAT_20001c80 = &DAT_2000115e;
  DAT_20001c84 = &DAT_20001160;
  DAT_20001c2c = (uint)DAT_20000022;
  DAT_20001c34 = DAT_20000024;
  DAT_20001c9c = DAT_20000024;
  DAT_20001c54 = DAT_20000028;
  DAT_20001c98 = DAT_20000028;
  DAT_20001ca4 = DAT_20000038;
  DAT_20001c08 = &DAT_20000018;
  DAT_20001cac = &DAT_20000018;
  DAT_20001ca0 = DAT_2000002c;
  DAT_20001c20 = &DAT_20000020;
  DAT_20001cb4 = &DAT_20000020;
  DAT_20001ca8 = DAT_2000003c;
  DAT_20001c5c = DAT_20000030;
  DAT_20001cc0 = DAT_20000030;
  DAT_20001c14 = &DAT_2000001c;
  DAT_20001cb0 = &DAT_2000001c;
  DAT_20001cc4 = DAT_20000034;
  DAT_20001c40 = DAT_20000040;
  DAT_20001cbc = DAT_20000040;
  DAT_20001cc8 = &DAT_20000cfa;
  DAT_20001ae4 = 0x20000cf4;
  DAT_20001ccc = &DAT_20000cf8;
  DAT_20001b28 = 0x20000cf4;
  DAT_20001cfc = 0x20000cf4;
  DAT_20001cd8 = &DAT_20000cfc;
  DAT_20001b00 = &DAT_20000d0a;
  DAT_20001d00 = &DAT_20000d0a;
  DAT_20001cdc = &DAT_20000d04;
  DAT_20001d04 = &DAT_20000d0c;
  DAT_20001ce4 = &DAT_20000d14;
  DAT_20001d08 = 0x20003b6f;
  DAT_20001ce8 = &DAT_20000d12;
  DAT_20001d0c = 0x20003b70;
  DAT_20001cec = &DAT_20000cfe;
  DAT_20001d10 = 0x20003b71;
  DAT_20001cf0 = &DAT_20000d00;
  DAT_20001d14 = &DAT_20003b80;
  DAT_20001cf4 = &DAT_20000d02;
  DAT_20001d18 = &DAT_20003b82;
  DAT_20001c6c = &DAT_20000156;
  DAT_20001cf8 = &DAT_20000154;
  DAT_20001d1c = 0x20003b84;
  DAT_20001c74 = &DAT_2000008c;
  DAT_20001ae8 = 0x20003b88;
  DAT_20001c04 = 0x20003b88;
  DAT_20001d20 = 0x20003b88;
  DAT_20001d24 = &DAT_20003b8e;
  DAT_20001d28 = &DAT_20003b96;
  DAT_20001d2c = &DAT_20003b9f;
  DAT_20001d30 = &DAT_20003ba1;
  DAT_20001d34 = &DAT_20003bac;
  DAT_20001d38 = &DAT_20003bc4;
  DAT_20001d3c = &DAT_20003c40;
  DAT_20001d44 = &DAT_20003bc7;
  DAT_20001d4c = DAT_20003bf0;
  DAT_20001a90 = &DAT_20003dfc;
  DAT_20001d54 = &DAT_20003dfc;
  DAT_20001d50 = DAT_20003bf4;
  DAT_20001d58 = &DAT_20003e00;
  DAT_20001d48 = DAT_20003bec;
  DAT_20001abc = 0x20003e0e;
  DAT_20001ac0 = &DAT_20003e0c;
  DAT_20001d60 = &DAT_20003e0c;
  DAT_20001d64 = 0x20003e0e;
  DAT_20001d68 = &DAT_20003e10;
  DAT_20001d70 = 0x20003e14;
  DAT_20001d6c = &DAT_20003e12;
  DAT_20001d74 = 0x20003e1a;
  DAT_20001d78 = 0x20003e1a;
  DAT_20001d7c = DAT_20003e60;
  DAT_20001d80 = DAT_20003e40;
  DAT_20001d8c = 0x20004036;
  DAT_20001d90 = &DAT_20004038;
  DAT_20001d94 = &DAT_2000403a;
  DAT_20001b0c = &DAT_2000403c;
  DAT_20001d98 = &DAT_2000403c;
  DAT_20001d9c = &DAT_20004040;
  DAT_20001dac = &DAT_2000404c;
  DAT_20001b24 = &DAT_2000404e;
  DAT_20001db0 = &DAT_2000404e;
  DAT_20001db4 = 0x20004050;
  DAT_20001b20 = &DAT_20004052;
  DAT_20001db8 = &DAT_20004052;
  DAT_20001dbc = &DAT_20004054;
  DAT_20001dc0 = 0x20004056;
  DAT_20001dc8 = &DAT_20002c84;
  DAT_20001dcc = &DAT_20002c85;
  DAT_20001dd0 = &DAT_20002c86;
  DAT_20001dd4 = &DAT_20002c88;
  DAT_20001dd8 = 0x20002c8a;
  DAT_20001ddc = &DAT_20002c8c;
  DAT_20001de0 = 0x20002c8e;
  DAT_20001de4 = 0x20002c92;
  DAT_20001de8 = &DAT_20002c90;
  DAT_20001dec = &DAT_20004064;
  DAT_20001df0 = 0x20004066;
  DAT_20001df4 = &DAT_20004068;
  DAT_20001df8 = &DAT_2000406a;
  DAT_20001b08 = &g_foc_cmd;
  DAT_20001b44 = &DAT_2000406b;
  DAT_20001dfc = &DAT_2000406b;
  DAT_20001d88 = &g_foc_cmd;
  DAT_20001a94 = &DAT_20002bd2;
  DAT_20001dc4 = &DAT_20002bd2;
  DAT_20001b34 = 0x20004070;
  DAT_20001e00 = &DAT_20004072;
  DAT_20001e04 = 0x20004070;
  DAT_20001e08 = &DAT_200032d2;
  DAT_20001e0c = &DAT_20003300;
  DAT_20001e10 = &DAT_2000330c;
  DAT_20001e14 = &DAT_200032d8;
  DAT_20001e18 = &DAT_200032de;
  DAT_20001e1c = &DAT_200032da;
  DAT_20001e20 = 0x200032b6;
  DAT_20001e24 = &DAT_200032b8;
  DAT_20001e28 = &DAT_200032e0;
  DAT_20001e2c = &DAT_20003304;
  DAT_20001e30 = &DAT_200032ea;
  DAT_20001e34 = &DAT_20003306;
  DAT_20001e38 = &DAT_20003302;
  DAT_20001e3c = &DAT_2000330d;
  DAT_20001e40 = &DAT_200032ba;
  DAT_20001e44 = &DAT_200032bc;
  DAT_20001e48 = &DAT_20002c0d;
  DAT_20001e4c = &DAT_20002bc8;
  DAT_20001e50 = &DAT_20002c1c;
  DAT_20001e54 = &DAT_20002c1e;
  DAT_20001e58 = &DAT_20002c20;
  DAT_20001e5c = &DAT_20002c22;
  DAT_20001e60 = &DAT_20002c24;
  DAT_20001e64 = &DAT_20002c26;
  DAT_20001e68 = &DAT_20002c28;
  DAT_20001e70 = &DAT_20002c80;
  DAT_20001e6c = &DAT_20002c76;
  DAT_20001e78 = &DAT_20000ac2;
  DAT_20001aec = &DAT_20000cbc;
  DAT_20001e74 = &DAT_20000cbc;
  DAT_20001e7c = &DAT_200032fc;
  DAT_20001e80 = &DAT_200032cc;
  DAT_20001e84 = &DAT_200032ce;
  DAT_20001e88 = &DAT_200012b4;
  DAT_20001e90 = &DAT_2000128c;
  DAT_20001e8c = 0x200012b6;
  DAT_20001ea0 = &DAT_20003e51;
  DAT_20001e94 = &DAT_2000128e;
  DAT_20001ea4 = &DAT_200012a8;
  DAT_20001eac = &DAT_20001760;
  DAT_20001eb0 = &DAT_20001764;
  DAT_20001eb4 = &DAT_20001768;
  DAT_20001ec4 = &DAT_2000176a;
  DAT_20001ecc = &DAT_20001558;
  DAT_20001edc = &DAT_20001716;
  DAT_20001eb8 = &DAT_20001762;
  DAT_20001bac = &DAT_2000153c;
  DAT_20001ec8 = &DAT_2000153c;
  DAT_20001ee4 = &DAT_20001240;
  DAT_20001ed8 = &DAT_20001714;
  DAT_20001ef8 = &DAT_20000b26;
  DAT_20001ee0 = &DAT_20001718;
  DAT_20001f00 = &DAT_20000b2a;
  DAT_20001efc = &DAT_20000b28;
  DAT_20001f04 = &DAT_20000b2c;
  DAT_20001f0c = 0x20004002;
  DAT_20001f10 = &DAT_20004004;
  DAT_20001f14 = &DAT_20004006;
  DAT_20001f18 = &DAT_20004008;
  DAT_20001f1c = &DAT_2000400a;
  DAT_20001f20 = &DAT_2000400c;
  DAT_20001f24 = &DAT_2000400e;
  DAT_20001f28 = &DAT_20004010;
  DAT_20001f2c = &DAT_20004012;
  DAT_20001f30 = &DAT_20004014;
  DAT_20001f34 = 0x20004016;
  DAT_20001f38 = &DAT_20004018;
  DAT_20001f3c = 0x2000401a;
  DAT_20001f40 = &DAT_2000401c;
  DAT_20001cd0 = &DAT_20000cf2;
  DAT_20001cd4 = &DAT_20000138;
  DAT_20001f08 = &g_bss_20004000;
  DAT_20001f44 = &DAT_2000401e;
  DAT_20001f48 = &DAT_2000006c;
  DAT_20001f4c = &DAT_2000006e;
  DAT_20001f50 = &DAT_20000076;
  DAT_20001f54 = &DAT_20000070;
  DAT_20001f58 = &DAT_20000074;
  DAT_20001f74 = DAT_2000002c;
  DAT_20001f78 = &g_torque_hw_ctx;
  DAT_20001f80 = &DAT_20003730;
  DAT_20001ce0 = &DAT_20000d06;
  DAT_20001f84 = &DAT_20000d06;
  DAT_20001f88 = &DAT_20003130;
  DAT_20001f8c = &DAT_20003132;
  DAT_20001f90 = &DAT_20003134;
  DAT_20001f94 = &DAT_20003136;
  DAT_20001f98 = &DAT_2000315c;
  DAT_20001f9c = &DAT_20003184;
  DAT_20001c7c = &DAT_2000008a;
  DAT_20001c78 = &DAT_20000088;
  DAT_20001fa0 = &DAT_200031ac;
  DAT_20001fa4 = &DAT_200031d4;
  DAT_20001fa8 = &DAT_200031d8;
  DAT_20001fac = &DAT_200031da;
  DAT_20001cb8 = 0;
  DAT_20001f7c = 0x20003726;
  DAT_20001c94 = 0;
  DAT_20001c88 = 0;
  DAT_20001c60 = 0;
  DAT_20001c64 = 0;
  DAT_20001fb0 = &DAT_200031dc;
  DAT_20001fb4 = &DAT_200031de;
  DAT_20001fb8 = &DAT_200030be;
  DAT_20001fbc = &DAT_200031e0;
  DAT_20001fc0 = &DAT_200031e2;
  DAT_20001c58 = 0;
  DAT_20001c50 = 0;
  DAT_20001c44 = 0;
  DAT_20001c38 = 0;
  DAT_20001c3c = 0;
  DAT_20001fc4 = &DAT_200031e4;
  DAT_20001fc8 = &DAT_200030e4;
  DAT_20001fcc = &DAT_2000313c;
  DAT_20001c24 = 0;
  DAT_20001c28 = 0;
  DAT_20001fd0 = &DAT_2000313e;
  DAT_20001c18 = 0;
  DAT_20001c1c = 0;
  DAT_20001fd4 = &DAT_20003164;
  DAT_20001c0c = 0;
  DAT_20001c10 = 0;
  DAT_20001fd8 = &DAT_20003166;
  DAT_20001fdc = &DAT_2000314a;
  DAT_20001c00 = &DAT_200012b0;
  DAT_20001bfc = &DAT_20003a5c;
  DAT_20001fe0 = &DAT_20003148;
  DAT_20001fe4 = &DAT_2000318c;
  DAT_20001fe8 = &DAT_2000318e;
  DAT_20001fec = &DAT_200031b4;
  DAT_20001ff0 = &DAT_200031b6;
  DAT_20001be8 = &DAT_20000cf2;
  DAT_20001be0 = &DAT_20003e06;
  DAT_20001ff4 = &DAT_200030f2;
  DAT_20001ff8 = &DAT_200030f4;
  DAT_20001ffc = &DAT_200030e6;
  DAT_20002000 = &DAT_200030e8;
  DAT_20002004 = &DAT_200030ec;
  DAT_20002008 = &DAT_20003636;
  DAT_2000200c = &DAT_2000363a;
  DAT_20002010 = &DAT_2000363e;
  DAT_20002014 = 0x20003640;
  DAT_20002018 = &DAT_2000368a;
  DAT_2000201c = &DAT_20003656;
  DAT_20002020 = &DAT_2000363c;
  DAT_20002024 = &DAT_2000368c;
  DAT_20002028 = &DAT_20003638;
  DAT_2000202c = &DAT_20003630;
  DAT_20002030 = &DAT_20003631;
  DAT_20002050 = &DAT_200035bc;
  DAT_20002054 = &DAT_200035d0;
  DAT_2000205c = 0x200035b6;
  DAT_20002060 = &DAT_200035b8;
  DAT_20002064 = &DAT_200035c4;
  DAT_20002068 = &DAT_200035c6;
  DAT_2000206c = &DAT_200035c8;
  DAT_20002070 = &DAT_200035ca;
  DAT_20002034 = &DAT_20003688;
  DAT_20002074 = &DAT_200035cc;
  DAT_20002058 = &g_bss_200035b4;
  DAT_20002078 = &DAT_200035ce;
  DAT_20002088 = &DAT_20003520;
  DAT_2000208c = &DAT_20003576;
  DAT_20002090 = &DAT_2000357c;
  DAT_20002094 = &DAT_20003570;
  DAT_2000204c = &DAT_200035be;
  DAT_20001b90 = &DAT_2000147c;
  DAT_2000209c = &DAT_200035eb;
  DAT_200020cc = &DAT_2000147c;
  DAT_200020a0 = &DAT_200035ea;
  DAT_200020d0 = &DAT_20001722;
  DAT_200020a8 = 0x200035e6;
  DAT_200020d4 = &DAT_20001750;
  DAT_200020ac = &DAT_200035e8;
  DAT_200020dc = &DAT_20000ca8;
  DAT_200020b0 = &DAT_200035f4;
  DAT_200020b4 = &DAT_200035f6;
  DAT_20001f68 = &DAT_200035ee;
  DAT_200020b8 = &DAT_200035ee;
  DAT_200020a4 = &g_bss_200035e4;
  DAT_20001a8c = &DAT_20001244;
  DAT_200020c0 = &DAT_200035f9;
  DAT_20001d40 = &DAT_20003bc5;
  DAT_200020c8 = &DAT_20000cd4;
  DAT_20001b94 = &g_torque_ctx;
  DAT_200020bc = &DAT_200035f8;
  DAT_20001b18 = 0;
  DAT_20001ab8 = &DAT_20003e06;
  DAT_20001ae0 = &DAT_20000cf2;
  DAT_20001d5c = 0;
  DAT_20001d84 = 0;
  DAT_20001da0 = 0;
  DAT_20001da4 = 0;
  DAT_20001e98 = &DAT_20001390;
  DAT_20001eec = &DAT_200016c2;
  DAT_20001ef4 = &DAT_200016c4;
  DAT_20001f5c = &DAT_20000078;
  DAT_20001f60 = &DAT_20000072;
  DAT_20002048 = &DAT_2000171a;
  DAT_20001da8 = 0;
  DAT_20001e9c = 0;
  DAT_20001ea8 = 0;
  DAT_20001ebc = 0;
  DAT_20001ec0 = 0;
  DAT_20001ed0 = 0;
  DAT_20001ed4 = 0;
  DAT_20001ee8 = 0;
  DAT_20001ef0 = 0;
  DAT_20001f64 = 0;
  DAT_20001f6c = 0;
  DAT_20001f70 = 0;
  DAT_20002038 = 0;
  DAT_2000203c = 0;
  DAT_20002040 = 0;
  DAT_20002044 = 0;
  DAT_2000207c = 0;
  DAT_20002080 = 0;
  DAT_20002084 = 0;
  DAT_20002098 = 0;
  DAT_200020c4 = 0;
  DAT_200020d8 = 0;
  DAT_20001c8c = DAT_20001c30;
  DAT_20001c90 = DAT_20001c2c;
  __aeabi_memclr4(&DAT_200020e0,0x18);
  DAT_200020fc = 0x803a14a;
  DAT_20002104 = &DAT_0803c800;
  DAT_20002110 = &DAT_20008bd8;
  DAT_20002114 = 0x20008bda;
  DAT_2000212c = &DAT_20008c14;
  DAT_200020f8 = 0x803a18a;
  DAT_20002100 = &DAT_0803c840;
  DAT_2000210c = &DAT_20008bd6;
  DAT_20002118 = &DAT_20008bdc;
  DAT_20002120 = &DAT_20008be0;
  DAT_20002130 = &DAT_20008c16;
  DAT_20002150 = &DAT_20008c28;
  DAT_2000211c = 0x20008bde;
  DAT_20002124 = 0x20008be2;
  DAT_20002128 = &DAT_20008be4;
  DAT_20002134 = &DAT_20008c18;
  DAT_20002138 = &DAT_20008c1a;
  DAT_20002140 = &DAT_20008c1e;
  DAT_20002154 = 0x20008c2a;
  DAT_20002170 = &DAT_20008c38;
  DAT_2000213c = 0x20008c1c;
  DAT_20002144 = 0x20008c20;
  DAT_20002148 = &DAT_20008c22;
  DAT_2000214c = 0x20008c24;
  DAT_20002158 = &DAT_20008c2c;
  DAT_20002160 = &DAT_20008c2e;
  DAT_20002174 = 0x20008c3a;
  DAT_20002178 = &DAT_20008c3c;
  DAT_20002108 = &DAT_20008bd4;
  DAT_2000215c = &DAT_20008c30;
  DAT_20002164 = &DAT_20008c46;
  DAT_20002168 = &DAT_20008c34;
  DAT_2000216c = 0x20008c36;
  DAT_2000217c = 0x20008c3e;
  DAT_20002180 = &DAT_20008c26;
  DAT_20002184 = &DAT_20008c40;
  DAT_20002188 = 0x20004096;
  DAT_20002190 = &DAT_20004098;
  DAT_20002194 = &DAT_20004099;
  DAT_200021b0 = &DAT_200040a6;
  DAT_20002198 = &DAT_2000409b;
  DAT_200021bc = &DAT_20004183;
  DAT_200021c0 = 0x20004184;
  DAT_200021c4 = &DAT_20004185;
  DAT_200021d8 = &DAT_200040b2;
  DAT_200021dc = &DAT_200040b3;
  DAT_200021e0 = &DAT_200040b5;
  DAT_200021ec = &DAT_200040ba;
  DAT_20002200 = &DAT_200040d7;
  DAT_20002204 = &DAT_200040d8;
  DAT_20002208 = &DAT_200040fc;
  DAT_2000220c = &DAT_200040fd;
  DAT_20002220 = &DAT_2000411f;
  DAT_20002228 = &DAT_20004121;
  DAT_2000222c = &DAT_20004120;
  DAT_20002230 = &DAT_2000412e;
  DAT_2000219c = &DAT_2000409c;
  DAT_20002234 = &DAT_2000412f;
  DAT_20002240 = &DAT_20008c56;
  DAT_20002238 = &DAT_200040f7;
  DAT_20002248 = &DAT_200040da;
  DAT_20002244 = &DAT_20008c54;
  DAT_20002254 = &DAT_200040df;
  DAT_2000224c = &DAT_200040dc;
  DAT_20002258 = &DAT_200040e0;
  DAT_20002260 = DAT_20000d48 + 2;
  DAT_20002264 = DAT_20000d48 + 4;
  DAT_20002268 = DAT_20000d48 + 6;
  DAT_2000226c = DAT_20000d48 + 8;
  DAT_20002270 = DAT_20000d58;
  DAT_20002274 = DAT_20000d58 + 2;
  DAT_20002278 = &DAT_20004161;
  DAT_200021a0 = &DAT_2000409e;
  DAT_200021a8 = &DAT_200040a2;
  DAT_2000225c = DAT_20000d48;
  DAT_2000227c = DAT_20000d5c;
  DAT_20002280 = DAT_20000d5c + 2;
  DAT_20002284 = DAT_20000d48 + 10;
  DAT_20002288 = &DAT_20003c6c;
  DAT_2000228c = &DAT_20003c6e;
  DAT_20002290 = &DAT_20001294;
  DAT_20002294 = 0x20001296;
  DAT_20002298 = DAT_20000a40;
  DAT_2000229c = DAT_20000a40 + 2;
  DAT_200022a0 = DAT_20000a3c;
  DAT_200022a4 = DAT_20000a3c + 2;
  DAT_200022a8 = DAT_20000a38;
  DAT_200022ac = DAT_20000a38 + 2;
  DAT_200022b4 = DAT_20000a34 + 2;
  DAT_200022b8 = &DAT_20003d1e;
  DAT_200022bc = &DAT_20003d20;
  DAT_200022c0 = &DAT_20003d26;
  DAT_200022c4 = &DAT_20003d22;
  DAT_200022b0 = DAT_20000a34;
  DAT_200022c8 = &DAT_20003d1a;
  DAT_200022d8 = &DAT_20000cf2;
  DAT_200022dc = &g_data_20000dc4;
  DAT_200022e4 = &DAT_20003582;
  DAT_200022ec = &DAT_20003588;
  DAT_200022e0 = 0x20000dc6;
  DAT_200022f4 = &DAT_2000351e;
  DAT_200022e8 = &DAT_20003586;
  DAT_200022f0 = &DAT_20003544;
  DAT_200022fc = 0x8003018;
  DAT_20002304 = 0x800301c;
  DAT_20002308 = &DAT_20003c7c;
  DAT_200021cc = &DAT_200040aa;
  DAT_200021d0 = &DAT_200040ac;
  DAT_200021d4 = &DAT_200040b0;
  DAT_200021e4 = &DAT_200040b7;
  DAT_200021e8 = &DAT_200040b9;
  DAT_200021f0 = &DAT_200040bc;
  DAT_200021f8 = &DAT_200040d4;
  DAT_200021fc = &DAT_200040d6;
  DAT_2000218c = &DAT_20004094;
  DAT_20002300 = 0x800301a;
  DAT_20002224 = &DAT_2000411e;
  DAT_200021a4 = &DAT_200040a0;
  DAT_200021c8 = &DAT_200040a9;
  DAT_20002250 = &DAT_200040de;
  DAT_200021ac = &DAT_200040a4;
  DAT_200021b4 = &DAT_200040a7;
  DAT_200021b8 = &DAT_200040a8;
  DAT_200021f4 = 0;
  DAT_20002210 = 0;
  DAT_20002214 = 0;
  DAT_20002218 = 0;
  DAT_2000221c = 0;
  DAT_2000223c = 0;
  DAT_200022cc = 0;
  DAT_200022d0 = 0;
  DAT_200022d4 = 0;
  DAT_200022f8 = 0;
  __aeabi_memclr4(&DAT_2000230c,0x18);
  DAT_20002324 = &DAT_20001144;
  DAT_20002328 = &DAT_20001138;
  DAT_2000232c = &DAT_20001158;
  DAT_20002330 = &DAT_20001150;
  DAT_20002334 = &DAT_20001151;
  __aeabi_memclr4(&DAT_20002338,0x14);
  DAT_2000235c = &DAT_20003f4c;
  DAT_2000234c = &DAT_200062c1;
  DAT_20002350 = 0x200062c3;
  DAT_2000236c = &DAT_20003f50;
  DAT_20002370 = &DAT_20003f52;
  DAT_20002360 = &DAT_20003f4d;
  DAT_20002364 = &DAT_20003f4e;
  DAT_20002368 = &DAT_20003f4f;
  DAT_20002374 = &DAT_20004162;
  DAT_20002388 = 0x20001676;
  DAT_2000238c = &DAT_20001568;
  DAT_20002390 = &DAT_2000156a;
  DAT_20002354 = 0;
  DAT_20002358 = 0;
  DAT_20002378 = 0;
  DAT_2000237c = 0;
  DAT_20002380 = 0;
  DAT_20002384 = 0;
  DAT_20002394 = &DAT_2000156c;
  DAT_20002398 = &DAT_2000156e;
  DAT_2000239c = &DAT_20001570;
  DAT_200023a0 = &DAT_20001572;
  DAT_200023a4 = &DAT_20001574;
  DAT_200023a8 = &DAT_20001576;
  __aeabi_memclr4(&DAT_200023ac,0x8c);
  DAT_20002438 = &DAT_2000170d;
  DAT_2000243c = 0x2000170e;
  DAT_20002440 = &DAT_2000171a;
  __aeabi_memclr4(&DAT_20002444,0x44);
  DAT_20002488 = &DAT_200016c2;
  DAT_20002490 = &DAT_200016c4;
  DAT_20002494 = &DAT_200016c6;
  DAT_2000248c = 0;
  __aeabi_memclr4(&DAT_20002498,0x2c);
  DAT_200024c4 = &DAT_20002d8a;
  DAT_200024d0 = &DAT_20002db8;
  DAT_200024c8 = &DAT_20002d88;
  DAT_200024cc = &DAT_20002dba;
  __aeabi_memclr4(&DAT_200024d4,0x34);
  DAT_20002508 = &DAT_20003016;
  DAT_2000250c = &DAT_20003014;
  DAT_20002510 = &DAT_20003046;
  DAT_20002514 = &DAT_20003044;
  __aeabi_memclr4(&DAT_20002518,0x70);
  DAT_20002590 = &DAT_2000007c;
  DAT_200025a0 = &DAT_20000088;
  DAT_20002588 = &DAT_20000072;
  DAT_200025c0 = &DAT_200035e2;
  DAT_20002594 = &DAT_2000007e;
  DAT_20002598 = &DAT_20000082;
  DAT_2000259c = &DAT_20000084;
  DAT_200025a4 = &DAT_2000008a;
  DAT_2000258c = &DAT_20000078;
  DAT_200025ac = &DAT_200000da;
  DAT_200025b0 = &DAT_200000dc;
  DAT_200025b4 = &DAT_200000e4;
  DAT_200025c4 = &DAT_200000c6;
  DAT_200025a8 = &DAT_200000d8;
  DAT_200025b8 = &DAT_200000de;
  DAT_200025bc = &DAT_200000e6;
  DAT_200025c8 = &DAT_20000cdd;
  DAT_200025cc = &DAT_20000cdc;
  DAT_200025d0 = &DAT_200035de;
  DAT_200025d4 = &DAT_200035e0;
  DAT_200025d8 = 0;
  DAT_200025e8 = &DAT_20000a86;
  DAT_200025ec = &DAT_20003542;
  DAT_200025f0 = &DAT_20000138;
  DAT_200025dc = 0;
  DAT_200025e0 = &DAT_20000a82;
  DAT_200025e4 = &DAT_20000a84;
  __aeabi_memclr4(&DAT_200025f4,0x18);
  DAT_2000260c = &DAT_2000365c;
  DAT_20002610 = &DAT_2000361e;
  __aeabi_memclr4(&DAT_20002614,0x34);
  DAT_2000264c = &DAT_200036ae;
  DAT_20002648 = &DAT_200036ac;
  DAT_20002650 = &DAT_2000013c;
  DAT_20002654 = 0;
  DAT_20002658 = &DAT_2000016e;
  DAT_2000265c = 0;
  DAT_20002660 = &DAT_20003500;
  DAT_20002664 = &DAT_200034a2;
  DAT_20002668 = &DAT_200034a6;
  DAT_2000266c = &DAT_200034a8;
  DAT_20002670 = &DAT_200034d6;
  DAT_20002674 = &DAT_200034d2;
  DAT_20002678 = &DAT_200034d4;
  DAT_20002688 = &DAT_200036ec;
  DAT_2000267c = &DAT_200034cc;
  DAT_20002680 = &DAT_200034d0;
  DAT_20002684 = &DAT_200034ce;
  __aeabi_memclr4(&DAT_2000268c,0x2c);
  DAT_200026b8 = &DAT_2000379e;
  DAT_200026bc = &DAT_200037a4;
  DAT_200026c0 = 0;
  DAT_200026c4 = 0;
  DAT_200026c8 = 0;
  DAT_200026cc = 0;
  DAT_200026d0 = &DAT_200037b4;
  DAT_200026d4 = &DAT_200037b6;
  __aeabi_memclr4(&DAT_200026d8,0x14);
  DAT_200026ec = &DAT_200037de;
  DAT_200026f0 = &DAT_20003a5c;
  DAT_2000270c = &DAT_20001600;
  DAT_20002718 = &DAT_20003e06;
  DAT_20002700 = &DAT_200037f0;
  DAT_2000271c = &DAT_20001244;
  DAT_20002724 = 0x20001676;
  DAT_20002708 = &DAT_200015da;
  DAT_20002710 = &DAT_2000167c;
  DAT_20002730 = &DAT_20001644;
  DAT_200026f4 = 0;
  DAT_200026f8 = 0;
  DAT_200026fc = 0;
  DAT_20002704 = 0;
  DAT_20002714 = &DAT_20001680;
  DAT_20002720 = &DAT_20001674;
  DAT_20002728 = 0;
  DAT_2000272c = 0;
  __aeabi_memclr4(&DAT_20002734,0x54);
  DAT_20002788 = &DAT_200012b2;
  DAT_2000278c = &DAT_200012cc;
  DAT_20002790 = &DAT_200012d0;
  DAT_20002794 = &DAT_200012b0;
  DAT_20002798 = &DAT_200012dc;
  __aeabi_memclr4(&DAT_2000279c,0x6c);
  DAT_2000280c = &DAT_2000139a;
  DAT_20002828 = &DAT_20001390;
  DAT_2000282c = &DAT_200013a3;
  DAT_20002808 = &DAT_2000138f;
  DAT_20002810 = &DAT_2000139c;
  DAT_20002814 = &DAT_2000139e;
  DAT_20002818 = &DAT_200013a0;
  DAT_2000281c = &DAT_20001392;
  DAT_20002820 = &DAT_20001394;
  DAT_20002824 = &DAT_200013a4;
  __aeabi_memclr4(&DAT_20002830,0x58);
  DAT_20002888 = &DAT_20001434;
  DAT_2000288c = &DAT_20001432;
  DAT_20002890 = &DAT_200013d6;
  DAT_20002894 = &DAT_200013f4;
  DAT_20002898 = &DAT_200013f6;
  DAT_2000289c = &DAT_200013f8;
  DAT_200028a0 = &DAT_200013fa;
  DAT_200028a4 = &DAT_200013fc;
  DAT_200028a8 = &DAT_200013fe;
  DAT_200028ac = &DAT_20001400;
  DAT_200028b0 = &DAT_20001402;
  DAT_200028b4 = &DAT_20001404;
  DAT_200028c4 = &DAT_20001464;
  DAT_200028b8 = &DAT_2000142c;
  DAT_200028bc = &DAT_2000146a;
  DAT_200028c0 = &DAT_20001460;
  DAT_200028c8 = &DAT_2000141c;
  DAT_200028cc = &DAT_2000146e;
  DAT_200028d0 = &DAT_200013b4;
  DAT_200028d4 = DAT_200013b8;
  DAT_200028d8 = DAT_200013bc;
  DAT_200028dc = &DAT_20008c0a;
  DAT_200028e0 = &DAT_20008c0c;
  DAT_200028e4 = &DAT_20008c0e;
  DAT_200028e8 = &DAT_20008c10;
  DAT_200028ec = &DAT_20008c6c;
  DAT_200028f0 = 0x20008c6e;
  __aeabi_memclr4(&DAT_200028f4,0x94,0x20008c6e,&DAT_200028f4);
  DAT_20002988 = &DAT_20000d64;
  __aeabi_memclr4(&DAT_2000298c,0x80);
  DAT_20002a0c = &DAT_20004098;
  DAT_20002a10 = &DAT_20004099;
  DAT_20002a14 = &DAT_2000409b;
  DAT_20002a18 = &DAT_2000409c;
  DAT_20002a1c = &DAT_2000409e;
  DAT_20002a20 = &DAT_200040a0;
  DAT_20002a24 = &DAT_200040a2;
  DAT_20002a28 = &DAT_200040a4;
  DAT_20002a2c = &DAT_200040a6;
  DAT_20002a30 = &DAT_200040a7;
  DAT_20002a34 = &DAT_200040a8;
  DAT_20002a38 = &DAT_200040a9;
  DAT_20002a3c = &DAT_200040aa;
  DAT_20002a40 = &DAT_200040ac;
  DAT_20002a44 = &DAT_200040ad;
  DAT_20002a48 = &DAT_200040ae;
  DAT_20002a4c = &DAT_200040af;
  DAT_20002a50 = &DAT_200040b0;
  DAT_20002a54 = &DAT_200040b7;
  DAT_20002a58 = &DAT_200040bc;
  DAT_20002a5c = &DAT_200040b9;
  DAT_20002a60 = &DAT_200040de;
  DAT_20002a64 = &DAT_200040e1;
  DAT_20002a68 = &DAT_200040e3;
  DAT_20002a6c = &DAT_200040d6;
  DAT_20002a70 = &DAT_200040d4;
  DAT_20002a74 = &DAT_20003bc5;
  DAT_20002a78 = &DAT_2000411e;
  DAT_20002a7c = &DAT_20003bc8;
  DAT_20002a80 = &DAT_20003bcd;
  DAT_20002a84 = &DAT_20003bce;
  return;
}



/* =========================================================================
 * 0x0801E4A0  foc_cmd_report_tick  [control]
 * size=94 bytes
 * ========================================================================= */

/* Periodic FOC command/report dispatch [med] */

void foc_cmd_report_tick(void)

{
  if ((uint)(ushort)g_bss_20004020 % 100 == 0x13) {
    sub_08011538();
  }
  else if ((uint)(ushort)g_bss_20004020 % 100 == 9) {
    g_bss_20004024._0_1_ = DAT_2000415f & 0x7f;
    sub_0801e4fe();
  }
  g_bss_20004020._0_2_ = (ushort)g_bss_20004020 + 1;
  if (0x7c < (ushort)g_bss_20004020 >> 3) {
    g_bss_20004020._0_2_ = 0;
  }
  return;
}



/* =========================================================================
 * 0x0801E4FE  sub_0801e4fe  [control]
 * size=34 bytes
 * ========================================================================= */

void sub_0801e4fe(void)

{
  uint uVar1;
  
  uVar1 = (uint)(byte)g_bss_20004024;
  if (0x1f < uVar1) {
    uVar1 = 0;
    g_bss_20004024._0_1_ = 0;
  }
  DAT_2000402c = &g_bss_20001a88 + uVar1 * 0x20;
  return;
}



/* =========================================================================
 * 0x0801E520  foc_context_init  [control]
 * size=46 bytes
 * ========================================================================= */

/* Inits FOC context via pointer table [high] */

void foc_context_init(void)

{
  g_bss_20004024._0_1_ = 0;
  DAT_20004028 = 0;
  global_ptr_table_init();
  foc_ptr_table_init();
  DAT_2000402c = &g_bss_20001a88;
  DAT_20004030 = &g_bss_20002a88;
  return;
}



/* =========================================================================
 * 0x0801E54E  foc_ptr_table_init  [control]
 * size=294 bytes
 * ========================================================================= */

/* Initializes FOC pointer table [high] */

void foc_ptr_table_init(void)

{
  g_bss_20002a88 = 0x20003b62;
  DAT_20002a8c = &DAT_20001244;
  DAT_20002a90 = &DAT_2000365c;
  DAT_20002a94 = &DAT_2000363e;
  DAT_20002a98 = &DAT_20001722;
  DAT_20002a9c = &DAT_200015be;
  DAT_20002aa0 = &DAT_20001738;
  DAT_20002aa4 = &DAT_200011fc;
  DAT_20002aa8 = &DAT_2000147c;
  DAT_20002aac = &DAT_2000147a;
  DAT_20002ab0 = &DAT_2000151a;
  DAT_20002ab4 = &DAT_20001534;
  DAT_20002ab8 = &DAT_200011fe;
  DAT_20002abc = &DAT_20001200;
  DAT_20002ac0 = &DAT_20001666;
  DAT_20002ac4 = 0x20003e0e;
  DAT_20002ac8 = &g_bss_20001168;
  DAT_20002acc = 0x2000116a;
  DAT_20002ad0 = &DAT_20003e06;
  DAT_20002ad4 = &DAT_200012b0;
  DAT_20002ad8 = &DAT_20001660;
  DAT_20002adc = &DAT_20000cf2;
  DAT_20002ae0 = 0x20000cf4;
  DAT_20002ae4 = &DAT_20003b86;
  DAT_20002ae8 = &DAT_20000cbc;
  DAT_20002aec = DAT_20000c7c;
  DAT_20002af0 = &DAT_2000147e;
  DAT_20002af4 = &DAT_20001160;
  DAT_20002af8 = &DAT_20000d0c;
  DAT_20002afc = &DAT_20000d0a;
  DAT_20002b00 = &DAT_20001124;
  DAT_20002b04 = &DAT_20000a22;
  return;
}



/* =========================================================================
 * 0x0801E674  foc_cmd_sync_tick  [control]
 * size=266 bytes
 * ========================================================================= */

/* Syncs FOC command block to context [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void foc_cmd_sync_tick(void)

{
  g_bss_20002bbc._0_1_ = (undefined1)g_foc_cmd;
  DAT_20002bc6 = _DAT_2000403c;
  DAT_20002bc0 = DAT_2000404e;
  DAT_20002bcc = _DAT_20004040;
  DAT_20002bca = DAT_20004044;
  DAT_20002bce = DAT_20004054;
  DAT_20002bc4 = DAT_20004052;
  DAT_20002bc8 = DAT_2000320a;
  foc_mode_dispatch(&g_bss_20002bbc);
  DAT_20004058 = DAT_20002c79;
  DAT_2000405a = DAT_20002c7b;
  DAT_2000405e = DAT_20002c76;
  DAT_20004060 = DAT_20002c80;
  DAT_20004062 = DAT_20002c78;
  if (DAT_20002c84 == '\x01') {
    DAT_20002b68 = CONCAT22(DAT_20002f28,DAT_20002f18);
    g_bss_20002b64 = DAT_20003206;
    DAT_20002b6c._0_2_ = (undefined2)DAT_200032b0;
    DAT_20002b6c._2_2_ = (undefined2)((uint)DAT_200032b0 >> 0x10);
    DAT_20002b70 = DAT_20002eda;
  }
  else if (DAT_20002c84 == '\x03') {
    DAT_20002b68 = CONCAT22(DAT_20002b4c,DAT_20002b3c);
    g_bss_20002b64 = 0;
    DAT_20002b6c._0_2_ = DAT_20002b62;
    DAT_20002b6c._2_2_ = 0;
    DAT_20002b70 = 0;
  }
  else if (DAT_20002c84 == '\x02') {
    DAT_20002b68 = CONCAT22(DAT_20002b68._2_2_,DAT_20002d08);
    g_bss_20002b64 = DAT_20002e22;
    DAT_20002b6c._0_2_ = (undefined2)DAT_20002ecc;
    DAT_20002b6c._2_2_ = (undefined2)((uint)DAT_20002ecc >> 0x10);
    DAT_20002b70 = 0;
  }
  else {
    DAT_20002b70 = 0;
    g_bss_20002b64 = 0;
    DAT_20002b68 = 0;
    DAT_20002b6c._0_2_ = 0;
  }
  foc_pi_step(&g_bss_20002b64);
  DAT_2000406e._0_2_ = DAT_20002bb0;
  ram0x20004070 = DAT_20002bb2;
  DAT_20004078 = DAT_20002bba;
  _DAT_20004074 = DAT_20002bb6;
  return;
}



/* =========================================================================
 * 0x0801E77E  foc_startup_calc  [control]
 * size=842 bytes
 * ========================================================================= */

/* FOC startup calculations (float/div) [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void foc_startup_calc(void)

{
  undefined2 uVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  bool bVar5;
  bool bVar6;
  ulonglong uVar7;
  short sVar8;
  short sVar9;
  short sVar10;
  short sVar11;
  short sVar12;
  short sVar13;
  undefined2 uVar14;
  short sVar15;
  short sVar16;
  short sVar17;
  short sVar18;
  short sVar19;
  int iVar20;
  ushort uVar21;
  ushort uVar22;
  int iVar23;
  int iVar24;
  int iVar25;
  ushort uVar26;
  undefined8 uVar27;
  undefined8 uVar28;
  
  sVar19 = (short)DAT_20004435;
  sVar18 = DAT_20004431._2_2_;
  sVar17 = (short)DAT_20004431;
  sVar16 = DAT_2000442d._2_2_;
  sVar15 = (short)DAT_2000442d;
  uVar14 = DAT_20004429._2_2_;
  sVar13 = (short)DAT_20004429;
  sVar12 = DAT_20004425._2_2_;
  sVar11 = DAT_2000440d._2_2_;
  sVar10 = (short)DAT_2000440d;
  sVar9 = DAT_20004409._2_2_;
  sVar8 = (short)DAT_20004409;
  uVar21 = DAT_2000407a | 4;
  DAT_20002f20 = (short)DAT_20004419;
  DAT_20002f0e = DAT_20004411._2_2_;
  DAT_20002f10 = (short)DAT_20004415;
  DAT_20002f1e = DAT_20004415._2_2_;
  uVar26 = uVar21;
  if ((short)DAT_20004419 != 0) {
    uVar26 = DAT_2000407a & 0xfffb;
  }
  if (DAT_20004415._2_2_ == 0) {
    uVar26 = uVar21;
  }
  if ((short)DAT_20004415 == 0) {
    uVar26 = uVar21;
  }
  if (DAT_20004411._2_2_ == 0) {
    uVar26 = uVar21;
  }
  DAT_20002f42 = (undefined1)DAT_20004495;
  if (DAT_2000425b != '\x02') {
    DAT_20002f42 = 0;
  }
  DAT_20002f44 = DAT_20004495._2_2_;
  DAT_20002f46 = (undefined2)
                 ((((int)((ulonglong)DAT_2000424b * 0x147ae147c000 >> 0x20) << 0xb) >> 0x10) *
                  (uint)DAT_20004495._2_2_ >> 0xc);
  DAT_20002f50 = (undefined2)DAT_20004499;
  DAT_20002f5e = -(short)(((ulonglong)DAT_200042f5 * 0x4000) / 100);
  DAT_20002f58 = (int)DAT_20002f5e << 0xe;
  DAT_20002f52 = DAT_20004499._2_2_;
  DAT_20002f5c = 0;
  DAT_20002f54 = 0;
  DAT_20002f48 = (undefined2)(((ulonglong)(ushort)DAT_2000449d * 0x4000) / 10000);
  uVar7 = ((ulonglong)DAT_200044a1._2_2_ * 0x4000) / 10000;
  DAT_20002f86 = -(short)(((ulonglong)DAT_200044a1._2_2_ * 0x4000) / 10000);
  DAT_20002f80 = (int)DAT_20002f86 << 0xe;
  DAT_20002f78 = ram0x2000449f;
  DAT_20002f84 = (undefined2)uVar7;
  DAT_20002f7c = ((int)uVar7 << 0x10) >> 2;
  bVar6 = (short)DAT_20004409 < 1 || DAT_20004409._2_2_ < 1;
  uVar22 = uVar26 | 1;
  uVar21 = uVar22;
  if (0 < DAT_2000440d._2_2_) {
    uVar21 = uVar26 & 0xfffe;
  }
  if ((short)DAT_2000440d < 1) {
    uVar21 = uVar22;
  }
  if (bVar6) {
    uVar21 = uVar22;
  }
  DAT_200030a0 = DAT_20004421._2_2_;
  DAT_2000309e = (short)DAT_20004421;
  uVar26 = uVar21 | 2;
  if (0 < DAT_20004421._2_2_) {
    uVar26 = uVar21 & 0xfffd;
  }
  if ((short)DAT_20004421 < 1) {
    uVar26 = uVar21 | 2;
  }
  bVar2 = DAT_20004425._2_2_ == 0;
  bVar3 = DAT_2000442d._2_2_ == 0;
  bVar4 = (short)DAT_20004429 == 0;
  bVar5 = (short)DAT_20004431 == 0;
  uVar22 = uVar26 | 8;
  uVar21 = uVar22;
  if (DAT_20004431._2_2_ != 0) {
    uVar21 = uVar26 & 0xfff7;
  }
  iVar23 = (int)(short)DAT_2000442d;
  iVar24 = (int)(short)DAT_20004435;
  if (bVar5 || (bVar4 || (bVar2 || bVar3))) {
    uVar21 = uVar22;
  }
  if (iVar24 < iVar23) {
    uVar21 = uVar22;
  }
  DAT_20003078 = (undefined1)DAT_20004439;
  uVar1 = (undefined2)(uint)((ulonglong)DAT_200042f5 * 0x147ae147c000 >> 0x25);
  DAT_20002fbe = (short)DAT_20004409;
  DAT_20002fc0 = DAT_20004409._2_2_;
  DAT_20003016 = (short)DAT_2000442d;
  DAT_20003008 = DAT_20004429._2_2_;
  iVar20 = iVar24 << 0xe;
  DAT_20003014 = (short)DAT_20004435;
  iVar25 = iVar23 << 0xe;
  DAT_20002fd6 = (short)DAT_2000440d;
  DAT_20002fd8 = DAT_2000440d._2_2_;
  DAT_20003004 = DAT_20004425._2_2_;
  DAT_20003006 = (short)DAT_20004429;
  DAT_20003000 = (short)DAT_20004429;
  DAT_20003034 = DAT_2000442d._2_2_;
  DAT_20003036 = (short)DAT_20004431;
  DAT_20003030 = (short)DAT_20004431;
  DAT_20003038 = DAT_20004431._2_2_;
  DAT_20003046 = (short)DAT_2000442d;
  DAT_20003044 = (short)DAT_20004435;
  DAT_20002fa8 = uVar1;
  DAT_2000300c = iVar20;
  DAT_20003010 = iVar25;
  DAT_2000303c = iVar20;
  DAT_20003040 = iVar25;
  uVar27 = __aeabi_ui2d((uint)(ushort)DAT_20004263 << 0xe);
  __aeabi_ddiv((int)uVar27,(int)((ulonglong)uVar27 >> 0x20),0x90058173,0x407c6ba7);
  DAT_2000306a = FUN_08022f20();
  uVar27 = __aeabi_ui2d((uint)DAT_20004263._2_2_ << 0xe);
  __aeabi_ddiv((int)uVar27,(int)((ulonglong)uVar27 >> 0x20),0x90058173,0x407c6ba7);
  DAT_2000306c = FUN_08022f20();
  uVar27 = __aeabi_ui2d((uint)(ushort)DAT_20004267 << 0xe);
  __aeabi_ddiv((int)uVar27,(int)((ulonglong)uVar27 >> 0x20),0,0x408f4000);
  DAT_2000306e = FUN_08022f20();
  uVar27 = FUN_08022f7e((uint)DAT_20004267._2_2_ * 0xfc000);
  uVar28 = FUN_08022f7e((uint)DAT_2000425c * 1000);
  uVar28 = __aeabi_dmul
                     ((int)uVar28,(int)((ulonglong)uVar28 >> 0x20),0x54442d18,0x401921fb);
  uVar28 = __aeabi_dmul
                     ((int)uVar28,(int)((ulonglong)uVar28 >> 0x20),0x58e69c04,0x3fa74837);
  __aeabi_ddiv((int)uVar27,(int)((ulonglong)uVar27 >> 0x20),(int)uVar28,
               (int)((ulonglong)uVar28 >> 0x20));
  DAT_20002b76 = FUN_08022f20();
  uVar22 = uVar21 | 0x10;
  uVar26 = uVar22;
  if (0 < DAT_20004445._2_2_) {
    uVar26 = uVar21 & 0xffef;
  }
  if ((short)DAT_20004445 < 1) {
    uVar26 = uVar22;
  }
  if (DAT_20004441._2_2_ == 0) {
    uVar26 = uVar22;
  }
  uVar21 = uVar26 & 0xffdf;
  if (DAT_20004479._2_2_ < (ushort)DAT_2000447d) {
    uVar21 = uVar26 | 0x20;
  }
  uVar26 = uVar21 | 0x100;
  if (0 < DAT_20004449._2_2_) {
    uVar26 = uVar21 & 0xfeff;
  }
  if ((short)DAT_20004449 < 1) {
    uVar26 = uVar21 | 0x100;
  }
  uVar22 = uVar26 | 0x200;
  uVar21 = uVar22;
  if ((short)DAT_20004419 != 0) {
    uVar21 = uVar26 & 0xfdff;
  }
  if (DAT_20004415._2_2_ == 0) {
    uVar21 = uVar22;
  }
  if ((short)DAT_20004415 == 0) {
    uVar21 = uVar22;
  }
  if (DAT_20004411._2_2_ == 0) {
    uVar21 = uVar22;
  }
  uVar22 = uVar21 | 0x800;
  uVar26 = uVar22;
  if (0 < sVar11) {
    uVar26 = uVar21 & 0xf7ff;
  }
  if (bVar6) {
    uVar26 = uVar22;
  }
  if (sVar10 < 1) {
    uVar26 = uVar22;
  }
  uVar21 = uVar26 | 0x400;
  if (!bVar5 && (!bVar4 && (!bVar2 && !bVar3))) {
    uVar21 = uVar26 & 0xfbff;
  }
  if (iVar24 < iVar23) {
    uVar21 = uVar26 | 0x400;
  }
  uVar22 = uVar21 | 0x1000;
  uVar26 = uVar22;
  if (0 < DAT_20004421._2_2_) {
    uVar26 = uVar21 & 0xefff;
  }
  if (DAT_2000441d._2_2_ < 1) {
    uVar26 = uVar22;
  }
  if ((short)DAT_2000441d < 1) {
    uVar26 = uVar22;
  }
  if ((short)DAT_20004421 < 1) {
    uVar26 = uVar22;
  }
  DAT_2000407a = uVar26 & 0xdfff;
  if (DAT_20004441._2_2_ == 0) {
    DAT_2000407a = uVar26 | 0x2000;
  }
  uRam20003072 = 0x897;
  uRam20003076 = (undefined2)DAT_2000443d;
  uRam20003074 = DAT_20004439._2_2_;
  sRam20003086 = (short)DAT_20004445;
  sRam20003088 = DAT_20004445._2_2_;
  DAT_200030e4 = (undefined1)DAT_2000445d;
  _DAT_200030e6 = DAT_20004461._2_2_;
  _DAT_200030e8 = (undefined2)DAT_20004465;
  sRam200030ea = DAT_20004465._2_2_ * 0xb6;
  _DAT_200030f2 = DAT_2000445d._2_2_;
  uRam20003102 = DAT_2000445d._2_2_;
  uRam20003112 = DAT_2000445d._2_2_;
  uRam20003122 = DAT_2000445d._2_2_;
  _DAT_200030f4 = (undefined2)DAT_20004461;
  uRam20003104 = (undefined2)DAT_20004461;
  uRam20003114 = (undefined2)DAT_20004461;
  uRam20003124 = (undefined2)DAT_20004461;
  _DAT_2000313c = (undefined2)DAT_20004469;
  _DAT_2000318c = (undefined2)DAT_20004469;
  _DAT_2000313e = DAT_20004469._2_2_;
  _DAT_2000318e = DAT_20004469._2_2_;
  iRam20003140 = (int)(short)DAT_2000446d << 0xe;
  _DAT_2000314a = -(short)DAT_2000446d;
  _DAT_20003148 = (short)DAT_2000446d;
  sRam20003198 = (short)DAT_2000446d;
  iRam20003144 = (int)_DAT_2000314a << 0xe;
  _DAT_20003164 = DAT_2000446d._2_2_;
  _DAT_200031b4 = DAT_2000446d._2_2_;
  _DAT_20003166 = (undefined2)DAT_20004471;
  _DAT_200031b6 = (undefined2)DAT_20004471;
  iRam20003168 = (int)DAT_20004471._2_2_ << 0xe;
  sRam20003172 = -DAT_20004471._2_2_;
  iRam2000316c = (int)sRam20003172 << 0xe;
  sRam20003170 = DAT_20004471._2_2_;
  sRam200031c0 = DAT_20004471._2_2_;
  uRam2000321c = DAT_20004479._2_2_;
  uRam2000321a = (undefined1)DAT_20004479;
  uRam2000321e = (ushort)DAT_2000447d;
  DAT_20002cb6 = (short)DAT_20004449;
  sRam200031f2 = DAT_20004441._2_2_;
  DAT_20002cb8 = DAT_20004449._2_2_;
  DAT_20002cee = DAT_20004411._2_2_;
  DAT_20002cf0 = (short)DAT_20004415;
  DAT_20002d4a = sVar10;
  DAT_20002cfe = DAT_20004415._2_2_;
  DAT_20002d4c = sVar11;
  DAT_20002d00 = (short)DAT_20004419;
  DAT_20002d8a = sVar15;
  DAT_20002dba = sVar15;
  DAT_20002d32 = sVar8;
  DAT_20002d88 = sVar19;
  DAT_20002d34 = sVar9;
  DAT_20002db8 = sVar19;
  DAT_20002d78 = sVar12;
  DAT_20002dd6 = (short)DAT_2000441d;
  DAT_20002d7a = sVar13;
  DAT_20002d74 = sVar13;
  DAT_20002dd8 = DAT_2000441d._2_2_;
  DAT_20002d7c = uVar14;
  DAT_20002dee = (short)DAT_20004421;
  DAT_20002da8 = sVar16;
  DAT_20002df0 = DAT_20004421._2_2_;
  DAT_20002daa = sVar17;
  DAT_20002da4 = sVar17;
  DAT_20002dac = sVar18;
  DAT_20002e0e = DAT_20004441._2_2_;
  DAT_20003264._0_2_ = (undefined2)DAT_20004451;
  DAT_20002e80._0_2_ = (undefined2)DAT_20004451;
  uRam2000321b = DAT_2000447d._2_1_;
  DAT_20002e4d = DAT_2000447d._2_1_;
  uRam2000326a = (undefined2)DAT_20004455;
  uRam2000327a = (undefined2)DAT_20004455;
  uRam2000328a = (undefined2)DAT_20004455;
  DAT_20002e86 = (undefined2)DAT_20004455;
  DAT_20002e96 = (undefined2)DAT_20004455;
  DAT_20002ea6 = (undefined2)DAT_20004455;
  DAT_20003264._2_2_ = DAT_20004451._2_2_;
  DAT_20002e80._2_2_ = DAT_20004451._2_2_;
  uRam2000326c = DAT_20004455._2_2_;
  uRam2000327c = DAT_20004455._2_2_;
  uRam2000328c = DAT_20004455._2_2_;
  DAT_20002e0c = 1;
  DAT_20002e88 = DAT_20004455._2_2_;
  DAT_20002e98 = DAT_20004455._2_2_;
  DAT_20002ea8 = DAT_20004455._2_2_;
  DAT_20002b72 = DAT_2000425c;
  uRam200031f0 = 1;
  DAT_20002b74 = DAT_2000425f;
  DAT_20002b7c = 0x63a98;
  DAT_20002b7a = 100;
  DAT_20002b82 = (undefined2)DAT_200044b1;
  DAT_20002b92 = (undefined2)DAT_200044b5;
  DAT_20002ba2 = (undefined2)DAT_200044b9;
  DAT_20002bf8 = 0xbfffeaaa;
  DAT_20002bfc = 0x6aaa9555;
  DAT_20002c00 = 0x15554000;
  DAT_20002c56 = 0xf556;
  DAT_20002c54 = 0xaaa;
  DAT_20002c4c = 0x2aa8000;
  DAT_20002b84 = DAT_200044b1._2_2_;
  DAT_20002c50 = 0xfd558000;
  DAT_20002b94 = DAT_200044b5._2_2_;
  DAT_20002ba4 = DAT_200044b9._2_2_;
  DAT_20002bf2 = 1;
  DAT_20002d1c = uVar1;
  DAT_20002d80 = iVar20;
  DAT_20002d84 = iVar25;
  DAT_20002db0 = iVar20;
  DAT_20002db4 = iVar25;
  uRam20003070 = DAT_20002b76;
  iRam20003190 = iRam20003140;
  iRam20003194 = iRam20003144;
  sRam2000319a = _DAT_2000314a;
  iRam200031b8 = iRam20003168;
  iRam200031bc = iRam2000316c;
  sRam200031c2 = sRam20003172;
  uVar27 = FUN_08022f7e((uint)(ushort)DAT_20004489 << 0xe);
  __aeabi_ddiv((int)uVar27,(int)((ulonglong)uVar27 >> 0x20),0,0x40590000);
  DAT_20002bf4 = FUN_08022f20();
  uVar27 = FUN_08022f7e((uint)DAT_20004489._2_2_ << 0xe);
  __aeabi_ddiv((int)uVar27,(int)((ulonglong)uVar27 >> 0x20),0,0x40590000);
  DAT_20002bf6 = FUN_08022f20();
  DAT_20002c08 = (undefined2)DAT_2000448d;
  DAT_20002c0a = DAT_2000448d._2_2_;
  DAT_20002c06 = 0xff93;
  DAT_20002c2e = (DAT_20002bf4 / 100 + (DAT_20002bf4 >> 0xf)) -
                 (short)((longlong)(int)DAT_20002bf4 * 0x51eb851f >> 0x3f);
  DAT_20002c30 = DAT_20002c2e;
  DAT_20002c48 = 0x400001;
  return;
}



/* =========================================================================
 * 0x0801EAC8  sub_0801eac8  [control]
 * size=1112 bytes
 * ========================================================================= */

void sub_0801eac8(ushort param_1,ushort param_2,int param_3)

{
  undefined1 uVar1;
  ushort uVar2;
  ushort uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  short sVar6;
  short sVar7;
  ushort uVar8;
  ushort uVar9;
  ushort uVar10;
  int unaff_r6;
  int unaff_r7;
  int unaff_r9;
  undefined8 uVar11;
  uint uStack00000000;
  uint uStack00000004;
  uint uStack00000008;
  int iStack0000000c;
  int iStack00000010;
  uint uStack00000014;
  uint uStack00000018;
  uint uStack0000001c;
  undefined2 in_stack_00000020;
  undefined2 in_stack_00000024;
  undefined2 in_stack_00000028;
  int in_stack_0000002c;
  int in_stack_00000030;
  int in_stack_00000034;
  int in_stack_00000038;
  int in_stack_0000003c;
  undefined4 in_stack_00000040;
  undefined4 in_stack_00000044;
  undefined2 in_stack_00000048;
  undefined2 in_stack_0000004c;
  undefined2 in_stack_00000050;
  undefined2 in_stack_00000054;
  undefined2 in_stack_00000058;
  undefined2 in_stack_0000005c;
  undefined2 in_stack_00000060;
  undefined2 in_stack_00000064;
  undefined2 in_stack_00000068;
  
  DAT_20002e0e = *(ushort *)(unaff_r6 + 0x3bf);
  uStack0000001c = (uint)DAT_20002e0e;
  if (param_3 < 1) {
    param_1 = param_2;
  }
  uVar2 = *(ushort *)(unaff_r6 + 0x3f7);
  uStack00000014 = (uint)uVar2;
  uVar3 = *(ushort *)(unaff_r6 + 0x3f9);
  uStack00000018 = (uint)uVar3;
  if (uStack0000001c == 0) {
    param_1 = param_2;
  }
  DAT_20002cb8 = *(short *)(unaff_r6 + 0x3c7);
  iStack00000010 = (int)DAT_20002cb8;
  uVar9 = param_1 & 0xffdf;
  if (uStack00000014 < uStack00000018) {
    uVar9 = param_1 | 0x20;
  }
  DAT_20002cb6 = *(short *)(unaff_r6 + 0x3c5);
  iStack0000000c = (int)DAT_20002cb6;
  uVar8 = uVar9 | 0x100;
  if (0 < iStack00000010) {
    uVar8 = uVar9 & 0xfeff;
  }
  DAT_20002d00 = *(ushort *)(unaff_r6 + 0x395);
  uStack00000008 = (uint)DAT_20002d00;
  if (iStack0000000c < 1) {
    uVar8 = uVar9 | 0x100;
  }
  DAT_20002cfe = *(ushort *)(unaff_r6 + 0x393);
  uStack00000004 = (uint)DAT_20002cfe;
  uVar10 = uVar8 | 0x200;
  uVar9 = uVar10;
  if (uStack00000008 != 0) {
    uVar9 = uVar8 & 0xfdff;
  }
  DAT_20002cf0 = *(ushort *)(unaff_r6 + 0x391);
  uStack00000000 = (uint)DAT_20002cf0;
  if (uStack00000004 == 0) {
    uVar9 = uVar10;
  }
  DAT_20002cee = *(short *)(unaff_r6 + 0x38f);
  if (uStack00000000 == 0) {
    uVar9 = uVar10;
  }
  if (DAT_20002cee == 0) {
    uVar9 = uVar10;
  }
  uVar10 = uVar9 | 0x800;
  uVar8 = uVar10;
  if (0 < unaff_r9) {
    uVar8 = uVar9 & 0xf7ff;
  }
  if (in_stack_0000003c != 0) {
    uVar8 = uVar10;
  }
  if (in_stack_0000002c < 1) {
    uVar8 = uVar10;
  }
  uVar9 = uVar8 | 0x400;
  if (in_stack_00000038 == 0) {
    uVar9 = uVar8 & 0xfbff;
  }
  DAT_20002df0 = *(short *)(unaff_r6 + 0x39f);
  if (in_stack_00000030 < in_stack_00000034) {
    uVar9 = uVar8 | 0x400;
  }
  uVar10 = uVar9 | 0x1000;
  DAT_20002dd8 = *(short *)(unaff_r6 + 0x39b);
  uVar8 = uVar10;
  if (0 < DAT_20002df0) {
    uVar8 = uVar9 & 0xefff;
  }
  DAT_20002dd6 = *(short *)(unaff_r6 + 0x399);
  if (DAT_20002dd8 < 1) {
    uVar8 = uVar10;
  }
  DAT_20002dee = *(short *)(unaff_r6 + 0x39d);
  if (DAT_20002dd6 < 1) {
    uVar8 = uVar10;
  }
  if (DAT_20002dee < 1) {
    uVar8 = uVar10;
  }
  DAT_2000407a = uVar8 & 0xdfff;
  if (uStack0000001c == 0) {
    DAT_2000407a = uVar8 | 0x2000;
  }
  uVar4 = *(undefined2 *)(unaff_r6 + 0x3b9);
  *(undefined2 *)(unaff_r7 + 0x1a0) = in_stack_00000024;
  *(undefined2 *)(unaff_r7 + 0x1a2) = 0x897;
  uVar5 = *(undefined2 *)(unaff_r6 + 0x3b7);
  *(undefined2 *)(unaff_r7 + 0x1a6) = uVar4;
  *(undefined2 *)(unaff_r7 + 0x1a4) = uVar5;
  *(undefined2 *)(unaff_r7 + 0x1b6) = in_stack_00000020;
  uVar1 = *(undefined1 *)(unaff_r6 + 0x3d9);
  *(undefined2 *)(unaff_r7 + 0x1b8) = in_stack_00000028;
  *(undefined1 *)(unaff_r7 + 0x214) = uVar1;
  uVar4 = *(undefined2 *)(unaff_r6 + 0x3e1);
  *(undefined2 *)(unaff_r7 + 0x216) = *(undefined2 *)(unaff_r6 + 0x3df);
  sVar6 = *(short *)(unaff_r6 + 0x3e3);
  *(undefined2 *)(unaff_r7 + 0x218) = uVar4;
  uVar4 = *(undefined2 *)(unaff_r6 + 0x3db);
  *(short *)(unaff_r7 + 0x21a) = sVar6 * 0xb6;
  *(undefined2 *)(unaff_r7 + 0x222) = uVar4;
  *(undefined2 *)(unaff_r7 + 0x232) = uVar4;
  *(undefined2 *)(unaff_r7 + 0x242) = uVar4;
  uVar5 = *(undefined2 *)(unaff_r6 + 0x3dd);
  *(undefined2 *)(unaff_r7 + 0x252) = uVar4;
  uVar4 = *(undefined2 *)(unaff_r6 + 0x3e5);
  *(undefined2 *)(unaff_r7 + 0x224) = uVar5;
  *(undefined2 *)(unaff_r7 + 0x234) = uVar5;
  *(undefined2 *)(unaff_r7 + 0x244) = uVar5;
  *(undefined2 *)(unaff_r7 + 0x254) = uVar5;
  *(undefined2 *)(unaff_r7 + 0x26c) = uVar4;
  uVar5 = *(undefined2 *)(unaff_r6 + 999);
  *(undefined2 *)(unaff_r7 + 700) = uVar4;
  sVar6 = *(short *)(unaff_r6 + 0x3e9);
  *(undefined2 *)(unaff_r7 + 0x26e) = uVar5;
  *(undefined2 *)(unaff_r7 + 0x2be) = uVar5;
  *(int *)(unaff_r7 + 0x270) = (int)sVar6 << 0xe;
  *(int *)(unaff_r7 + 0x2c0) = (int)sVar6 << 0xe;
  sVar7 = -sVar6;
  *(short *)(unaff_r7 + 0x278) = sVar6;
  *(short *)(unaff_r7 + 0x2c8) = sVar6;
  *(short *)(unaff_r7 + 0x27a) = sVar7;
  *(short *)(unaff_r7 + 0x2ca) = sVar7;
  uVar4 = *(undefined2 *)(unaff_r6 + 0x3eb);
  *(int *)(unaff_r7 + 0x274) = (int)sVar7 << 0xe;
  *(int *)(unaff_r7 + 0x2c4) = (int)sVar7 << 0xe;
  *(undefined2 *)(unaff_r7 + 0x294) = uVar4;
  uVar5 = *(undefined2 *)(unaff_r6 + 0x3ed);
  *(undefined2 *)(unaff_r7 + 0x2e4) = uVar4;
  sVar6 = *(short *)(unaff_r6 + 0x3ef);
  *(undefined2 *)(unaff_r7 + 0x296) = uVar5;
  *(undefined2 *)(unaff_r7 + 0x2e6) = uVar5;
  *(int *)(unaff_r7 + 0x298) = (int)sVar6 << 0xe;
  *(int *)(unaff_r7 + 0x2e8) = (int)sVar6 << 0xe;
  sVar7 = -sVar6;
  *(short *)(unaff_r7 + 0x2a2) = sVar7;
  *(short *)(unaff_r7 + 0x2f2) = sVar7;
  *(int *)(unaff_r7 + 0x29c) = (int)sVar7 << 0xe;
  *(int *)(unaff_r7 + 0x2ec) = (int)sVar7 << 0xe;
  *(short *)(unaff_r7 + 0x2a0) = sVar6;
  *(short *)(unaff_r7 + 0x2f0) = sVar6;
  uVar1 = *(undefined1 *)(unaff_r6 + 0x3f5);
  *(ushort *)(unaff_r7 + 0x34c) = uVar2;
  *(undefined1 *)(unaff_r7 + 0x34a) = uVar1;
  *(ushort *)(unaff_r7 + 0x34e) = uVar3;
  *(ushort *)(unaff_r7 + 0x322) = DAT_20002e0e;
  DAT_20002d4a = (undefined2)in_stack_0000002c;
  DAT_20002d4c = (undefined2)unaff_r9;
  DAT_20002d8a = (undefined2)in_stack_00000034;
  DAT_20002d1c = in_stack_0000005c;
  DAT_20002d32 = in_stack_00000068;
  DAT_20002d88 = (undefined2)in_stack_00000030;
  DAT_20002d34 = in_stack_00000064;
  DAT_20002d78 = in_stack_00000060;
  DAT_20002d74 = in_stack_0000004c;
  DAT_20002d7c = in_stack_00000058;
  DAT_20002da8 = in_stack_00000054;
  DAT_20002da4 = in_stack_00000048;
  DAT_20002b76 = *(undefined2 *)(unaff_r7 + 0x1a0);
  DAT_20002dac = in_stack_00000050;
  DAT_20002d80 = in_stack_00000044;
  DAT_20002db0 = in_stack_00000044;
  DAT_20002d84 = in_stack_00000040;
  DAT_20002db4 = in_stack_00000040;
  DAT_20002e80._0_2_ = *(undefined2 *)(unaff_r6 + 0x3cd);
  DAT_20002e4d = *(undefined1 *)(unaff_r6 + 0x3fb);
  DAT_20002d7a = DAT_20002d74;
  DAT_20002daa = DAT_20002da4;
  DAT_20002db8 = DAT_20002d88;
  DAT_20002dba = DAT_20002d8a;
  *(undefined2 *)(unaff_r7 + 0x394) = (undefined2)DAT_20002e80;
  DAT_20002e86 = *(undefined2 *)(unaff_r6 + 0x3d1);
  *(undefined1 *)(unaff_r7 + 0x34b) = DAT_20002e4d;
  DAT_20002e80._2_2_ = *(undefined2 *)(unaff_r6 + 0x3cf);
  *(undefined2 *)(unaff_r7 + 0x39a) = DAT_20002e86;
  *(undefined2 *)(unaff_r7 + 0x3aa) = DAT_20002e86;
  *(undefined2 *)(unaff_r7 + 0x3ba) = DAT_20002e86;
  DAT_20002e88 = *(undefined2 *)(unaff_r6 + 0x3d3);
  DAT_20002e96 = DAT_20002e86;
  DAT_20002ea6 = DAT_20002e86;
  *(undefined2 *)(unaff_r7 + 0x396) = DAT_20002e80._2_2_;
  *(undefined2 *)(unaff_r7 + 0x39c) = DAT_20002e88;
  *(undefined2 *)(unaff_r7 + 0x3ac) = DAT_20002e88;
  *(undefined2 *)(unaff_r7 + 0x3bc) = DAT_20002e88;
  DAT_20002e0c = 1;
  DAT_20002b72 = *(undefined1 *)(unaff_r6 + 0x1d8);
  DAT_20002b74 = *(undefined2 *)(unaff_r6 + 0x1db);
  DAT_20002e98 = DAT_20002e88;
  DAT_20002ea8 = DAT_20002e88;
  *(undefined1 *)(unaff_r7 + 800) = 1;
  DAT_20002b7c = 0x63a98;
  DAT_20002b7a = 100;
  DAT_20002b82 = *(undefined2 *)(unaff_r6 + 0x42d);
  DAT_20002b92 = *(undefined2 *)(unaff_r6 + 0x431);
  DAT_20002ba2 = *(undefined2 *)(unaff_r6 + 0x435);
  DAT_20002bf8 = 0xbfffeaaa;
  DAT_20002bfc = 0x6aaa9555;
  DAT_20002c00 = 0x15554000;
  DAT_20002c56 = 0xf556;
  DAT_20002c54 = 0xaaa;
  DAT_20002b84 = *(undefined2 *)(unaff_r6 + 0x42f);
  DAT_20002c4c = 0x2aa8000;
  DAT_20002b94 = *(undefined2 *)(unaff_r6 + 0x433);
  DAT_20002c50 = 0xfd558000;
  DAT_20002ba4 = *(undefined2 *)(unaff_r6 + 0x437);
  DAT_20002bf2 = 1;
  uVar11 = FUN_08022f7e((uint)*(ushort *)(unaff_r6 + 0x405) << 0xe);
  __aeabi_ddiv((int)uVar11,(int)((ulonglong)uVar11 >> 0x20),0,0x40590000);
  DAT_20002bf4 = FUN_08022f20();
  uVar11 = FUN_08022f7e((uint)*(ushort *)(unaff_r6 + 0x407) << 0xe);
  __aeabi_ddiv((int)uVar11,(int)((ulonglong)uVar11 >> 0x20),0,0x40590000);
  DAT_20002bf6 = FUN_08022f20();
  DAT_20002c08 = *(undefined2 *)(unaff_r6 + 0x409);
  DAT_20002c0a = *(undefined2 *)(unaff_r6 + 0x40b);
  DAT_20002c06 = 0xff93;
  DAT_20002c2e = (DAT_20002bf4 / 100 + (DAT_20002bf4 >> 0xf)) -
                 (short)((longlong)(int)DAT_20002bf4 * 0x51eb851f >> 0x3f);
  DAT_20002c30 = DAT_20002c2e;
  DAT_20002c48 = 0x400001;
  return;
}



/* =========================================================================
 * 0x0801EEF2  foc_context_clear_all  [control]
 * size=56 bytes
 * ========================================================================= */

/* Clears FOC contexts, returns base [med] */

undefined4 * foc_context_clear_all(void)

{
  sub_08012a66(&g_bss_20002bbc);
  foc_filter_clear_all(&g_bss_20002ed0);
  sub_08012ce0(&g_bss_20002c94);
  return &g_bss_20002b64;
}



/* =========================================================================
 * 0x0801EF28  sub_0801ef28  [control]
 * size=14 bytes
 * ========================================================================= */

void sub_0801ef28(void)

{
  g_foc_cmd._0_1_ = 0;
  return;
}



/* =========================================================================
 * 0x0801F1BC  system_app_init  [control]
 * size=132 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Top-level hardware, peripherals, and parameter initialization called by main() */

void system_app_init(void)

{
  int iVar1;
  
  iVar1 = rcc_get_flag_status(0x31);
  if (iVar1 != 0) {
    iVar1 = 1;
  }
  DAT_20000d18 = (undefined1)iVar1;
  scb_vtor_write(0x8000000,0xa800);
  scb_aircr_write(0x500);
  _DAT_e000e014 = 0x1a5df;
  DAT_e000ed23 = 0xf0;
  _DAT_e000e018 = 0;
  _DAT_e000e010 = 5;
  gpio_afio_alt_init();
  can_init();
  crc_hw_init_reset();
  dma_init_adc1_adc3();
  usart3_dma_tx_setup();
  adc_init_all();
  tim1_pwm_init();
  tim2_ch4_pwm_init();
  tim5_pwm_input_init();
  tim8_encoder_init();
  iwdg_init();
  return;
}



/* =========================================================================
 * 0x0801F294  hw_sensor_comms_scheduler_1ms  [control]
 * size=354 bytes
 * ========================================================================= */

/* 1ms/10ms/100ms/1000ms cooperative scheduler for CAN, USART3, torque/cadence sensors, throttle,
   flash */

void hw_sensor_comms_scheduler_1ms(void)

{
  byte bVar1;
  int iVar2;
  int *piVar3;
  uint uVar4;
  int iVar5;
  int *piVar6;
  
  can_tx_poll_1ms();
  usart3_tx_frame();
  sensor_scale_tick_1ms();
  cadence_sensor_tick_1ms();
  torque_sensor_hw_read();
  speed_calc_tick_1ms();
  flash_param_service_state_machine();
  adc_consistency_tick_1ms();
  gpio_input_debounce_tick_1ms();
  switch((uint)g_bss_20004082 % 10) {
  case 0:
    can_tx_error_count_snapshot();
    can_read_esr_status();
    break;
  case 1:
    if ((char)g_bss_2000407c != '\0') {
      can_init_and_enable();
      g_bss_2000407c._0_1_ = '\0';
    }
    break;
  case 2:
    brake_input_tick_1ms();
    break;
  case 3:
    pedal_switch_tick_10ms();
    break;
  case 4:
    gpio_output_tick_10ms();
    break;
  case 5:
    speed_rider_power_tick_10ms();
    break;
  case 7:
    throttle_proc_tick_10ms();
    break;
  case 8:
    gpio_input_state_machine_a();
  }
  uVar4 = (uint)g_bss_20004082 % 100;
  if (uVar4 < 0x45) {
    if (uVar4 == 9) {
      foc_fault_clear_tick_100ms();
    }
    else if (uVar4 == 0x13) {
      motor_speed_filter_tick_100ms();
    }
    else if (uVar4 == 0x31) {
      motor_threshold_guard_tick_100ms();
    }
  }
  else if (uVar4 == 0x45) {
    torque_adc_validate_tick();
  }
  else if (uVar4 == 0x4f) {
    iwdg_feed_thunk();
  }
  else if (uVar4 == 0x59) {
    gpio_output_tick_100ms();
  }
  g_bss_20004082 = g_bss_20004082 + 1;
  if (g_bss_20004082 < 1000) {
    return;
  }
  g_bss_20004082 = 0;
  battery_current_tick_1s();
  bVar1 = DAT_20003796;
  if (DAT_20003a5e != 0) {
    uVar4 = (uint)DAT_20003796;
    *DAT_20003a7c = *DAT_20003a7c + 1;
    iVar2 = DAT_20003a98;
    if ((char)bVar1 < '\x01') {
      piVar3 = DAT_20003a9c;
      piVar6 = DAT_20003ab4;
      if (bVar1 != 0) {
        piVar3 = DAT_20003aa0;
        piVar6 = DAT_20003ab8;
      }
      *piVar6 = *piVar6 + 1;
    }
    else {
      iVar5 = uVar4 * 4 + -4;
      *(int *)(DAT_20003ab0 + iVar5) = *(int *)(DAT_20003ab0 + iVar5) + 1;
      piVar3 = (int *)(iVar2 + iVar5);
    }
    *piVar3 = *piVar3 + 1;
  }
  return;
}



/* =========================================================================
 * 0x0801F3A2  hw_load_all_params  [control]
 * size=1202 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Copy hardware/sensor params from g_param_store (0x20004084) into g_hw_state (0x200009EC) and
   invoke sensor loaders */

void hw_load_all_params(void)

{
  undefined4 *puVar1;
  
  DAT_20000a74 = (undefined1)DAT_20004637;
  DAT_20000a75 = (undefined1)DAT_20004639;
  _DAT_20000a76 = ram0x2000463b;
  adc_scale_load_params();
  _DAT_20000a7a = DAT_20004509;
  _DAT_20000a7e = DAT_2000450d;
  DAT_20000a82 = _DAT_20008c58;
  _DAT_20000a84 = DAT_20008c5a;
  DAT_20000a88 = (undefined1)DAT_20004511;
  _DAT_20000a8a = ram0x20004513;
  DAT_20000a8e = DAT_20004515._2_2_ * 10;
  DAT_20000a90 = (short)DAT_20004519 * 10;
  DAT_20000a92 = DAT_20004519._2_2_ * 10;
  _DAT_20000a94 = DAT_2000451d;
  _DAT_20000a98 = DAT_20004521;
  DAT_20000aae = (undefined2)DAT_20004539;
  DAT_20000a9c = DAT_20008c5e;
  DAT_20000a9e = ram0x20004527;
  DAT_20000ab4 = DAT_2000453d._2_2_;
  _DAT_20000aa6 = ram0x2000452f;
  DAT_20000ab6 = DAT_20004541._2_1_;
  DAT_20000ab8 = (short)DAT_20004545 * 100;
  _DAT_20000aaa = ram0x20004533;
  DAT_20000ab0 = ram0x2000453b;
  DAT_20000aba = DAT_20004545._2_2_ * 100;
  _DAT_20000aa2 = ram0x2000452b;
  adc_hw_load_params();
  sub_0801453e();
  sub_080146a4();
  DAT_20000b51 = DAT_2000425b;
  if (DAT_2000425b == '\x01') {
    DAT_20000abc = (undefined1)DAT_200062c5;
    DAT_20000abd = ram0x200062c6;
    puVar1 = (undefined4 *)((int)&DAT_200062c1 + 2);
    DAT_20000ac1 = DAT_200062c9._1_1_;
  }
  else {
    DAT_20000abc = (undefined1)DAT_20004549;
    puVar1 = &DAT_20004559;
    DAT_20000abd = CONCAT13((undefined1)DAT_20004551,
                            CONCAT12(DAT_2000454d._2_1_,
                                     CONCAT11((undefined1)DAT_2000454d,DAT_20004549._2_1_)));
    DAT_20000ac1 = DAT_20004551._2_1_;
  }
  DAT_20000ac2 = *(undefined2 *)puVar1;
  DAT_20000ac4 = DAT_20004559._2_2_;
  DAT_20000ac6 = (undefined1)DAT_2000455d;
  DAT_20000ac7 = DAT_2000425c;
  foc_hw_load_params();
  DAT_20000ac8 = (undefined2)DAT_20004561;
  DAT_20000ada._0_2_ = DAT_20004571._2_2_;
  _DAT_20000aca = ram0x20004563;
  DAT_20000ada._2_2_ = (short)DAT_20004575 * 100;
  DAT_20000ade = DAT_20004575._2_2_;
  _DAT_20000ace = ram0x20004567;
  DAT_20000ae0 = (short)DAT_20004579 * 100;
  DAT_20000ae2._0_2_ = DAT_20004579._2_2_ * 100;
  _DAT_20000ad6 = ram0x2000456f;
  DAT_20000ae2._2_2_ = (undefined2)DAT_2000457d;
  DAT_20000ae6 = DAT_2000457d._2_2_ * 10;
  DAT_20000aec = DAT_200042df * 100;
  DAT_20000ae8 = DAT_20004581;
  DAT_20000aee = DAT_20004585._2_2_ * 100;
  _DAT_20000ad2 = ram0x2000456b;
  DAT_20000af0 = DAT_20004283;
  sensor_params_load_params();
  DAT_20000af1 = (undefined1)DAT_20004589;
  DAT_20000af2 = DAT_20004589._2_1_;
  DAT_20000af3 = (undefined1)DAT_2000458d;
  DAT_20000af4._0_1_ = DAT_2000458d._2_1_;
  DAT_20000af4._1_1_ = (undefined1)DAT_20004591;
  sub_08017700();
  DAT_20000af6 = (undefined1)DAT_20004595;
  sub_0801407c();
  DAT_20000af7 = DAT_200041ee;
  DAT_20000af8 = DAT_200041ec;
  _DAT_20000afa = DAT_200045b9;
  gpio_output_load_params();
  DAT_20000b02 = (undefined1)DAT_200045a3;
  _DAT_20000b04 = ram0x200045a5;
  sub_080181c2();
  sub_08016448();
  _DAT_20000b08 = DAT_200045c9;
  DAT_20000b0c = DAT_2000425e;
  _DAT_20000b0e = ram0x200045cf;
  _DAT_20000b12 = DAT_200045d5;
  _DAT_20000b16 = ram0x20004609;
  _DAT_20000b1a = ram0x2000460d;
  _DAT_20000b1e = ram0x20004611;
  DAT_20000b22 = DAT_20004613._2_2_;
  torque_adc_lut_load_params();
  DAT_20000b24 = DAT_20004256;
  DAT_20000b26 = DAT_200045dd._2_2_ * 10;
  DAT_20000b28 = DAT_200045e1 * 10;
  DAT_20000b2a = ((ushort)DAT_2000426b + (ushort)DAT_2000426b * 4) * 2;
  DAT_20000b38 = (ushort)(byte)DAT_200041df;
  DAT_20000b3a = (ushort)DAT_200041df._1_1_;
  DAT_20000b2c = ((ushort)DAT_2000426c + (ushort)DAT_2000426c * 4) * 2;
  DAT_20000b3c = (ushort)DAT_200041df._2_1_;
  DAT_20000b3e = (ushort)DAT_200041df._3_1_;
  DAT_20000b2e = DAT_200043c5;
  DAT_20000b30 = DAT_200043c7;
  DAT_20000b44 = (ushort)DAT_200041e3._2_1_;
  DAT_20000b46 = (ushort)DAT_200041e3._3_1_;
  DAT_20000b36 = 0;
  DAT_20000b40 = (ushort)(byte)DAT_200041e3;
  DAT_20000b42 = (ushort)DAT_200041e3._1_1_;
  DAT_20000b48 = (ushort)DAT_200041e7;
  _DAT_20000b32 = _DAT_20004343;
  throttle_curve_load_params();
  DAT_20000b4a = (undefined1)DAT_200045d9;
  DAT_20000b4c = DAT_200045d9._2_2_ * 10;
  DAT_20000b4e = (short)DAT_200045dd * 10;
  sub_08019090();
  DAT_20000b50 = DAT_2000425d;
  DAT_20000b54 = DAT_2000425f;
  DAT_20000b52 = DAT_20004187;
  DAT_20000b56 = DAT_200045e3;
  DAT_20000b58 = (undefined2)DAT_20004325;
  _DAT_20000b5a = DAT_200045e5;
  _DAT_20000b5e = DAT_2000461b;
  speed_sensor_load_params();
  DAT_20000b62 = DAT_200045e9._2_1_;
  DAT_20000b64 = DAT_20004535._2_2_;
  sub_0801979e();
  DAT_20000b66 = DAT_20004258;
  DAT_20000b67 = (undefined1)DAT_200045f3;
  DAT_20000b68 = DAT_200045f3._2_1_;
  DAT_20000b69 = (undefined1)DAT_200045f7;
  DAT_20000b6a = DAT_200045f7._2_1_;
  DAT_20000b6b._0_1_ = (undefined1)DAT_200045fb;
  DAT_20000b6b._1_1_ = DAT_200045fb._2_1_;
  DAT_20000b6e = DAT_200045ff;
  DAT_20000b72 = (undefined2)DAT_20004603;
  DAT_20000b74 = DAT_20004603._2_1_;
  DAT_20000b76 = DAT_200041fe;
  DAT_20000b75 = 0;
  DAT_20000b7a = DAT_20004202;
  DAT_20000b7e = DAT_20004206;
  cadence_sensor_load_params();
  DAT_20000b7f = (undefined1)DAT_20004623;
  _DAT_20000b80 = CONCAT11((undefined1)DAT_20004627,DAT_20004623._2_1_);
  DAT_20000b82 = DAT_20004627._2_1_;
  g_bss_2000350c._2_1_ = (undefined1)DAT_20004623;
  _DAT_20003510 = _DAT_20000b80;
  g_bss_2000350c._3_1_ = DAT_20004627._2_1_;
  return;
}



/* =========================================================================
 * 0x0801F830  hw_subsystem_init_all  [control]
 * size=98 bytes
 * ========================================================================= */

/* Inits all HW/sensor subsystems [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void hw_subsystem_init_all(void)

{
  sub_080178e8();
  sub_080176e8();
  cadence_sensor_init_state();
  sub_0801415c(&g_bss_2000331c);
  sub_0801424e();
  sub_08013dbc();
  sub_08013d52();
  sub_08019da0();
  sub_0801919c();
  sub_08018f84();
  sub_08016d28();
  DAT_20001058 = _DAT_1ffff7e8;
  DAT_2000105c = _DAT_1ffff7ec;
  DAT_20001060 = _DAT_1ffff7f0;
  return;
}



/* =========================================================================
 * 0x0801F8B6  sub_0801f8b6  [control]
 * size=38 bytes
 * ========================================================================= */

void sub_0801f8b6(void)

{
  if (DAT_20000d64 != 8) {
    return;
  }
  DAT_20004623._0_2_ = 0;
  DAT_200045d9._0_2_ = 0;
  return;
}



/* =========================================================================
 * 0x0802206C  param_string_scan  [control]
 * size=36 bytes
 * ========================================================================= */

/* Scans string slots for first zero [low] */

byte param_string_scan(int param_1,uint param_2)

{
  byte bVar1;
  
  if (param_2 < 2) {
    bVar1 = 1;
  }
  else {
    bVar1 = 0;
    do {
      if (*(char *)(param_1 + (uint)bVar1) == '\0') {
        return bVar1;
      }
      bVar1 = bVar1 + 1;
    } while ((int)(uint)bVar1 < (int)(param_2 - 1));
    bVar1 = (byte)param_2;
  }
  return bVar1;
}



/* =========================================================================
 * 0x08022090  param_store_init_defaults  [control]
 * size=432 bytes
 * ========================================================================= */

/* Inits param store flags/pointers [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void param_store_init_defaults(void)

{
  DAT_20004166 = DAT_20004166 | 0x1f;
  DAT_20004169 = 4;
  DAT_20004116 = (undefined1)DAT_2000438b;
  DAT_20004115 = (undefined1)DAT_20004389;
  DAT_20004117 = (undefined1)DAT_2000438d;
  DAT_20004118 = (undefined1)DAT_2000438f;
  DAT_20004119 = (undefined1)DAT_20004391;
  DAT_2000411b = (undefined1)DAT_20004395;
  g_param_store = 0x1010101;
  _DAT_20004088 = 0x1010101;
  DAT_2000408d = 0x1010101;
  uRam20004091 = 0x10101;
  DAT_2000411a = (undefined1)DAT_20004393;
  DAT_20004163 = 0x2d0;
  DAT_200040f6 = 1;
  DAT_2000411c = (undefined1)DAT_20004397;
  DAT_20004165 = 1;
  DAT_2000408c = 0;
  DAT_20004120 = 1;
  if ((DAT_20008c54 == -1) || (DAT_20008c56 == -1)) {
    DAT_200040f7 = 1;
  }
  else {
    DAT_200040f7 = (undefined1)DAT_20008c54;
    DAT_200040f6 = (undefined1)DAT_20008c56;
  }
  DAT_200040d3 = 1;
  DAT_20000a28 = &DAT_200040f7;
  DAT_200040f1 = 0x101;
  DAT_200040f0 = DAT_200040f0 | 1;
  DAT_20003f06 = _DAT_20004649;
  DAT_20003f08 = DAT_200042df * 1000;
  DAT_20003f0a = DAT_200042e1 * 1000;
  DAT_20003c28 = &DAT_20003f53;
  DAT_20003c2c = &DAT_20003f54;
  DAT_20003c38 = &DAT_20004160;
  DAT_20003c30 = &DAT_20003f55;
  DAT_20003c3c = &DAT_20008bd4;
  DAT_20003c08 = DAT_20000dc0;
  DAT_20003c0c = &DAT_20003f4c;
  DAT_20003c10 = &DAT_20003f4d;
  DAT_20003c14 = &DAT_20003f4e;
  DAT_20003c18 = &DAT_20003f4f;
  DAT_20003c1c = &DAT_20003f50;
  DAT_20003c20 = &DAT_20003f51;
  DAT_20003c24 = &DAT_20003f52;
  DAT_20003c44 = &DAT_20000cd8;
  g_bss_20003f02 = &DAT_200040d3;
  DAT_20003f0c = 0x38;
  DAT_20003360 = &g_bss_20003f68;
  DAT_20000d1c = &g_bss_20003f68;
  DAT_2000416d = DAT_2000464b;
  DAT_20004162 = 0xaa;
  DAT_20000d44 = &DAT_20003c41;
  DAT_20000a24 = &g_bss_2000331c;
  DAT_20000d32 = 0;
  DAT_2000377c = &DAT_20000d20;
  return;
}



/* =========================================================================
 * 0x08022240  ctrl_to_param_sync  [control]
 * size=94 bytes
 * ========================================================================= */

/* Syncs ctrl status to param store [med] */

void ctrl_to_param_sync(void)

{
  DAT_200040bd = (DAT_200040bd & 0xfc) + (DAT_20003e50 & 1) & 0xfd | (DAT_20003e51 & 1) << 1;
  DAT_2000416e = DAT_20003e7c;
  DAT_20004172 = g_main_state_ctx[0xf];
  DAT_20004177 = DAT_20003e78;
  DAT_20004175 = DAT_20003c00;
  DAT_20004173 = DAT_20003c02;
  DAT_20004179 = DAT_20003c04;
  return;
}



/* =========================================================================
 * 0x0802229E  ctrl_to_foc_sync_1ms  [control]
 * size=132 bytes
 * ========================================================================= */

/* 1ms adapter scaling motor Iq current command and drive mode from g_ctrl_ctx into g_foc_cmd
   (0x20004034) */

void ctrl_to_foc_sync_1ms(void)

{
  longlong lVar1;
  longlong lVar2;
  
  lVar1 = (longlong)((int)DAT_20003e0c._2_2_ << 0xe) * 0x68db8bad;
  lVar2 = (longlong)((int)(short)DAT_20003e0c << 0xe) * 0x68db8bad;
  g_foc_cmd._0_1_ = DAT_20003dfc;
  DAT_2000404a = DAT_20003e06;
  DAT_2000404e._0_2_ = (short)(uint)((ulonglong)lVar1 >> 0x2c) - (short)(lVar1 >> 0x3f);
  DAT_20004052 = DAT_20003e10;
  DAT_20004054._0_2_ = (short)(((uint)DAT_20003e12._2_2_ * 0xb6) / 10);
  DAT_2000404c = DAT_20003e00;
  DAT_2000404e._2_2_ = (short)(uint)((ulonglong)lVar2 >> 0x2c) - (short)(lVar2 >> 0x3f);
  DAT_20004054._2_2_ = (short)(((uint)(ushort)DAT_20003e12 * 0xb6) / 10);
  return;
}



/* =========================================================================
 * 0x080224B6  param_to_ctrl_sync  [control]
 * size=440 bytes
 * ========================================================================= */

/* Expands param bits into ctrl context [med] */

void param_to_ctrl_sync(void)

{
  DAT_20003bc5 = DAT_2000411d & 0xf;
  DAT_20003bc6 = DAT_2000411d >> 4;
  DAT_20003bc8 = DAT_2000411f & 1;
  DAT_20003bc7 = DAT_2000411e;
  DAT_20003bc9 = (byte)(((uint)DAT_2000411f << 0x1e) >> 0x1f);
  DAT_20003bce = (byte)(((uint)DAT_2000411f << 0x1a) >> 0x1f);
  DAT_20003bd1 = DAT_2000410b & 1;
  DAT_20003c06 = DAT_20003f56;
  if ((DAT_20003f41 == '\x05' && DAT_20003f42 == '\0') && (DAT_20003d36 == '\x01')) {
    DAT_20003bcf = 1;
    DAT_2000410a = 1;
  }
  else {
    if ((DAT_20003f42 != '\0') || (DAT_20003f41 != '\x06')) goto LAB_08022562;
    DAT_20003bd0 = 1;
    DAT_20004113 = 1;
    g_data_20000dc4._2_2_ = 0x1000;
  }
  DAT_20003f41 = -1;
LAB_08022562:
  if (DAT_20003f43 == '\x02' && (DAT_20003f45 == '\0' && DAT_20003f44 == '\0')) {
    DAT_20003f4c = DAT_20003f4c + '\x01';
    DAT_20003f43 = -1;
  }
  if (DAT_20003f46 == '\x03' && (DAT_20003f47 == '\0' && DAT_20003f48 == '\0')) {
    DAT_20003f51 = DAT_20003f51 + '\x01';
    DAT_20003f46 = -1;
  }
  if ((DAT_20003f45 == '\0' && DAT_20003f44 == '\0') && (DAT_20003f43 == '\x05')) {
    DAT_20003f4c = DAT_20003f4c + '\x01';
    DAT_20003f43 = -1;
  }
  if ((DAT_20003f47 == '\0' && DAT_20003f48 == '\0') && (DAT_20003f46 == '\x10')) {
    DAT_20003f55 = DAT_20003f55 + '\x01';
    DAT_20003f46 = -1;
  }
  if ((DAT_20003f45 == '\0' && DAT_20003f44 == '\0') && (DAT_20003f43 == '\x06')) {
    DAT_20004389 = (ushort)DAT_20004115;
    DAT_2000438b = (ushort)DAT_20004116;
    DAT_20004391 = (ushort)DAT_20004119;
    DAT_20004393 = (ushort)DAT_2000411a;
    DAT_20004395 = (ushort)DAT_2000411b;
    DAT_20004397 = (ushort)DAT_2000411c;
    DAT_2000438d = (ushort)DAT_20004117;
    DAT_2000438f = (ushort)DAT_20004118;
  }
  else if ((DAT_20003f45 != '\0' || DAT_20003f44 != '\0') || (DAT_20003f43 != '\x04')) {
    if ((DAT_20003f45 == '\0' && DAT_20003f44 == '\0') && (DAT_20003f43 == '\a')) {
      DAT_20003c41 = 0xa5;
      DAT_20003f43 = 0xff;
      return;
    }
    if (DAT_20003f45 != '\0' || DAT_20003f44 != '\0') {
      return;
    }
    if (DAT_20003f43 == '\x14') {
      *DAT_20000d54 = DAT_2000416b;
      DAT_20003f43 = 0xff;
      return;
    }
    return;
  }
  DAT_20003f4c = DAT_20003f4c + '\x01';
  DAT_20003f43 = 0xff;
  DAT_20003c06 = DAT_20003f56;
  DAT_20003bc7 = DAT_2000411e;
  return;
}



/* =========================================================================
 * 0x08022810  sub_08022810  [control]
 * size=24 bytes
 * ========================================================================= */

void sub_08022810(void)

{
  DAT_20003bc4 = DAT_20004028;
  return;
}



/* =========================================================================
 * 0x08022828  sub_08022828  [control]
 * size=30 bytes
 * ========================================================================= */

void sub_08022828(void)

{
  DAT_20003f0d = DAT_2000402c;
  DAT_20003f11 = DAT_20004030;
  return;
}



/* =========================================================================
 * 0x08022846  foc_to_ctrl_sync_tick  [control]
 * size=104 bytes
 * ========================================================================= */

/* Syncs FOC outputs to ctrl context [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void foc_to_ctrl_sync_tick(void)

{
  if (*DAT_20003c08 == -1) {
    DAT_20003c40 = DAT_2000406b;
  }
  g_main_state_ctx[0x19] = DAT_20004062;
  g_main_state_ctx._27_2_ = DAT_20004058;
  DAT_20003b7c = DAT_20004060;
  DAT_20003b86 = DAT_2000406e;
  ram0x20003b77 = DAT_2000405a;
  DAT_20003b8a = DAT_20004076;
  DAT_20003b8c = (short)((ulonglong)((uint)DAT_2000406c * 100) * 0xaaaaaaab >> 0x28);
  g_main_state_ctx[0xe] = DAT_2000406b;
  return;
}



/* =========================================================================
 * 0x08022926  hw_to_ctrl_sync_1ms  [control]
 * size=264 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* 1ms adapter copying sensor measurements (torque, cadence, throttle, etc.) from g_hw_state to
   g_ctrl_ctx */

void hw_to_ctrl_sync_1ms(void)

{
  DAT_20003b82 = DAT_20000cf2;
  _DAT_20003b9f = _DAT_20000cda;
  DAT_20003baa = DAT_20000cf0;
  DAT_20003ba2 = DAT_20000cef;
  DAT_20003ba1 = DAT_20000cd3;
  DAT_20003bac = DAT_20000cbc;
  _DAT_20003bb0 = _DAT_20000cc4;
  DAT_20003bb4 = DAT_20000cc8;
  DAT_20003bb6 = DAT_20000cca;
  DAT_20003bb8 = DAT_20000ccc;
  _DAT_20003b9b = DAT_20000ce3;
  DAT_20003b96 = DAT_20000d08;
  DAT_20003b99 = DAT_20000ce7;
  DAT_20003b8e = DAT_20000cfc;
  DAT_20003b9a = DAT_20000ce2;
  g_main_state_ctx._21_4_ = DAT_20000cce;
  g_main_state_ctx[0x14] = DAT_20000cd9;
  _DAT_20003b9d = DAT_20000cea;
  DAT_20003ba3 = _DAT_20000ced;
  DAT_20003ba5 = DAT_20000cec;
  DAT_20003bf8 = DAT_20000d06;
  _DAT_20003bfa = DAT_20000ca8;
  DAT_20003bfe = DAT_20000cac;
  DAT_20003ba8 = DAT_20000cad;
  DAT_20003b90 = DAT_20000cae;
  DAT_20003b92 = DAT_20000cb0;
  DAT_20003b94 = DAT_20000cb2;
  DAT_20003b80 = DAT_20000d0a;
  g_main_state_ctx[0x12] = DAT_20000cd5;
  g_main_state_ctx[0x13] = DAT_20000cd7;
  DAT_20003b7e = DAT_20000d0c;
  DAT_20003ba6 = DAT_20000ce6;
  DAT_20003b98 = DAT_20000cd4;
  return;
}



/* =========================================================================
 * 0x08022A2E  can_to_usart3_router  [control]
 * size=200 bytes
 * ========================================================================= */

/* Routes CAN RX to UART3/local [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void can_to_usart3_router(void)

{
  byte *pbVar1;
  undefined4 *puVar2;
  byte *pbVar3;
  uint uVar4;
  
  pbVar1 = DAT_20000d1c;
  uVar4 = (uint)*DAT_20000d1c;
  if (uVar4 == DAT_20000d1c[1]) {
    g_bss_20003eec = ram0x2000407e;
    return;
  }
  if (DAT_20003f1d != 0) {
    g_bss_20003eec = ram0x2000407e;
    return;
  }
  if ((*(ushort *)(DAT_20000d1c + uVar4 * 0xd + 5) & 0x1ff8) == 0x508) {
    if (DAT_20000d32 != 0) goto LAB_08022ac2;
    DAT_20000d30 = DAT_20000d30 + 1;
    pbVar3 = DAT_20000d1c + uVar4 * 0xd + 3;
    puVar2 = &DAT_20000d32;
  }
  else {
    pbVar3 = DAT_20000d1c + uVar4 * 0xd + 3;
    if (*(short *)pbVar3 == 0x3005) {
      if (DAT_20000d32 == 0) {
        DAT_20000d30 = DAT_20000d30 + 1;
        memcpy(&DAT_20000d32,pbVar3,0xd);
        uVar4 = (uint)*pbVar1;
      }
      pbVar3 = pbVar1 + uVar4 * 0xd + 3;
    }
    puVar2 = &DAT_20003f1d;
  }
  memcpy(puVar2,pbVar3,0xd);
LAB_08022ac2:
  *pbVar1 = (char)(*pbVar1 + 1) + (char)((*pbVar1 + 1) / 10) * -10;
  g_bss_20003eec = ram0x2000407e;
  return;
}



/* =========================================================================
 * 0x08022BAE  param_profile_select_by_code  [control]
 * size=158 bytes
 * ========================================================================= */

/* Selects profile by code 0x2111/... [med] */

void param_profile_select_by_code(void)

{
  int iVar1;
  undefined2 *puVar2;
  
  if ((((DAT_20004147 != 0) && (DAT_20004162 == -0x56)) && (DAT_20000d3f == '\0')) &&
     ((*DAT_20003c08 == -1 && (DAT_20003f49 == -0x5b)))) {
    if (DAT_20004147 == 0x2111) {
      puVar2 = &DAT_20004689;
    }
    else if (DAT_20004147 == -0x78ec) {
      puVar2 = &DAT_20004b97;
    }
    else {
      if (DAT_20004147 == 0x4712) {
        iVar1 = 0x1021;
      }
      else {
        iVar1 = 0x152f;
      }
      puVar2 = (undefined2 *)((int)&g_param_store + iVar1);
    }
    memcpy(&DAT_2000417b,puVar2,0x50e);
    DAT_20004147 = 0;
    DAT_20003f46 = 0xff;
    DAT_20003f49 = '\0';
  }
  return;
}



/* =========================================================================
 * 0x08022C4C  main  [control]
 * size=36 bytes
 * ========================================================================= */

/* Firmware entry point: calls system_app_init then runs SysTick-paced main_state_machine_tick loop
    */

void main(void)

{
  int iVar1;
  
  system_app_init();
  do {
    do {
      if (8 < g_main_state_ctx[8]) {
        comms_poll_tick();
      }
      iVar1 = systick_check_countflag();
    } while (iVar1 == 0);
    main_state_machine_tick();
  } while( true );
}



