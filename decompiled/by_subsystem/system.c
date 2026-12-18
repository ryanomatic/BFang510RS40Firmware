/* Decompiled C: subsystem system (firmware.elf) */

/* Function names, comments and grouping refreshed from symbols.json after the
 * Ghidra export; the decompiled code itself is unchanged. */

/* =========================================================================
 * 0x080113CC  dma_channel_deinit  [system]
 * size=256 bytes
 * ========================================================================= */

/* DMA channel clear + IFCR reset [med] */

void dma_channel_deinit(uint *param_1)

{
  uint uVar1;
  uint *puVar2;
  
  puVar2 = (uint *)&DAT_40020004;
  *param_1 = *param_1 & 0xfffe;
  *param_1 = 0;
  param_1[1] = 0;
  param_1[2] = 0;
  param_1[3] = 0;
  if ((int)param_1 < 0x40020080) {
    if (0x40020043 < (int)param_1) {
      if (param_1 == (uint *)0x40020044) {
LAB_080114c0:
        uVar1 = 0xf000;
        goto LAB_080114c4;
      }
      if (param_1 != (uint *)0x40020058) {
        if (param_1 != (uint *)0x4002006c) {
          return;
        }
        uVar1 = 0xf00000;
        goto LAB_080114c4;
      }
LAB_0801149e:
      uVar1 = 0xf0000;
      goto LAB_080114c4;
    }
    if (param_1 != (uint *)0x40020008) {
      if (param_1 == (uint *)0x4002001c) {
LAB_0801144c:
        uVar1 = 0xf0;
        goto LAB_080114c4;
      }
      if (param_1 != (uint *)0x40020030) {
        return;
      }
LAB_080114b6:
      uVar1 = 0xf00;
      goto LAB_080114c4;
    }
  }
  else {
    if (0x4002042f < (int)param_1) {
      if (param_1 == (uint *)0x40020430) {
        puVar2 = (uint *)&DAT_40020404;
        goto LAB_080114b6;
      }
      if (param_1 == (uint *)0x40020444) {
        puVar2 = (uint *)&DAT_40020404;
        goto LAB_080114c0;
      }
      if (param_1 != (uint *)0x40020458) {
        return;
      }
      puVar2 = (uint *)&DAT_40020404;
      goto LAB_0801149e;
    }
    if (param_1 == (uint *)0x40020080) {
      uVar1 = 0xf000000;
      goto LAB_080114c4;
    }
    if (param_1 != (uint *)0x40020408) {
      if (param_1 != (uint *)0x4002041c) {
        return;
      }
      puVar2 = (uint *)&DAT_40020404;
      goto LAB_0801144c;
    }
    puVar2 = (uint *)&DAT_40020404;
  }
  uVar1 = 0xf;
LAB_080114c4:
  *puVar2 = uVar1 | *puVar2;
  return;
}



/* =========================================================================
 * 0x08013468  iwdg_enable  [system]
 * size=16 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Enable Independent Watchdog (IWDG->KR = 0xCCCC) */

void iwdg_enable(void)

{
  _DAT_40003000 = 0xcccc;
  return;
}



/* =========================================================================
 * 0x08013478  iwdg_feed  [system]
 * size=16 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Reload Independent Watchdog (IWDG->KR = 0xAAAA) */

void iwdg_feed(void)

{
  _DAT_40003000 = 0xaaaa;
  return;
}



/* =========================================================================
 * 0x08013488  iwdg_set_prescaler  [system]
 * size=12 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Write IWDG->PR */

void iwdg_set_prescaler(undefined4 param_1)

{
  _DAT_40003004 = param_1;
  return;
}



/* =========================================================================
 * 0x08013494  iwdg_set_reload  [system]
 * size=12 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Write IWDG->RLR */

void iwdg_set_reload(undefined4 param_1)

{
  _DAT_40003008 = param_1;
  return;
}



/* =========================================================================
 * 0x080134A0  iwdg_write_access_cmd  [system]
 * size=12 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Write IWDG->KR access key */

void iwdg_write_access_cmd(undefined4 param_1)

{
  _DAT_40003000 = param_1;
  return;
}



/* =========================================================================
 * 0x08015F14  gpio_input_monitor_tick_a  [system]
 * size=756 bytes
 * ========================================================================= */

/* GPIOA/GPIOB input state machine + averaging (fault 0x12) [low] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void gpio_input_monitor_tick_a(void)

{
  char cVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  bool bVar6;
  
  switch(DAT_200000c6) {
  case 0:
    _DAT_200000c7 = 3;
    DAT_200000c4 = 0;
    DAT_200000e0 = 0;
    DAT_200000cc = 0;
    DAT_200000d0 = 0;
    DAT_200000d4 = 0;
    sub_080131be(0x40010800,0x100);
    sub_080131be(0x40010800,0x200);
    sub_080131be(0x40010800,0x400);
    sub_080131c2(0x40010c00,0x2000);
    sub_080131c2(0x40010c00,0x4000);
    sub_080131c2(0x40010c00,0x8000);
    goto LAB_0801611c;
  case 10:
    sub_080131c2(0x40010c00,0x2000);
    sub_080131c2(0x40010c00,0x4000);
    sub_080131c2(0x40010c00,0x8000);
    cVar1 = DAT_200000c7;
    if (DAT_200000c8 < 0x14) {
      _DAT_200000c7 = CONCAT11(DAT_200000c8 + 1,DAT_200000c7);
LAB_080161a2:
      adc_diff_fault_check();
      DAT_20000cdf = DAT_200000c6;
      DAT_20000ce0 = DAT_200000e6;
      DAT_20000ce1 = DAT_200000de;
      return;
    }
    _DAT_200000c7 = _DAT_200000c7 & 0xff;
    if (DAT_20000cde != '\x01') {
      if (cVar1 != '\0') {
        _DAT_200000c7 = (ushort)(byte)(cVar1 - 1);
        DAT_200000c6 = 0xb;
        DAT_20000cdf = 0xb;
        DAT_20000ce0 = DAT_200000e6;
        DAT_20000ce1 = DAT_200000de;
        return;
      }
      DAT_200000c6 = 0x13;
      DAT_20000cdf = 0x13;
      DAT_20000ce0 = DAT_200000e6;
      DAT_20000ce1 = DAT_200000de;
      return;
    }
    goto LAB_080161b6;
  case 0xb:
    DAT_200000e0 = *DAT_20000040 + DAT_200000e0;
    bVar6 = DAT_200000c4 != 0x13;
    DAT_200000c4 = DAT_200000c4 + 1;
    if (bVar6) goto LAB_080161a2;
    DAT_200000c4 = 0;
    if (DAT_20000cde != '\x01') {
      DAT_200000c4 = 0;
      DAT_200000c6 = 0xc;
      DAT_20000cdf = 0xc;
      DAT_20000ce0 = DAT_200000e6;
      DAT_20000ce1 = DAT_200000de;
      return;
    }
LAB_080161b6:
    DAT_200000d8 = DAT_2000004a;
    DAT_200000e4 = DAT_20000066;
    _DAT_200000da = _DAT_2000004c;
    DAT_200000e6 = 0;
    DAT_200000de = 0;
    DAT_200000c6 = 0xff;
    break;
  case 0xc:
    sub_080131be(0x40010c00,0x2000);
    sub_080131c2(0x40010c00,0x4000);
    sub_080131c2(0x40010c00,0x8000);
    DAT_200000c6 = 0xd;
    break;
  case 0xd:
    DAT_200000cc = DAT_20000018 + DAT_200000cc;
    DAT_200000c4 = DAT_200000c4 + 1;
    if (DAT_200000c4 == 0x14) {
      DAT_200000c4 = 0;
      DAT_200000c6 = 0xe;
    }
    break;
  case 0xe:
    sub_080131c2(0x40010c00,0x2000);
    sub_080131be(0x40010c00,0x4000);
    sub_080131c2(0x40010c00,0x8000);
    DAT_200000c6 = 0xf;
    break;
  case 0xf:
    DAT_200000d0 = DAT_2000001c + DAT_200000d0;
    DAT_200000c4 = DAT_200000c4 + 1;
    if (DAT_200000c4 == 0x14) {
      DAT_200000c4 = 0;
      DAT_200000c6 = 0x10;
    }
    break;
  case 0x10:
    sub_080131c2(0x40010c00,0x2000);
    sub_080131c2(0x40010c00,0x4000);
    sub_080131be(0x40010c00,0x8000);
    DAT_200000c6 = 0x11;
    break;
  case 0x11:
    DAT_200000d4 = DAT_20000020 + DAT_200000d4;
    if ((short)(DAT_200000c4 + 1) != 0x14) {
      DAT_200000c4 = DAT_200000c4 + 1;
      DAT_20000cdf = DAT_200000c6;
      DAT_20000ce0 = DAT_200000e6;
      DAT_20000ce1 = DAT_200000de;
      return;
    }
    DAT_200000c4 = 0;
LAB_0801611c:
    DAT_200000c6 = 10;
    break;
  case 0x13:
    uVar2 = (uint)((int)((ulonglong)DAT_200000cc * 0x88888889 >> 0x20) << 0xb) >> 0x10;
    DAT_200000d8 = (undefined2)(DAT_200000cc / 0x3c);
    uVar5 = (uint)((int)((ulonglong)DAT_200000d0 * 0x88888889 >> 0x20) << 0xb) >> 0x10;
    uVar3 = (uint)DAT_2000007e;
    _DAT_200000da = CONCAT22((short)(DAT_200000d4 / 0x3c),(short)(DAT_200000d0 / 0x3c));
    if ((uVar2 < uVar3) || (uVar4 = (uint)DAT_2000007c, uVar4 < uVar2)) {
      DAT_200000de = true;
    }
    else {
      DAT_200000de = true;
      if ((uVar3 <= uVar5) && (DAT_200000de = true, uVar5 <= uVar4)) {
        uVar2 = DAT_200000d4 / 0x3c & 0xffff;
        DAT_200000de = uVar2 < uVar3 || uVar4 < uVar2;
      }
    }
    DAT_200000e4 = (undefined2)(DAT_200000e0 / 0x3c);
    uVar2 = (uint)((int)((ulonglong)DAT_200000e0 * 0x88888889 >> 0x20) << 0xb) >> 0x10;
    DAT_200000e6 = uVar2 < DAT_20000084 || DAT_20000082 < uVar2;
    DAT_200000c6 = 0x14;
  }
  DAT_20000ce0 = DAT_200000e6;
  DAT_20000ce1 = DAT_200000de;
  DAT_20000cdf = DAT_200000c6;
  return;
}



/* =========================================================================
 * 0x08016864  gpio_config_table_init_a  [system]
 * size=400 bytes
 * ========================================================================= */

