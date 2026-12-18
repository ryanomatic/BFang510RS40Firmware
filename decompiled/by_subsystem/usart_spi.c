/* Decompiled C: subsystem usart_spi (firmware.elf) */

/* Function names, comments and grouping refreshed from symbols.json after the
 * Ghidra export; the decompiled code itself is unchanged. */

/* =========================================================================
 * 0x08019892  usart3_init_9600  [usart_spi]
 * size=142 bytes
 * ========================================================================= */

/* USART3 9600 8N1 init [high] */

void usart3_init_9600(void)

{
  undefined4 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined2 local_18;
  undefined4 local_14;
  
  rcc_apb1enr_clock_cmd(0x40000,1);
  local_14 = 0x18030400;
  hal_gpio_config_apply(0x40011000,&local_14);
  local_14 = CONCAT22(local_14._2_2_,0x800);
  local_14 = CONCAT13(4,(undefined3)local_14);
  hal_gpio_config_apply(0x40011000,&local_14);
  afio_pin_remap_config(0x140010,1);
  local_24 = 0x2580;
  local_20 = 0;
  local_1c = 0xc0000;
  local_18 = 0;
  usart_init_generic(0x40004800,&local_24);
  usart_it_config(0x40004800,0x525,0);
  sub_0801c006(0x40004800,0x80,0);
  sub_0801bff4(0x40004800,1);
  return;
}



/* =========================================================================
 * 0x08019974  usart3_tx_frame  [usart_spi]
 * size=554 bytes
 * ========================================================================= */

/* Wrap CAN frame in 55AA..0D + CRC16, DMA TX [high] */

void usart3_tx_frame(void)

