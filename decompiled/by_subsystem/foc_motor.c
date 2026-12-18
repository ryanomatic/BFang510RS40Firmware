/* Decompiled C: subsystem foc_motor (firmware.elf) */

/* Function names, comments and grouping refreshed from symbols.json after the
 * Ghidra export; the decompiled code itself is unchanged. */

/* =========================================================================
 * 0x0800AC70  adc_reset_pulse  [foc_motor]
 * size=76 bytes
 * ========================================================================= */

/* Pulses ADC1/2/3 reset via RCC APB2RSTR [high] */

void adc_reset_pulse(int param_1)

{
  undefined4 uVar1;
  
  if (param_1 == 0x40012400) {
    uVar1 = 0x200;
  }
  else if (param_1 == 0x40013c00) {
    uVar1 = 0x8000;
  }
  else {
    if (param_1 != 0x40012800) {
      return;
    }
    uVar1 = 0x400;
  }
  rcc_apb2rstr_reset_cmd(uVar1,1);
  rcc_apb2rstr_reset_cmd(uVar1,0);
  return;
}



/* =========================================================================
 * 0x0800AE70  adc1_tempsensor_vref_cmd  [foc_motor]
 * size=26 bytes
 * ========================================================================= */

/* Sets/clears ADC1 CR2.TSVREFE (bit 23), temperature sensor and Vref [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void adc1_tempsensor_vref_cmd(int param_1)

{
  uint uVar1;
  
  uVar1 = _DAT_40012408 | 0x800000;
  if (param_1 == 0) {
    uVar1 = _DAT_40012408 & 0xff7fffff;
  }
  _DAT_40012408 = uVar1;
  return;
}



/* =========================================================================
 * 0x0801152E  memset_wrapper_0x2c  [foc_motor]
 * size=10 bytes
 * ========================================================================= */

/* Zeroes 0x2c bytes via ARMCC memset [high] */

void memset_wrapper_0x2c(undefined4 param_1)

{
  __aeabi_memclr4(param_1,0x2c);
  return;
}



/* =========================================================================
 * 0x08013628  adc_init_all  [foc_motor]
 * size=558 bytes
 * ========================================================================= */

/* Inits ADC1/2/3 injected+regular channels for FOC sampling [high] */

void adc_init_all(void)

{
  undefined4 local_38;
  undefined2 local_34;
  undefined4 local_30;
  undefined4 local_2c;
  undefined1 local_28;
  
  rcc_adc_prescaler_config(0xc000);
  rcc_apb2enr_clock_cmd(0x200,1);
  rcc_apb2enr_clock_cmd(0x400,1);
  rcc_apb2enr_clock_cmd(0x8000,1);
  adc_reset_pulse(0x40012400);
  adc_reset_pulse(0x40012800);
  adc_reset_pulse(0x40013c00);
  sub_0800ac4c(0x40012400,1);
  sub_0800ac4c(0x40012800,1);
  sub_0800ac4c(0x40013c00,1);
  sub_0800ae60(&local_38);
  local_34 = 1;
  local_38 = 0x10000;
  local_30 = 0xe0000;
  local_2c = 0;
  local_28 = 4;
  sub_0800ad20(0x40012400,&local_38);
  adc1_tempsensor_vref_cmd(1);
  adc_injected_channel_config(0x40012400,6,1,1);
  adc_injected_channel_config(0x40012400,7,2,1);
  adc_injected_channel_config(0x40012400,0x11,3,1);
  adc_injected_channel_config(0x40012400,0x10,4,1);
  sub_0800ac5e(0x40012400,1);
  sub_0800ae60(&local_38);
  local_34 = 1;
  local_38 = 0x10000;
  local_30 = 0xe0000;
  local_2c = 0;
  local_28 = 4;
  sub_0800ad20(0x40012800,&local_38);
  adc_injected_channel_config(0x40012800,4,1,1);
  adc_injected_channel_config(0x40012800,9,2,1);
  adc_injected_channel_config(0x40012800,8,3,1);
  adc_injected_channel_config(0x40012800,0xe,4,1);
  sub_0800ac5e(0x40012800,1);
  sub_0800acbc(0x40012800,1);
  sub_0800ae60(&local_38);
  local_38 = 0;
  local_34 = 1;
  local_30 = 0xe0000;
  local_2c = 0;
  local_28 = 4;
  sub_0800ad20(0x40013c00,&local_38);
  adc_injected_channel_config(0x40013c00,0,1,1);
  adc_injected_channel_config(0x40013c00,0,2,1);
  adc_injected_channel_config(0x40013c00,10,3,1);
  adc_injected_channel_config(0x40013c00,10,4,1);
  sub_0800ac5e(0x40013c00,1);
  sub_0800adc2(0x40012400,2);
  adc_regular_channel_config(0x40012400,5,1,0);
  adc_regular_channel_config(0x40012400,1,2,0);
  sub_0800ace0(0x40012400,0);
  sub_0800acce(0x40012400,1);
  sub_0800adc2(0x40012800,2);
  adc_regular_channel_config(0x40012800,3,1,0);
  adc_regular_channel_config(0x40012800,0xf,4,0);
  sub_0800ace0(0x40012800,0x7000);
  sub_0800acce(0x40012800,1);
  sub_0800adc2(0x40013c00,2);
  adc_regular_channel_config(0x40013c00,2,1,0);
  adc_regular_channel_config(0x40013c00,0xd,2,0);
  sub_0800ace0(0x40013c00,0);
  sub_0800acce(0x40013c00,1);
  return;
}



/* =========================================================================
 * 0x08013858  adc_reconfig_poll_map8  [foc_motor]
 * size=332 bytes
 * ========================================================================= */

/* Reconfigures ADC channels, polls conv complete (map 8) [med] */

void adc_reconfig_poll_map8(void)

{
  int iVar1;
  
  adc_injected_channel_config(0x40012400,6,1,1);
  adc_injected_channel_config(0x40012400,7,2,1);
  adc_injected_channel_config(0x40012400,0x11,3,1);
  adc_injected_channel_config(0x40012400,0x10,4,1);
  adc_injected_channel_config(0x40012800,4,1,1);
  adc_injected_channel_config(0x40012800,9,2,1);
  adc_injected_channel_config(0x40012800,8,3,1);
  adc_injected_channel_config(0x40012800,0xe,4,1);
  adc_injected_channel_config(0x40013c00,0,1,1);
  adc_injected_channel_config(0x40013c00,0,2,1);
  adc_injected_channel_config(0x40013c00,10,3,1);
  adc_injected_channel_config(0x40013c00,10,4,1);
  adc_regular_channel_config(0x40012400,5,1,0);
  adc_regular_channel_config(0x40012400,1,2,0);
  adc_regular_channel_config(0x40012800,3,1,0);
  adc_regular_channel_config(0x40012800,0xf,2,0);
  adc_regular_channel_config(0x40013c00,2,1,0);
  adc_regular_channel_config(0x40013c00,0xd,2,0);
  sub_0800ae3a(0x40012400);
  do {
    iVar1 = sub_0800ad18(0x40012400);
  } while (iVar1 != 0);
  sub_0800ae56(0x40012400);
  do {
    iVar1 = sub_0800acec(0x40012400);
  } while (iVar1 != 0);
  sub_0800ae3a(0x40012800);
  do {
    iVar1 = sub_0800ad18(0x40012800);
  } while (iVar1 != 0);
  sub_0800ae56(0x40012800);
  do {
    iVar1 = sub_0800acec(0x40012800);
  } while (iVar1 != 0);
  sub_0800ae3a(0x40013c00);
  do {
    iVar1 = sub_0800ad18(0x40013c00);
  } while (iVar1 != 0);
  sub_0800ae56(0x40013c00);
  do {
    iVar1 = sub_0800acec(0x40013c00);
  } while (iVar1 != 0);
  return;
}



/* =========================================================================
 * 0x080139A4  adc_reconfig_poll_map17  [foc_motor]
 * size=332 bytes
 * ========================================================================= */

/* Reconfigures ADC channels, polls conv complete (map 0x17) [med] */

void adc_reconfig_poll_map17(void)