/* SRAM GPIO descriptor table init (variant A) [low] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void gpio_config_table_init_a(void)

{
  DAT_20000bb0 = 0x200;
  DAT_20000ba0 = 0x800;
  DAT_20000b88 = 0x2000;
  DAT_20000b9a = 0x48;
  DAT_20000b92 = 0x48;
  DAT_20000ba2 = 0x48;
  DAT_20000ba8 = 0x400;
  DAT_20000baa = 0x48;
  DAT_20000b98 = 0x8000;
  DAT_20000b84 = 0x40011000;
  DAT_20000b8a = 4;
  DAT_20000b94 = 0x40010800;
  DAT_20000b8c = 0x40010c00;
  DAT_20000b90 = 0x80;
  DAT_20000bac = 0x40010c00;
  DAT_20000bb2 = 4;
  DAT_20000bb4 = 0x40010c00;
  DAT_20000bb8 = 4;
  DAT_20000bba = 4;
  DAT_20000b9c = 0x40011000;
  DAT_20000ba4 = 0x40011000;
  DAT_20000c3c = 0x40010c00;
  _DAT_20000c40 = 0x1100020;
  DAT_20000c44 = 0x40010c00;
  _DAT_20000c48 = 0x1100040;
  DAT_20000c4c = 0x40011000;
  _DAT_20000c50 = 0x1100200;
  DAT_20000c5c = 0x40010c00;
  _DAT_20000c60 = 0x1100008;
  DAT_20000c64 = 0x40011400;
  _DAT_20000c68 = 0x1100004;
  DAT_20000c6c = 0x40010c00;
  _DAT_20000c70 = 0x1100400;
  DAT_20000c14 = 0x40010c00;
  DAT_20000c1c = 0x40010c00;
  DAT_20000bcc = 0x40010800;
  DAT_20000bd0 = 1;
  DAT_20000bd2 = 0;
  DAT_20000bd4 = 0x40010800;
  DAT_20000bd8 = 4;
  DAT_20000bda = 0;
  DAT_20000bdc = 0x40010800;
  DAT_20000be0 = 8;
  DAT_20000be2 = 0;
  DAT_20000bec = 0x40010800;
  DAT_20000bf0 = 0x10;
  DAT_20000bf2 = 0;
  DAT_20000be4 = 0x40010800;
  DAT_20000be8 = 0x20;
  DAT_20000bea = 0;
  DAT_20000bf4 = 0x40010800;
  DAT_20000bf8 = 0x40;
  DAT_20000bfa = 0;
  DAT_20000bfc = 0x40010800;
  DAT_20000c00 = 0x80;
  DAT_20000c02 = 0;
  DAT_20000c18 = 1;
  DAT_20000c1a = 0;
  DAT_20000c20 = 2;
  DAT_20000c22 = 0;
  DAT_20000c34 = 0x40011000;
  DAT_20000c38 = 1;
  DAT_20000c3a = 0;
  DAT_20000c2c = 0x40011000;
  DAT_20000c30 = 4;
  DAT_20000c32 = 0;
  DAT_20000c24 = 0x40011000;
  DAT_20000c28 = 8;
  DAT_20000c2a = 0;
  DAT_20000c04 = 0x40011000;
  DAT_20000c08 = 0x10;
  DAT_20000c0a = 0;
  DAT_20000c0c = 0x40011000;
  DAT_20000c10 = 0x20;
  DAT_20000c12 = 0;
  return;
}



/* =========================================================================
 * 0x080169F4  gpio_config_table_init_b  [system]
 * size=414 bytes
 * ========================================================================= */

/* SRAM GPIO descriptor table init (variant B) [low] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void gpio_config_table_init_b(void)

{
  DAT_20000ba0 = 0x800;
  DAT_20000b88 = 0x2000;
  DAT_20000b9a = 0x48;
  DAT_20000bb0 = 0x200;
  DAT_20000b92 = 0x48;
  DAT_20000ba2 = 0x48;
  DAT_20000ba8 = 0x400;
  DAT_20000baa = 0x48;
  DAT_20000b98 = 0x8000;
  DAT_20000b84 = 0x40011000;
  DAT_20000b8a = 4;
  DAT_20000b94 = 0x40010800;
  DAT_20000bac = 0x40010c00;
  DAT_20000bb2 = 4;
  DAT_20000bb4 = 0x40010c00;
  DAT_20000bb8 = 4;
  DAT_20000bba = 4;
  DAT_20000b8c = 0x40010c00;
  DAT_20000b90 = 0x80;
  DAT_20000b9c = 0x40011000;
  DAT_20000ba4 = 0x40011000;
  DAT_20000bbc = 0x40011000;
  DAT_20000bc0 = 2;
  DAT_20000bc2 = 4;
  DAT_20000c3c = 0x40010c00;
  _DAT_20000c40 = 0x1100020;
  DAT_20000c44 = 0x40010c00;
  _DAT_20000c48 = 0x1100040;
  DAT_20000c4c = 0x40011000;
  _DAT_20000c50 = 0x1100200;
  DAT_20000c54 = 0x40011000;
  _DAT_20000c58 = 0x100100;
  DAT_20000c5c = 0x40010c00;
  _DAT_20000c60 = 0x1100008;
  DAT_20000c64 = 0x40011400;
  _DAT_20000c68 = 0x1100004;
  DAT_20000c6c = 0x40010c00;
  _DAT_20000c70 = 0x1100400;
  DAT_20000bd8 = 4;
  DAT_20000bcc = 0x40010800;
  DAT_20000bd0 = 1;
  DAT_20000bd2 = 0;
  DAT_20000bd4 = 0x40010800;
  DAT_20000bda = 0;
  DAT_20000bdc = 0x40010800;
  DAT_20000be0 = 8;
  DAT_20000be2 = 0;
  DAT_20000bec = 0x40010800;
  DAT_20000bf0 = 0x10;
  DAT_20000bf2 = 0;
  DAT_20000be4 = 0x40010800;
  DAT_20000be8 = 0x20;
  DAT_20000bea = 0;
  DAT_20000bf4 = 0x40010800;
  DAT_20000bf8 = 0x40;
  DAT_20000bfa = 0;
  DAT_20000bfc = 0x40010800;
  DAT_20000c00 = 0x80;
  DAT_20000c02 = 0;
  DAT_20000c14 = 0x40010c00;
  DAT_20000c18 = 1;
  DAT_20000c1a = 0;
  DAT_20000c1c = 0x40010c00;
  DAT_20000c20 = 2;
  DAT_20000c22 = 0;
  DAT_20000c34 = 0x40011000;
  DAT_20000c38 = 1;
  DAT_20000c3a = 0;
  DAT_20000c24 = 0x40011000;
  DAT_20000c28 = 8;
  DAT_20000c2a = 0;
  DAT_20000c04 = 0x40011000;
  DAT_20000c08 = 0x10;
  DAT_20000c0a = 0;
  DAT_20000c0c = 0x40011000;
  DAT_20000c10 = 0x20;
  DAT_20000c12 = 0;
  return;
}



/* =========================================================================
 * 0x08016B92  gpio_afio_alt_init  [system]
 * size=164 bytes
 * ========================================================================= */