{
  byte *pbVar1;
  ushort uVar2;
  undefined2 uVar3;
  undefined1 *puVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  uint uVar8;
  uint uVar9;
  
  DAT_20003767 = DAT_20003767 + 1;
  DAT_20003748 = DAT_20000d30;
  if (DAT_20000d30 == 0) {
    if (DAT_2000376f < 0x1389) {
      DAT_2000376f = DAT_2000376f + 1;
    }
    else {
      DAT_2000376f = 0;
      if (DAT_2000375c == '\x01') {
        usart3_deinit_pins();
        DAT_2000375c = '\0';
      }
    }
  }
  else {
    DAT_2000376f = 0;
    if (DAT_2000375c == '\0') {
      DAT_2000375c = '\x01';
      usart3_init_9600();
    }
  }
  if (DAT_2000377a == '\x01') {
    iVar7 = sub_080114cc(0x20);
    if (iVar7 == 1) {
      DAT_20003763 = DAT_20003763 & 0xffff;
      sub_080113a6(0x20);
      sub_080113b6(0x4002001c,0);
      sub_0801c006(0x40004800,0x80,0);
      DAT_2000377a = '\0';
      DAT_20000d32 = 0;
    }
    uVar5 = DAT_20003763;
    uVar2 = DAT_20003763._2_2_ + 1;
    DAT_20003763 = CONCAT22(uVar2,(undefined2)DAT_20003763);
    if (100 < uVar2) {
      DAT_20003763 = uVar5 & 0xffff;
      sub_080113a6(0x10);
      sub_080113b6(0x4002001c,0);
      sub_0801c006(0x40004800,0x80,0);
      DAT_2000377a = '\0';
      DAT_20000d32 = 0;
    }
    return;
  }
  if (DAT_2000377a != '\0') {
    return;
  }
  sub_080113b6(0x4002001c,0);
  uVar5 = DAT_20000d32;
  if (DAT_20003748 == 0) {
    return;
  }
  uVar9 = (uint)DAT_20000d36;
  DAT_20003763 = 0xffff;
  DAT_2000374a = 0xaa55;
  DAT_2000374c = DAT_20000d32;
  DAT_20003750 = DAT_20000d36;
  if (uVar9 != 0) {
    memcpy(&DAT_20003751,&DAT_20000d37,uVar9);
  }
  if ((uVar5 & 0xffff) == 0x4001) {
    DAT_20003771 = 0;
    if (uVar9 != 0) {
      uVar6 = 0;
      DAT_20003771 = 0;
      do {
        uVar8 = ~uVar6;
        pbVar1 = &DAT_20000d37 + uVar6;
        uVar6 = uVar6 + 1;
        DAT_20003771 = DAT_20003771 + ((uint)*pbVar1 << ((uVar8 + uVar9) * 8 & 0xff));
      } while (uVar9 != uVar6);
      goto LAB_08019ade;
    }
  }
  else {
LAB_08019ade:
    if (DAT_20003771 != 0) {
      if ((DAT_20000d32._2_2_ & 7) == 6) {
        uVar9 = uVar9 + 6;
        DAT_20003747 = (byte)uVar9;
        DAT_2000374c = 0xffffffff;
        if (6 < (uVar9 & 0xff)) {
          iVar7 = (uVar9 & 0xff) - 6;
          puVar4 = &DAT_20003750;
          do {
            iVar7 = iVar7 + -1;
            *puVar4 = puVar4[1];
            puVar4 = puVar4 + 1;
          } while (iVar7 != 0);
        }
        goto LAB_08019b16;
      }
      if ((DAT_20000d32._2_2_ & 7) == 5) {
        uVar9 = uVar9 + 4;
        DAT_20003747 = (byte)uVar9;
        DAT_2000374c = CONCAT22(DAT_2000374c._2_2_,(short)uVar5);
        if (4 < (uVar9 & 0xff)) {
          puVar4 = (undefined1 *)((int)&DAT_2000374c + 2);
          iVar7 = (uVar9 & 0xff) - 4;
          do {
            iVar7 = iVar7 + -1;
            *puVar4 = puVar4[3];
            puVar4 = puVar4 + 1;
          } while (iVar7 != 0);
        }
        goto LAB_08019b16;
      }
    }
  }
  uVar9 = uVar9 + 7;
  DAT_20003747 = (byte)uVar9;
LAB_08019b16:
  uVar5 = DAT_20003763 & 0xffff;
  if ((uVar9 & 0xff) == 0) {
    uVar9 = 0;
    uVar3 = (undefined2)DAT_20003763;
  }
  else {
    uVar6 = 0;
    do {
      uVar5 = crc16_calc(uVar5 & 0xffff,*(undefined1 *)((int)&DAT_2000374a + uVar6));
      uVar9 = (uint)DAT_20003747;
      uVar6 = uVar6 + 1;
      uVar3 = (undefined2)uVar5;
      DAT_20003763 = CONCAT22(DAT_20003763._2_2_,uVar3);
    } while (uVar6 < uVar9);
  }
  *(undefined2 *)((int)&DAT_2000374a + uVar9) = uVar3;
  *(undefined1 *)((int)&DAT_2000374c + uVar9) = 0xd;
  DAT_20000d30 = DAT_20000d30 + -1;
  sub_0801152a(0x4002001c,uVar9 + 3);
  sub_080113b6(0x4002001c,1);
  sub_0801c006(0x40004800,0x80,1);
  DAT_2000377a = 1;
  return;
}



/* =========================================================================
 * 0x08019B9E  usart3_dma_tx_setup  [usart_spi]
 * size=102 bytes
 * ========================================================================= */

/* DMA1 channel 2 TX setup for USART3 DR [high] */

void usart3_dma_tx_setup(void)

{
  undefined4 local_3c;
  undefined2 *local_38;
  undefined4 local_34;
  undefined4 local_30;
  undefined4 uStack_2c;
  undefined4 local_28;
  undefined4 uStack_24;
  undefined4 local_20;
  undefined4 uStack_1c;
  undefined4 local_18;
  undefined4 uStack_14;
  
  rcc_ahb_clock_cmd(1,1);
  dma_channel_deinit(0x4002001c);
  memset_wrapper_0x2c(&local_3c);
  local_3c = 0x40004804;
  local_38 = &DAT_2000374a;
  local_34 = 0x10;
  local_30 = 0;
  uStack_2c = 0;
  local_28 = 0x80;
  uStack_24 = 0;
  local_20 = 0;
  uStack_1c = 0;
  local_18 = 0x1000;
  uStack_14 = 0;
  sub_080114e2(0x4002001c,&local_3c);
  sub_080113b6(0x4002001c,0);
  return;
}