{
  int iVar1;
  
  adc_injected_channel_config(0x40012400,6,1,1);
  adc_injected_channel_config(0x40012400,7,2,1);
  adc_injected_channel_config(0x40012400,0x11,3,1);
  adc_injected_channel_config(0x40012400,0x10,4,1);
  adc_injected_channel_config(0x40012800,4,1,1);
  adc_injected_channel_config(0x40012800,9,2,1);
  adc_injected_channel_config(0x40012800,8,3,1);
  adc_injected_channel_config(0x40012800,0xe,4,1);
  adc_injected_channel_config(0x40013c00,0,1,1);
  adc_injected_channel_config(0x40013c00,0,2,1);
  adc_injected_channel_config(0x40013c00,10,3,1);
  adc_injected_channel_config(0x40013c00,10,4,1);
  adc_regular_channel_config(0x40012400,5,1,0);
  adc_regular_channel_config(0x40012400,1,2,0);
  adc_regular_channel_config(0x40012800,3,1,0);
  adc_regular_channel_config(0x40012800,0xf,2,0);
  adc_regular_channel_config(0x40013c00,2,1,0);
  adc_regular_channel_config(0x40013c00,0xd,2,0);
  sub_0800ae3a(0x40012400);
  do {
    iVar1 = sub_0800ad18(0x40012400);
  } while (iVar1 != 0);
  sub_0800ae56(0x40012400);
  do {
    iVar1 = sub_0800acec(0x40012400);
  } while (iVar1 != 0);
  sub_0800ae3a(0x40012800);
  do {
    iVar1 = sub_0800ad18(0x40012800);
  } while (iVar1 != 0);
  sub_0800ae56(0x40012800);
  do {
    iVar1 = sub_0800acec(0x40012800);
  } while (iVar1 != 0);
  sub_0800ae3a(0x40013c00);
  do {
    iVar1 = sub_0800ad18(0x40013c00);
  } while (iVar1 != 0);
  sub_0800ae56(0x40013c00);
  do {
    iVar1 = sub_0800acec(0x40013c00);
  } while (iVar1 != 0);
  return;
}



/* =========================================================================
 * 0x08013AF0  foc_isr_task_angle_speed  [foc_motor]
 * size=610 bytes
 * ========================================================================= */

/* Rotor angle/speed from TIM8 encoder, IIR, fault 0x08 [high] */

void foc_isr_task_angle_speed(void)

{
  char cVar1;
  uint uVar2;
  uint extraout_r1;
  uint uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  
  g_bss_200032b4._0_1_ = DAT_20000a08;
  DAT_200032be = (short)DAT_20000a1a;
  DAT_200032c0 = DAT_20000a1a._2_2_;
  if (DAT_20000a08 == '\x15') {
    DAT_200032e2 = (short)DAT_20000a1a;
    DAT_200032c6 = DAT_20000a1a._2_2_;
  }
  else {
    DAT_200032e2 = DAT_200032c6;
  }
  if (DAT_200032d2 < 10) {
    if (DAT_200032d2 == 0) {
      DAT_200032d4 = 0;
      DAT_20003300 = 0;
      DAT_2000330c = 0;
      DAT_200032d2 = 1;
      goto LAB_08013d10;
    }
    if (DAT_200032d2 != 1) goto LAB_08013d10;
    if (DAT_200032d4 < 0x31) {
      DAT_200032d4 = DAT_200032d4 + 1;
      goto LAB_08013d10;
    }
  }
  else {
    if (DAT_200032d2 == 10) {
      tim5_capture_tick();
      if (DAT_200032d3 == '\x01') {
        DAT_200032d8 = DAT_200032de;
        sub_0801be8a(0x40013400);
        DAT_200032d2 = 0xb;
      }
      goto LAB_08013d10;
    }
    if (DAT_200032d2 != 0xb) goto LAB_08013d10;
    DAT_200032c2 = DAT_20000cb6;
    g_bss_200032b4._2_2_ = sub_0801b9e8(0x40013400);
    uVar2 = sub_0801b9ec(0x40013400);
    DAT_2000330b = -1;
    DAT_200032b8 = (ushort)uVar2;
    if (uVar2 == 0) {
      DAT_2000330b = '\x01';
    }
    DAT_200032e0 = (short)(((uint)g_bss_200032b4._2_2_ * 0xffff) / 0xfff) + 1;
    if (uVar2 == DAT_200032fe) {
      DAT_200032d4 = DAT_200032d4 + 1;
      if (DAT_200032c2 <= DAT_200032d4) {
        DAT_200032d4 = 0;
        DAT_200032e6 = (short)DAT_2000330b * (DAT_200032e0 - DAT_200032e8);
        uVar3 = (uint)DAT_200032e6;
        uVar2 = uVar3;
        if (0x7fffffff < uVar3) {
          uVar2 = -uVar3;
        }
        if (0x7fffffff < uVar3) {
          DAT_200032e6 = (short)uVar2;
        }
        DAT_200032ea = (short)((uVar2 & 0xffff) * 60000 >> 0x10) * (short)DAT_2000330b;
        DAT_200032e8 = DAT_200032e0;
        DAT_200032ec = DAT_200032ea;
        uVar4 = FUN_08022f7e();
        uVar4 = __aeabi_dmul
                          ((int)uVar4,(int)((ulonglong)uVar4 >> 0x20),0x54442d18,0x400921fb);
        uVar5 = __aeabi_ui2d(DAT_200032c4);
        uVar4 = __aeabi_dmul
                          ((int)uVar4,(int)((ulonglong)uVar4 >> 0x20),(int)uVar5,
                           (int)((ulonglong)uVar5 >> 0x20));
        __aeabi_ddiv((int)uVar4,(int)((ulonglong)uVar4 >> 0x20),0,0x403e0000);
        DAT_20003306 = FUN_08022f20();
        iir_filter_step(&DAT_200032ec);
        uVar2 = (uint)DAT_200032b8;
        DAT_20003308 = DAT_200032f8;
      }
    }
    else {
      DAT_200032d4 = 0;
      DAT_200032e8 = DAT_200032e0;
    }
    DAT_200032fe = (ushort)uVar2;
    DAT_200032e4 = DAT_200032e0 * (ushort)DAT_200032c4 + DAT_200032e2;
    DAT_20003304 = DAT_200032e4 + (short)((uint)DAT_200032c8 * (int)DAT_20003306 >> 0xe);
    if (DAT_200032ea == 0) {
      if (DAT_20003308 == 0) {
        DAT_2000330a = 0;
      }
    }
    else {
      DAT_2000330a = 1;
    }
    DAT_200032da = g_bss_200032b4._2_2_ & 0xfff;
    tim5_capture_tick();
    uVar2 = extraout_r1;
    cVar1 = DAT_200032d3;
    if (DAT_200032d3 == '\x01') {
      uVar2 = (uint)DAT_2000330a;
      cVar1 = (char)g_bss_200032b4;
    }
    if ((((DAT_200032d3 != '\x01' || (cVar1 != '\0' || uVar2 != 0)) ||
         (DAT_200032fc = DAT_200032da - DAT_200032de & 0xfff, DAT_200032ca._1_1_ != '\x01')) ||
        (DAT_200032fc <= DAT_200032cc)) || (DAT_200032ce <= DAT_200032fc)) goto LAB_08013d10;
    if (DAT_20003302 < 5) {
      DAT_20003302 = DAT_20003302 + 1;
    }
    else {
      DAT_20003302 = 5;
      DAT_2000330d = (byte)DAT_200032ca;
    }
    if (*DAT_20000ca4 != -1) {
      *DAT_20000ca4 = *DAT_20000ca4 + 1;
    }
  }
  DAT_200032d4 = 0;
  DAT_200032d2 = 10;
LAB_08013d10:
  DAT_20000cbc._0_2_ = DAT_20003308;
  DAT_20000cbc._2_2_ = DAT_200032ea;
  DAT_20000cba = DAT_20003304;
  DAT_20000cc0 = DAT_20003306;
  DAT_20000cd4 = DAT_2000330a;
  DAT_20000cd5 = DAT_200032d0 | DAT_2000330c | DAT_2000330d;
  if (DAT_20000cd5 != 0) {
    DAT_20000cd5 = 1;
  }
  return;
}



/* =========================================================================
 * 0x0801425C  foc_isr_task_svpwm_sector  [foc_motor]
 * size=114 bytes
 * ========================================================================= */

/* Decodes commutation sector 1-6 to PWM vector [high] */

void foc_isr_task_svpwm_sector(void)

{
  undefined1 uVar1;
  
  g_bss_2000360c._0_1_ = DAT_20000a20;
  if (DAT_20004555 == 1) {
    uVar1 = 5;
    switch(DAT_20000a20) {
    case 1:
      break;
    case 2:
switchD_0801428e_caseD_2:
      uVar1 = 3;
      break;
    case 3:
    case 5:
    case 6:
      uVar1 = DAT_20000a20;
      break;
    case 4:
switchD_0801428e_caseD_4:
      uVar1 = 6;
      break;
    default:
switchD_0801428e_default:
      uVar1 = 0;
    }
switchD_0801428e_caseD_1:
    g_bss_2000360c._1_1_ = uVar1;
    if (DAT_20000a1e < 0x370a) {
      if (0x3666 < DAT_20000a1e) {
        return;
      }
      uVar1 = 7;
    }
    g_bss_2000360c._2_1_ = uVar1;
    return;
  }
  uVar1 = 5;
  switch(DAT_20000a20) {
  case 1:
  case 5:
    goto switchD_0801428e_caseD_1;
  case 2:
  case 3:
    goto switchD_0801428e_caseD_4;
  case 4:
  case 6:
    goto switchD_0801428e_caseD_2;
  default:
    goto switchD_0801428e_default;
  }
}