/* GPIO/AFIO alternate-function pin init [med] */

void gpio_afio_alt_init(void)

{
  undefined4 local_14;
  
  rcc_apb2enr_clock_cmd(0x3d,1);
  afio_pin_remap_config(0x300200,1);
  local_14 = 0x10030010;
  sub_080131c2(0x40010c00,0x10);
  hal_gpio_config_apply(0x40010c00,&local_14);
  local_14 = 0x10030700;
  sub_080131be(0x40010800,0x100);
  sub_080131be(0x40010800,0x200);
  sub_080131be(0x40010800,0x400);
  hal_gpio_config_apply(0x40010800,&local_14);
  local_14 = 0x1003e000;
  sub_080131c2(0x40010c00,0x2000);
  sub_080131c2(0x40010c00,0x4000);
  sub_080131c2(0x40010c00,0x8000);
  hal_gpio_config_apply(0x40010c00,&local_14);
  return;
}



/* =========================================================================
 * 0x08016F48  gpio_input_state_machine_a  [system]
 * size=1536 bytes
 * ========================================================================= */

/* Analog/digital input monitor state machine (10ms slot 8) [low] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void gpio_input_state_machine_a(void)

{
  byte bVar1;
  undefined1 uVar2;
  ushort uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  
  g_bss_20003518._0_2_ = DAT_20000cfc;
  g_bss_20003518._2_2_ = *DAT_20000c7c;
  DAT_2000351c = DAT_20000a22;
  DAT_20003520 = *DAT_200009fc;
  uVar6 = (uint)DAT_20003520;
  DAT_2000352c = DAT_20000a2c;
  DAT_2000351d = DAT_200009f3;
  DAT_20003525 = DAT_200040d3;
  DAT_20003521 = DAT_200009f4;
  DAT_20003523 = DAT_200009f5;
  DAT_20003522 = DAT_200009f6;
  DAT_20003524 = DAT_200009f8;
  bVar1 = DAT_200009f4 | DAT_200009f5 | DAT_200009f6 | *DAT_20000a04;
  DAT_20003527 = bVar1;
  if (bVar1 != 0) {
    DAT_20003527 = 1;
  }
  DAT_20003528 = DAT_20000a28;
  DAT_20003526 = DAT_20000ce6;
  if (0x27 < DAT_2000355e) {
    if (DAT_2000355e == 0x28) {
      _DAT_2000358a = CONCAT31(_DAT_2000358b,4);
      DAT_2000355e = 0x32;
      goto switchD_08016ffc_caseD_d;
    }
    if (DAT_2000355e != 0x32) goto switchD_08016ffc_caseD_d;
    uVar2 = 5;
    goto LAB_0801720c;
  }
  switch(DAT_2000355e) {
  case 10:
    sub_080131c2(0x40010c00,0x10);
    _DAT_2000358a = CONCAT31(_DAT_2000358b,1);
    _DAT_2000358f = CONCAT11(DAT_20003590,1);
    if ((DAT_20003532 <= (ushort)g_bss_20003518) && ((ushort)g_bss_20003518 <= DAT_20003530)) {
      DAT_20003560 = DAT_20003560 + 1;
      if ((ushort)DAT_20003546 < DAT_20003560) {
        _DAT_2000358f = 0x101;
      }
      goto switchD_08016ffc_caseD_d;
    }
    if ((ushort)g_bss_20003518 <= DAT_2000353c) goto LAB_080172c8;
    uVar3 = DAT_2000356a + 1;
    _DAT_20003568 = CONCAT22(uVar3,_DAT_20003568);
    if (uVar3 < 0xb) goto switchD_08016ffc_caseD_d;
    break;
  case 0xb:
    sub_080131c2(0x40010c00,0x10);
    _DAT_2000358a = CONCAT31(_DAT_2000358b,1);
    if ((ushort)g_bss_20003518 <= DAT_2000353c) {
LAB_080172c8:
      _DAT_20003568 = _DAT_20003568 & 0xffff;
      goto switchD_08016ffc_caseD_d;
    }
    uVar3 = DAT_2000356a + 1;
    _DAT_20003568 = CONCAT22(uVar3,_DAT_20003568);
    if (uVar3 <= DAT_2000354a) goto switchD_08016ffc_caseD_d;
    goto LAB_08017204;
  case 0xc:
    if ((DAT_20000cfc < DAT_20003532) || (DAT_20003530 < DAT_20000cfc)) {
      if ((DAT_2000355b == '\x01') && (DAT_20000cfc < DAT_20003532)) {
        DAT_20003562 = DAT_20003562 + 1;
        DAT_20003560 = 0;
        _DAT_20003568 = _DAT_20003568 & 0xffff;
        if (DAT_2000351e < DAT_20003562) {
          DAT_20003562 = 0;
          _DAT_2000358f = CONCAT11(DAT_20003590,1);
          DAT_2000355e = 0xb;
LAB_08017384:
          DAT_20003560 = 0;
        }
      }
      else {
        DAT_20003560 = 0;
        if (((DAT_20000cfc < DAT_20003532) || (DAT_20003534 < DAT_20000cfc)) &&
           (uVar3 = DAT_2000356a + 1, _DAT_20003568 = CONCAT22(uVar3,_DAT_20003568), 0x1e < uVar3))
        {
          DAT_2000355e = 0x32;
          goto LAB_08017384;
        }
      }
    }
    else {
      DAT_20003560 = DAT_20003560 + 1;
      _DAT_20003568 = _DAT_20003568 & 0xffff;
      if (DAT_2000351e < DAT_20003560) {
        DAT_2000355e = 10;
        goto LAB_08017384;
      }
    }
    if ((DAT_2000355c == '\0') || (DAT_2000351e != 0)) goto switchD_08016ffc_caseD_d;
    DAT_20003560 = 0;
    goto LAB_0801739a;
  case 0xd:
  case 0x12:
  case 0x13:
  case 0x15:
  case 0x16:
  case 0x17:
  case 0x18:
  case 0x19:
  case 0x1a:
  case 0x1b:
  case 0x1c:
  case 0x1d:
    goto switchD_08016ffc_caseD_d;
  case 0xe:
    DAT_2000356c = DAT_2000356c + 1;
    if ((DAT_2000353a <= DAT_20000cfc) && (DAT_20000cfc <= DAT_20003538)) {
      _DAT_20003564 = _DAT_20003564 & 0xffffff;
      DAT_2000355e = 0xf;
      goto switchD_08016ffc_caseD_d;
    }
    if ((DAT_20003532 <= DAT_20000cfc) && (DAT_20000cfc <= DAT_20003530)) {
      DAT_20003560 = 0;
      DAT_2000355e = 0x10;
      goto switchD_08016ffc_caseD_d;
    }
    if ((DAT_20003536 <= DAT_20000cfc) && (DAT_20000cfc <= DAT_20003534)) {
      _DAT_20003564 = (uint)DAT_20003567 << 0x18;
      DAT_2000355e = 0x11;
      goto switchD_08016ffc_caseD_d;
    }
    if (DAT_20003540 < DAT_2000356c) {
      DAT_2000356c = 0;
      if ((DAT_20000a22 == '\0') && (DAT_200009f3 != -1)) {
        hal_gpio_output_write(DAT_20000c44,DAT_20000c48,DAT_20000c4b);
        DAT_2000355e = 0x14;
      }
      goto switchD_08016ffc_caseD_d;
    }
    if ((short)DAT_2000354c == 0) {
      uVar4 = (uint)DAT_20003576;
      if (uVar4 != uVar6) {
        if (DAT_20003574 == uVar6) {
          DAT_20003578 = DAT_20003578 + 1;
          if (DAT_20003578 < 0x1389) {
            if (uVar4 < uVar6) {
              DAT_20003576 = (ushort)DAT_20003520;
              uVar4 = uVar6;
            }
          }
          else {
            DAT_20003578 = 0;
            DAT_20003574 = (ushort)DAT_20003520;
            uVar4 = uVar6;
            DAT_20003576 = DAT_20003574;
          }
        }
        else {
          DAT_20003578 = 0;
          DAT_20003574 = (ushort)DAT_20003520;
        }
      }
      uVar5 = uVar4 - 1 & 0xffff;
    }
    else {
      uVar4 = (uint)DAT_2000354c._2_2_;
      uVar5 = uVar4 - 1;
    }
    if (uVar5 < 0xfe) {
      DAT_2000357c = uVar4 * 0x15a2;
    }
    else {
      DAT_2000357c = 0xffffffff;
    }
    if (DAT_200009f8 == '\0' || DAT_20000ce6 == '\x01') {
      DAT_2000355e = 0x28;
      _DAT_2000358a = CONCAT31(_DAT_2000358b,4);
    }
    if (((int)((uint)DAT_20000a2c << 0x1d) < 0) || (*DAT_20000a28 == '\0')) {
      if (DAT_20003580 < DAT_20003556) {
        DAT_20003580 = DAT_20003580 + 1;
      }
      else {
        DAT_2000355e = 0x1e;
        _DAT_2000358a = CONCAT31(_DAT_2000358b,2);
      }
    }
    else {
      DAT_20003580 = 0;
    }
    if ((((DAT_200040d3 != '\x01' || bVar1 != 0) || (g_bss_20003518._2_2_ != 0)) ||
        (DAT_20000a22 != '\0')) || (uVar6 == 0xff)) {
      DAT_20003570 = 0;
      goto switchD_08016ffc_caseD_d;
    }
    if (DAT_20003570 < DAT_2000357c) {
      DAT_20003570 = DAT_20003570 + 1;
      goto switchD_08016ffc_caseD_d;
    }
LAB_08017204:
    DAT_2000355e = 0x1e;
    uVar2 = 2;
LAB_0801720c:
    _DAT_2000358a = CONCAT31(_DAT_2000358b,uVar2);
    goto switchD_08016ffc_caseD_d;
  case 0xf:
    if ((DAT_2000353a <= DAT_20000cfc) && (DAT_20000cfc <= DAT_20003538)) {
      DAT_20003570 = 0;
      bVar1 = DAT_20003567 + 1;
      _DAT_20003564 = CONCAT13(bVar1,_DAT_20003564);
      if ((ushort)DAT_20003550 < bVar1) {
        _DAT_20003564 = CONCAT13((byte)(ushort)DAT_20003550,_DAT_20003564);
        _DAT_2000358a = CONCAT13(1,_DAT_2000358a);
      }
      goto switchD_08016ffc_caseD_d;
    }
    _DAT_2000358a = _DAT_2000358a & 0xffffff;
    break;
  case 0x10:
    if ((DAT_20003532 <= DAT_20000cfc) && (DAT_20000cfc <= DAT_20003530)) {
      DAT_20003560 = DAT_20003560 + 1;
      DAT_20003570 = 0;
      if (DAT_20003560 <= DAT_2000354a) {
        if ((ushort)DAT_20003550 < DAT_20003560) {
          _DAT_2000358a = CONCAT11(1,DAT_2000358a);
        }
        goto switchD_08016ffc_caseD_d;
      }
      goto LAB_08017204;
    }
    _DAT_2000358a = (ushort)DAT_2000358a;
    break;
  case 0x11:
    if ((DAT_20003536 <= DAT_20000cfc) && (DAT_20000cfc <= DAT_20003534)) {
      DAT_20003570 = 0;
      bVar1 = DAT_20003566 + 1U;
      if ((ushort)DAT_20003550 < (byte)(DAT_20003566 + 1U)) {
        _DAT_2000358a = CONCAT12(1,_DAT_2000358a);
        bVar1 = (byte)(ushort)DAT_20003550;
      }
      _DAT_20003564 = CONCAT13(DAT_20003567,CONCAT12(bVar1,_DAT_20003564));
      uVar3 = _DAT_20003564 + 1;
      _DAT_20003564 = CONCAT22(_DAT_20003566,uVar3);
      if (DAT_20003550._2_2_ < uVar3) {
        _DAT_20003564 = CONCAT22(_DAT_20003566,DAT_20003550._2_2_);
        DAT_2000358e = 1;
      }
      goto switchD_08016ffc_caseD_d;
    }
    _DAT_2000358a = (uint3)_DAT_2000358a;
    DAT_2000358e = 0;
    break;
  case 0x14:
    if (DAT_20000cfc < DAT_2000353e) {
      uVar2 = 0;
      DAT_20003589 = 0;
LAB_080173c4:
      _DAT_2000358f = CONCAT11(uVar2,DAT_2000358f);
    }
    else {
      if (0x27 < DAT_20003589) {
        uVar2 = 1;
        goto LAB_080173c4;
      }
      DAT_20003589 = DAT_20003589 + 1;
    }
    hal_gpio_output_write(DAT_20000c44,DAT_20000c48,DAT_20000c4b == '\0');
    break;
  case 0x1e:
    uVar3 = _DAT_20003568 + 1;
    _DAT_2000358f = (ushort)DAT_20003590 << 8;
    _DAT_20003568 = CONCAT22(DAT_2000356a,uVar3);
    if (DAT_20003546._2_2_ < uVar3) {
      _DAT_20003568 = (uint)DAT_2000356a << 0x10;
      DAT_2000355e = 0x28;
    }
    goto switchD_08016ffc_caseD_d;
  default:
    if (DAT_2000355e != 0) goto switchD_08016ffc_caseD_d;
    DAT_2000351e = (DAT_20003542 - DAT_20003582) - DAT_20003584;
    if ((short)DAT_2000351e < 1) {
      DAT_2000351e = 0;
    }
    DAT_20003560 = 0;
    _DAT_20003564 = 0;
    _DAT_20003568 = 0;
    _DAT_2000358a = 0;
    DAT_2000358e = 0;
    _DAT_2000358f = 1;
    hal_gpio_output_write(DAT_20000c44,DAT_20000c48,DAT_20000c4b == '\0');
    sub_080131c2(0x40010c00,0x10);
    if ((uint)DAT_20000d5c[1] + (uint)*DAT_20000d5c != 0xbbbb) {
      DAT_2000355e = 0xc;
      goto switchD_08016ffc_caseD_d;
    }
LAB_0801739a:
    DAT_2000355e = 10;
    goto switchD_08016ffc_caseD_d;
  }
  DAT_2000355e = 0xe;
switchD_08016ffc_caseD_d:
  DAT_20000cd8 = DAT_2000358a;
  *DAT_20000c90 = DAT_2000358f;
  DAT_20000cd9 = DAT_20003590;
  DAT_20000cce._1_1_ = DAT_2000358b;
  DAT_20000cce._0_1_ = DAT_2000358d;
  DAT_20000cce._2_1_ = DAT_2000358c;
  DAT_20000cce._3_1_ = DAT_2000358e;
  *DAT_20000c94 = DAT_2000358c;
  return;
}



/* =========================================================================
 * 0x08017990  gpio_input_state_machine_b  [system]
 * size=1074 bytes
 * ========================================================================= */