/* =========================================================================
 * 0x0801B77C  rcc_reset_by_periph_base  [usart_spi]
 * size=560 bytes
 * ========================================================================= */

/* APB1/APB2 reset pulse by peripheral base (not SPI-specific) [high] */

void rcc_reset_by_periph_base(int param_1)

{
  undefined4 uVar1;
  
  if (param_1 < 0x40002000) {
    if (param_1 < 0x40001000) {
      if (param_1 < 0x40000800) {
        if (param_1 == 0x40000000) {
          rcc_apb1rstr_reset_cmd(1,1);
          uVar1 = 1;
        }
        else {
          if (param_1 != 0x40000400) {
            return;
          }
          rcc_apb1rstr_reset_cmd(2,1);
          uVar1 = 2;
        }
      }
      else if (param_1 == 0x40000800) {
        rcc_apb1rstr_reset_cmd(4,1);
        uVar1 = 4;
      }
      else {
        if (param_1 != 0x40000c00) {
          return;
        }
        rcc_apb1rstr_reset_cmd(8,1);
        uVar1 = 8;
      }
    }
    else if (param_1 < 0x40001800) {
      if (param_1 == 0x40001000) {
        rcc_apb1rstr_reset_cmd(0x10,1);
        uVar1 = 0x10;
      }
      else {
        if (param_1 != 0x40001400) {
          return;
        }
        rcc_apb1rstr_reset_cmd(0x20,1);
        uVar1 = 0x20;
      }
    }
    else if (param_1 == 0x40001800) {
      rcc_apb1rstr_reset_cmd(0x40,1);
      uVar1 = 0x40;
    }
    else {
      if (param_1 != 0x40001c00) {
        return;
      }
      rcc_apb1rstr_reset_cmd(0x80,1);
      uVar1 = 0x80;
    }
LAB_0801b9a0:
    rcc_apb1rstr_reset_cmd(uVar1,0);
    return;
  }
  if (param_1 < 0x40014400) {
    if (param_1 < 0x40013400) {
      if (param_1 == 0x40002000) {
        rcc_apb1rstr_reset_cmd(0x100,1);
        uVar1 = 0x100;
        goto LAB_0801b9a0;
      }
      if (param_1 != 0x40012c00) {
        return;
      }
      rcc_apb2rstr_reset_cmd(0x800,1);
      uVar1 = 0x800;
    }
    else if (param_1 == 0x40013400) {
      rcc_apb2rstr_reset_cmd(0x2000,1);
      uVar1 = 0x2000;
    }
    else {
      if (param_1 != 0x40014000) {
        return;
      }
      rcc_apb2rstr_reset_cmd(0x10000,1);
      uVar1 = 0x10000;
    }
  }
  else if (param_1 < 0x40014c00) {
    if (param_1 == 0x40014400) {
      rcc_apb2rstr_reset_cmd(0x20000,1);
      uVar1 = 0x20000;
    }
    else {
      if (param_1 != 0x40014800) {
        return;
      }
      rcc_apb2rstr_reset_cmd(0x40000,1);
      uVar1 = 0x40000;
    }
  }
  else if (param_1 == 0x40014c00) {
    rcc_apb2rstr_reset_cmd(0x80000,1);
    uVar1 = 0x80000;
  }
  else if (param_1 == 0x40015000) {
    rcc_apb2rstr_reset_cmd(0x100000,1);
    uVar1 = 0x100000;
  }
  else {
    if (param_1 != 0x40015400) {
      return;
    }
    rcc_apb2rstr_reset_cmd(0x200000,1);
    uVar1 = 0x200000;
  }
  rcc_apb2rstr_reset_cmd(uVar1,0);
  return;
}



