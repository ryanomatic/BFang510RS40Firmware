/* Decompiled C: subsystem can (firmware.elf) */

/* Function names, comments and grouping refreshed from symbols.json after the
 * Ghidra export; the decompiled code itself is unchanged. */

/* =========================================================================
 * 0x0800F63A  can_reset_pulse  [can]
 * size=42 bytes
 * ========================================================================= */

/* RCC reset pulse for CAN base [high] */

void can_reset_pulse(undefined1 *param_1)

{
  undefined4 uVar1;
  
  uVar1 = 0x4000000;
  if (param_1 == &DAT_40006400) {
    uVar1 = 0x2000000;
  }
  rcc_apb1rstr_reset_cmd(uVar1,1);
  rcc_apb1rstr_reset_cmd(uVar1,0);
  return;
}



/* =========================================================================
 * 0x0800F664  can_filter_config  [can]
 * size=172 bytes
 * ========================================================================= */

/* Write CAN filter FR1/FR2, FMR/FMIR [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void can_filter_config(undefined2 *param_1)

{
  undefined2 *puVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  
  uVar4 = (uint)*(byte *)(param_1 + 5);
  uVar2 = 1 << uVar4;
  uVar3 = ~uVar2;
  _DAT_4000661c = _DAT_4000661c & ~uVar2;
  if (*(char *)(param_1 + 6) == '\x01') {
    _DAT_4000660c = _DAT_4000660c | uVar2;
    *(uint *)(uVar4 * 8 + 0x40006640) = CONCAT22(*param_1,param_1[1]);
    puVar1 = param_1 + 3;
  }
  else {
    if (*(char *)(param_1 + 6) != '\0') goto LAB_0800f6d0;
    _DAT_4000660c = _DAT_4000660c & uVar3;
    *(uint *)(uVar4 * 8 + 0x40006640) = CONCAT22(param_1[3],param_1[1]);
    puVar1 = param_1;
  }
  *(uint *)(uVar4 * 8 + 0x40006644) = CONCAT22(param_1[2],*puVar1);
LAB_0800f6d0:
  uVar4 = _DAT_40006604 | uVar2;
  if (*(char *)((int)param_1 + 0xb) == '\0') {
    uVar4 = _DAT_40006604 & uVar3;
  }
  _DAT_40006604 = uVar4;
  if (param_1[4] == 1) {
    _DAT_40006614 = _DAT_40006614 | uVar2;
  }
  else if (param_1[4] == 0) {
    _DAT_40006614 = _DAT_40006614 & uVar3;
  }
  if (*(char *)((int)param_1 + 0xd) == '\x01') {
    _DAT_4000661c = _DAT_4000661c | uVar2;
  }
  _DAT_40006600 = _DAT_40006600 & 0xfffffffe;
  return;
}



/* =========================================================================
 * 0x0801416E  can_init  [can]
 * size=224 bytes
 * ========================================================================= */

/* GPIO + BTR + 3 mask-mode filters CAN1 init [high] */

void can_init(void)

{
  undefined4 local_34;
  undefined4 local_30;
  undefined2 local_2c;
  undefined4 local_2a;
  undefined4 local_24;
  undefined2 local_20;
  undefined4 local_1e;
  undefined2 local_1a;
  undefined4 local_18;
  
  rcc_apb2enr_clock_cmd(5,1);
  rcc_apb1enr_clock_cmd(0x2000000,1);
  local_18 = 0x48030800;
  hal_gpio_config_apply(0x40010800,&local_18);
  local_18 = 0x18031000;
  hal_gpio_config_apply(0x40010800,&local_18);
  can_reset_pulse(&DAT_40006400);
  can_timing_struct_init(&local_24);
  local_20 = 0x20d;
  local_24 = 0xc;
  local_1e = 0;
  local_1a = 0;
  can_timing_init(&DAT_40006400,&local_24);
  local_2a = 0x1010000;
  local_34 = 0x40080;
  local_30 = 0x707c0;
  local_2c = 0;
  can_filter_config(&local_34);
  local_2a = 0x1010001;
  local_34 = 0x40040;
  local_30 = 0x707c0;
  local_2c = 1;
  can_filter_config(&local_34);
  local_2a = 0x1010002;
  local_34 = 0x407c0;
  local_30 = 0x707c0;
  local_2c = 1;
  can_filter_config(&local_34);
  return;
}



/* =========================================================================
 * 0x080143D0  can_init_and_enable  [can]
 * size=20 bytes
 * ========================================================================= */