/* GPIOA analog-input monitor, 8-bit fault mask (fault 0x13) [low] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void gpio_input_state_machine_b(void)

{
  char cVar1;
  byte bVar2;
  undefined1 uVar3;
  byte bVar4;
  
  if (DAT_200035ba == '\0') {
    DAT_20000cdc = 0;
    DAT_20000cdd = 0xff;
    g_bss_200035b4._0_2_ = DAT_20000018;
    g_bss_200035b4._2_2_ = DAT_2000001c;
    DAT_200035b8 = DAT_20000020;
    DAT_200035c2 = 0xff;
    DAT_200035d2 = 0;
    return;
  }
  g_bss_200035b4._0_2_ = DAT_20000018;
  g_bss_200035b4._2_2_ = DAT_2000001c;
  DAT_200035b8 = DAT_20000020;
  cVar1 = DAT_200035d0;
  uVar3 = DAT_200035c2;
  switch(DAT_200035c2) {
  case 0:
    _DAT_200035d0 = 3;
    goto LAB_08017dd0;
  case 10:
    sub_080131be(0x40010800,0x100);
    sub_080131be(0x40010800,0x200);
    sub_080131be(0x40010800,0x400);
    sub_080131c2(0x40010c00,0x2000);
    sub_080131c2(0x40010c00,0x4000);
    sub_080131c2(0x40010c00,0x8000);
    _DAT_200035d0 = CONCAT11(DAT_200035d1,DAT_200035d0 + -1);
    uVar3 = 0xb;
    DAT_200035c2 = uVar3;
    break;
  case 0xb:
    bVar2 = DAT_200035d2 | 1;
    bVar4 = bVar2;
    if (DAT_2000001c <= DAT_200035bc) {
      bVar4 = DAT_200035d2 & 0xfe;
    }
    if (DAT_200035bc < DAT_20000018) {
      bVar4 = bVar2;
    }
    if (DAT_200035bc < DAT_20000020) {
      bVar4 = bVar2;
    }
    bVar2 = bVar4 | 2;
    DAT_200035d2 = bVar2;
    if (DAT_200035be <= DAT_2000001c) {
      DAT_200035d2 = bVar4 & 0xfd;
    }
    if (DAT_20000018 < DAT_200035be) {
      DAT_200035d2 = bVar2;
    }
    if (DAT_20000020 < DAT_200035be) {
      DAT_200035d2 = bVar2;
    }
    if (DAT_200035d1 < DAT_200035bb) {
      _DAT_200035d0 = CONCAT11(DAT_200035d1 + 1,DAT_200035d0);
      adc_diff_fault_check();
      uVar3 = DAT_200035c2;
    }
    else {
      _DAT_200035d0 = _DAT_200035d0 & 0xff;
      if (DAT_20000cde == '\x01') {
        DAT_200035d2 = 0;
        uVar3 = 0xff;
        DAT_200035c2 = uVar3;
      }
      else {
        if (cVar1 != '\x01') {
          if (cVar1 != '\x02') {
            DAT_20000cdc = DAT_200035d2;
            DAT_20000cdd = 0xb;
            g_bss_200035b4._0_2_ = DAT_20000018;
            g_bss_200035b4._2_2_ = DAT_2000001c;
            DAT_200035b8 = DAT_20000020;
            return;
          }
          if ((DAT_200035ba != '\x01') && ((DAT_200035d2 & 3) == 0)) {
            DAT_20000cdc = DAT_200035d2;
            DAT_20000cdd = 0x14;
            g_bss_200035b4._0_2_ = DAT_20000018;
            g_bss_200035b4._2_2_ = DAT_2000001c;
            DAT_200035b8 = DAT_20000020;
            DAT_200035c2 = 0x14;
            return;
          }
        }
        uVar3 = 0x28;
        DAT_200035c2 = uVar3;
      }
    }
    break;
  case 0x14:
    sub_080131c2(0x40010800,0x100);
    sub_080131be(0x40010800,0x200);
    sub_080131be(0x40010800,0x400);
    sub_080131c2(0x40010c00,0x2000);
    sub_080131c2(0x40010c00,0x4000);
    sub_080131c2(0x40010c00,0x8000);
    uVar3 = 0x15;
    DAT_200035c2 = uVar3;
    break;
  case 0x15:
    DAT_200035c6 = DAT_20000018;
    bVar4 = DAT_200035d2 & 0xfb;
    if (DAT_20000018 < DAT_200035bc) {
      bVar4 = DAT_200035d2 | 4;
    }
    DAT_200035d2 = bVar4;
    if (DAT_200035d1 < DAT_200035bb) {
      _DAT_200035d0 = CONCAT11(DAT_200035d1 + 1,DAT_200035d0);
      uVar3 = 0x15;
    }
    else {
      _DAT_200035d0 = _DAT_200035d0 & 0xff;
      uVar3 = 0x16;
      DAT_200035c2 = uVar3;
    }
    break;
  case 0x16:
    sub_080131be(0x40010800,0x100);
    sub_080131be(0x40010800,0x200);
    sub_080131be(0x40010800,0x400);
    sub_080131be(0x40010c00,0x2000);
    sub_080131c2(0x40010c00,0x4000);
    sub_080131c2(0x40010c00,0x8000);
    uVar3 = 0x17;
    DAT_200035c2 = uVar3;
    break;
  case 0x17:
    DAT_200035c4 = DAT_20000018;
    bVar4 = DAT_200035d2 & 0xdf;
    if (DAT_200035be < DAT_20000018) {
      bVar4 = DAT_200035d2 | 0x20;
    }
    DAT_200035d2 = bVar4;
    if (DAT_200035d1 < DAT_200035bb) {
      _DAT_200035d0 = CONCAT11(DAT_200035d1 + 1,DAT_200035d0);
      uVar3 = 0x17;
    }
    else {
      _DAT_200035d0 = _DAT_200035d0 & 0xff;
      uVar3 = 0x18;
      DAT_200035c2 = uVar3;
    }
    break;
  case 0x18:
    sub_080131be(0x40010800,0x100);
    sub_080131c2(0x40010800,0x200);
    sub_080131be(0x40010800,0x400);
    sub_080131c2(0x40010c00,0x2000);
    sub_080131c2(0x40010c00,0x4000);
    sub_080131c2(0x40010c00,0x8000);
    uVar3 = 0x19;
    DAT_200035c2 = uVar3;
    break;
  case 0x19:
    bVar4 = DAT_200035d2 & 0xf7;
    DAT_200035ca = DAT_2000001c;
    if (DAT_2000001c < DAT_200035bc) {
      bVar4 = DAT_200035d2 | 8;
    }
    DAT_200035d2 = bVar4;
    if (DAT_200035d1 < DAT_200035bb) {
      _DAT_200035d0 = CONCAT11(DAT_200035d1 + 1,DAT_200035d0);
      uVar3 = 0x19;
    }
    else {
      _DAT_200035d0 = _DAT_200035d0 & 0xff;
      uVar3 = 0x1a;
      DAT_200035c2 = uVar3;
    }
    break;
  case 0x1a:
    sub_080131be(0x40010800,0x100);
    sub_080131be(0x40010800,0x200);
    sub_080131be(0x40010800,0x400);
    sub_080131c2(0x40010c00,0x2000);
    sub_080131be(0x40010c00,0x4000);
    sub_080131c2(0x40010c00,0x8000);
    uVar3 = 0x1b;
    DAT_200035c2 = uVar3;
    break;
  case 0x1b:
    bVar4 = DAT_200035d2 & 0xbf;
    DAT_200035c8 = DAT_2000001c;
    if (DAT_200035be < DAT_2000001c) {
      bVar4 = DAT_200035d2 | 0x40;
    }
    DAT_200035d2 = bVar4;
    if (DAT_200035d1 < DAT_200035bb) {
      _DAT_200035d0 = CONCAT11(DAT_200035d1 + 1,DAT_200035d0);
      uVar3 = 0x1b;
    }
    else {
      _DAT_200035d0 = _DAT_200035d0 & 0xff;
      uVar3 = 0x1c;
      DAT_200035c2 = uVar3;
    }
    break;
  case 0x1c:
    sub_080131be(0x40010800,0x100);
    sub_080131be(0x40010800,0x200);
    sub_080131c2(0x40010800,0x400);
    sub_080131c2(0x40010c00,0x2000);
    sub_080131c2(0x40010c00,0x4000);
    sub_080131c2(0x40010c00,0x8000);
    uVar3 = 0x1d;
    DAT_200035c2 = uVar3;
    break;
  case 0x1d:
    DAT_200035ce = DAT_20000020;
    bVar4 = DAT_200035d2 & 0xef;
    if (DAT_20000020 < DAT_200035bc) {
      bVar4 = DAT_200035d2 | 0x10;
    }
    DAT_200035d2 = bVar4;
    if (DAT_200035d1 < DAT_200035bb) {
      _DAT_200035d0 = CONCAT11(DAT_200035d1 + 1,DAT_200035d0);
      uVar3 = 0x1d;
    }
    else {
      _DAT_200035d0 = _DAT_200035d0 & 0xff;
      uVar3 = 0x1e;
      DAT_200035c2 = uVar3;
    }
    break;
  case 0x1e:
    sub_080131be(0x40010800,0x100);
    sub_080131be(0x40010800,0x200);
    sub_080131be(0x40010800,0x400);
    sub_080131c2(0x40010c00,0x2000);
    sub_080131c2(0x40010c00,0x4000);
    sub_080131be(0x40010c00,0x8000);
    uVar3 = 0x1f;
    DAT_200035c2 = uVar3;
    break;
  case 0x1f:
    DAT_200035cc = DAT_20000020;
    DAT_20000cdc = DAT_200035d2 & 0x7f;
    if (DAT_200035be < DAT_20000020) {
      DAT_20000cdc = DAT_200035d2 | 0x80;
    }
    if (DAT_200035d1 < DAT_200035bb) {
      _DAT_200035d0 = CONCAT11(DAT_200035d1 + 1,DAT_200035d0);
      DAT_20000cdd = 0x1f;
      g_bss_200035b4._0_2_ = DAT_20000018;
      g_bss_200035b4._2_2_ = DAT_2000001c;
      DAT_200035b8 = DAT_20000020;
      DAT_200035cc = DAT_20000020;
      DAT_200035d2 = DAT_20000cdc;
      return;
    }
    _DAT_200035d0 = _DAT_200035d0 & 0xff;
    DAT_200035d2 = DAT_20000cdc;
LAB_08017dd0:
    uVar3 = 10;
    DAT_200035c2 = uVar3;
  }
  DAT_20000cdd = uVar3;
  DAT_20000cdc = DAT_200035d2;
  return;
}



/* =========================================================================
 * 0x080182C4  tim5_capture_tick  [system]
 * size=178 bytes
 * ========================================================================= */