/* =========================================================================
 * 0x08014478  dma_init_adc1_adc3  [foc_motor]
 * size=198 bytes
 * ========================================================================= */

/* DMA1/DMA2 circular transfer ADC1/ADC3 DR to SRAM [high] */

void dma_init_adc1_adc3(void)

{
  undefined4 local_50;
  undefined2 *local_4c;
  undefined4 local_48;
  undefined4 local_44;
  undefined4 local_40;
  undefined4 local_3c;
  undefined4 local_38;
  undefined4 local_34;
  undefined4 local_30;
  undefined4 local_2c;
  undefined4 local_28;
  
  rcc_ahb_clock_cmd(3,1);
  dma_channel_deinit(0x40020008);
  memset_wrapper_0x2c(&local_50);
  local_4c = (undefined2 *)0x20000000;
  local_50 = 0x4001244c;
  local_48 = 0;
  local_44 = 4;
  local_40 = 0;
  local_38 = 0x200;
  local_34 = 0x800;
  local_3c = 0x80;
  local_30 = 0x20;
  local_2c = 0x1000;
  local_28 = 0;
  sub_080114e2(0x40020008,&local_50);
  sub_080113b6(0x40020008,1);
  dma_channel_deinit(0x40020458);
  memset_wrapper_0x2c(&local_50);
  local_50 = 0x40013c4c;
  local_4c = &DAT_20000010;
  local_48 = 0;
  local_44 = 4;
  local_40 = 0;
  local_3c = 0x80;
  local_38 = 0x100;
  local_34 = 0x400;
  local_30 = 0x20;
  local_2c = 0x1000;
  local_28 = 0;
  sub_080114e2(0x40020458,&local_50);
  sub_080113b6(0x40020458,1);
  return;
}



/* =========================================================================
 * 0x0801462A  foc_isr_task_overcurrent_fault  [foc_motor]
 * size=122 bytes
 * ========================================================================= */

/* Speed/current threshold fault, disables TIM1, error 0x35 [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void foc_isr_task_overcurrent_fault(void)

{
  uint uVar1;
  
  DAT_20000cf8 = (undefined2)((uint)DAT_2000338c * (uint)DAT_2000001e >> 0xc);
  g_bss_20003388._0_2_ = DAT_20000cf8;
  uVar1 = (uint)DAT_2000338c * (uint)DAT_2000001e * 0x10 >> 0x10;
  if (((uVar1 < _DAT_2000338e) && (DAT_20003390 < uVar1)) || (g_bss_20003388._2_1_ != '\x01')) {
    DAT_20003392 = 0;
  }
  else {
    if (DAT_20000cb6 <= DAT_20003392) {
      DAT_20003396 = '\x01';
      goto LAB_08014688;
    }
    DAT_20003392 = DAT_20003392 + 1;
  }
  if (DAT_20003396 != '\x01') {
    return;
  }
LAB_08014688:
  DAT_20000cef = 1;
  tim_main_output_cmd(0x40012c00,0);
  DAT_20000a22 = 0;
  return;
}



/* =========================================================================
 * 0x080162B8  foc_isr_task_inv_park_duty  [foc_motor]
 * size=394 bytes
 * ========================================================================= */

/* Inverse Park, 3-phase voltage + duty scaling [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void foc_isr_task_inv_park_duty(void)

{
  uint uVar1;
  int iVar2;
  
  DAT_20000108 = DAT_20000a22 * g_bss_2000360c._2_1_;
  switch(DAT_20000a22 * g_bss_2000360c._2_1_) {
  case '\x03':
    DAT_2000014c = (short)((int)DAT_20000072 * ((int)_DAT_200000da - (uint)DAT_2000001c) >> 10);
    uVar1 = ((int)DAT_200000dc - (uint)DAT_20000020) * (int)DAT_20000072;
    DAT_20000146 = -(DAT_2000014c + (short)(uVar1 >> 10));
    DAT_20000150 = (short)(uVar1 >> 10);
    break;
  default:
    DAT_20000150 = 0;
    DAT_20000146 = 0;
    DAT_2000014c = 0;
    break;
  case '\x05':
    DAT_20000146 = (short)((int)DAT_20000072 * ((int)DAT_200000d8 - (uint)DAT_20000018) >> 10);
    uVar1 = ((int)DAT_200000dc - (uint)DAT_20000020) * (int)DAT_20000072;
    DAT_2000014c = -(DAT_20000146 + (short)(uVar1 >> 10));
    DAT_20000150 = (short)(uVar1 >> 10);
    break;
  case '\x06':
    DAT_20000146 = (short)((int)DAT_20000072 * ((int)DAT_200000d8 - (uint)DAT_20000018) >> 10);
    uVar1 = (int)DAT_20000072 * ((int)_DAT_200000da - (uint)DAT_2000001c);
    DAT_20000150 = -(DAT_20000146 + (short)(uVar1 >> 10));
    goto LAB_080163c0;
  case '\a':
    iVar2 = (int)DAT_20000072;
    uVar1 = iVar2 * ((int)_DAT_200000da - (uint)DAT_2000001c);
    DAT_20000146 = (short)(iVar2 * ((int)DAT_200000d8 - (uint)DAT_20000018) >> 10);
    DAT_20000150 = (short)(iVar2 * ((int)DAT_200000dc - (uint)DAT_20000020) >> 10);
LAB_080163c0:
    DAT_2000014c = (short)(uVar1 >> 10);
  }
  if ((DAT_20000052 == '\0') || ((char)DAT_20000cea == '\x01')) {
    DAT_2000010a = (short)((uint)((int)DAT_20000054 + (int)DAT_20000056) >> 1);
  }
  else {
    iVar2 = (int)DAT_2000013c;
    DAT_2000010a = DAT_20000054;
    if ((DAT_20000058 < iVar2) && (DAT_2000010a = DAT_20000056, iVar2 < DAT_2000005a)) {
      DAT_2000010a = (short)((uint)((int)DAT_2000005e * (iVar2 - DAT_20000058)) >> 0xc) + 0x1000;
    }
  }
  iVar2 = (int)DAT_2000010a;
  DAT_20000148 = (undefined2)((uint)(iVar2 * DAT_20000146) >> 0xc);
  DAT_2000014e = (undefined2)((uint)(iVar2 * DAT_2000014c) >> 0xc);
  DAT_20000152 = (undefined2)((uint)(iVar2 * DAT_20000150) >> 0xc);
  DAT_20000cfe = DAT_20000148;
  DAT_20000d00 = DAT_2000014e;
  DAT_20000d02 = DAT_20000152;
  return;
}



/* =========================================================================
 * 0x080164C6  foc_isr_task_cadence_decode  [foc_motor]
 * size=164 bytes
 * ========================================================================= */

/* Debounced quadrature/cadence edge decode [med] */

void foc_isr_task_cadence_decode(void)

{
  byte bVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined2 *puVar4;
  
  puVar3 = &DAT_20000bb4;
  if (DAT_2000362b == '\0') {
    puVar3 = &DAT_20000b94;
  }
  puVar4 = &DAT_20000bb8;
  if (DAT_2000362b == '\0') {
    puVar4 = &DAT_20000b98;
  }
  iVar2 = hal_gpio_level_test(*puVar3,*puVar4);
  g_cadence_ctx._2_1_ = (char)iVar2;
  if (iVar2 == 0) {
    bVar1 = DAT_2000367e._1_1_ + 1;
    DAT_2000367e = CONCAT11(bVar1,(char)DAT_2000367e);
    if (DAT_20000cb6 >> 1 < (ushort)bVar1) {
      DAT_20003680 = 0;
      DAT_2000367e = 0;
    }
  }
  else {
    bVar1 = (char)DAT_2000367e + 1;
    DAT_2000367e = CONCAT11(DAT_2000367e._1_1_,bVar1);
    if (DAT_20000cb6 >> 1 < (ushort)bVar1) {
      DAT_20003680 = 1;
      DAT_2000367e = 0;
    }
  }
  if (DAT_20003681 != DAT_20003680) {
    if (DAT_20003680 == 0) {
      DAT_20003683 = DAT_20003683 == 0;
    }
    DAT_20003682 = DAT_20003683 ^ DAT_20003680;
  }
  DAT_20003681 = DAT_20003680;
  return;
}



/* =========================================================================
 * 0x0801656C  foc_isr_task_current_sample  [foc_motor]
 * size=160 bytes
 * ========================================================================= */

/* Samples 6 injected ADC phase-current channels [high] */

void foc_isr_task_current_sample(void)