/* =========================================================================
 * 0x0801C04E  usart_init_generic  [usart_spi]
 * size=178 bytes
 * ========================================================================= */

/* Generic USART CR/BRR init (called with 0x40004800) [high] */

void usart_init_generic(int param_1,int *param_2)

{
  ushort uVar1;
  uint uVar2;
  int iVar3;
  int iVar4;
  bool bVar5;
  int aiStack_24 [5];
  
  *(ushort *)(param_1 + 0x10) = *(ushort *)(param_1 + 0x10) & 0xcfff | *(ushort *)((int)param_2 + 6)
  ;
  *(ushort *)(param_1 + 0xc) =
       *(ushort *)(param_1 + 0xc) & 0xe9f3 | *(ushort *)(param_2 + 1) | *(ushort *)(param_2 + 2) |
       *(ushort *)((int)param_2 + 10);
  *(ushort *)(param_1 + 0x14) = *(ushort *)(param_1 + 0x14) & 0xfcff | *(ushort *)(param_2 + 3);
  system_core_clock_update(aiStack_24);
  iVar4 = 8;
  if (param_1 == 0x40013800) {
    iVar4 = 0xc;
  }
  iVar3 = 2;
  if (*(short *)(param_1 + 0xc) < 0) {
    iVar3 = 1;
  }
  uVar2 = (uint)(*(int *)((int)aiStack_24 + iVar4) * 0x19) / (uint)(*param_2 << iVar3);
  iVar4 = 4;
  bVar5 = *(short *)(param_1 + 0xc) < 0;
  if (bVar5) {
    iVar4 = 3;
  }
  uVar1 = 0xf;
  if (bVar5) {
    uVar1 = 7;
  }
  *(ushort *)(param_1 + 8) =
       uVar1 & (ushort)(((uVar2 % 100 << iVar4) + 0x32) / 100) | (ushort)(uVar2 / 100 << 4);
  return;
}



/* =========================================================================
 * 0x0801F8DC  usart3_rx_poll_1ms  [usart_spi]
 * size=610 bytes
 * ========================================================================= */