/* TIM5 input-capture speed/fault tick [med] */

void tim5_capture_tick(void)

{
  short sVar1;
  int iVar2;
  uint uVar3;
  
  DAT_200032d3 = 0;
  iVar2 = tim_get_it_status(0x40000c00,0x40);
  if (iVar2 == 1) {
    tim_clear_it_pending_bit(0x40000c00,0x40);
    DAT_200032d6 = 0;
    DAT_200032ba = sub_0801b9e0(0x40000c00);
    uVar3 = sub_0801b9e4(0x40000c00);
    DAT_200032bc = (undefined2)uVar3;
    if (uVar3 - 0xece < 0x293) {
      sVar1 = (short)(((uint)DAT_200032ba * 0x1017) / uVar3);
      DAT_200032dc = sVar1 + 1;
      DAT_200032de = sVar1 + -0xf;
      if (DAT_200032dc < 0x10) {
        DAT_200032de = 0;
      }
      DAT_20003300 = 0;
      DAT_2000330c = 0;
      DAT_200032d3 = 1;
      return;
    }
    DAT_200032d8 = 0;
    if (DAT_20003300 < 6) {
      DAT_20003300 = DAT_20003300 + 1;
      return;
    }
    DAT_20003300 = 5;
    DAT_2000330c = 4;
  }
  else {
    DAT_200032d6 = DAT_200032d6 + 1;
    if (DAT_200032d6 < 0x51) {
      return;
    }
    DAT_20003300 = 0;
    DAT_200032d6 = 0x50;
    DAT_2000330c = 2;
  }
  return;
}