{
  int iVar1;
  
  do {
    iVar1 = sub_0800acf4(0x40012400,4);
    if (iVar1 == 1) {
      sub_0800ac46(0x40012400,4);
      break;
    }
    DAT_2000010c = DAT_2000010c + 1;
  } while (DAT_2000010c < 0xb);
  DAT_2000010c = 0;
  DAT_20000018 = sub_0800acfe(DAT_20000094,DAT_20000098);
  DAT_2000001c = sub_0800acfe(DAT_2000009c,DAT_200000a0);
  DAT_20000020 = sub_0800acfe(DAT_200000a4,DAT_200000a8);
  DAT_20000022 = sub_0800acfe(DAT_200000ac,DAT_200000b0);
  DAT_2000001e = sub_0800acfe(DAT_200000b4,DAT_200000b8);
  DAT_2000001a = sub_0800acfe(DAT_200000bc,DAT_200000c0);
  return;
}



/* =========================================================================
 * 0x08016688  foc_isr_task_park_transform  [foc_motor]
 * size=128 bytes
 * ========================================================================= */

/* Park transform: dq currents, IIR filter [high] */

void foc_isr_task_park_transform(void)

{
  DAT_200000e8 = (undefined2)
                 ((uint)g_data_20000dc4._2_2_ *
                  ((uint)DAT_20000074 * (uint)DAT_20000022 * 0x10 >> 0x10) >> 0xc);
  DAT_2000014a = DAT_200000e8;
  iir_filter_step(&DAT_200000e8);
  DAT_20000cf2._0_2_ = DAT_200000f4;
  *DAT_20000c84 = DAT_200000f4;
  DAT_20000154 = (undefined2)((uint)DAT_20000078 * ((int)DAT_2000001a - (uint)DAT_200000e4) >> 10);
  DAT_200000f8 = (undefined2)((uint)DAT_20000078 * ((int)*DAT_20000040 - (uint)DAT_200000e4) >> 10);
  DAT_20000144 = DAT_200000f8;
  iir_filter_step(&DAT_200000f8);
  DAT_20000cf2._2_2_ = DAT_20000104;
  return;
}



/* =========================================================================
 * 0x0801806E  tim1_pwm_init  [foc_motor]
 * size=340 bytes
 * ========================================================================= */

/* Configures TIM1 complementary PWM, deadtime, break [high] */

void tim1_pwm_init(void)

{
  undefined4 local_44;
  undefined4 local_40;
  undefined4 local_3c;
  undefined4 uStack_38;
  undefined2 local_34;
  undefined4 local_30;
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined1 local_18;
  
  rcc_apb2enr_clock_cmd(0x800,1);
  rcc_reset_by_periph_base(0x40012c00);
  sub_0801bf34(&local_20);
  local_20 = 0x400000;
  local_1c = 0x1000d2f;
  local_18 = 1;
  tim_timebase_init(0x40012c00,&local_20);
  sub_0801bd9c(&local_30);
  local_2c = 0x34b0004;
  local_24 = 0x2000000;
  local_30 = 0x10070;
  local_28 = 0x80000;
  sub_0801bba0(0x40012c00,&local_30);
  tim_oc2_init(0x40012c00,&local_30);
  tim_oc3_init(0x40012c00,&local_30);
  sub_0801bd9c(&local_30);
  local_30 = 0x10070;
  local_2c = 0x10000;
  local_28 = 0x80000;
  local_24 = 0;
  tim_oc4_init(0x40012c00,&local_30);
  sub_0801b700(0x40012c00,1);
  sub_0801bc16(0x40012c00,8);
  sub_0801bc9c(0x40012c00,8);
  sub_0801bd24(0x40012c00,8);
  sub_0801bd8e(0x40012c00,8);
  sub_0801b73a(&local_40);
  local_40 = 0x4000800;
  local_3c = 0x1b0100;
  uStack_38 = 0;
  local_34 = 0;
  sub_0801b712(0x40012c00,&local_40);
  sub_0801be54(0x40012c00,0x70);
  sub_0801b752(0x40012c00,1);
  sub_0801b9dc(0x40012c00,1);
  sub_0801b74c(0x40012c00,0x80);
  sub_0801bb90(0x40012c00,0x80,0);
  tim_clear_it_pending_bit(0x40012c00,1);
  sub_0801bb90(0x40012c00,1,0);
  tim_clear_it_pending_bit(0x40012c00,0x10);
  sub_0801bb90(0x40012c00,0x10,1);
  local_44 = 0x100001b;
  nvic_irq_enable(&local_44);
  tim_main_output_cmd(0x40012c00,0);
  return;
}



/* =========================================================================
 * 0x08018C98  foc_isr_task_oc_fault_monitor  [foc_motor]
 * size=268 bytes
 * ========================================================================= */

/* Overcurrent limits on duty currents, fault 0x27 [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void foc_isr_task_oc_fault_monitor(void)

{
  undefined1 *puVar1;
  char cVar2;
  
  if (((int)(uint)DAT_2000008c < (int)DAT_20000144) && (0x13 < DAT_200000c6)) {
    if ((_DAT_20000110 & 0xff) < DAT_20000cb6) {
      cVar2 = DAT_20000110 + '\x01';
      goto LAB_08018cd0;
    }
    DAT_20000156 = '\x01';
  }
  else {
    cVar2 = '\0';
LAB_08018cd0:
    _DAT_20000110 = CONCAT11(DAT_20000111,cVar2);
  }
  if (((DAT_20000088 < DAT_20000148) || (DAT_20000088 < DAT_2000014e)) ||
     (DAT_20000088 < DAT_20000152)) {
    if (0x13 < DAT_200000c6) goto LAB_08018cfc;
LAB_08018d4c:
    cVar2 = '\0';
  }
  else {
    if ((DAT_200000c6 < 0x14) ||
       ((DAT_2000008a <= DAT_20000148 && DAT_2000008a <= DAT_2000014e) &&
        DAT_2000008a <= DAT_20000152)) goto LAB_08018d4c;
LAB_08018cfc:
    if (DAT_20000cb6 <= DAT_20000111) {
      DAT_20000157 = '\x01';
      goto LAB_08018d52;
    }
    cVar2 = DAT_20000111 + 1;
  }
  _DAT_20000110 = CONCAT11(cVar2,DAT_20000110);
LAB_08018d52:
  if (DAT_20000086 == '\0') {
    _DAT_20000110 = 0;
    puVar1 = &DAT_20000cee;
  }
  else {
    if ((DAT_20000156 != '\x01') && (DAT_20000157 != '\x01')) {
      return;
    }
    DAT_20000cee = 1;
    tim_main_output_cmd(0x40012c00,0);
    puVar1 = &DAT_20000a22;
  }
  *puVar1 = 0;
  return;
}



/* =========================================================================
 * 0x08018DFA  foc_adc_channel_map_select  [foc_motor]
 * size=370 bytes
 * ========================================================================= */

/* Selects ADC channel map for motor variant 8 vs 0x17 [med] */

void foc_adc_channel_map_select(void)

{
  if (DAT_20000d64 == 0x17) {
    gpio_config_table_init_b();
    DAT_20003598 = 2;
    tim2_ch4_pwm_init();
    DAT_20000c74 = 0x40000000;
    g_bss_20003690 = &DAT_08018f81;
    adc_reconfig_poll_map17();
    DAT_20000094 = 0x40013c00;
    DAT_200000ac = 0x40013c00;
    DAT_20000098 = 0x14;
    DAT_200000b0 = 0x18;
    DAT_2000009c = 0x40012800;
    DAT_200000b4 = 0x40012800;
    DAT_200000a0 = 0x14;
    DAT_200000b8 = 0x18;
    DAT_200000a4 = 0x40012400;
    DAT_200000bc = 0x40012400;
    DAT_200000a8 = 0x14;
    DAT_200000c0 = 0x18;
    DAT_20000024 = 0x20000000;
    DAT_20000028 = 0x20000002;
    DAT_2000002c = &DAT_20000004;
    DAT_20000030 = &DAT_20000006;
    DAT_20000034 = &DAT_2000000a;
    DAT_20000038 = &DAT_20000008;
    DAT_2000003c = &DAT_2000000c;
    DAT_20000040 = &DAT_20000010;
  }
  else if (DAT_20000d64 == 8) {
    gpio_config_table_init_a();
    DAT_20003598 = 2;
    tim2_ch4_pwm_init();
    DAT_20000c74 = 0x40000000;
    g_bss_20003690 = &DAT_08018f7d;
    adc_reconfig_poll_map8();
    DAT_20000094 = 0x40013c00;
    DAT_200000ac = 0x40013c00;
    DAT_20000098 = 0x14;
    DAT_200000b0 = 0x18;
    DAT_2000009c = 0x40012800;
    DAT_200000b4 = 0x40012800;
    DAT_200000a0 = 0x14;
    DAT_200000b8 = 0x18;
    DAT_200000a4 = 0x40012400;
    DAT_200000bc = 0x40012400;
    DAT_200000a8 = 0x14;
    DAT_200000c0 = 0x18;
    DAT_20000024 = 0x20000000;
    DAT_20000028 = 0x20000002;
    DAT_2000002c = &DAT_20000004;
    DAT_20000030 = &DAT_20000006;
    DAT_20000034 = &DAT_2000000a;
    DAT_20000038 = &DAT_20000008;
    DAT_2000003c = &DAT_2000000c;
    DAT_20000040 = &DAT_20000010;
    DAT_20004623._0_2_ = 0;
    DAT_200045d9._0_2_ = 0;
  }
  hal_gpio_config_all();
  return;
}