/* 55AA frame RX state machine + CRC [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void usart3_rx_poll_1ms(void)

{
  ushort uVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  undefined1 *puVar5;
  byte bVar6;
  
  iVar2 = sub_0801c016(0x40004800,0x20);
  if (iVar2 != 1) {
    if (DAT_20003779 != '\0') {
      uVar1 = (short)(DAT_20003767 - DAT_2000376b) >> 0xf;
      DAT_20003769 = (DAT_20003767 - DAT_2000376b) + uVar1 ^ uVar1;
      if ((short)DAT_20003769 < 0x65) {
        return;
      }
      DAT_20003779 = '\0';
    }
    DAT_2000376b = DAT_20003767;
    return;
  }
  DAT_2000376b = DAT_20003767;
  DAT_2000375d = sub_0801c100(0x40004800);
  switch(DAT_20003779) {
  case '\0':
    if (DAT_2000375d == 'U') {
      DAT_20003779 = 1;
      g_bss_20003734._0_1_ = 0x55;
      DAT_2000377b = 0;
      return;
    }
    break;
  case '\x01':
    if (DAT_2000375d != -0x56) {
      DAT_20003779 = 0;
      return;
    }
    DAT_20003779 = 2;
    g_bss_20003734._1_1_ = DAT_2000375d;
    DAT_20003746 = 2;
    return;
  case '\x02':
    *(char *)((int)&g_bss_20003734 + (uint)DAT_20003746) = DAT_2000375d;
    DAT_20003746 = DAT_20003746 + 1;
    if (6 < DAT_20003746) {
      uVar3 = (uint)DAT_2000373a;
      if (uVar3 + 10 == (uint)DAT_20003746) {
        if (DAT_2000375d == '\r') {
          uVar3 = 0xffff;
          DAT_20003763._0_2_ = 0xffff;
          uVar4 = 0;
          bVar6 = 0;
          do {
            uVar3 = crc16_calc(uVar3 & 0xffff,*(undefined1 *)((int)&g_bss_20003734 + uVar4));
            bVar6 = bVar6 + 1;
            uVar4 = (uint)bVar6;
            DAT_20003763._0_2_ = (undefined2)uVar3;
          } while ((int)uVar4 < (int)(DAT_20003746 - 3));
          if (uVar3 == *(ushort *)((int)&DAT_20003730 + DAT_20003746 + 1)) {
            uVar3 = (uint)DAT_2000373a;
            DAT_20003780 = CONCAT22(uRam20003738,g_bss_20003734._2_2_);
            DAT_20003784 = DAT_2000373a;
            if (uVar3 != 0) {
              puVar5 = &DAT_20003785;
              do {
                uVar3 = uVar3 - 1;
                *puVar5 = puVar5[-0x4a];
                puVar5 = puVar5 + 1;
              } while (uVar3 != 0);
            }
            *DAT_2000377c = *DAT_2000377c + 1;
            memcpy(&DAT_20000d22,&DAT_20003780,0xd);
            DAT_20003779 = 0;
            __aeabi_memclr4(&g_bss_20003734,0x12);
            if (DAT_20000d22 != 1) {
              return;
            }
            if (DAT_20003771 == 0) {
              return;
            }
            DAT_2000375e = 0;
            DAT_20003779 = 3;
            return;
          }
          uVar3 = (uint)DAT_2000373a;
          DAT_2000377b = 1;
        }
        else {
          DAT_2000377b = 3;
        }
        DAT_20003779 = '\0';
      }
      if (8 < uVar3) {
        DAT_20003779 = 0;
        DAT_2000377b = 2;
        return;
      }
    }
    break;
  case '\x03':
    *(char *)((int)&g_bss_20003734 + (uint)DAT_2000375e) = DAT_2000375d;
    iVar2 = DAT_20003771;
    if (DAT_2000375e == 0) {
      DAT_2000375e = 1;
      return;
    }
    DAT_2000375e = 0;
    DAT_2000376d = CONCAT11(g_bss_20003734._1_1_,(undefined1)g_bss_20003734);
    if (DAT_20000d22 + 1 != (uint)DAT_2000376d) {
      DAT_2000375e = 0;
      DAT_2000377b = 4;
      return;
    }
    _DAT_2000375f =
         CONCAT31(CONCAT21(CONCAT11((char)_DAT_20000d27,DAT_20000d28),DAT_20000d29),DAT_20000d2a) +
         8;
    _DAT_20000d27 =
         CONCAT13((char)_DAT_2000375f,
                  CONCAT12((char)((uint)_DAT_2000375f >> 8),
                           CONCAT11((char)((uint)_DAT_2000375f >> 0x10),
                                    (char)((uint)_DAT_2000375f >> 0x18))));
    DAT_20000d22 = DAT_2000376d;
    *DAT_2000377c = *DAT_2000377c + 1;
    DAT_20003775 = iVar2 - _DAT_2000375f;
    if (DAT_20003775 < 9) {
      DAT_20003779 = 4;
      __aeabi_memclr4(&g_bss_20003734,0x12);
      return;
    }
    break;
  case '\x04':
    *(char *)((int)&g_bss_20003734 + (uint)DAT_2000375e) = DAT_2000375d;
    if (2 < DAT_2000375e) {
      DAT_20000d22 = DAT_20000d22 + 1;
      DAT_20000d26 = 4;
      DAT_2000375e = 0;
      _DAT_20000d27 = 0xffffffff;
      DAT_20003771 = 0;
      *DAT_2000377c = *DAT_2000377c + 1;
      DAT_20003779 = 0;
      return;
    }
    DAT_2000375e = DAT_2000375e + 1;
    return;
  }
  return;
}