/* =========================================================================
 * 0x08018376  gpioa_timer_pin_init  [system]
 * size=86 bytes
 * ========================================================================= */

/* GPIOA pin + timer-base init [med] */

void gpioa_timer_pin_init(void)

{
  undefined4 local_14;
  
  rcc_apb2enr_clock_cmd(0xd,1);
  sub_080131c6(&local_14);
  local_14 = 0x18030700;
  hal_gpio_config_apply(0x40010800,&local_14);
  sub_080131c6(&local_14);
  local_14 = 0x1803e000;
  hal_gpio_config_apply(0x40010c00,&local_14);
  sub_0801312c(0x40010800,0x700);
  return;
}



/* =========================================================================
 * 0x08018F6C  systick_check_countflag  [system]
 * size=16 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Poll SysTick->CTRL bit 16 (COUNTFLAG) for 1ms/loop pacing */

uint systick_check_countflag(void)

{
  return (uint)(_DAT_e000e010 << 0xf) >> 0x1f;
}



/* =========================================================================
 * 0x080194DC  tim2_ch4_pwm_init  [system]
 * size=180 bytes
 * ========================================================================= */

/* TIM2 CH4 PWM output on PB11 with pin remap (not SPI1) [high] */

void tim2_ch4_pwm_init(void)

{
  undefined2 local_28;
  undefined4 local_26;
  undefined2 local_22;
  undefined4 local_1c;
  undefined2 local_16;
  undefined2 local_14;
  undefined4 local_c;
  
  rcc_apb1enr_clock_cmd(1,1);
  local_c = 0x18030800;
  sub_080131be(0x40010c00,0x800);
  hal_gpio_config_apply(0x40010c00,&local_c);
  afio_pin_remap_config(0x180300,1);
  rcc_reset_by_periph_base(0x40000000);
  local_28 = 0x6b;
  local_26 = 0x1b200000;
  local_22 = 0;
  tim_timebase_init(0x40000000,&local_28);
  local_1c = 0x10070;
  local_14 = DAT_20003598;
  local_16 = 0;
  tim_oc4_init(0x40000000,&local_1c);
  sub_0801b9dc(0x40000000,1);
  sub_0801bd8e(0x40000000,8);
  sub_0801b700(0x40000000,1);
  sub_0801b752(0x40000000,1);
  return;
}



/* =========================================================================
 * 0x08019590  tim3_pwm_input_init  [system]
 * size=190 bytes
 * ========================================================================= */

/* TIM3 PWM-input capture on PA7 (not SPI2) [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void tim3_pwm_input_init(void)

{
  undefined2 local_30;
  undefined1 local_2d;
  undefined4 local_2c;
  undefined2 local_28;
  undefined2 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  
  rcc_apb1enr_clock_cmd(2,1);
  local_30 = 0x80;
  local_2d = 4;
  hal_gpio_config_apply(0x40010800,&local_30);
  rcc_reset_by_periph_base(0x40000400);
  _DAT_40000420 = _DAT_40000420 & 0xfffe;
  sub_0801bf34(&local_20);
  local_1c = 0xffff;
  local_20 = 8;
  tim_timebase_init(0x40000400,&local_20);
  sub_0801bb84(&local_2c);
  local_24 = 0;
  local_2c = 4;
  local_28 = 1;
  tim_pwm_input_config(0x40000400,&local_2c);
  sub_0801be38(0x40000400,0x60);
  sub_0801be64(0x40000400,4);
  sub_0801be54(0x40000400,0);
  sub_0801be44(0x40000400,0x80);
  sub_0801bf48(0x40000400,1);
  tim_clear_it_pending_bit(0x40000400,0x1eff);
  sub_0801be8a(0x40000400,0);
  _DAT_40000420 = _DAT_40000420 | 1;
  sub_0801b752(0x40000400,1);
  return;
}



/* =========================================================================
 * 0x0801964E  tim5_pwm_input_init  [system]
 * size=190 bytes
 * ========================================================================= */