/* =========================================================================
 * 0x0801970C  tim8_encoder_init  [foc_motor]
 * size=146 bytes
 * ========================================================================= */

/* Initializes TIM8 encoder/Hall capture interface [med] */

void tim8_encoder_init(void)

{
  undefined2 local_2c;
  undefined1 local_29;
  undefined1 auStack_28 [8];
  undefined2 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  
  rcc_apb2enr_clock_cmd(0x2000,1);
  sub_080131c6(&local_2c);
  local_2c = 0xc0;
  local_29 = 4;
  hal_gpio_config_apply(0x40011000,&local_2c);
  rcc_reset_by_periph_base(0x40013400);
  sub_0801bf34(&local_1c);
  local_18 = 0xfff;
  local_1c = 0;
  tim_timebase_init(0x40013400,&local_1c);
  sub_0801b9ac(0x40013400,3,2,2);
  sub_0801bb84(auStack_28);
  local_20 = 0;
  tim_ic_init(0x40013400,auStack_28);
  tim_clear_it_pending_bit(0x40013400,0x1eff);
  sub_0801be8a(0x40013400,0);
  sub_0801b752(0x40013400,1);
  return;
}



/* =========================================================================
 * 0x08019C04  foc_isr_task_cadence_period  [foc_motor]
 * size=412 bytes
 * ========================================================================= */

/* Cadence edge timestamp ring-buffer and period measure [med] */

void foc_isr_task_cadence_period(void)

{
  short sVar1;
  ushort uVar2;
  char cVar3;
  uint uVar4;
  int iVar5;
  short sVar6;
  uint uVar7;
  ushort uVar8;
  uint uVar9;
  uint uVar10;
  short sVar11;
  
  if (6 < DAT_2000379d) {
    iVar5 = hal_gpio_level_test(DAT_20000bac,DAT_20000bb0);
    uVar4 = DAT_20003830;
    uVar2 = DAT_200037c6;
    DAT_2000379a = (undefined1)iVar5;
    if (iVar5 == 1) {
      DAT_20003824 = 0;
      if (DAT_20003823 < DAT_200037c0) {
        DAT_20003823 = DAT_20003823 + 1;
      }
      else {
        DAT_20003822 = '\x01';
      }
    }
    else {
      DAT_20003823 = 0;
      if (DAT_20003824 < DAT_200037c1) {
        DAT_20003824 = DAT_20003824 + 1;
      }
      else {
        DAT_20003822 = '\0';
      }
    }
    cVar3 = DAT_20003822;
    sVar6 = DAT_20003846 + 1;
    DAT_20003846 = sVar6;
    if (DAT_20003822 == DAT_20003825) {
      if (DAT_20003848 < DAT_200037c8) {
        DAT_20003848 = DAT_20003848 + 1;
      }
      else {
        DAT_20003838 = 0x10000;
        DAT_2000383e = 0x10000;
        DAT_20003828 = 0;
        DAT_20003830 = 0;
        DAT_20003842 = 0x20002;
      }
    }
    else {
      DAT_20003848 = 0;
      DAT_2000382c = DAT_2000382c + 1;
      DAT_20003828 = DAT_20003828 + 1;
      uVar9 = DAT_20003830 + 1;
      uVar10 = (uint)DAT_200037c6;
      uVar7 = 1;
      if ((DAT_2000383e & 0xffff) < uVar10) {
        uVar7 = (DAT_2000383e & 0xffff) + 1;
      }
      sVar1 = (short)uVar7;
      uVar7 = uVar7 & 0xffff;
      DAT_2000383e = CONCAT22(DAT_2000383e._2_2_,sVar1);
      DAT_20003830 = uVar9;
      (&DAT_20003848)[uVar7] = sVar6;
      if (uVar9 < 3) {
        DAT_20003838 = CONCAT22(1,(short)DAT_200037c8);
        DAT_20003842 = CONCAT22(2,(ushort)DAT_20003842);
      }
      else if ((uVar9 & 1) != 0) {
        sVar11 = sVar1 + uVar2;
        if (2 < uVar7) {
          sVar11 = sVar1;
        }
        DAT_2000383c = sVar6 - (&DAT_20003848)[(ushort)(sVar11 - 2)];
        if (uVar9 < uVar10) {
          DAT_20003842 = CONCAT22(DAT_20003842._2_2_,(short)uVar4);
        }
        if (((uint)DAT_200037c4 + (uint)DAT_2000383c < (DAT_20003838 & 0xffff)) &&
           (3 < DAT_20003842._2_2_)) {
          DAT_20003842 = CONCAT22(DAT_20003842._2_2_ - 2,(ushort)DAT_20003842);
        }
        uVar8 = DAT_20003842._2_2_;
        if (((int)(DAT_20003838 & 0xffff) < (int)((uint)DAT_200037c4 - (uint)DAT_2000383c)) &&
           (DAT_20003842._2_2_ < (ushort)DAT_20003842)) {
          uVar8 = DAT_20003842._2_2_ + 2;
          DAT_20003842 = CONCAT22(uVar8,(ushort)DAT_20003842);
        }
        sVar11 = sVar1 + uVar2;
        if (uVar8 < uVar7) {
          sVar11 = sVar1;
        }
        DAT_2000383e = CONCAT22(sVar11 - uVar8,(short)DAT_2000383e);
        DAT_20003838 = CONCAT22(uVar8 >> 1,sVar6 - (&DAT_20003848)[(ushort)(sVar11 - uVar8)]);
      }
    }
    DAT_20003825 = cVar3;
  }
  return;
}



/* =========================================================================
 * 0x0801A838  tim1_ccr3_write_svpwm  [foc_motor]
 * size=172 bytes
 * ========================================================================= */

/* Writes scaled SVPWM duty to TIM1 CCR1-3 + CCR4 [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void tim1_ccr3_write_svpwm(void)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  
  uVar2 = (uint)_DAT_20000a0a;
  g_bss_200035fa._2_2_ = DAT_20000a0c;
  g_bss_200035fa._0_2_ = _DAT_20000a0a;
  DAT_200035fe = _DAT_20000a0e;
  DAT_20003600 = DAT_20000a10;
  uVar1 = uVar2 * DAT_20000a0c >> 0xe;
  uVar3 = uVar2 * _DAT_20000a0e >> 0xe;
  uVar4 = uVar2 * DAT_20000a10 >> 0xe;
  DAT_20003604 = (undefined2)uVar1;
  DAT_20003606 = (undefined2)uVar3;
  DAT_20003608 = (undefined2)uVar4;
  DAT_20003602 = 0x1b0;
  if ((((uVar2 * DAT_20000a0c * 4 >> 0x10 < 0x1b0) || (uVar1 = uVar3, (uVar3 & 0xffff) < 0x1b0)) ||
      (uVar1 = uVar4, (uVar4 & 0xffff) >> 4 < 0x1b)) &&
     (DAT_20003602 = (short)uVar1, (uVar1 & 0xffff) < 0x11)) {
    DAT_2000360a = DAT_20003602;
    if ((uVar1 & 0xffff) == 0) {
      DAT_2000360a = 1;
    }
  }
  else {
    DAT_2000360a = DAT_20003602 + -0x10;
  }
  sub_0801be74(0x40012c00);
  sub_0801be78(0x40012c00,DAT_20003604);
  sub_0801be7c(0x40012c00,DAT_20003606);
  sub_0801be80(0x40012c00,DAT_20003608);
  _DAT_40012c40 = DAT_2000360a;
  return;
}



/* =========================================================================
 * 0x0801B578  tim_ti1_config  [foc_motor]
 * size=132 bytes
 * ========================================================================= */

/* Input capture config for CH1 (CCMR1/CCER) [high] */

void tim_ti1_config(int param_1,ushort param_2,ushort param_3,short param_4)

{
  int iVar1;
  ushort uVar2;
  
  *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & 0xfffe;
  uVar2 = 0xfffc;
  if (param_1 < 0x40000c00) {
    if ((param_1 == 0x40000000) || (param_1 == 0x40000400)) goto LAB_0801b5ec;
    iVar1 = 0x40000800;
  }
  else {
    if ((param_1 == 0x40000c00) || (param_1 == 0x40012c00)) goto LAB_0801b5ec;
    iVar1 = 0x40013400;
  }
  if (param_1 != iVar1) {
    uVar2 = 0xfff4;
  }
LAB_0801b5ec:
  *(ushort *)(param_1 + 0x18) = param_3 | param_4 << 4 | *(ushort *)(param_1 + 0x18) & 0xff0c;
  *(ushort *)(param_1 + 0x20) = param_2 | *(ushort *)(param_1 + 0x20) & uVar2 | 1;
  return;
}