/* Sets MCR.INRQ (request init mode), then re-runs can_init [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void can_init_and_enable(void)

{
  _DAT_40006400 = _DAT_40006400 | 1;
  can_init();
  return;
}



/* =========================================================================
 * 0x080143E4  can_read_esr_status  [can]
 * size=42 bytes
 * ========================================================================= */

/* Snapshots CAN1 ESR flags: bus-off, error-passive, error-warning [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void can_read_esr_status(void)

{
  g_bss_2000407c._3_1_ = (byte)((uint)(_DAT_40006418 << 0x1d) >> 0x1f);
  DAT_20004080 = (byte)((uint)(_DAT_40006418 << 0x1e) >> 0x1f);
  DAT_20004081 = (byte)_DAT_40006418 & 1;
  return;
}



/* =========================================================================
 * 0x0801440E  can_tx_error_count_snapshot  [can]
 * size=26 bytes
 * ========================================================================= */

/* Stores CAN1 transmit error counter to 0x2000407E [high] */

void can_tx_error_count_snapshot(void)

{
  g_bss_2000407c._2_1_ = can_tx_error_count_get(&DAT_40006400);
  return;
}



/* =========================================================================
 * 0x08014428  can_tx_poll_1ms  [can]
 * size=80 bytes
 * ========================================================================= */

/* UART3 queue -> CAN TX mailbox [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void can_tx_poll_1ms(void)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  
  if (DAT_20003332 == (short)g_bss_2000331c) {
    return;
  }
  uVar1 = (uint)DAT_20003322;
  DAT_20003332 = DAT_20003332 + 1;
  DAT_20003338 = ram0x2000331e;
  DAT_2000333e = DAT_20003322;
  DAT_2000332c = 0;
  if (uVar1 != 0) {
    uVar2 = 0;
    do {
      uVar3 = uVar2 + 1;
      (&DAT_2000333f)[uVar2] = (&DAT_20003323)[uVar2];
      DAT_2000332c = (undefined2)uVar3;
      uVar2 = uVar3;
    } while (uVar1 != uVar3);
  }
  uRam2000335c = can_tx_transmit(&DAT_40006400,0x20003334);
  return;
}



/* =========================================================================
 * 0x0801F0DC  can_rx_poll_1ms  [can]
 * size=224 bytes
 * ========================================================================= */

/* Poll FIFO0/1, push 13B ring [high] */

void can_rx_poll_1ms(void)

{
  byte bVar1;
  int iVar2;
  byte *pbVar3;
  uint uVar4;
  undefined4 uVar5;
  
  uVar5 = 0;
  DAT_2000332e = can_fifo_pending_get(&DAT_40006400,0);
  iVar2 = can_fifo_pending_get(&DAT_40006400,1);
  DAT_20003330 = (short)iVar2;
  if (DAT_2000332e == 0) {
    if (iVar2 == 0) goto LAB_0801f118;
    uVar5 = 1;
  }
  can_receive_fifo(&DAT_40006400,uVar5,&DAT_20003348);
LAB_0801f118:
  if (DAT_2000332e != 0 || DAT_20003330 != 0) {
    if ((DAT_20003360[1] + 1) % 10 == (uint)*DAT_20003360) {
      return;
    }
    *(undefined4 *)(DAT_20003360 + (uint)DAT_20003360[1] * 0xd + 3) = DAT_2000334c;
    pbVar3 = DAT_20003360;
    bVar1 = DAT_20003352;
    uVar4 = (uint)DAT_20003360[1];
    DAT_20003360[uVar4 * 0xd + 7] = DAT_20003352;
    DAT_2000332c = 0;
    if (bVar1 != 0) {
      pbVar3[uVar4 * 0xd + 8] = DAT_20003353;
      DAT_2000332c = DAT_2000332c + 1;
      if (DAT_2000332c < DAT_20003352) {
        do {
          DAT_20003360[(uint)DAT_2000332c + (uint)DAT_20003360[1] * 0xd + 8] =
               (&DAT_20003353)[DAT_2000332c];
          DAT_2000332c = DAT_2000332c + 1;
        } while (DAT_2000332c < DAT_20003352);
      }
      uVar4 = (uint)DAT_20003360[1];
      pbVar3 = DAT_20003360;
    }
    pbVar3[1] = (char)(uVar4 + 1) + (char)((uVar4 + 1) / 10) * -10;
  }
  return;
}