/* TIM5 PWM-input capture on PA1 [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void tim5_pwm_input_init(void)

{
  undefined2 local_30;
  undefined1 local_2d;
  undefined4 local_2c;
  undefined2 local_28;
  undefined2 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  
  rcc_apb1enr_clock_cmd(8,1);
  local_30 = 2;
  local_2d = 4;
  hal_gpio_config_apply(0x40010800,&local_30);
  rcc_reset_by_periph_base(0x40000c00);
  _DAT_40000c20 = _DAT_40000c20 & 0xfffe;
  sub_0801bf34(&local_20);
  local_1c = 0xffff;
  local_20 = 0x1a;
  tim_timebase_init(0x40000c00,&local_20);
  sub_0801bb84(&local_2c);
  local_24 = 0;
  local_2c = 4;
  local_28 = 1;
  tim_pwm_input_config(0x40000c00,&local_2c);
  sub_0801be38(0x40000c00,0x60);
  sub_0801be64(0x40000c00,4);
  sub_0801be54(0x40000c00,0);
  sub_0801be44(0x40000c00,0x80);
  sub_0801bf48(0x40000c00,1);
  tim_clear_it_pending_bit(0x40000c00,0x1eff);
  sub_0801be8a(0x40000c00,0);
  _DAT_40000c20 = _DAT_40000c20 | 1;
  sub_0801b752(0x40000c00,1);
  return;
}



/* =========================================================================
 * 0x080197F0  torque_sensor_hw_read  [system]
 * size=162 bytes
 * ========================================================================= */

/* Read torque sensor (ADC channel or TIM3 PWM capture), scale to 0..3300 mV, write g_hw_state+0x31a
    */

void torque_sensor_hw_read(void)

{
  undefined2 uVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  
  if (DAT_20003728 == '\0') {
    uVar4 = (uint)*DAT_2000002c;
    goto LAB_0801987c;
  }
  iVar2 = tim_get_it_status(0x40000400,0x40);
  if (iVar2 == 1) {
    tim_clear_it_pending_bit(0x40000400,0x40);
    uVar4 = 0;
    DAT_2000372e = 0;
    uVar1 = sub_0801b9e0(0x40000400);
    g_torque_hw_ctx = CONCAT22(g_torque_hw_ctx._2_2_,uVar1);
    uVar3 = sub_0801b9e4(0x40000400);
    g_torque_hw_ctx = CONCAT22((short)uVar3,(ushort)g_torque_hw_ctx);
    if (uVar3 - 0x72b2 < 0x13f1) {
      DAT_20003730 = (ushort)(((ulonglong)(ushort)g_torque_hw_ctx << 0xc) / (ulonglong)uVar3);
LAB_08019870:
      uVar4 = (uint)DAT_20003730;
      if (uVar4 < 0x1000) goto LAB_0801987c;
      uVar4 = 0x1000;
    }
  }
  else {
    DAT_2000372e = DAT_2000372e + 1;
    if (DAT_2000372e < 0x21) goto LAB_08019870;
    uVar4 = 0;
    DAT_2000372e = 0x20;
    g_torque_hw_ctx = 0;
  }
  DAT_20003730 = (ushort)uVar4;
LAB_0801987c:
  DAT_20003732 = (undefined2)(uVar4 * DAT_2000372a >> 0xc);
  DAT_20000d06 = DAT_20003732;
  return;
}



/* =========================================================================
 * 0x08019920  usart3_deinit_pins  [system]
 * size=82 bytes
 * ========================================================================= */

/* Disables USART3, reconfigures PC10/PC11, removes pin remap [high] */

void usart3_deinit_pins(void)

{
  undefined2 local_14;
  undefined1 local_11;
  
  sub_0801bff4(0x40004800,0);
  local_14 = 0x400;
  local_11 = 0x48;
  hal_gpio_config_apply(0x40011000,&local_14);
  local_14 = 0x800;
  local_11 = 0x48;
  hal_gpio_config_apply(0x40011000,&local_14);
  afio_pin_remap_config(0x140010,0);
  return;
}



/* =========================================================================
 * 0x0801A576  nvic_irq_enable  [system]
 * size=94 bytes
 * ========================================================================= */

/* NVIC IRQ enable + priority-byte config [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void nvic_irq_enable(byte *param_1)

{
  int iVar1;
  uint uVar2;
  
  iVar1 = -0x1fff1f00;
  if (param_1[3] == 0) {
    iVar1 = -0x1fff1e80;
  }
  else {
    uVar2 = ~(_DAT_e000ed0c >> 8) & 7;
    *(char *)(*param_1 + 0xe000e400) =
         (char)((0xfU >> uVar2 & (uint)param_1[2] | (uint)param_1[1] << (4 - uVar2 & 0xff)) << 4);
  }
  *(int *)(iVar1 + (((uint)*param_1 << 0x18) >> 0x1d) * 4) = 1 << (*param_1 & 0x1f);
  return;
}



/* =========================================================================
 * 0x0801A5D4  scb_aircr_write  [system]
 * size=20 bytes
 * ========================================================================= */

/* SCB AIRCR priority-group write (VECTKEY) [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void scb_aircr_write(uint param_1)

{
  _DAT_e000ed0c = param_1 | 0x5fa0000;
  return;
}



/* =========================================================================
 * 0x0801A5E8  scb_vtor_write  [system]
 * size=24 bytes
 * ========================================================================= */

/* SCB VTOR table-address write [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void scb_vtor_write(uint param_1,uint param_2)

{
  _DAT_e000ed08 = param_1 | param_2 & 0x1fffff80;
  return;
}



/* =========================================================================
 * 0x0801AA3C  rcc_adc_prescaler_config  [system]
 * size=20 bytes
 * ========================================================================= */

/* Writes RCC CFGR ADCPRE (bits 14-15) [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void rcc_adc_prescaler_config(uint param_1)

{
  _DAT_40021004 = param_1 | _DAT_40021004 & 0xffff3fff;
  return;
}



/* =========================================================================
 * 0x0801AA50  rcc_ahb_clock_cmd  [system]
 * size=24 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Enable/disable AHB peripheral clocks (RCC->AHBENR) */

void rcc_ahb_clock_cmd(uint param_1,int param_2)

{
  if (param_2 == 0) {
    _DAT_40021014 = _DAT_40021014 & ~param_1;
  }
  else {
    _DAT_40021014 = param_1 | _DAT_40021014;
  }
  return;
}



/* =========================================================================
 * 0x0801AA68  rcc_apb1enr_clock_cmd  [system]
 * size=24 bytes
 * ========================================================================= */

/* RCC APB1ENR clock gate [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void rcc_apb1enr_clock_cmd(uint param_1,int param_2)

{
  if (param_2 == 0) {
    _DAT_4002101c = _DAT_4002101c & ~param_1;
  }
  else {
    _DAT_4002101c = param_1 | _DAT_4002101c;
  }
  return;
}



/* =========================================================================
 * 0x0801AA80  rcc_apb1rstr_reset_cmd  [system]
 * size=24 bytes
 * ========================================================================= */

/* RCC APB1RSTR peripheral reset [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void rcc_apb1rstr_reset_cmd(uint param_1,int param_2)

{
  if (param_2 == 0) {
    _DAT_40021010 = _DAT_40021010 & ~param_1;
  }
  else {
    _DAT_40021010 = param_1 | _DAT_40021010;
  }
  return;
}



/* =========================================================================
 * 0x0801AA98  rcc_apb2enr_clock_cmd  [system]
 * size=24 bytes
 * ========================================================================= */

/* RCC APB2ENR clock gate [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void rcc_apb2enr_clock_cmd(uint param_1,int param_2)

{
  if (param_2 == 0) {
    _DAT_40021018 = _DAT_40021018 & ~param_1;
  }
  else {
    _DAT_40021018 = param_1 | _DAT_40021018;
  }
  return;
}



/* =========================================================================
 * 0x0801AAB0  rcc_apb2rstr_reset_cmd  [system]
 * size=24 bytes
 * ========================================================================= */