/* =========================================================================
 * 0x0801B5FC  tim_ti2_config  [foc_motor]
 * size=140 bytes
 * ========================================================================= */

/* Input capture config for CH2 (CCMR1/CCER) [high] */

void tim_ti2_config(int param_1,ushort param_2,short param_3,short param_4)

{
  ushort uVar1;
  int iVar2;
  
  *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & 0xffef;
  if (param_1 < 0x40000c00) {
    if ((param_1 != 0x40000000) && (param_1 != 0x40000400)) {
      iVar2 = 0x40000800;
LAB_0801b66c:
      if (param_1 != iVar2) {
        uVar1 = *(ushort *)(param_1 + 0x20) & 0xff4f;
        goto LAB_0801b676;
      }
    }
  }
  else if ((param_1 != 0x40000c00) && (param_1 != 0x40013400)) {
    iVar2 = 0x40012c00;
    goto LAB_0801b66c;
  }
  uVar1 = param_2 << 4;
  param_2 = *(ushort *)(param_1 + 0x20) & 0xffcf;
LAB_0801b676:
  *(ushort *)(param_1 + 0x18) = param_4 << 0xc | param_3 << 8 | *(ushort *)(param_1 + 0x18) & 0xcff;
  *(ushort *)(param_1 + 0x20) = param_2 | uVar1 | 0x10;
  return;
}



/* =========================================================================
 * 0x0801B688  TIM1_CC_IRQHandler  [foc_motor]
 * size=120 bytes
 * ========================================================================= */

/* Primary FOC motor control ISR triggered by TIM1 CC4 */

void TIM1_CC_IRQHandler(void)

{
  int iVar1;
  
  iVar1 = tim_get_it_status(0x40012c00,0x10);
  if (iVar1 == 1) {
    tim_clear_it_pending_bit(0x40012c00,0x10);
    foc_isr_task_angle_speed();
    foc_isr_task_current_sample();
    foc_isr_task_park_transform();
    foc_isr_task_overcurrent_fault();
    foc_isr_task_svpwm_sector();
    foc_isr_task_inv_park_duty();
    foc_isr_task_oc_fault_monitor();
    foc_isr_task_cmd_scale_pack();
    foc_isr_task_mode_select();
    foc_isr_task_cmd_latch();
    foc_isr_task_tim1_enable_gate();
    foc_isr_task_cadence_decode();
    foc_isr_task_cadence_period();
    foc_isr_task_diag_logger();
    adc_sw_start_conv_cmd(0x40012400,1);
    adc_sw_start_conv_cmd(0x40013c00,1);
  }
  tim_clear_it_pending_bit(0x40012c00,0x10);
  return;
}



/* =========================================================================
 * 0x0801B746  tim_clear_it_pending_bit  [foc_motor]
 * size=6 bytes
 * ========================================================================= */

/* Clear TIMx->SR interrupt pending flag */

void tim_clear_it_pending_bit(int param_1,ushort param_2)

{
  *(ushort *)(param_1 + 0x10) = ~param_2;
  return;
}



/* =========================================================================
 * 0x0801B9F4  tim_get_it_status  [foc_motor]
 * size=10 bytes
 * ========================================================================= */

/* Check TIMx->SR & TIMx->DIER interrupt status */

ushort tim_get_it_status(int param_1,ushort param_2)

{
  param_2 = *(ushort *)(param_1 + 0x10) & param_2;
  if (param_2 != 0) {
    param_2 = 1;
  }
  return param_2;
}



/* =========================================================================
 * 0x0801B9FE  tim_ic_init  [foc_motor]
 * size=390 bytes
 * ========================================================================= */

/* Input capture init, channel 0/4/8/12 = CH1..CH4 [high] */

void tim_ic_init(int param_1,short *param_2)

{
  short sVar1;
  short sVar2;
  ushort *puVar3;
  ushort uVar4;
  int iVar5;
  ushort uVar6;
  ushort uVar7;
  
  sVar1 = *param_2;
  if (sVar1 == 4) {
    tim_ti2_config(param_1,param_2[1],param_2[2],param_2[4]);
    sVar1 = param_2[3];
    *(ushort *)(param_1 + 0x18) = *(ushort *)(param_1 + 0x18) & 0xf3ff;
    uVar4 = sVar1 << 8;
  }
  else {
    if (sVar1 != 0) {
      uVar7 = param_2[1];
      uVar4 = param_2[2];
      sVar2 = param_2[4];
      if (sVar1 == 8) {
        *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & 0xfeff;
        uVar6 = 0xf4ff;
        if (param_1 < 0x40000c00) {
          if ((param_1 == 0x40000000) || (param_1 == 0x40000400)) goto LAB_0801bb0e;
          iVar5 = 0x40000800;
LAB_0801bb0a:
          if (param_1 == iVar5) goto LAB_0801bb0e;
        }
        else {
          if ((param_1 != 0x40000c00) && (param_1 != 0x40013400)) {
            iVar5 = 0x40012c00;
            goto LAB_0801bb0a;
          }
LAB_0801bb0e:
          uVar7 = uVar7 << 8;
          uVar6 = 0xfcff;
        }
        *(ushort *)(param_1 + 0x1c) = uVar4 | sVar2 << 4 | *(ushort *)(param_1 + 0x1c) & 0xff0c;
        *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & uVar6 | uVar7 | 0x100;
        uVar4 = param_2[3];
        uVar7 = *(ushort *)(param_1 + 0x1c) & 0xfff3;
      }
      else {
        *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & 0xefff;
        uVar6 = 0x6dff;
        if (param_1 < 0x40000c00) {
          if ((param_1 == 0x40000000) || (param_1 == 0x40000400)) goto LAB_0801bb58;
          iVar5 = 0x40000800;
LAB_0801bb54:
          if (param_1 == iVar5) goto LAB_0801bb58;
        }
        else {
          if ((param_1 != 0x40000c00) && (param_1 != 0x40013400)) {
            iVar5 = 0x40012c00;
            goto LAB_0801bb54;
          }
LAB_0801bb58:
          uVar6 = 0xcfff;
          uVar7 = uVar7 << 0xc;
        }
        *(ushort *)(param_1 + 0x1c) =
             sVar2 << 0xc | uVar4 << 8 | *(ushort *)(param_1 + 0x1c) & 0xcff;
        *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & uVar6 | uVar7 | 0x1000;
        uVar4 = param_2[3] << 8;
        uVar7 = *(ushort *)(param_1 + 0x1c) & 0xf3ff;
      }
      puVar3 = (ushort *)(param_1 + 0x1c);
      *puVar3 = uVar7;
      goto LAB_0801bb7c;
    }
    tim_ti1_config(param_1,param_2[1],param_2[2],param_2[4]);
    uVar4 = param_2[3];
    *(ushort *)(param_1 + 0x18) = *(ushort *)(param_1 + 0x18) & 0xfff3;
  }
  puVar3 = (ushort *)(param_1 + 0x18);
LAB_0801bb7c:
  *puVar3 = uVar4 | *puVar3;
  return;
}



/* =========================================================================
 * 0x0801BC22  tim_oc2_init  [foc_motor]
 * size=122 bytes
 * ========================================================================= */

/* Output compare init CH2 (CCR2, CCMR1, CCER) [high] */

void tim_oc2_init(int param_1,short *param_2)

{
  short sVar1;
  ushort uVar2;
  ushort uVar3;
  
  *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & 0xffef;
  uVar3 = *(ushort *)(param_1 + 4);
  sVar1 = *param_2;
  uVar2 = *(ushort *)(param_1 + 0x20) & 0xffdf | param_2[4] << 4 | param_2[1] << 4;
  if ((param_1 == 0x40013400) || (param_1 == 0x40012c00)) {
    uVar2 = uVar2 & 0xff3f | (param_2[5] & 0xffbU) << 4 | param_2[2] << 4;
    uVar3 = uVar3 & 0xf3ff | param_2[6] << 2 | param_2[7] << 2;
  }
  *(ushort *)(param_1 + 4) = uVar3;
  *(ushort *)(param_1 + 0x18) = *(ushort *)(param_1 + 0x18) & 0x8cff | sVar1 << 8;
  *(short *)(param_1 + 0x38) = param_2[3];
  *(ushort *)(param_1 + 0x20) = uVar2;
  return;
}



/* =========================================================================
 * 0x0801BCAA  tim_oc3_init  [foc_motor]
 * size=122 bytes
 * ========================================================================= */

/* Output compare init CH3 (CCR3, CCMR2, CCER) [high] */

void tim_oc3_init(int param_1,ushort *param_2)

{
  ushort uVar1;
  ushort uVar2;
  ushort uVar3;
  
  *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & 0xfeff;
  uVar3 = *(ushort *)(param_1 + 4);
  uVar1 = *param_2;
  uVar2 = *(ushort *)(param_1 + 0x20) & 0xfdff | param_2[4] << 8 | param_2[1] << 8;
  if ((param_1 == 0x40013400) || (param_1 == 0x40012c00)) {
    uVar2 = uVar2 & 0xf3ff | (param_2[5] & 0xfb) << 8 | param_2[2] << 8;
    uVar3 = uVar3 & 0xcfff | param_2[6] << 4 | param_2[7] << 4;
  }
  *(ushort *)(param_1 + 4) = uVar3;
  *(ushort *)(param_1 + 0x1c) = *(ushort *)(param_1 + 0x1c) & 0xff8c | uVar1;
  *(ushort *)(param_1 + 0x3c) = param_2[3];
  *(ushort *)(param_1 + 0x20) = uVar2;
  return;
}



/* =========================================================================
 * 0x0801BD30  tim_oc4_init  [foc_motor]
 * size=94 bytes
 * ========================================================================= */

/* Output compare init CH4 (CCR4, CCMR2, CCER) [high] */

void tim_oc4_init(int param_1,short *param_2)

{
  short sVar1;
  short sVar2;
  short sVar3;
  ushort uVar4;
  
  *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & 0xefff;
  uVar4 = *(ushort *)(param_1 + 4);
  sVar1 = *param_2;
  sVar2 = param_2[4];
  sVar3 = param_2[1];
  if ((param_1 == 0x40013400) || (param_1 == 0x40012c00)) {
    uVar4 = uVar4 & 0xbfff | param_2[6] << 6;
  }
  *(ushort *)(param_1 + 4) = uVar4;
  *(ushort *)(param_1 + 0x1c) = *(ushort *)(param_1 + 0x1c) & 0x8cff | sVar1 << 8;
  *(short *)(param_1 + 0x40) = param_2[3];
  *(ushort *)(param_1 + 0x20) = *(ushort *)(param_1 + 0x20) & 0xdfff | sVar2 << 0xc | sVar3 << 0xc;
  return;
}



/* =========================================================================
 * 0x0801BE8E  tim_timebase_init  [foc_motor]
 * size=166 bytes
 * ========================================================================= */

/* Timebase init: CR1, ARR, PSC, RCR, EGR [high] */

void tim_timebase_init(ushort *param_1,ushort *param_2)

{
  ushort *puVar1;
  ushort uVar2;
  bool bVar3;
  
  uVar2 = *param_1;
  if ((int)param_1 < 0x40000c00) {
    if ((param_1 != (ushort *)0x40000000) && (param_1 != (ushort *)0x40000400)) {
      puVar1 = (ushort *)0x40000800;
LAB_0801beda:
      if (param_1 != puVar1) goto LAB_0801bee8;
    }
  }
  else if ((param_1 != (ushort *)0x40000c00) && (param_1 != (ushort *)0x40013400)) {
    puVar1 = (ushort *)0x40012c00;
    goto LAB_0801beda;
  }
  uVar2 = param_2[1] | uVar2 & 0xff8f;
LAB_0801bee8:
  if (((uint)param_1 | 0x400) != 0x40001400) {
    uVar2 = param_2[3] | uVar2 & 0xfcff;
  }
  *param_1 = uVar2;
  param_1[0x16] = param_2[2];
  param_1[0x14] = *param_2;
  if (((uint)(param_1 + -0x20009600) >> 10 | (int)param_1 << 0x16) < 8) {
    bVar3 = (1 << ((uint)(param_1 + -0x20009600) >> 10 & 0xff) & 0xe5U) != 0;
    if (bVar3) {
      param_2 = (ushort *)(uint)(byte)param_2[4];
    }
    if (bVar3) {
      param_1[0x18] = (ushort)param_2;
    }
  }
  param_1[10] = 1;
  return;
}



/* =========================================================================
 * 0x0801E3DC  foc_isr_task_diag_logger  [foc_motor]
 * size=424 bytes
 * ========================================================================= */

/* Diagnostic ring-buffer logger, threshold triggers [low] */

void foc_isr_task_diag_logger(void)

{
  byte bVar1;
  char cVar2;
  ushort uVar3;
  uint uVar4;
  
  if (DAT_200001c2 == '\x01') {
    DAT_200001e7 = 2;
  }
  else {
    if (DAT_200001c2 == '\x02') {
      DAT_200001e7 = 1;
      uVar4 = 0;
      DAT_200001e4 = 0;
LAB_0801e3fc:
      DAT_200001c2 = 0;
      bVar1 = (char)uVar4 + 1;
      (&DAT_200001ec)[uVar4] = 0;
      (&DAT_200002ec)[uVar4] = 0;
      (&DAT_200003ec)[uVar4] = 0;
      (&DAT_200004ec)[uVar4] = 0;
      (&DAT_200005ec)[uVar4] = 0;
      (&DAT_200006ec)[uVar4] = 0;
      (&DAT_200007ec)[uVar4] = 0;
      (&DAT_200008ec)[uVar4] = 0;
      DAT_200001e7 = CONCAT11(bVar1,(undefined1)DAT_200001e7);
      if (0x80 < bVar1) {
        DAT_200001e7 = 0;
      }
      return;
    }
    DAT_200001c2 = 0;
    switch((undefined1)DAT_200001e7) {
    case 1:
      uVar4 = (uint)DAT_200001e7._1_1_;
      goto LAB_0801e3fc;
    case 2:
      break;
    case 3:
      foc_fault_flag_collect(&g_data_200001b6);
      foc_task_counter_step_b(&g_data_200001b6);
      return;
    case 4:
      DAT_200001c2 = 0;
      return;
    case 5:
      foc_task_counter_step(&g_data_200001b6);
      return;
    default:
      return;
    }
  }
  DAT_200001c2 = 0;
  foc_fault_flag_collect(&g_data_200001b6);
  switch((char)g_data_200001b6) {
  case '\0':
    goto switchD_080118d6_caseD_0;
  case '\x01':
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
    goto switchD_080118d6_caseD_1;
  case '\x02':
    if (DAT_200001c7 != '\x02') {
      return;
    }
    goto switchD_080118d6_caseD_0;
  case '\x03':
    cVar2 = DAT_200001c7;
    goto LAB_08011948;
  case '\x04':
    if (DAT_200001c7 != '\0') {
      return;
    }
    goto switchD_080118d6_caseD_0;
  case '\x05':
    cVar2 = DAT_200001c8;
    goto LAB_080119de;
  case '\x06':
    cVar2 = DAT_200001c9;
    goto LAB_08011948;
  case '\a':
    cVar2 = DAT_200001ca;
    goto LAB_08011948;
  case '\b':
    cVar2 = DAT_200001cb;
    goto LAB_08011948;
  case '\t':
    cVar2 = DAT_200001cc;
    goto LAB_08011948;
  case '\n':
    cVar2 = DAT_200001cd;
    goto LAB_08011948;
  case '\v':
    cVar2 = DAT_200001ce;
LAB_08011948:
    if (cVar2 != '\x01') {
      return;
    }
    goto switchD_080118d6_caseD_0;
  case '\x1e':
    uVar3 = DAT_200001cf;
    break;
  case '\x1f':
    uVar3 = DAT_200001cf;
    goto LAB_080119d0;
  case ' ':
    uVar3 = DAT_200001d1;
    break;
  case '!':
    uVar3 = DAT_200001d1;
    goto LAB_080119d0;
  case '\"':
    uVar3 = DAT_200001d3;
    break;
  case '#':
    uVar3 = DAT_200001d3;
    goto LAB_080119d0;
  case '$':
    uVar3 = DAT_200001d5;
    break;
  case '%':
    uVar3 = DAT_200001d5;
    goto LAB_080119d0;
  case '&':
    if ((int)DAT_200001d7 < (int)(uint)DAT_200001bb) {
      return;
    }
    goto switchD_080118d6_caseD_0;
  case '\'':
    if ((int)(uint)DAT_200001bb < (int)DAT_200001d7) {
      return;
    }
    goto switchD_080118d6_caseD_0;
  case '(':
    uVar3 = DAT_200001d9;
    break;
  case ')':
    uVar3 = DAT_200001d9;
    goto LAB_080119d0;
  case '*':
    uVar3 = DAT_200001db;
    break;
  case '+':
    uVar3 = DAT_200001db;
    goto LAB_080119d0;
  case ',':
    uVar3 = DAT_200001dd;
    break;
  case '-':
    uVar3 = DAT_200001dd;
    goto LAB_080119d0;
  case '.':
    uVar3 = DAT_200001df;
    break;
  case '/':
    uVar3 = DAT_200001df;
LAB_080119d0:
    if (DAT_200001bb < uVar3) {
      return;
    }
    goto switchD_080118d6_caseD_0;
  case '0':
    cVar2 = DAT_200001e1;
LAB_080119de:
    if (cVar2 == '\0') {
      return;
    }
    goto switchD_080118d6_caseD_0;
  default:
    if ((char)g_data_200001b6 != '\x7f') {
      return;
    }
    if (DAT_200001e2 != DAT_200001bb) {
      return;
    }
    goto switchD_080118d6_caseD_0;
  }
  if (uVar3 < DAT_200001bb) {
switchD_080118d6_caseD_1:
    return;
  }
switchD_080118d6_caseD_0:
  DAT_200001e7 = CONCAT11(DAT_200001e7._1_1_,3);
  return;
}