/* RCC APB2RSTR peripheral reset [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void rcc_apb2rstr_reset_cmd(uint param_1,int param_2)

{
  if (param_2 == 0) {
    _DAT_4002100c = _DAT_4002100c & ~param_1;
  }
  else {
    _DAT_4002100c = param_1 | _DAT_4002100c;
  }
  return;
}



/* =========================================================================
 * 0x0801AAC8  rcc_cir_byte_write  [system]
 * size=12 bytes
 * ========================================================================= */

/* RCC byte-register write [low] */

void rcc_cir_byte_write(undefined1 param_1)

{
  DAT_4002100a = param_1;
  return;
}



/* =========================================================================
 * 0x0801AAD4  system_core_clock_update  [system]
 * size=182 bytes
 * ========================================================================= */

/* SystemCoreClock/APB tree calculator [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void system_core_clock_update(uint *param_1)

{
  sbyte sVar1;
  uint uVar2;
  int iVar3;
  
  if ((_DAT_40021004 & 0xc) == 8) {
    if ((int)(_DAT_40021004 << 0xf) < 0) {
      if ((int)(_DAT_40021004 << 0xe) < 0) {
        iVar3 = 6000000;
      }
      else {
        iVar3 = 12000000;
      }
    }
    else {
      iVar3 = 4000000;
    }
    uVar2 = iVar3 * (((_DAT_40021004 << 10) >> 0x1c) + 2);
  }
  else if ((_DAT_40021004 & 0xc) == 4) {
    uVar2 = 12000000;
  }
  else {
    uVar2 = 8000000;
  }
  *param_1 = uVar2;
  uVar2 = uVar2 >> rodata_080231d4[(_DAT_40021004 << 0x18) >> 0x1c];
  param_1[1] = uVar2;
  param_1[2] = uVar2 >> rodata_080231d4[(_DAT_40021004 << 0x15) >> 0x1d];
  sVar1 = rodata_080231d4[(_DAT_40021004 << 0x12) >> 0x1d];
  param_1[3] = uVar2 >> sVar1;
  param_1[4] = (uVar2 >> sVar1) /
               (uint)*(byte *)((int)&rodata_080231d0 + ((_DAT_40021004 << 0x10) >> 0x1e));
  return;
}



/* =========================================================================
 * 0x0801AB8A  rcc_get_flag_status  [system]
 * size=42 bytes
 * ========================================================================= */

/* RCC flag-status bit read [high] */

uint rcc_get_flag_status(uint param_1)

{
  uint *puVar1;
  
  puVar1 = (uint *)&DAT_40021000;
  if (param_1 >> 5 != 1) {
    if (param_1 >> 5 == 2) {
      puVar1 = (uint *)&DAT_40021020;
    }
    else {
      puVar1 = (uint *)&DAT_40021024;
    }
  }
  return *puVar1 >> (param_1 & 0x1f) & 1;
}



/* =========================================================================
 * 0x0801ABB4  rcc_get_int_status  [system]
 * size=18 bytes
 * ========================================================================= */

/* RCC interrupt-status read [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
uint rcc_get_int_status(uint param_1)

{
  param_1 = param_1 & _DAT_40021008;
  if (param_1 != 0) {
    param_1 = 1;
  }
  return param_1;
}



/* =========================================================================
 * 0x0801B4E4  system_clock_init  [system]
 * size=148 bytes
 * ========================================================================= */

/* FLASH latency + PLL/clock-tree init [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void system_clock_init(void)

{
  uint uVar1;
  
  uVar1 = _DAT_40021004;
  _DAT_40022000 = _DAT_40022000 & 0xfffffffc | 0x12;
  _DAT_40021000 = _DAT_40021000 & 0xfffeffff | 0x1000001;
  do {
  } while (-1 < (int)(_DAT_40021000 << 6));
  _DAT_40021004 = _DAT_40021004 & 0xffc2fffc | 0x8280402;
  do {
  } while ((uVar1 & 0xc) != 8);
  return;
}



/* =========================================================================
 * 0x0801F0B2  bootloader_jump  [system]
 * size=40 bytes
 * ========================================================================= */

/* Jump to bootloader at 0x08000000 (VTOR/MSP/PSP + reset vec) [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void bootloader_jump(void)

{
  bool bVar1;
  
  _DAT_e000ed08 = 0x8000000;
  bVar1 = (bool)isCurrentModePrivileged();
  if (bVar1) {
    setMainStackPointer(_DAT_08000000);
  }
  bVar1 = (bool)isCurrentModePrivileged();
  if (bVar1) {
    setProcessStackPointer(_DAT_08000000);
  }
                    /* WARNING: Could not recover jumptable at 0x0801f0d8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*_DAT_08000004)(_DAT_08000004,_DAT_08000000);
  return;
}



/* =========================================================================
 * 0x0802266E  uart_can_bridge_boot_handshake  [system]
 * size=418 bytes
 * ========================================================================= */

/* UART<->CAN bridge + bootloader handshake check [med] */

void uart_can_bridge_boot_handshake(void)

{
  short sVar1;
  bool bVar2;
  int iVar3;
  undefined4 uVar4;
  uint uVar5;
  
  if (DAT_200040d3 == '\0') {
    if (((((DAT_2000464d == 1) && (DAT_20003f3f == '\x01')) && (DAT_200040a0 == 0)) &&
        ((DAT_20000a21 == '\0' && (DAT_200040f8 == 'r')))) &&
       ((iVar3 = (uint)DAT_20000d5c[1] + (uint)*DAT_20000d5c, iVar3 == 0xbbbb ||
        ((iVar3 == 0xdddd || (iVar3 == 0xcccc)))))) {
      hal_gpio_output_write(DAT_20000c44,DAT_20000c48,DAT_20000c4b == '\0');
      sub_080131c2(0x40010c00,0x10);
      bootloader_flash_program();
      uVar4 = 0;
      bVar2 = (bool)isCurrentModePrivileged();
      if (bVar2) {
        uVar4 = isIRQinterruptsEnabled();
      }
      disableIRQinterrupts();
      bootloader_jump(uVar4);
    }
    if (DAT_20000d20 == 0) {
      if (*DAT_20000a24 != DAT_20003f4a) {
        DAT_20003f4a = *DAT_20000a24;
      }
      goto LAB_08022756;
    }
  }
  else if (DAT_20000d20 == 0) {
    if (*DAT_20000a24 != DAT_20003f4a) {
      memcpy(DAT_20000a24 + 1,&DAT_20003f5a,0xd);
      *DAT_20000a24 = *DAT_20000a24 + 1;
    }
    goto LAB_08022756;
  }
  DAT_20000d20 = DAT_20000d20 + -1;
  memcpy(DAT_20000a24 + 1,&DAT_20000d22,0xd);
  sVar1 = *DAT_20000a24;
  *DAT_20000a24 = sVar1 + 1;
  DAT_20003f4a = sVar1 + 1;
LAB_08022756:
  if (DAT_20003f43 == '\x01' && (DAT_20003f44 == '\0' && DAT_20003f45 == '\0')) {
    DAT_20003f43 = -1;
    if ((DAT_200040bd & 1) == 0) {
      DAT_20003f5c = DAT_20003f5c & 0xfff8 | 3;
    }
    else {
      DAT_20003f5c = DAT_20003f5c & 0xfff8 | 2;
    }
  }
  else if ((DAT_20003f44 == '\0' && DAT_20003f45 == '\0') && (DAT_20003f43 == '\x03')) {
    *DAT_20000d44 = 0xa5;
    if (DAT_20008c68 == 0) {
      DAT_200009f9 = 0xa5;
    }
    DAT_20003f43 = -1;
  }
  if (DAT_20003efe != '\0') {
    g_bss_2000407c._0_1_ = DAT_20003efe;
    DAT_20003efe = '\0';
  }
  param_profile_select_by_code();
  uVar5 = (uint)DAT_2000411f;
  DAT_20000a2c = DAT_20003f56;
  DAT_200009f4 = (byte)((uVar5 << 0x1e) >> 0x1f);
  DAT_200009f5 = (byte)((uVar5 << 0x1d) >> 0x1f);
  DAT_200009f6 = (byte)((uVar5 << 0x1a) >> 0x1f);
  DAT_200009f7 = DAT_20004135;
  DAT_200009f8 = DAT_200040f0 & 1;
  return;
}