/* =========================================================================
 * 0x0801EF38  foc_isr_task_mode_select  [foc_motor]
 * size=374 bytes
 * ========================================================================= */

/* FOC control-mode selector -> g_foc_cmd [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void foc_isr_task_mode_select(void)

{
  undefined4 uVar1;
  
  switch(DAT_20002c84) {
  case 0:
    foc_filter_init_all(&g_bss_20002ed0);
    sub_08012c90(&g_bss_20002c94);
    DAT_2000406c = 0;
    DAT_20004064._0_2_ = 0x2000;
    DAT_20004064._2_2_ = 0x2000;
    _DAT_20004068 = 0x2000;
    DAT_2000406a = 0;
    DAT_2000406b = 0;
    DAT_20002eea = DAT_20004048;
    _DAT_20002caa = CONCAT22(DAT_20004048,_DAT_20002caa);
    break;
  case 1:
    g_bss_20002ed0._0_1_ = DAT_20002c85;
    g_bss_20002ed0._2_2_ = g_foc_cmd._2_2_;
    _DAT_20002ed4 = _DAT_20004038;
    _DAT_20002ed8 = _DAT_20004040;
    DAT_20002edc = _DAT_2000403c;
    DAT_20002ee0 = DAT_20002c88;
    DAT_20002ee4 = DAT_20002c8c._2_2_;
    DAT_20002ee8 = DAT_20004046;
    DAT_20002ee6 = DAT_2000404a;
    DAT_20002eea = DAT_20004048;
    foc_control_step_a(&g_bss_20002ed0);
    DAT_2000406c = DAT_20003216;
    DAT_20004064._0_2_ = DAT_200032a8;
    uVar1 = _DAT_200032aa;
    DAT_2000406a = DAT_200032ae;
    goto LAB_0801f046;
  case 2:
    g_bss_20002c94._0_1_ = DAT_20002c86;
    DAT_20002ca6 = _DAT_20004038;
    DAT_20002ca2 = _DAT_2000403c;
    DAT_20002ca4 = g_foc_cmd._2_2_;
    ram0x20002c96 = DAT_20002c8c;
    DAT_20002c9e = DAT_20002c90;
    DAT_20002c9a = DAT_20002c88;
    _DAT_20002caa = _DAT_20004046;
    foc_control_step_c(&g_bss_20002c94);
    DAT_2000406c = DAT_20002e32;
    DAT_20004064._0_2_ = DAT_20002ec4;
    uVar1 = DAT_20002ec6;
    DAT_2000406a = DAT_20002eca;
LAB_0801f046:
    DAT_20004064._2_2_ = (undefined2)uVar1;
    _DAT_20004068 = (undefined2)((uint)uVar1 >> 0x10);
    DAT_2000406b = 1;
    break;
  case 3:
    foc_filter_init_all(&g_bss_20002ed0);
    sub_08012c90(&g_bss_20002c94);
    g_bss_20002b08._0_2_ = g_foc_cmd._2_2_;
    ram0x20002b0a = _DAT_20004038;
    DAT_20002b0e = _DAT_20004040;
    foc_sensor_fusion_step(&g_bss_20002b08);
    DAT_20004064._0_2_ = DAT_20002b5c;
    DAT_20004064._2_2_ = DAT_20002b5c;
    _DAT_20004068 = DAT_20002b5c;
    DAT_2000406a = 0;
    DAT_2000406b = 1;
    DAT_2000406c = 0;
    DAT_20002eea = DAT_20004048;
    _DAT_20002caa = CONCAT22(DAT_20004048,_DAT_20002caa);
  }
  return;
}



/* =========================================================================
 * 0x0801F86E  foc_isr_task_tim1_enable_gate  [foc_motor]
 * size=72 bytes
 * ========================================================================= */

/* Enables TIM1 PWM when armed, no faults; writes CCRs [high] */

void foc_isr_task_tim1_enable_gate(void)

{
  char cVar1;
  
  cVar1 = '\0';
  if (DAT_20000a21 == '\x01') {
    if ((DAT_20000cee == '\0' && DAT_20000cd5 == '\0') && DAT_20000cef == '\0') {
      if (DAT_20000a22 != '\0') goto LAB_0801f8ae;
      cVar1 = '\x01';
    }
  }
  tim_main_output_cmd(0x40012c00,cVar1);
  DAT_20000a22 = cVar1;
LAB_0801f8ae:
  tim1_ccr3_write_svpwm();
  return;
}



/* =========================================================================
 * 0x0801FA5C  adc_sub_0801fa5c  [foc_motor]
 * size=26 bytes
 * ========================================================================= */

/* Calls ADC HAL helpers */

void adc_sub_0801fa5c(undefined4 param_1,int param_2,undefined4 param_3,short *param_4)

{
  short sVar1;
  int unaff_r4;
  
  *(undefined4 *)(param_2 + 0x33b) = 0xffffffff;
  sVar1 = *param_4;
  *(undefined4 *)(unaff_r4 + 0x3d) = param_1;
  *param_4 = sVar1 + 1;
  *(char *)(unaff_r4 + 0x45) = (char)param_1;
  return;
}



/* =========================================================================
 * 0x080228AE  foc_isr_task_cmd_latch  [foc_motor]
 * size=120 bytes
 * ========================================================================= */

/* Latches g_foc_cmd to ISR context (channel-swap aware) [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void foc_isr_task_cmd_latch(void)

{
  DAT_20000a0c = _DAT_20004068;
  if (DAT_20004555 == 1) {
    DAT_20000a0c = (undefined2)DAT_20004064;
  }
  _DAT_20000a0e = DAT_20004064._2_2_;
  DAT_20000a10 = (undefined2)DAT_20004064;
  if (DAT_20004555 == 1) {
    DAT_20000a10 = _DAT_20004068;
  }
  DAT_20000a1e = DAT_2000406c;
  DAT_20000a14 = (undefined1)DAT_20004058;
  DAT_20000a20 = DAT_2000406a;
  DAT_20000a18 = DAT_2000405a._2_2_;
  DAT_20000a15 = ram0x20004059;
  DAT_20000a17 = DAT_2000405a._1_1_;
  DAT_20000a1a = _DAT_2000405e;
  DAT_20000a21 = DAT_2000406b;
  return;
}



/* =========================================================================
 * 0x08022AF6  foc_isr_task_cmd_scale_pack  [foc_motor]
 * size=184 bytes
 * ========================================================================= */

/* Scales Park voltages /10000, packs final g_foc_cmd [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void foc_isr_task_cmd_scale_pack(void)

{
  longlong lVar1;
  longlong lVar2;
  longlong lVar3;
  longlong lVar4;
  short sVar5;
  
  lVar1 = (longlong)((int)DAT_20000cf2._2_2_ << 0xe) * 0x68db8bad;
  sVar5 = DAT_20000d02;
  if (DAT_20004555 == 1) {
    sVar5 = DAT_20000cfe;
  }
  lVar2 = (longlong)((int)sVar5 << 0xe) * 0x68db8bad;
  sVar5 = DAT_20000cfe;
  if (DAT_20004555 == 1) {
    sVar5 = DAT_20000d02;
  }
  lVar3 = (longlong)((int)DAT_20000d00 << 0xe) * 0x68db8bad;
  lVar4 = (longlong)((int)sVar5 << 0xe) * 0x68db8bad;
  DAT_20004044 = DAT_20000cd6;
  _DAT_20004040 = DAT_20000cba;
  _DAT_2000403c = (short)(((ulonglong)(ushort)DAT_20000cf2 * 0x4000) / 10000);
  DAT_2000403e = (short)(uint)((ulonglong)lVar1 >> 0x2c) - (short)(lVar1 >> 0x3f);
  g_foc_cmd._2_2_ = (short)(uint)((ulonglong)lVar2 >> 0x2c) - (short)(lVar2 >> 0x3f);
  _DAT_20004038 = (short)(uint)((ulonglong)lVar3 >> 0x2c) - (short)(lVar3 >> 0x3f);
  DAT_2000403a = (short)(uint)((ulonglong)lVar4 >> 0x2c) - (short)(lVar4 >> 0x3f);
  DAT_20004042 = DAT_20000cc0;
  DAT_20004046 = DAT_20000cb4;
  DAT_20004048 = DAT_20000cb8;
  return;
}



