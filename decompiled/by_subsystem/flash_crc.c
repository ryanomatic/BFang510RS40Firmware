/* Decompiled C: subsystem flash_crc (firmware.elf) */

/* Function names, comments and grouping refreshed from symbols.json after the
 * Ghidra export; the decompiled code itself is unchanged. */

/* =========================================================================
 * 0x080112AC  crc32_hw_calc  [flash_crc]
 * size=62 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Feed data buffer into hardware CRC->DR (0x40023000) and return CRC32 */

uint crc32_hw_calc(uint *param_1,uint param_2)

{
  uint *puVar1;
  uint uVar2;
  
  puVar1 = param_1;
  for (uVar2 = param_2 >> 1; uVar2 != 0; uVar2 = uVar2 - 1) {
    _DAT_40023000 = *puVar1;
    puVar1 = puVar1 + 1;
  }
  if ((param_2 & 1) != 0) {
    _DAT_40023000 = param_1[param_2 >> 1] & 0xffff | 0xffff0000;
  }
  return _DAT_40023000;
}



/* =========================================================================
 * 0x080112EA  crc_hw_init_reset  [flash_crc]
 * size=24 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Enable AHB CRC clock and reset CRC->CR */

void crc_hw_init_reset(void)

{
  rcc_ahb_clock_cmd(0x40,1);
  _DAT_40023008 = 1;
  return;
}



/* =========================================================================
 * 0x08011302  crc_hw_reset  [flash_crc]
 * size=14 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Reset hardware CRC->CR = 1 */

void crc_hw_reset(void)

{
  _DAT_40023008 = 1;
  return;
}



/* =========================================================================
 * 0x080121C8  flash_clear_flag  [flash_crc]
 * size=12 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Clear FLASH->SR flags */

void flash_clear_flag(undefined4 param_1)

{
  _DAT_4002200c = param_1;
  return;
}



/* =========================================================================
 * 0x080121D4  flash_erase_page  [flash_crc]
 * size=64 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Erase 1 flash page via FLASH->CR/AR */

void flash_erase_page(undefined4 param_1)

{
  int iVar1;
  
  iVar1 = flash_wait_for_last_operation(0xb0000);
  if (iVar1 != 4) {
    return;
  }
  _DAT_40022010 = _DAT_40022010 | 0x42;
  _DAT_40022014 = param_1;
  flash_wait_for_last_operation(0xb0000);
  _DAT_40022010 = _DAT_40022010 & 0x1ffd;
  return;
}



/* =========================================================================
 * 0x08012214  flash_get_status  [flash_crc]
 * size=42 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Read FLASH->SR busy/error status */

undefined4 flash_get_status(void)

{
  undefined4 uVar1;
  
  if ((_DAT_4002200c & 1) != 0) {
    return 1;
  }
  if (-1 < (int)(_DAT_4002200c << 0x1d)) {
    uVar1 = 3;
    if (-1 < (int)(_DAT_4002200c << 0x1b)) {
      uVar1 = 4;
    }
    return uVar1;
  }
  return 2;
}



/* =========================================================================
 * 0x0801223E  flash_lock  [flash_crc]
 * size=18 bytes
 * ========================================================================= */

/* Locks flash: sets FLASH->CR LOCK (bit 7) [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void flash_lock(void)

{
  _DAT_40022010 = _DAT_40022010 | 0x80;
  return;
}



/* =========================================================================
 * 0x08012250  flash_program_halfword  [flash_crc]
 * size=20 bytes
 * ========================================================================= */

/* Programs one halfword: args (addr, data), waits, returns on status != 4 [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void flash_program_halfword(undefined2 *param_1,undefined2 param_2)

{
  int iVar1;
  
  iVar1 = flash_wait_for_last_operation(0x2000);
  if (iVar1 != 4) {
    return;
  }
  _DAT_40022010 = _DAT_40022010 | 1;
  *param_1 = param_2;
  flash_wait_for_last_operation(0x2000);
  _DAT_40022010 = _DAT_40022010 & 0x1ffe;
  return;
}



/* =========================================================================
 * 0x08012264  flash_program_halfword_interior  [flash_crc]
 * size=38 bytes
 * ========================================================================= */

/* INTERIOR of flash_program_halfword (0x08012250); not a callable entry [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void flash_program_halfword_interior(void)

{
  undefined2 unaff_r4;
  undefined2 *unaff_r5;
  
  _DAT_40022010 = _DAT_40022010 | 1;
  *unaff_r5 = unaff_r4;
  flash_wait_for_last_operation(0x2000);
  _DAT_40022010 = _DAT_40022010 & 0x1ffe;
  return;
}



/* =========================================================================
 * 0x0801228A  flash_unlock  [flash_crc]
 * size=4 bytes
 * ========================================================================= */

/* UNLOCKS flash: KEYR = 0x45670123 then 0xCDEF89AB [high] */

void flash_unlock(void)

{
  uRam40022004 = 0xcdef89ab;
  return;
}



/* =========================================================================
 * 0x0801228E  flash_unlock_interior  [flash_crc]
 * size=26 bytes
 * ========================================================================= */

/* INTERIOR of flash_unlock (0x0801228A); not a callable entry [high] */

void flash_unlock_interior(uint param_1)

{
  undefined4 *puVar1;
  
  puVar1 = (undefined4 *)(param_1 & 0xffff | 0x40020000);
  *puVar1 = 0x45670123;
  *puVar1 = 0xcdef89ab;
  return;
}



/* =========================================================================
 * 0x080122A8  flash_wait_for_last_operation  [flash_crc]
 * size=88 bytes
 * ========================================================================= */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Poll flash_get_status with timeout */

undefined4 flash_wait_for_last_operation(int param_1)

{
  undefined4 uVar1;
  
  if ((_DAT_4002200c & 1) == 0) {
    if ((int)(_DAT_4002200c << 0x1d) < 0) {
      uVar1 = 2;
    }
    else {
      uVar1 = 3;
      if (-1 < (int)(_DAT_4002200c << 0x1b)) {
        uVar1 = 4;
      }
    }
  }
  else {
    if (param_1 != 0) {
      do {
        if ((_DAT_4002200c & 1) == 0) {
          if ((int)(_DAT_4002200c << 0x1d) < 0) {
            uVar1 = 2;
          }
          else {
            uVar1 = 3;
            if (-1 < (int)(_DAT_4002200c << 0x1b)) {
              uVar1 = 4;
            }
          }
          param_1 = param_1 + -1;
          goto LAB_080122f6;
        }
        param_1 = param_1 + -1;
      } while (param_1 != 0);
    }
    uVar1 = 1;
  }
LAB_080122f6:
  if (param_1 == 0) {
    uVar1 = 5;
  }
  return uVar1;
}



/* =========================================================================
 * 0x080146CA  flash_erase_wait_step  [flash_crc]
 * size=76 bytes
 * ========================================================================= */

/* Polls page-erase completion; clears PER and locks flash when done [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
undefined4 flash_erase_wait_step(void)

{
  int iVar1;
  
  iVar1 = flash_get_status();
  if (iVar1 == 4) {
    _DAT_40022010 = _DAT_40022010 & 0x1ffd;
    flash_lock();
    return 0;
  }
  if (10 < DAT_200033ee) {
    flash_lock();
    DAT_200033ee = 0;
    return 6;
  }
  DAT_200033ee = DAT_200033ee + 1;
  return 1;
}



/* =========================================================================
 * 0x08014716  flash_param_rewrite_0c  [flash_crc]
 * size=110 bytes
 * ========================================================================= */

/* Cmd 0x0C erase+rewrite of 0x0803E000 [high] */

void flash_param_rewrite_0c(void)

{
  int iVar1;
  
  if (DAT_200033eb == '\x06') {
    iVar1 = flash_erase_wait_step();
    DAT_200033e0 = (undefined1)iVar1;
    if (iVar1 == 6) {
      DAT_20003408 = 6;
      return;
    }
    if (iVar1 == 0) {
      if (0x13 < *g_bss_20003398) {
        return;
      }
      if (*g_bss_20003398 != 0xc) {
        DAT_20003408 = 9;
        return;
      }
      DAT_20003408 = 0xff;
      return;
    }
  }
  else if (DAT_200033eb == '\x05') {
    iVar1 = flash_erase_page_start(DAT_200033fc);
    if (iVar1 != 0) {
      DAT_20003408 = 6;
      return;
    }
    DAT_200033eb = '\x06';
  }
  else {
    if (DAT_200033eb != '\0') {
      return;
    }
    if (0x13 < *g_bss_20003398) {
      return;
    }
    if (*g_bss_20003398 != 0xc) {
      DAT_20003408 = 9;
      return;
    }
    DAT_200033fc = &DAT_0803e000;
    DAT_200033eb = '\x05';
  }
  DAT_20003408 = 0;
  return;
}



/* =========================================================================
 * 0x08014784  flash_erase_page_start  [flash_crc]
 * size=80 bytes
 * ========================================================================= */

/* Unlocks flash and starts a page erase (PER+STRT), non-blocking [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
undefined4 flash_erase_page_start(uint param_1)

{
  int iVar1;
  
  if ((param_1 & 0x7ff) != 0) {
    return 2;
  }
  iVar1 = flash_get_status(0);
  DAT_200033e0 = (undefined1)iVar1;
  if (iVar1 == 2) {
    flash_clear_flag(2);
  }
  else if (iVar1 != 4) {
    return 6;
  }
  flash_unlock();
  _DAT_40022014 = param_1;
  _DAT_40022010 = _DAT_40022010 | 0x42;
  return 0;
}



/* =========================================================================
 * 0x080147D4  flash_param_boot_load_verify  [flash_crc]
 * size=2750 bytes
 * ========================================================================= */

/* Boot param load, CRC32 verify, defaults fallback [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void flash_param_boot_load_verify(void)

{
  char *pcVar1;
  undefined1 *puVar2;
  byte bVar3;
  char cVar4;
  int *piVar5;
  short *psVar6;
  undefined4 *puVar7;
  undefined4 uVar8;
  int iVar9;
  int iVar10;
  undefined2 *puVar11;
  uint uVar12;
  int *piVar13;
  uint uVar14;
  undefined2 uVar15;
  int iVar16;
  ushort uVar17;
  ushort *puVar18;
  short sVar19;
  bool bVar20;
  int local_214;
  int local_210;
  int local_20c;
  undefined1 auStack_1f4 [66];
  undefined1 auStack_1b2 [66];
  undefined1 auStack_170 [66];
  undefined1 auStack_12e [66];
  undefined1 auStack_ec [66];
  undefined1 auStack_aa [66];
  undefined1 auStack_68 [68];
  
  memcpy(auStack_1f4,g_hw_model_str,0x1ce);
  iVar16 = DAT_20000a70;
  DAT_200033b8 = DAT_20000a4c;
  DAT_200033bc = DAT_20000a50;
  DAT_200033c0 = DAT_20000a54;
  DAT_200033c4 = DAT_20000a58;
  DAT_200033c8 = DAT_20000a5c;
  DAT_200033cc = DAT_20000a60;
  DAT_200040d3 = 1;
  DAT_200033d0 = DAT_20000a64;
  DAT_200033d4 = DAT_20000a6c;
  DAT_2000339c = DAT_20000a30;
  DAT_200033a0 = DAT_20000a34;
  DAT_200033a4 = DAT_20000a38;
  DAT_200033a8 = DAT_20000a3c;
  DAT_200033ac = DAT_20000a40;
  DAT_200033b0 = DAT_20000a44;
  g_bss_20003398 = &DAT_20000a2e;
  DAT_200033b4 = DAT_20000a48;
  DAT_2000340c = &DAT_20000a2e;
  DAT_20000d58 = DAT_20000a70 + 4;
  DAT_20000d5c = (ushort *)(DAT_20000a70 + 0x1e);
  DAT_20000d48 = DAT_20000a70 + 0xc;
  iVar9 = 0;
  DAT_200033dc = DAT_20000a70;
  do {
    *(undefined2 *)(iVar16 + iVar9) = *(undefined2 *)(iVar9 + 0x8003000);
    iVar9 = iVar9 + 2;
  } while (iVar9 != 0x800);
  iVar9 = -0x50e;
  iwdg_feed_thunk();
  piVar13 = DAT_200033ac;
  _DAT_20000d4c = *(undefined4 *)(DAT_200033dc + 0x22);
  DAT_20000d50 = _DAT_2000bc00;
  DAT_20000d52 = _DAT_2000bc02;
  DAT_20000d54 = 0x2000bc04;
  iVar16 = iVar9;
  puVar11 = (undefined2 *)&DAT_08038000;
  do {
    iVar10 = iVar16 + 2;
    *(undefined2 *)((int)piVar13 + iVar16 + 0x50e) = *puVar11;
    piVar5 = DAT_200033a8;
    iVar16 = iVar10;
    puVar11 = puVar11 + 1;
  } while (iVar10 != 0);
  iVar16 = iVar9;
  puVar11 = (undefined2 *)&DAT_08039000;
  do {
    iVar10 = iVar16 + 2;
    *(undefined2 *)((int)piVar5 + iVar16 + 0x50e) = *puVar11;
    iVar16 = iVar10;
    puVar11 = puVar11 + 1;
  } while (iVar10 != 0);
  iwdg_feed_thunk();
  piVar13 = DAT_200033a4;
  iVar16 = iVar9;
  puVar11 = (undefined2 *)&DAT_0803a800;
  do {
    iVar10 = iVar16 + 2;
    *(undefined2 *)((int)piVar13 + iVar16 + 0x50e) = *puVar11;
    piVar5 = DAT_200033a0;
    iVar16 = iVar10;
    puVar11 = puVar11 + 1;
  } while (iVar10 != 0);
  puVar11 = (undefined2 *)&DAT_0803b800;
  do {
    iVar16 = iVar9 + 2;
    *(undefined2 *)((int)piVar5 + iVar9 + 0x50e) = *puVar11;
    puVar11 = puVar11 + 1;
    iVar9 = iVar16;
  } while (iVar16 != 0);
  iwdg_feed_thunk();
  crc_hw_reset();
  local_210 = crc32_hw_calc(DAT_200033a0 + 1,0x285);
  crc_hw_reset();
  iVar9 = crc32_hw_calc(DAT_200033ac + 1,0x285);
  crc_hw_reset();
  local_20c = crc32_hw_calc(DAT_200033a8 + 1,0x285);
  crc_hw_reset();
  local_214 = crc32_hw_calc(DAT_200033a4 + 1,0x285);
  iVar16 = DAT_200033b0;
  if (DAT_20004185 == -1) {
    bVar20 = true;
    uVar15 = 0x9c4;
    sVar19 = 0x1c0;
    uVar17 = 0x8b6;
  }
  else {
    bVar20 = 0xffe < DAT_20004187;
    uVar15 = DAT_20004183;
    sVar19 = DAT_20004185;
    uVar17 = DAT_20004187;
    if (0xffe < DAT_20004187) {
      uVar17 = 0x8b6;
      sVar19 = 0x1c0;
      uVar15 = 0x9c4;
    }
  }
  iVar10 = 0;
  do {
    *(undefined2 *)(iVar16 + iVar10) = *(undefined2 *)(iVar10 + 0x803a000);
    iVar10 = iVar10 + 2;
  } while (iVar10 != 0x1ce);
  if (((uint)DAT_20000d5c[1] + (uint)*DAT_20000d5c == 0xdddd) ||
     ((uint)DAT_20000d5c[1] + (uint)*DAT_20000d5c == 0xbbbb)) {
    cVar4 = (char)*(ushort *)(DAT_200033dc + 0x12);
    if (cVar4 == '\x01') {
      profile0_memset_zero();
      profile0_default_variant3_thunk();
      iwdg_feed_thunk();
      crc_hw_reset();
      iVar9 = crc32_hw_calc(DAT_200033a0 + 1,0x285);
      *(short *)DAT_200033a0 = (short)iVar9;
      *(short *)((int)DAT_200033a0 + 2) = (short)((uint)iVar9 >> 0x10);
      memcpy(&DAT_200050a5,&DAT_2000417b,0x50e);
      memcpy(&DAT_20004b97,&DAT_2000417b,0x50e);
      memcpy(&DAT_20004689,&DAT_2000417b,0x50e);
      flash_erase_and_program_block(&DAT_0803b800,DAT_200033a0,0x287);
      flash_erase_and_program_block(&DAT_08038000,DAT_200033ac,0x287);
      iwdg_feed_thunk();
      flash_erase_and_program_block(&DAT_08039000,DAT_200033a8,0x287);
      flash_erase_and_program_block(&DAT_0803a800,DAT_200033a4,0x287);
      iwdg_feed_thunk();
      flash_erase_and_program_block(&DAT_0803c000,DAT_200033b4,3);
LAB_08014af0:
      bVar20 = false;
      local_214 = iVar9;
      local_210 = iVar9;
      local_20c = iVar9;
    }
    else if ((*(ushort *)(DAT_200033dc + 0x12) & 0xe) == 2) {
      profile3_memset_zero();
      param_profile_write_variant(3);
      iwdg_feed_thunk();
      crc_hw_reset();
      iVar9 = crc32_hw_calc(DAT_200033ac + 1,0x285);
      *(short *)DAT_200033ac = (short)iVar9;
      piVar13 = DAT_200033ac;
      *(short *)((int)DAT_200033ac + 2) = (short)((uint)iVar9 >> 0x10);
      iVar16 = 0;
      do {
        iVar10 = g_data_20001094 + iVar16;
        if ((*(byte *)(iVar10 + 0xc) & 0x3c) == 8) {
          puVar18 = *(ushort **)(g_data_2000109c + iVar16 + 2);
          if ((*(byte *)(iVar10 + 0xc) & 0xc0) == 0x80) {
            uVar17 = *puVar18;
            piVar13 = (int *)(uint)uVar17;
            **(ushort **)(iVar10 + 2) = uVar17;
          }
          else {
            bVar3 = (byte)*puVar18;
            piVar13 = (int *)(uint)bVar3;
            **(byte **)(iVar10 + 2) = bVar3;
          }
        }
        iVar16 = iVar16 + 0xd;
      } while (iVar16 != 0x2782);
      iVar16 = -0x3f;
      DAT_20004ce4 = -0x7e;
      do {
        pcVar1 = &DAT_20004ce4 + iVar16;
        piVar13 = (int *)((int)piVar13 + (uint)(byte)(&DAT_20004ca4)[iVar16]);
        bVar20 = iVar16 != -1;
        iVar16 = iVar16 + 1;
        DAT_20004ce4 = DAT_20004ce4 + *pcVar1;
      } while (bVar20);
      DAT_20004ca4 = SUB41(piVar13,0);
      memcpy(&DAT_20004689,&DAT_20004b97,0x50e);
      memcpy(&DAT_2000417b,&DAT_20004b97,0x50e);
      flash_erase_and_program_block(&DAT_0803b800,DAT_200033a0,0x287);
      flash_erase_and_program_block(&DAT_08038000,DAT_200033ac,0x287);
      iwdg_feed_thunk();
      flash_erase_and_program_block(&DAT_08039000,DAT_200033a8,0x287);
      flash_erase_and_program_block(&DAT_0803a800,DAT_200033a4,0x287);
      iwdg_feed_thunk();
      if ((*(ushort *)(DAT_200033dc + 0x12) & 0xf0) == 0) {
        flash_erase_and_program_block(&DAT_0803c000,DAT_200033b4,3);
      }
      if (DAT_20000e8c != -1) {
        memcpy(auStack_1b2,g_fw_version_str,0x42);
      }
      bVar20 = false;
      local_214 = iVar9;
      local_210 = iVar9;
      local_20c = iVar9;
    }
    else if (cVar4 == '\x04') {
      profile0_memset_zero();
      profile0_default_variant3_thunk();
      iwdg_feed_thunk();
      if (!bVar20) {
        _DAT_20004183 = CONCAT22(sVar19,uVar15);
        DAT_20004187 = uVar17;
      }
      crc_hw_reset();
      iVar9 = crc32_hw_calc(DAT_200033a0 + 1,0x285);
      *(short *)DAT_200033a0 = (short)iVar9;
      *(short *)((int)DAT_200033a0 + 2) = (short)((uint)iVar9 >> 0x10);
      memcpy(&DAT_200050a5,&DAT_2000417b,0x50e);
      memcpy(&DAT_20004b97,&DAT_2000417b,0x50e);
      memcpy(&DAT_20004689,&DAT_2000417b,0x50e);
      flash_erase_and_program_block(&DAT_0803b800,DAT_200033a0,0x287);
      flash_erase_and_program_block(&DAT_08038000,DAT_200033ac,0x287);
      iwdg_feed_thunk();
      flash_erase_and_program_block(&DAT_08039000,DAT_200033a8,0x287);
      flash_erase_and_program_block(&DAT_0803a800,DAT_200033a4,0x287);
      iwdg_feed_thunk();
      goto LAB_08014af0;
    }
    memcpy(g_fw_version_str,auStack_1b2,0x42);
    memcpy(g_motor_short_str,auStack_170,0x42);
    DAT_20000e8c = param_string_scan(g_fw_version_str,0x40);
    DAT_20000ece = param_string_scan(g_motor_short_str,0x40);
    if (0x3f < DAT_20000e4a - 1) {
      memcpy(g_hw_model_str,auStack_1f4,0x42);
      DAT_20000e4a = param_string_scan(g_hw_model_str,0x40);
    }
    if (0x3f < DAT_20000f10 - 1) {
      memcpy(g_customer_code_str,auStack_12e,0x42);
      DAT_20000f10 = param_string_scan(g_customer_code_str,0x40);
    }
    if (0x3f < DAT_20000f52 - 1) {
      memcpy(g_manufacturer_str,auStack_ec,0x42);
      DAT_20000f52 = param_string_scan(g_manufacturer_str,0x40);
    }
    if (0x3f < DAT_20000f94 - 1) {
      memcpy(g_sample_id_str,auStack_aa,0x42);
      DAT_20000f94 = param_string_scan(g_sample_id_str,0x40);
    }
    if (0x3f < DAT_20000fd6 - 1) {
      memcpy(g_brand_ebike_str,auStack_68,0x42);
      DAT_20000fd6 = param_string_scan(g_brand_ebike_str,0x40);
    }
    flash_erase_and_program_block(0x803a000,DAT_200033b0,0xe7);
  }
  if ((((*DAT_200033ac == iVar9) && (*DAT_200033a8 == local_20c)) && (*DAT_200033a4 == local_214))
     && (*DAT_200033a0 == local_210)) {
    param_apply_rodata_defaults_and_clamp();
    crc_hw_reset();
    iVar16 = crc32_hw_calc(DAT_200033a0 + 1,0x285);
    if (iVar16 != local_210) {
      *(short *)DAT_200033a0 = (short)iVar16;
      *(short *)((int)DAT_200033a0 + 2) = (short)((uint)iVar16 >> 0x10);
      flash_erase_and_program_block(&DAT_0803b800,DAT_200033a0,0x287);
      iwdg_feed_thunk();
    }
    crc_hw_reset();
    iVar16 = crc32_hw_calc(DAT_200033ac + 1,0x285);
    if (iVar16 != iVar9) {
      *(short *)DAT_200033ac = (short)iVar16;
      *(short *)((int)DAT_200033ac + 2) = (short)((uint)iVar16 >> 0x10);
      flash_erase_and_program_block(&DAT_08038000,DAT_200033ac,0x287);
      iwdg_feed_thunk();
    }
    crc_hw_reset();
    iVar16 = crc32_hw_calc(DAT_200033a8 + 1,0x285);
    if (iVar16 != local_20c) {
      *(short *)DAT_200033a8 = (short)iVar16;
      *(short *)((int)DAT_200033a8 + 2) = (short)((uint)iVar16 >> 0x10);
      flash_erase_and_program_block(&DAT_08039000,DAT_200033a8,0x287);
      iwdg_feed_thunk();
    }
    crc_hw_reset();
    iVar16 = crc32_hw_calc(DAT_200033a4 + 1,0x285);
    if (iVar16 != local_214) {
      *(short *)DAT_200033a4 = (short)iVar16;
      *(short *)((int)DAT_200033a4 + 2) = (short)((uint)iVar16 >> 0x10);
      goto LAB_08014f22;
    }
  }
  else {
    profile0_memset_zero();
    profile0_default_variant3_thunk();
    iwdg_feed_thunk();
    crc_hw_reset();
    uVar8 = crc32_hw_calc(DAT_200033a0 + 1,0x285);
    *(short *)DAT_200033a0 = (short)uVar8;
    *(short *)((int)DAT_200033a0 + 2) = (short)((uint)uVar8 >> 0x10);
    memcpy(&DAT_200050a5,&DAT_2000417b,0x50e);
    memcpy(&DAT_20004b97,&DAT_2000417b,0x50e);
    memcpy(&DAT_20004689,&DAT_2000417b,0x50e);
    flash_erase_and_program_block(&DAT_0803b800,DAT_200033a0,0x287);
    flash_erase_and_program_block(&DAT_08038000,DAT_200033ac,0x287);
    iwdg_feed_thunk();
    flash_erase_and_program_block(&DAT_08039000,DAT_200033a8,0x287);
LAB_08014f22:
    flash_erase_and_program_block(&DAT_0803a800,DAT_200033a4,0x287);
    iwdg_feed_thunk();
  }
  puVar11 = DAT_200033b4;
  if ((bVar20) || (_DAT_0803c000 != -1)) {
    *DAT_200033b4 = _DAT_0803c000;
    puVar11[1] = _DAT_0803c002;
    puVar11[2] = _DAT_0803c004;
    if ((DAT_20004185 == -1) || (0xffe < DAT_20004187)) {
      _DAT_20004183 = 0x1c009c4;
      DAT_20004187 = 0x8b6;
      goto LAB_08014f78;
    }
  }
  else {
LAB_08014f78:
    flash_erase_and_program_block(&DAT_0803c000,puVar11,3);
  }
  if ((_DAT_0803c800 == -1) || (0x3f < _DAT_0803c840 - 1)) {
    flash_erase_and_program_block(&DAT_0803c800,DAT_200033b8,0x21);
  }
  else {
    crc_hw_reset();
    iVar9 = crc32_hw_calc(DAT_200033b8,0x21);
    iVar16 = DAT_200033b8;
    uVar17 = DAT_20000f94;
    iVar10 = 0;
    do {
      *(undefined2 *)(iVar16 + iVar10) = *(undefined2 *)(&DAT_0803c800 + iVar10);
      iVar10 = iVar10 + 2;
    } while (iVar10 != 0x42);
    crc_hw_reset();
    iVar16 = crc32_hw_calc(DAT_200033b8,0x21);
    if ((iVar9 != iVar16) || (uVar17 != DAT_20000f94)) {
      flash_erase_and_program_block(0x803a000,DAT_200033b0,0xe7);
    }
  }
  memcpy(&DAT_200055b3,&DAT_2000417b,0x50e);
  iVar16 = DAT_200033bc;
  if (_DAT_0803d800 == -1) {
    boot_config_block_init();
  }
  else {
    iVar9 = 0;
    do {
      *(undefined2 *)(iVar16 + iVar9) = *(undefined2 *)(&DAT_0803d800 + iVar9);
      iVar9 = iVar9 + 2;
    } while (iVar9 != 10);
  }
  if (_DAT_08009800 != -1) {
    *(undefined1 *)(DAT_200033c4 + 0xd) = 0x2e;
    iVar16 = 0;
    do {
      puVar2 = (undefined1 *)(iVar16 + 0x8009801);
      iVar9 = DAT_200033c4 + iVar16;
      iVar16 = iVar16 + 1;
      *(undefined1 *)(iVar9 + 0xe) = *puVar2;
    } while (iVar16 != 3);
    DAT_20000d62 = CONCAT11(*(undefined1 *)(DAT_200033c4 + 0xe),*(undefined1 *)(DAT_200033c4 + 0x10)
                           );
  }
  sub_0801628a();
  psVar6 = DAT_200033c0;
  iVar16 = 0;
  do {
    *(undefined2 *)((int)psVar6 + iVar16) = *(undefined2 *)(iVar16 + 0x8039800);
    iVar16 = iVar16 + 2;
  } while (iVar16 != 0x102);
  if (*psVar6 == -1) {
    *psVar6 = 0;
  }
  puVar18 = DAT_200033d4;
  uVar12 = (uint)_DAT_0803e800;
  *DAT_200033d4 = _DAT_0803e800;
  uVar14 = (uint)_DAT_0803e802;
  puVar18[1] = _DAT_0803e802;
  puVar18[2] = _DAT_0803e804;
  if ((uVar12 == 0xffff) || (uVar14 != uVar12 * 0x2000)) {
    puVar18[0] = 0;
    puVar18[1] = 0;
    puVar18[2] = 0;
    flash_unlock();
    flash_program_halfword(&DAT_0803e800,0);
    flash_program_halfword(&DAT_0803e802,0);
    flash_program_halfword(&DAT_0803e804,0);
    flash_lock();
  }
  puVar7 = DAT_200033cc;
  *(undefined2 *)DAT_200033cc = _DAT_0803d000;
  uVar12 = (uint)_DAT_0803d002;
  *(ushort *)((int)puVar7 + 2) = _DAT_0803d002;
  *(undefined2 *)(puVar7 + 1) = _DAT_0803d004;
  if (0xce4 < uVar12 - 0xce4) {
    *puVar7 = 0x10000002;
    *(undefined2 *)(puVar7 + 1) = 0x1000;
    flash_erase_and_program_block(&DAT_0803d000,puVar7,3);
  }
  iVar16 = DAT_200033c8;
  if (_DAT_0803e000 != -1) {
    iVar9 = 0;
    do {
      *(undefined2 *)(iVar16 + iVar9) = *(undefined2 *)(&DAT_0803e000 + iVar9);
      iVar9 = iVar9 + 2;
    } while (iVar9 != 0x200);
    if (((uint)DAT_20000d5c[1] + (uint)*DAT_20000d5c != 0xdddd) &&
       ((uint)DAT_20000d5c[1] + (uint)*DAT_20000d5c != 0xbbbb)) goto LAB_080150fa;
  }
  eeprom_flag_clear();
LAB_080150fa:
  if (((((_DAT_20008c58 & 0xffff) == 0xffff) || ((short)DAT_20008c5a == -1)) ||
      ((ram0x20008c5c & 0xffff) == 0xffff)) ||
     (((DAT_20008c5e == 0 || ((ram0x20008c5c & 0xffff) == 0)) ||
      (((short)DAT_20008c5a == 0 || (((_DAT_20008c58 & 0xffff) == 0 || (DAT_20008c5e == -1)))))))) {
    _DAT_20008c58 = 0x8000800;
    ram0x20008c5c = 0x5480800;
  }
  *(short *)(DAT_200033c8 + 0x10) = *(short *)(DAT_200033c8 + 0x10) + 1;
  DAT_20003408 = 0xff;
  DAT_20000dc0 = &DAT_20003408;
  return;
}



/* =========================================================================
 * 0x08015294  flash_param_service_state_machine  [flash_crc]
 * size=1980 bytes
 * ========================================================================= */

/* Flash save/erase service state machine (cmd 0x20000A2E) [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void flash_param_service_state_machine(void)

{
  undefined2 uVar1;
  byte *pbVar2;
  ushort *puVar3;
  undefined1 *puVar4;
  ushort uVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  byte bVar9;
  ushort uVar10;
  uint uVar11;
  short sVar12;
  int iVar13;
  uint uVar14;
  
  puVar4 = DAT_200033fc;
  puVar3 = DAT_200033d4;
  iVar7 = DAT_2000339c;
  pbVar2 = g_bss_20003398;
  bVar9 = *g_bss_20003398;
  switch(bVar9) {
  case 1:
  case 2:
    if (DAT_200033eb == '\x03') {
      uVar14 = (uint)DAT_200033f4;
      uVar11 = (uint)DAT_200033d8;
      iVar13 = (DAT_200033f6 >> 2) - uVar14;
      uVar10 = DAT_200033f6 >> 2;
      if (iVar13 < 0x3d) {
        if (0 < iVar13) {
          uVar6 = 0;
          bVar9 = 0;
          do {
            iVar8 = uVar6 + uVar14;
            bVar9 = bVar9 + 1;
            uVar6 = (uint)bVar9;
            *(undefined4 *)(iVar7 + iVar8 * 4) =
                 *(undefined4 *)(puVar4 + iVar8 * 4 + uVar11 * 0x800 + -0x800);
          } while ((int)uVar6 < iVar13);
        }
      }
      else {
        iVar7 = DAT_2000339c + uVar14 * 4;
        iVar13 = 0;
        do {
          *(undefined4 *)(iVar7 + iVar13) =
               *(undefined4 *)(puVar4 + iVar13 + uVar14 * 4 + uVar11 * 0x800 + -0x800);
          iVar13 = iVar13 + 4;
        } while (iVar13 != 0xf0);
        if ((ushort)(DAT_200033f4 + 0x3c) != uVar10) {
          DAT_200033f4 = DAT_200033f4 + 0x3c;
          DAT_20003408 = 0;
          return;
        }
      }
      DAT_20003408 = -1;
      DAT_200033eb = '\0';
      *pbVar2 = 0;
      DAT_200033f4 = 0;
    }
    else if ((DAT_200033eb == '\0') && (bVar9 == 2)) {
      DAT_200033d8 = *DAT_20000a68;
      if (DAT_200033d8 - 1 < 0x18) {
        DAT_200033eb = 3;
        DAT_200033f6 = 0x800;
        DAT_200033fc = (undefined1 *)0x803f000;
        DAT_20003408 = 0;
        return;
      }
      goto LAB_08015a48;
    }
    goto switchD_080152d2_caseD_3;
  case 3:
  case 4:
  case 5:
  case 6:
  case 7:
  case 0xd:
  case 0xe:
  case 0xf:
  case 0x10:
  case 0x11:
  case 0x12:
  case 0x13:
    break;
  case 8:
  case 9:
  case 10:
  case 0xb:
    profile0_default_writer(bVar9 - 8);
    *DAT_2000340c = 3;
    DAT_20003408 = 0;
    return;
  case 0xc:
    flash_param_rewrite_0c();
    goto switchD_080152d2_caseD_3;
  default:
    goto switchD_080152b0_default;
  }
  switch(DAT_200033eb) {
  case '\0':
    switch(bVar9) {
    case 3:
      DAT_200033fc = &DAT_0803b800;
      DAT_20003400 = DAT_200033a0;
      goto LAB_080159b6;
    case 4:
      DAT_200033f6 = 0xe7;
      DAT_200033fc = (undefined1 *)0x803a000;
      DAT_20003400 = DAT_200033b0;
      break;
    case 5:
      DAT_200033fc = &DAT_0803e000;
      DAT_20003400 = DAT_200033c8;
      DAT_200033f6 = 0x100;
      break;
    case 6:
      DAT_200033fc = &DAT_0803d000;
      DAT_20003400 = DAT_200033cc;
      DAT_200033f6 = 3;
      break;
    case 7:
      uVar11 = (uint)_DAT_0803e800;
      *DAT_200033d4 = _DAT_0803e800;
      uVar14 = (uint)_DAT_0803e802;
      puVar3[1] = _DAT_0803e802;
      if (uVar14 == uVar11 * 0x2000) {
        DAT_200033f6 = 0x1000;
        DAT_200033fc = (undefined1 *)(uVar11 * 0x2000 + 0x803f000);
        DAT_20003400 = DAT_200033d0;
        break;
      }
      DAT_20003408 = '\x02';
    default:
      goto switchD_080152fa_caseD_8;
    case 0xd:
      DAT_200033fc = &DAT_08038000;
      DAT_20003400 = DAT_200033ac;
      goto LAB_080159b6;
    case 0xe:
      DAT_200033fc = &DAT_08039000;
      DAT_20003400 = DAT_200033a8;
      goto LAB_080159b6;
    case 0xf:
      DAT_200033fc = &DAT_0803a800;
      DAT_20003400 = DAT_200033a4;
LAB_080159b6:
      DAT_200033f6 = 0x287;
      DAT_200033eb = '\x01';
      goto LAB_08015a0e;
    case 0x10:
      DAT_200033eb = '\x05';
      DAT_200033f6 = 5;
      DAT_200033fc = &DAT_0803d800;
      DAT_20003400 = DAT_200033bc;
      goto LAB_08015a0e;
    case 0x11:
      DAT_200033f6 = 3;
      DAT_200033fc = &DAT_0803c000;
      DAT_20003400 = DAT_200033b4;
      break;
    case 0x12:
      DAT_200033f6 = 0x81;
      DAT_200033fc = (undefined1 *)0x8039800;
      DAT_20003400 = DAT_200033c0;
      break;
    case 0x13:
      DAT_200033f6 = 0x21;
      DAT_200033fc = &DAT_0803c800;
      DAT_20003400 = DAT_200033b8;
    }
    DAT_200033eb = '\x05';
LAB_08015a0e:
    DAT_20003408 = '\0';
switchD_080152fa_caseD_8:
    DAT_200033f4 = 0;
    break;
  case '\x01':
    DAT_200033f0 = 0;
    DAT_200033e4 = 0;
    crc_hw_reset();
    DAT_200033eb = 2;
    DAT_20003408 = 0;
    return;
  case '\x02':
    uVar10 = DAT_200033f6 - 2;
    uVar11 = (uint)uVar10;
    iVar7 = (int)DAT_20003400 + (DAT_200033f0 & 0x7ffffffe) * 2 + 4;
    if ((int)(uVar11 - DAT_200033f0) < 0x1f) {
      DAT_200033e4 = crc32_hw_calc(iVar7);
    }
    else {
      DAT_200033e4 = crc32_hw_calc(iVar7,0x1e);
      uVar10 = DAT_200033f0 + 0x1e;
      uVar11 = (uint)uVar10;
    }
    DAT_200033f0 = uVar10;
    if (DAT_200033f6 - 2 == uVar11) {
      *DAT_20003400 = DAT_200033e4;
      DAT_200033eb = 5;
      DAT_20003408 = 0;
      return;
    }
    break;
  case '\x05':
    iVar7 = flash_erase_page_start(DAT_200033fc + (uint)DAT_200033f4 * 0x800);
    if (iVar7 == 0) {
      DAT_200033eb = 6;
      DAT_20003408 = 0;
      return;
    }
    goto LAB_08015a48;
  case '\x06':
    iVar7 = flash_erase_wait_step();
    DAT_200033e0 = (undefined1)iVar7;
    if (iVar7 != 6) {
      if (iVar7 != 0) {
        DAT_20003408 = 0;
        return;
      }
      uVar11 = (uint)*g_bss_20003398;
      if (uVar11 < 0x14) {
        if ((1 << uVar11 & 0xfe078U) != 0) {
          DAT_200033eb = 7;
          DAT_20003408 = 0;
          return;
        }
        if (uVar11 == 7) {
          if ((ushort)(DAT_200033f4 + 1) < 4) {
            DAT_200033eb = 5;
            DAT_200033f4 = DAT_200033f4 + 1;
            DAT_20003408 = 0;
            return;
          }
          DAT_200033eb = 7;
          DAT_200033f4 = 0;
          DAT_20003408 = 0;
          return;
        }
      }
      break;
    }
    goto LAB_08015a48;
  case '\a':
    DAT_200033f2 = 0;
    flash_unlock();
    puVar4 = DAT_200033fc;
    uVar11 = (uint)DAT_200033f2;
    uVar1 = *(undefined2 *)(DAT_20003400 + uVar11 * 2);
    iVar7 = flash_get_status();
    if (iVar7 == 4) {
      _DAT_40022010 = _DAT_40022010 | 1;
      *(undefined2 *)(puVar4 + uVar11 * 2) = uVar1;
      DAT_200033e0 = 4;
      DAT_200033e8 = 0;
      DAT_200033eb = 8;
      DAT_20003408 = 0;
      return;
    }
    DAT_200033e0 = (undefined1)iVar7;
    if (iVar7 == 1) goto LAB_080158ae;
    if (iVar7 == 2) goto LAB_080156a0;
    goto LAB_080158ca;
  case '\b':
    iVar7 = flash_get_status();
    puVar4 = DAT_200033fc;
    puVar3 = DAT_200033d4;
    if (iVar7 != 4) {
      DAT_200033e0 = (undefined1)iVar7;
      if (iVar7 == 2) {
        flash_clear_flag(4);
        DAT_200033eb = 5;
        DAT_200033f2 = 0;
        DAT_20003408 = 0;
        return;
      }
      goto LAB_080158ae;
    }
    _DAT_40022010 = _DAT_40022010 & 0x1ffe;
    uVar11 = (uint)DAT_200033f2;
    DAT_200033e0 = 4;
    if ((int)uVar11 < (int)(DAT_200033f6 - 1)) {
      sVar12 = *(short *)((int)DAT_20003400 + uVar11 * 2);
      if (sVar12 == *(short *)(DAT_200033fc + uVar11 * 2)) {
        DAT_200033f2 = DAT_200033f2 + 1;
        uVar11 = (uint)DAT_200033f2;
        sVar12 = *(short *)((int)DAT_20003400 + uVar11 * 2);
        DAT_200033e8 = 0;
LAB_08015834:
        DAT_20003408 = '\0';
        iVar7 = flash_get_status();
        if (iVar7 == 4) {
          _DAT_40022010 = _DAT_40022010 | 1;
          *(short *)(puVar4 + uVar11 * 2) = sVar12;
          DAT_200033e0 = 4;
          DAT_200033e8 = 0;
          DAT_20003408 = 0;
          return;
        }
        DAT_200033e0 = (undefined1)iVar7;
        if (iVar7 == 2) {
LAB_080156a0:
          flash_clear_flag(2);
          DAT_200033eb = 5;
          DAT_20003408 = 0;
          return;
        }
        if (iVar7 != 1) {
          DAT_200033e8 = 0;
          DAT_20003408 = 0;
          return;
        }
        goto LAB_080158ae;
      }
      if (DAT_200033e8 < 3) {
        DAT_200033e8 = DAT_200033e8 + 1;
        goto LAB_08015834;
      }
      goto LAB_080158c0;
    }
    switch(*g_bss_20003398) {
    case 3:
    case 0xd:
    case 0xe:
    case 0xf:
      DAT_200033f6 = DAT_200033f6 >> 1;
      DAT_200033eb = '\r';
      goto LAB_08015a2c;
    case 7:
      uVar10 = *DAT_200033d4;
      *DAT_200033d4 = uVar10 + 1;
      if ((ushort)(uVar10 + 1) < 6) {
        puVar3[1] = puVar3[1] + 0x2000;
      }
      else {
        puVar3[0] = 0;
        puVar3[1] = 0;
      }
      uVar10 = puVar3[2];
      uVar5 = uVar10;
      if (uVar10 < 0x18) {
        uVar5 = uVar10 + 4;
      }
      if (uVar10 < 0x18) {
        puVar3[2] = uVar5;
      }
      DAT_200033eb = '\t';
LAB_08015a2c:
      DAT_20003408 = '\0';
      break;
    case 0x11:
      DAT_20000d3f = 0xaa;
    case 4:
    case 5:
    case 6:
    case 0x10:
    case 0x12:
    case 0x13:
      DAT_200033f6 = DAT_200033f6 >> 1;
      DAT_200033eb = '\0';
      DAT_20003408 = -1;
    }
LAB_08015a3e:
    DAT_200033f2 = 0;
    DAT_200033e9 = 1;
    flash_lock();
    break;
  case '\t':
    iVar7 = flash_erase_page_start(&DAT_0803e800);
    DAT_200033e0 = (undefined1)iVar7;
    if (iVar7 == 0) {
      DAT_200033eb = 10;
      DAT_20003408 = 0;
      return;
    }
    goto LAB_08015610;
  case '\n':
    iVar7 = flash_erase_wait_step();
    DAT_200033e0 = (undefined1)iVar7;
    if (iVar7 != 6) {
      if (iVar7 == 0) {
        DAT_200033eb = 0xb;
        DAT_20003408 = 0;
        return;
      }
      DAT_20003408 = 0;
      return;
    }
LAB_08015610:
    DAT_200033eb = '\0';
    goto LAB_08015a48;
  case '\v':
    DAT_200033f2 = 0;
    flash_unlock();
    uVar11 = (uint)DAT_200033f2;
    uVar10 = DAT_200033d4[uVar11];
    iVar7 = flash_get_status();
    if (iVar7 == 4) {
      _DAT_40022010 = _DAT_40022010 | 1;
      *(ushort *)(&DAT_0803e800 + uVar11 * 2) = uVar10;
      DAT_200033e8 = 0;
      DAT_200033eb = 0xc;
      DAT_20003408 = 0;
      return;
    }
LAB_080158ae:
    if (DAT_200033e8 < 3) {
      DAT_200033e8 = DAT_200033e8 + 1;
      DAT_20003408 = 0;
      return;
    }
LAB_080158c0:
    flash_lock();
    DAT_200033e8 = 0;
LAB_080158ca:
    DAT_200033eb = '\0';
    goto LAB_08015a48;
  case '\f':
    iVar7 = flash_get_status();
    if (iVar7 == 0) goto LAB_080158ae;
    if (iVar7 == 4) {
      _DAT_40022010 = _DAT_40022010 & 0x1ffe;
    }
    uVar11 = (uint)DAT_200033f2;
    if (uVar11 < 2) {
      if (DAT_200033d4[uVar11] == *(ushort *)(&DAT_0803e800 + uVar11 * 2)) {
        uVar11 = uVar11 + 1;
        DAT_200033f2 = (ushort)uVar11;
        DAT_200033e8 = 0;
      }
      else if (DAT_200033e8 < 3) {
        DAT_200033e8 = DAT_200033e8 + 1;
        DAT_20003408 = '\0';
      }
      else {
        flash_lock();
        DAT_200033e8 = 0;
        DAT_200033eb = '\0';
        uVar11 = (uint)DAT_200033f2;
        DAT_20003408 = '\a';
      }
      uVar10 = DAT_200033d4[uVar11];
      iVar7 = flash_get_status();
      if (iVar7 == 4) {
        _DAT_40022010 = _DAT_40022010 | 1;
        *(ushort *)(&DAT_0803e800 + uVar11 * 2) = uVar10;
        DAT_200033e8 = 0;
        DAT_20003408 = 0;
        return;
      }
      goto LAB_080158ae;
    }
    DAT_200033eb = '\0';
    DAT_20003408 = -1;
    goto LAB_08015a3e;
  case '\r':
    uVar11 = (uint)DAT_200033f2;
    uVar14 = (uint)DAT_200033f6;
    DAT_200033ec = 0;
    if ((int)(~uVar11 + uVar14) < 0x3c) {
      iVar7 = (uVar14 - 1) - uVar11;
      if (0 < iVar7) {
        uVar6 = 0;
        DAT_200033ec = 0;
        do {
          iVar13 = uVar6 + uVar11;
          DAT_200033ec = DAT_200033ec + 1;
          uVar6 = (uint)DAT_200033ec;
          if (DAT_20003400[iVar13] != *(int *)(DAT_200033fc + iVar13 * 4)) {
            DAT_200033eb = '\0';
            DAT_20003408 = '\b';
          }
        } while ((int)uVar6 < iVar7);
      }
      DAT_200033f2 = (ushort)(uVar14 - 1);
    }
    else {
      iVar7 = 0;
      do {
        iVar13 = iVar7 + uVar11 * 4;
        iVar8 = iVar7 + uVar11 * 4;
        iVar7 = iVar7 + 4;
        if (*(int *)((int)DAT_20003400 + iVar13) != *(int *)(DAT_200033fc + iVar8)) {
          DAT_200033eb = '\0';
          DAT_20003408 = '\b';
        }
      } while (iVar7 != 0xf0);
      DAT_200033f2 = DAT_200033f2 + 0x3c;
      DAT_200033ec = 0x3c;
    }
    if ((uint)DAT_200033f2 == uVar14 - 1) {
      DAT_200033f2 = 0;
      if (DAT_200033e9 < 2) {
        DAT_200033e9 = DAT_200033e9 + 1;
      }
      else {
        DAT_200033e9 = 0;
        DAT_200033eb = '\0';
        DAT_20003408 = -1;
        DAT_20004162 = 0xaa;
        if (*g_bss_20003398 != 3) goto LAB_08015a48;
        memcpy(&DAT_200055b3,&DAT_2000417b,0x50e);
        DAT_20000d3f = 0xaa;
      }
    }
  }
switchD_080152d2_caseD_3:
  if (DAT_20003408 != '\0') {
LAB_08015a48:
    *DAT_2000340c = 0;
    DAT_20003408 = -1;
  }
switchD_080152b0_default:
  return;
}



/* =========================================================================
 * 0x08015E1C  flash_erase_and_program_block  [flash_crc]
 * size=56 bytes
 * ========================================================================= */

/* Erase page then program N halfwords [high] */

void flash_erase_and_program_block(int param_1,undefined2 *param_2,int param_3)

{
  int iVar1;
  bool bVar2;
  
  flash_unlock();
  flash_erase_page(param_1);
  if (param_3 != 0) {
    param_3 = param_3 + -1;
    do {
      iVar1 = flash_program_halfword(param_1,*param_2);
      if (iVar1 != 4) break;
      param_1 = param_1 + 2;
      bVar2 = param_3 != 0;
      param_3 = param_3 + -1;
      param_2 = param_2 + 1;
    } while (bVar2);
  }
  flash_lock();
  return;
}



/* =========================================================================
 * 0x0801F240  bootloader_flash_program  [flash_crc]
 * size=82 bytes
 * ========================================================================= */

/* Erases and programs 0x800 bytes at 0x08003000; the caller does the bootloader jump [high] */

void bootloader_flash_program(void)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  iVar1 = DAT_200033dc;
  *(undefined4 *)(DAT_200033dc + 4) = 0x33cccc33;
  *(undefined4 *)(iVar1 + 0x1e) = 0x33cccc33;
  uVar3 = 0;
  uVar4 = 0;
  if (DAT_20004161 == '\x01') {
    uVar4 = 0x9955;
    uVar3 = 0x5599;
  }
  *(undefined2 *)(iVar1 + 10) = uVar3;
  iVar2 = DAT_200033dc;
  *(undefined2 *)(iVar1 + 8) = uVar4;
  flash_erase_and_program_block(0x8003000,iVar2,0x400);
  return;
}



/* =========================================================================
 * 0x0801FB60  profile2_default_writer  [flash_crc]
 * size=2208 bytes
 * ========================================================================= */

/* MISFILED: writes factory defaults to profile2 RAM 0x20004B97 [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void profile2_default_writer(int param_1)

{
  char *pcVar1;
  int iVar2;
  
  if (param_1 != 3) {
    if (param_1 == 2) goto LAB_0801fdd6;
    if (param_1 != 1) {
      return;
    }
  }
  DAT_20004bf9 = 0x9c4;
  DAT_20004bfb = 0x8080808;
  DAT_20004bff = 0x8080808;
  DAT_20004c1a = 0x8080808;
  DAT_20004c1e = 0x8080808;
  DAT_20004c22 = 0x32000008;
  DAT_20004c26 = 0x5050404;
  DAT_20004c2a = 0x8070606;
  DAT_20004c2e = 8;
  DAT_20004c33 = 0x8c0064;
  DAT_20004c37 = 0xc800aa;
  DAT_20004c3b = 0x15400f0;
  DAT_20004c3f = 0x1f40154;
  DAT_20004c43 = 0x1432;
  DAT_20004c4b = 0x4000000;
  DAT_20004c4f = 0xf0f0f0f;
  DAT_20004c53 = 0x80a0a0f;
  DAT_20004c57 = 6;
  DAT_20004c58 = 0x5010002;
  DAT_20004c5c = 0x96001f4;
  DAT_20004c60 = 0x9600960;
  _DAT_20004c64 = 0x3c0e3000;
  DAT_20004c68 = 0xb3b0a028;
  DAT_20004c6c = 15000;
  DAT_20004c6e = 0x51905;
  DAT_20004c72 = 0x2480000;
  DAT_20004c76 = 0x2a050100;
  DAT_20004c7a = 2;
  DAT_20004c7b = 0x15640e74;
  DAT_20004c7f = 0x11300a9;
  DAT_20004c83 = 0x60047;
  DAT_20004c87 = 0x1240c;
  DAT_20004b9f = 0x1c009c4;
  DAT_20004c8b = 0x140f0000;
  DAT_20004ba3 = 0x8b6;
  DAT_20004c03 = 0x1000108;
  DAT_20004bf5 = 0x6464;
  DAT_20004c07 = 0xc000000;
  DAT_20004c13 = 0x6464;
  DAT_20004c8f = 0x3c3c281e;
  DAT_20004be5 = 0x64646464;
  DAT_20004be9 = 0x64646464;
  DAT_20004bed = 0x64646464;
  DAT_20004bf1 = 0x64646464;
  DAT_20004c0f = 0x64646464;
  DAT_20004c15 = 100;
  iVar2 = 0;
  DAT_20004c97 = 0x64646464;
  DAT_20004c9b = 0x64646464;
  DAT_20004ca4 = '0';
  DAT_20004c0b = 0x64640105;
  DAT_20004c16 = 0;
  DAT_20004c2f = 0x3c001e;
  DAT_20004c47 = 0;
  DAT_20004c93 = 0x64645046;
  DAT_20004c9f = 0;
  DAT_20004ca3 = 0;
  do {
    pcVar1 = &DAT_20004c66 + iVar2;
    iVar2 = iVar2 + 1;
    DAT_20004ca4 = DAT_20004ca4 + *pcVar1;
  } while (iVar2 != 0x3e);
  DAT_20004cc9 = 4;
  DAT_20004cd9 = 0x82050000;
  iVar2 = 0;
  DAT_20004cdd = 0x56e6496;
  DAT_20004ce4 = '\0';
  _DAT_20004ca5 = 0;
  DAT_20004ca9 = 0;
  DAT_20004cad = 0;
  DAT_20004cb1 = 0;
  DAT_20004cb5 = 0;
  DAT_20004cb9 = 0;
  DAT_20004cbd = 0;
  DAT_20004cc1 = 0;
  DAT_20004cc5 = 0;
  DAT_20004ccd = 0;
  DAT_20004cd1 = 0;
  DAT_20004cd5 = 0;
  DAT_20004ce1 = 0;
  DAT_20004ce3 = 0;
  do {
    pcVar1 = &DAT_20004ca6 + iVar2;
    iVar2 = iVar2 + 1;
    DAT_20004ce4 = DAT_20004ce4 + *pcVar1;
  } while (iVar2 != 0x3e);
  if (param_1 != 3) {
    return;
  }
LAB_0801fdd6:
  DAT_20004d07 = 0x3c001e;
  DAT_20004d0b = 0xfa0000;
  DAT_20004d0f = 0x3c01f4;
  DAT_20004d13 = 900;
  DAT_20004d25 = 0x3c0001;
  DAT_20004d29 = 0x640032;
  DAT_20004d2d = 0x640055;
  uRam20004d31 = 0x820064;
  uRam20004d35 = 0xffff0000;
  _DAT_20004b9b = 0x10100;
  uRam20004d3d = 0x280000;
  uRam20004d49 = 300;
  uRam20004d69 = 300;
  uRam20004ce9 = 0x80001f4;
  uRam20004d4d = 0x5000a;
  uRam20004d6d = 0x600040;
  uRam20004ced = 0xf00000c8;
  uRam20004d51 = 0x640000;
  uRam20004d71 = 1000;
  uRam20004cf1 = 0x1000;
  uRam20004cfb = 0x20002;
  uRam20004d55 = 0x2ee000a;
  uRam20004d75 = 0x1d4c0001;
  uRam20004d03 = 100;
  uRam20004d7d = 100;
  uRam20004d59 = 0xc800334;
  uRam20004d79 = 0x204b0;
  uRam20004d81 = 0xa5a0a5a;
  uRam20004d5d = 0x19000a;
  uRam20004d8d = 0x9600c8;
  uRam20004d85 = 0x100400;
  uRam20004d91 = 0xc80000;
  uRam20004d61 = 0x1400fa;
  uRam20004d89 = 0x500100;
  uRam20004d9d = 0xa0032;
  uRam20004da1 = 0x500100;
  uRam20004ce5 = 0xa000a;
  uRam20004cf7 = 0;
  uRam20004cf3 = 0;
  uRam20004cff = 0;
  uRam20004d21 = 0;
  uRam20004d1d = 0;
  uRam20004d19 = 0;
  uRam20004d15 = 0;
  uRam20004d39 = 0;
  uRam20004d41 = 500;
  uRam20004d45 = 0;
  uRam20004d65 = 0xc80064;
  uRam20004d95 = 0x10000;
  uRam20004d99 = 0;
  __aeabi_memclr(0x20004da5,0x1a);
  uRam20004dbf = 0x1e000a;
  uRam20004dc3 = 0x60014;
  uRam20004dc7 = 0x50064;
  uRam20004dcb = 0x19;
  uRam20004dd5 = 0x3e80000;
  uRam20004de1 = 0x10352;
  uRam20004de5 = 0x1900001;
  uRam20004de9 = 600;
  uRam20004dcd = 0;
  uRam20004dd1 = 0;
  uRam20004ddd = 0;
  uRam20004dd9 = 0;
  __aeabi_memclr(0x20004deb,0x2e);
  uRam20004e19 = 0x18380640;
  uRam20004e2d = 0x19210000;
  uRam20004e31 = 0x1921000c;
  uRam20004e35 = 0xc;
  uRam20004e39 = 0x10001;
  uRam20004e3d = 0x10001;
  uRam20004e65 = 0x10001;
  uRam20004e6d = 0xa3;
  uRam20004e71 = 0xd2000;
  uRam20004e79 = 0x200000;
  uRam20004e7d = 0xc80005;
  uRam20004e81 = 0x4b0096;
  uRam20004e85 = 0x440a31;
  uRam20004e89 = 0x10960333;
  uRam20004e8d = 0x3330044;
  uRam20004e95 = 0x2eb80001;
  uRam20004e99 = 0x12e14;
  uRam20004e41 = 0x14630000;
  uRam20004ea3 = 0x1e0000;
  uRam20004e45 = 0x89;
  uRam20004ea7 = 0xc8001e;
  uRam20004e49 = 0x212c8000;
  uRam20004eab = 3000;
  uRam20004e4d = 0x1ed0089;
  uRam20004eb3 = 0xa310f5c;
  uRam20004e51 = 0x7fff;
  uRam20004e55 = 0x20000000;
  uRam20004eb7 = 0x1e0044;
  uRam20004e59 = 0x2000;
  uRam20004ebb = 0x220518;
  uRam20004e5d = 0x3d700000;
  uRam20004e61 = 0x2000200;
  uRam20004ecd = 0xc141b;
  uRam20004ed1 = 0xc141b;
  uRam20004ed5 = 0xc141b;
  uRam20004e21 = 0;
  uRam20004e1d = 0;
  uRam20004e25 = 0xa000a;
  uRam20004e29 = 0xa000a;
  uRam20004e69 = 0;
  uRam20004e75 = 0;
  uRam20004e91 = 0;
  uRam20004eaf = 0x10000;
  uRam20004ebf = 500;
  uRam20004ec9 = 0;
  uRam20004ec5 = 0;
  uRam20004ec1 = 0;
  __aeabi_memclr(0x20004ed9,0x4c);
  uRam20004f75 = 0xb0000;
  uRam20004f25 = 0x190000f;
  uRam20004f7d = 0xa90087;
  uRam20004f29 = 0xa00a5;
  uRam20004f81 = 0xdc00aa;
  uRam20004f2d = 0xa0001;
  uRam20004f85 = 0x12200e6;
  uRam20004f31 = 0x19000e;
  uRam20004f89 = 0xa50136;
  uRam20004f35 = 0xa0064;
  uRam20004f8d = 0x140019;
  uRam20004f39 = 0x37f001e;
  uRam20004f65 = 0x60004;
  uRam20004ff9 = 0x60004;
  uRam20004f91 = 0x120001;
  uRam20004f3d = 0x14006d;
  uRam20004ffd = 0xbb8002f;
  uRam20004f95 = 0x9000f;
  uRam20004f41 = 0x1b120000;
  uRam20005001 = 0x16c0028;
  uRam20004f99 = 0xf0032;
  uRam2000500f = 2;
  uRam20004f45 = 0x9028f;
  uRam20004fa1 = 0x140000;
  uRam20005017 = 0x20003;
  uRam20004f49 = 0x3391b12;
  uRam20004fa5 = 0x70002;
  uRam2000501b = 0xc1333;
  uRam20004f4d = 0x294014a;
  uRam20004fa9 = 0x50002;
  uRam2000501f = 200;
  uRam20004fad = 0x10;
  uRam20005023 = 0x1f40000;
  uRam20004f51 = 0xce401f2;
  uRam20004fbf = 0x12c0001;
  uRam20005027 = 0x35202bc;
  uRam20004f55 = 0x76c07dd;
  uRam20004fc3 = 0xfa;
  uRam2000502b = 0x2ee03e80;
  uRam20004f59 = 0x102bc;
  uRam20004fd5 = 0x640042;
  uRam2000502f = 8000;
  uRam20004fd9 = 0x1900000;
  uRam20004f61 = 0x3c0078;
  uRam20005037 = 0xc801f4;
  uRam20004fdd = 0x1e0003;
  uRam20004f69 = 0x30002;
  uRam2000503f = 0x30001;
  uRam20004fe5 = 0xfdc0040;
  uRam20005043 = 0x30003;
  uRam20004f6d = 0x50001;
  uRam20004fe9 = 0x800000;
  uRam20004f71 = 1;
  uRam20004fb1 = 1;
  uRam20004fed = 0xfdc;
  uRam20005055 = 0x1270003;
  uRam20005069 = 1;
  uRam20005059 = 0xb4;
  uRam20004ff1 = 0xa0405;
  uRam20005065 = 0x14c;
  uRam2000506d = 0x190001;
  uRam20004f5d = 0x10000;
  uRam20004f79 = 0;
  uRam20004f9d = 0;
  uRam20004fbb = 0;
  uRam20004fb7 = 0;
  uRam20004fb3 = 0;
  uRam20004fc5 = 0;
  uRam20004fc9 = 0;
  uRam20004fcd = 0;
  uRam20004fd1 = 0;
  uRam20004fe1 = 0;
  uRam20004ff5 = 0x40000;
  uRam2000500d = 0;
  uRam20005009 = 0;
  uRam20005005 = 0;
  uRam20005013 = 0x10000;
  uRam20005033 = 0;
  uRam2000503b = 0;
  uRam20005053 = 0;
  uRam2000504f = 0;
  uRam2000504b = 0;
  uRam20005047 = 0;
  uRam20005063 = 0;
  uRam2000505f = 0;
  uRam2000505b = 0;
  __aeabi_memclr(0x20005071,0x34);
  return;
}



/* =========================================================================
 * 0x08020400  profile0_default_variant3_thunk  [flash_crc]
 * size=6 bytes
 * ========================================================================= */

/* Calls profile0_default_writer(3); does not touch profile 3 [high] */

void profile0_default_variant3_thunk(void)

{
  profile0_default_writer(3);
  return;
}



/* =========================================================================
 * 0x08020406  boot_config_block_init  [flash_crc]
 * size=36 bytes
 * ========================================================================= */

/* Inits boot config block constants [low] */

void boot_config_block_init(void)

{
  DAT_200062c1 = 0;
  DAT_200062c5 = 0x3020604;
  DAT_200062c9 = 0x501;
  return;
}



/* =========================================================================
 * 0x0802042C  profile1_default_writer  [flash_crc]
 * size=2208 bytes
 * ========================================================================= */

/* MISFILED: writes factory defaults to profile1 RAM 0x20004689 [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void profile1_default_writer(int param_1)

{
  int iVar1;
  int iVar2;
  
  if (param_1 != 3) {
    if (param_1 == 2) goto LAB_080206a2;
    if (param_1 != 1) {
      return;
    }
  }
  DAT_200046eb = 0x9c4;
  DAT_200046ed = 0x8080808;
  DAT_200046f1 = 0x8080808;
  DAT_2000470c = 0x8080808;
  DAT_20004710 = 0x8080808;
  DAT_20004714 = 0x32000008;
  DAT_20004718 = 0x5050404;
  DAT_2000471c = 0x8070606;
  DAT_20004720 = 8;
  DAT_20004725 = 0x8c0064;
  DAT_20004729 = 0xc800aa;
  DAT_2000472d = 0x15400f0;
  DAT_20004731 = 0x1f40154;
  DAT_20004735 = 0x1432;
  DAT_2000473d = 0x4000000;
  DAT_20004741 = 0xf0f0f0f;
  DAT_20004745 = 0x80a0a0f;
  DAT_20004749 = 6;
  DAT_2000474a = 0x5010002;
  DAT_2000474e = 0x96001f4;
  DAT_20004752 = 0x9600960;
  DAT_20004756 = 0x3c0e3000;
  DAT_2000475a = 0xb3b0a028;
  DAT_2000475e = 15000;
  DAT_20004760 = 0x51905;
  DAT_20004764 = 0x2480000;
  DAT_20004768 = 0x2a050100;
  DAT_2000476c = 2;
  DAT_2000476d = 0x15640e74;
  DAT_20004771 = 0x11300a9;
  DAT_20004775 = 0x60047;
  DAT_20004779 = 0x1240c;
  DAT_20004691 = 0x1c009c4;
  DAT_2000477d = 0x140f0000;
  DAT_20004695 = 0x8b6;
  DAT_200046f5 = 0x1000108;
  DAT_200046e7 = 0x6464;
  DAT_200046f9 = 0xc000000;
  DAT_20004705 = 0x6464;
  DAT_20004781 = 0x3c3c281e;
  DAT_200046d7 = 0x64646464;
  DAT_200046db = 0x64646464;
  DAT_200046df = 0x64646464;
  DAT_200046e3 = 0x64646464;
  DAT_20004701 = 0x64646464;
  DAT_20004707 = 100;
  iVar2 = 0;
  DAT_20004789 = 0x64646464;
  DAT_2000478d = 0x64646464;
  DAT_20004796 = '0';
  DAT_200046fd = 0x64640105;
  DAT_20004708 = 0;
  DAT_20004721 = 0x3c001e;
  DAT_20004739 = 0;
  DAT_20004785 = 0x64645046;
  DAT_20004791 = 0;
  DAT_20004795 = 0;
  do {
    iVar1 = iVar2 + 2;
    iVar2 = iVar2 + 1;
    DAT_20004796 = DAT_20004796 + *(char *)((int)&DAT_20004756 + iVar1);
  } while (iVar2 != 0x3e);
  DAT_200047bb = 4;
  DAT_200047cb = 0x82050000;
  iVar2 = 0;
  DAT_200047cf = 0x56e6496;
  DAT_200047d6 = '\0';
  DAT_20004797 = 0;
  DAT_2000479b = 0;
  DAT_2000479f = 0;
  DAT_200047a3 = 0;
  DAT_200047a7 = 0;
  DAT_200047ab = 0;
  DAT_200047af = 0;
  DAT_200047b3 = 0;
  DAT_200047b7 = 0;
  DAT_200047bf = 0;
  DAT_200047c3 = 0;
  DAT_200047c7 = 0;
  DAT_200047d3 = 0;
  DAT_200047d5 = 0;
  do {
    iVar1 = iVar2 + 1;
    iVar2 = iVar2 + 1;
    DAT_200047d6 = DAT_200047d6 + *(char *)((int)&DAT_20004797 + iVar1);
  } while (iVar2 != 0x3e);
  if (param_1 != 3) {
    return;
  }
LAB_080206a2:
  DAT_200047f9 = 0x3c001e;
  DAT_200047fd = 0xfa0000;
  DAT_20004801 = 0x3c01f4;
  DAT_20004805 = 900;
  DAT_20004817 = 0x3c0001;
  DAT_2000481b = 0x640032;
  DAT_2000481f = 0x640055;
  uRam20004823 = 0x820064;
  uRam20004827 = 0xffff0000;
  _DAT_2000468d = 0x10100;
  uRam2000482f = 0x280000;
  uRam2000483b = 300;
  uRam2000485b = 300;
  uRam200047db = 0x80001f4;
  uRam2000483f = 0x5000a;
  uRam2000485f = 0x600040;
  uRam200047df = 0xf00000c8;
  uRam20004843 = 0x640000;
  uRam20004863 = 1000;
  uRam200047e3 = 0x1000;
  uRam200047ed = 0x20002;
  uRam20004847 = 0x2ee000a;
  uRam20004867 = 0x1d4c0001;
  uRam200047f5 = 100;
  uRam2000486f = 100;
  uRam2000484b = 0xc800334;
  uRam2000486b = 0x204b0;
  uRam20004873 = 0xa5a0a5a;
  uRam2000484f = 0x19000a;
  uRam2000487f = 0x9600c8;
  uRam20004877 = 0x100400;
  uRam20004883 = 0xc80000;
  uRam20004853 = 0x1400fa;
  uRam2000487b = 0x500100;
  uRam2000488f = 0xa0032;
  uRam20004893 = 0x500100;
  uRam200047d7 = 0xa000a;
  uRam200047e9 = 0;
  uRam200047e5 = 0;
  uRam200047f1 = 0;
  uRam20004813 = 0;
  uRam2000480f = 0;
  uRam2000480b = 0;
  uRam20004807 = 0;
  uRam2000482b = 0;
  uRam20004833 = 500;
  uRam20004837 = 0;
  uRam20004857 = 0xc80064;
  uRam20004887 = 0x10000;
  uRam2000488b = 0;
  __aeabi_memclr(0x20004897,0x1a);
  uRam200048b1 = 0x1e000a;
  uRam200048b5 = 0x60014;
  uRam200048b9 = 0x50064;
  uRam200048bd = 0x19;
  uRam200048c7 = 0x3e80000;
  uRam200048d3 = 0x10352;
  uRam200048d7 = 0x1900001;
  uRam200048db = 600;
  uRam200048bf = 0;
  uRam200048c3 = 0;
  uRam200048cf = 0;
  uRam200048cb = 0;
  __aeabi_memclr(0x200048dd,0x2e);
  uRam2000490b = 0x18380640;
  uRam2000491f = 0x19210000;
  uRam20004923 = 0x1921000c;
  uRam20004927 = 0xc;
  uRam2000492b = 0x10001;
  uRam2000492f = 0x10001;
  uRam20004957 = 0x10001;
  uRam2000495f = 0xa3;
  uRam20004963 = 0xd2000;
  uRam2000496b = 0x200000;
  uRam2000496f = 0xc80005;
  uRam20004973 = 0x4b0096;
  uRam20004977 = 0x440a31;
  uRam2000497b = 0x10960333;
  uRam2000497f = 0x3330044;
  uRam20004987 = 0x2eb80001;
  uRam2000498b = 0x12e14;
  uRam20004933 = 0x14630000;
  uRam20004995 = 0x1e0000;
  uRam20004937 = 0x89;
  uRam20004999 = 0xc8001e;
  uRam2000493b = 0x212c8000;
  uRam2000499d = 3000;
  uRam2000493f = 0x1ed0089;
  uRam200049a5 = 0xa310f5c;
  uRam20004943 = 0x7fff;
  uRam20004947 = 0x20000000;
  uRam200049a9 = 0x1e0044;
  uRam2000494b = 0x2000;
  uRam200049ad = 0x220518;
  uRam2000494f = 0x3d700000;
  uRam20004953 = 0x2000200;
  uRam200049bf = 0xc141b;
  uRam200049c3 = 0xc141b;
  uRam200049c7 = 0xc141b;
  uRam20004913 = 0;
  uRam2000490f = 0;
  uRam20004917 = 0xa000a;
  uRam2000491b = 0xa000a;
  uRam2000495b = 0;
  uRam20004967 = 0;
  uRam20004983 = 0;
  uRam200049a1 = 0x10000;
  uRam200049b1 = 500;
  uRam200049bb = 0;
  uRam200049b7 = 0;
  uRam200049b3 = 0;
  __aeabi_memclr(0x200049cb,0x4c);
  uRam20004a67 = 0xb0000;
  uRam20004a17 = 0x190000f;
  uRam20004a6f = 0xa90087;
  uRam20004a1b = 0xa00a5;
  uRam20004a73 = 0xdc00aa;
  uRam20004a1f = 0xa0001;
  uRam20004a77 = 0x12200e6;
  uRam20004a23 = 0x19000e;
  uRam20004a7b = 0xa50136;
  uRam20004a27 = 0xa0064;
  uRam20004a7f = 0x140019;
  uRam20004a2b = 0x37f001e;
  uRam20004a57 = 0x60004;
  uRam20004aeb = 0x60004;
  uRam20004a83 = 0x120001;
  uRam20004a2f = 0x14006d;
  uRam20004aef = 0xbb8002f;
  uRam20004a87 = 0x9000f;
  uRam20004a33 = 0x1b120000;
  uRam20004af3 = 0x16c0028;
  uRam20004a8b = 0xf0032;
  uRam20004b01 = 2;
  uRam20004a37 = 0x9028f;
  uRam20004a93 = 0x140000;
  uRam20004b09 = 0x20003;
  uRam20004a3b = 0x3391b12;
  uRam20004a97 = 0x70002;
  uRam20004b0d = 0xc1333;
  uRam20004a3f = 0x294014a;
  uRam20004a9b = 0x50002;
  uRam20004b11 = 200;
  uRam20004a9f = 0x10;
  uRam20004b15 = 0x1f40000;
  uRam20004a43 = 0xce401f2;
  uRam20004ab1 = 0x12c0001;
  uRam20004b19 = 0x35202bc;
  uRam20004a47 = 0x76c07dd;
  uRam20004ab5 = 0xfa;
  uRam20004b1d = 0x2ee03e80;
  uRam20004a4b = 0x102bc;
  uRam20004ac7 = 0x640042;
  uRam20004b21 = 8000;
  uRam20004acb = 0x1900000;
  uRam20004a53 = 0x3c0078;
  uRam20004b29 = 0xc801f4;
  uRam20004acf = 0x1e0003;
  uRam20004a5b = 0x30002;
  uRam20004b31 = 0x30001;
  uRam20004ad7 = 0xfdc0040;
  uRam20004b35 = 0x30003;
  uRam20004a5f = 0x50001;
  uRam20004adb = 0x800000;
  uRam20004a63 = 1;
  uRam20004aa3 = 1;
  uRam20004adf = 0xfdc;
  uRam20004b47 = 0x1270003;
  uRam20004b5b = 1;
  uRam20004b4b = 0xb4;
  uRam20004ae3 = 0xa0405;
  uRam20004b57 = 0x14c;
  uRam20004b5f = 0x190001;
  uRam20004a4f = 0x10000;
  uRam20004a6b = 0;
  uRam20004a8f = 0;
  uRam20004aad = 0;
  uRam20004aa9 = 0;
  uRam20004aa5 = 0;
  uRam20004ab7 = 0;
  uRam20004abb = 0;
  uRam20004abf = 0;
  uRam20004ac3 = 0;
  uRam20004ad3 = 0;
  uRam20004ae7 = 0x40000;
  uRam20004aff = 0;
  uRam20004afb = 0;
  uRam20004af7 = 0;
  uRam20004b05 = 0x10000;
  uRam20004b25 = 0;
  uRam20004b2d = 0;
  uRam20004b45 = 0;
  uRam20004b41 = 0;
  uRam20004b3d = 0;
  uRam20004b39 = 0;
  uRam20004b55 = 0;
  uRam20004b51 = 0;
  uRam20004b4d = 0;
  __aeabi_memclr(0x20004b63,0x34);
  return;
}



/* =========================================================================
 * 0x08020CCC  profile0_default_writer  [flash_crc]
 * size=2202 bytes
 * ========================================================================= */

/* MISFILED: writes factory defaults to profile0 RAM 0x2000417B [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void profile0_default_writer(int param_1)

{
  char *pcVar1;
  int iVar2;
  int iVar3;
  
  if (param_1 != 3) {
    if (param_1 == 2) goto LAB_08020f40;
    if (param_1 != 1) {
      return;
    }
  }
  DAT_200041dd = 0x9c4;
  DAT_200041df = 0x8080808;
  DAT_200041e3 = 0x8080808;
  DAT_200041fe = 0x8080808;
  DAT_20004202 = 0x8080808;
  _DAT_20004206 = 0x32000008;
  _DAT_2000420a = 0x5050404;
  _DAT_2000420e = 0x8070606;
  DAT_2000420f._3_1_ = 8;
  ram0x20004217 = 0x8c0064;
  ram0x2000421b = 0xc800aa;
  ram0x2000421f = 0x15400f0;
  ram0x20004223 = 0x1f40154;
  _DAT_20004227 = 0x1432;
  _DAT_2000422f = 0x4000000;
  _DAT_20004233 = 0xf0f0f0f;
  _DAT_20004237 = 0x80a0a0f;
  DAT_2000423b = 6;
  _DAT_2000423c = 0x5010002;
  _DAT_20004240 = 0x96001f4;
  _DAT_20004244 = 0x9600960;
  _DAT_20004248 = 0x3c0e3000;
  _DAT_2000424c = 0xb3b0a028;
  DAT_20004250 = 15000;
  _DAT_20004252 = 0x51905;
  _DAT_20004256 = 0x2480000;
  _DAT_2000425a = 0x2a050100;
  DAT_2000425e = 2;
  _DAT_2000425f = 0x15640e74;
  DAT_20004263 = 0x11300a9;
  DAT_20004267 = 0x60047;
  _DAT_2000426b = 0x1240c;
  _DAT_20004183 = 0x1c009c4;
  _DAT_2000426f = 0x140f0000;
  DAT_20004187 = 0x8b6;
  _DAT_200041e7 = 0x1000108;
  _DAT_200041d9 = 0x6464;
  _DAT_200041eb = 0xc000000;
  DAT_200041f5._2_2_ = 0x6464;
  _DAT_20004273 = 0x3c3c281e;
  _DAT_200041c9 = 0x64646464;
  _DAT_200041cd = 0x64646464;
  _DAT_200041d1 = 0x64646464;
  _DAT_200041d5 = 0x64646464;
  _DAT_200041f3 = 0x64646464;
  DAT_200041f9 = 100;
  iVar3 = 0;
  _DAT_2000427b = 0x64646464;
  _DAT_2000427f = 0x64646464;
  DAT_20004288 = '0';
  _DAT_200041ef = 0x64640105;
  DAT_200041fa = 0;
  _DAT_20004213 = 0x3c001e;
  _DAT_2000422b = 0;
  _DAT_20004277 = 0x64645046;
  _DAT_20004283 = 0;
  DAT_20004287 = 0;
  do {
    pcVar1 = &DAT_2000424a + iVar3;
    iVar3 = iVar3 + 1;
    DAT_20004288 = DAT_20004288 + *pcVar1;
  } while (iVar3 != 0x3e);
  DAT_200042ad = 4;
  _DAT_200042bd = 0x82050000;
  iVar3 = 0;
  _DAT_200042c1 = 0x56e6496;
  DAT_200042c8 = '\0';
  DAT_20004289 = 0;
  DAT_2000428d = 0;
  DAT_20004291 = 0;
  DAT_20004295 = 0;
  DAT_20004299 = 0;
  DAT_2000429d = 0;
  DAT_200042a1 = 0;
  DAT_200042a5 = 0;
  DAT_200042a9 = 0;
  DAT_200042b1 = 0;
  DAT_200042b5 = 0;
  DAT_200042b9 = 0;
  DAT_200042c5 = 0;
  DAT_200042c7 = 0;
  do {
    iVar2 = iVar3 + 1;
    iVar3 = iVar3 + 1;
    DAT_200042c8 = DAT_200042c8 + *(char *)((int)&DAT_20004289 + iVar2);
  } while (iVar3 != 0x3e);
  if (param_1 != 3) {
    _DAT_20004183 = 0x1c009c4;
    DAT_20004187 = 0x8b6;
    _DAT_200041c9 = 0x64646464;
    _DAT_200041cd = 0x64646464;
    _DAT_200041d1 = 0x64646464;
    _DAT_200041d5 = 0x64646464;
    _DAT_200041d9 = 0x6464;
    DAT_200041dd = 0x9c4;
    DAT_200041df = 0x8080808;
    DAT_200041e3 = 0x8080808;
    _DAT_200041e7 = 0x1000108;
    _DAT_200041eb = 0xc000000;
    _DAT_200041ef = 0x64640105;
    _DAT_200041f3 = 0x64646464;
    DAT_200041f5._2_2_ = 0x6464;
    DAT_200041f9 = 100;
    DAT_200041fa = 0;
    DAT_200041fe = 0x8080808;
    DAT_20004202 = 0x8080808;
    _DAT_20004206 = 0x32000008;
    _DAT_2000420a = 0x5050404;
    _DAT_2000420e = 0x8070606;
    DAT_2000420f._3_1_ = 8;
    _DAT_20004213 = 0x3c001e;
    ram0x20004217 = 0x8c0064;
    ram0x2000421b = 0xc800aa;
    ram0x2000421f = 0x15400f0;
    ram0x20004223 = 0x1f40154;
    _DAT_20004227 = 0x1432;
    _DAT_2000422b = 0;
    _DAT_2000422f = 0x4000000;
    _DAT_20004233 = 0xf0f0f0f;
    _DAT_20004237 = 0x80a0a0f;
    DAT_2000423b = 6;
    _DAT_2000423c = 0x5010002;
    _DAT_20004240 = 0x96001f4;
    _DAT_20004244 = 0x9600960;
    _DAT_20004248 = 0x3c0e3000;
    _DAT_2000424c = 0xb3b0a028;
    DAT_20004250 = 15000;
    _DAT_20004252 = 0x51905;
    _DAT_20004256 = 0x2480000;
    _DAT_2000425a = 0x2a050100;
    DAT_2000425e = 2;
    _DAT_2000425f = 0x15640e74;
    DAT_20004263 = 0x11300a9;
    DAT_20004267 = 0x60047;
    _DAT_2000426b = 0x1240c;
    _DAT_2000426f = 0x140f0000;
    _DAT_20004273 = 0x3c3c281e;
    _DAT_20004277 = 0x64645046;
    _DAT_2000427b = 0x64646464;
    _DAT_2000427f = 0x64646464;
    _DAT_20004283 = 0;
    DAT_20004287 = 0;
    DAT_20004289 = 0;
    DAT_2000428d = 0;
    DAT_20004291 = 0;
    DAT_20004295 = 0;
    DAT_20004299 = 0;
    DAT_2000429d = 0;
    DAT_200042a1 = 0;
    DAT_200042a5 = 0;
    DAT_200042a9 = 0;
    DAT_200042ad = 4;
    DAT_200042b1 = 0;
    DAT_200042b5 = 0;
    DAT_200042b9 = 0;
    _DAT_200042bd = 0x82050000;
    _DAT_200042c1 = 0x56e6496;
    DAT_200042c5 = 0;
    DAT_200042c7 = 0;
    return;
  }
LAB_08020f40:
  _DAT_200042eb = 0x3c001e;
  _DAT_200042ef = 0xfa0000;
  _DAT_200042f3 = 0x3c01f4;
  DAT_200042f7 = 900;
  _DAT_20004309 = 0x3c0001;
  _DAT_2000430d = 0x640032;
  _DAT_20004311 = 0x640055;
  _DAT_20004315 = 0x820064;
  _DAT_20004319 = 0xffff0000;
  _DAT_20004321 = 0x280000;
  DAT_2000417f = 0x10100;
  DAT_20004325 = 500;
  _DAT_2000432d = 300;
  DAT_2000434d = 300;
  ram0x200042cd = 0x80001f4;
  _DAT_20004331 = 0x5000a;
  DAT_20004351 = 0x600040;
  ram0x200042d1 = 0xf00000c8;
  _DAT_20004335 = 0x640000;
  _DAT_20004355 = 1000;
  DAT_200042d3._2_2_ = 0x1000;
  _DAT_200042df = 0x20002;
  _DAT_20004339 = 0x2ee000a;
  ram0x20004359 = 0x1d4c0001;
  _DAT_200042e7 = 100;
  _DAT_20004361 = 100;
  _DAT_2000433d = 0xc800334;
  ram0x2000435d = 0x204b0;
  ram0x20004365 = 0xa5a0a5a;
  _DAT_20004341 = 0x19000a;
  DAT_20004371 = 0x9600c8;
  _DAT_20004369 = 0x100400;
  DAT_20004375 = 0xc80000;
  DAT_20004345 = 0x1400fa;
  DAT_2000436d = 0x500100;
  _DAT_20004381 = 0xa0032;
  DAT_20004385 = 0x500100;
  _DAT_200042c9 = 0xa000a;
  DAT_200042db = 0;
  DAT_200042d7 = 0;
  DAT_200042e3 = 0;
  DAT_20004305 = 0;
  DAT_20004301 = 0;
  _DAT_200042fd = 0;
  DAT_200042f9 = 0;
  DAT_2000431d = 0;
  _DAT_20004329 = 0;
  _DAT_20004349 = 0xc80064;
  _DAT_20004379 = 0x10000;
  _DAT_2000437d = 0;
  __aeabi_memclr(&DAT_20004389,0x1a);
  _DAT_200043a3 = 0x1e000a;
  _DAT_200043a7 = 0x60014;
  _DAT_200043ab = 0x50064;
  DAT_200043af = 0x19;
  _DAT_200043b9 = 0x3e80000;
  _DAT_200043c5 = 0x10352;
  _DAT_200043c9 = 0x1900001;
  DAT_200043cb._2_2_ = 600;
  DAT_200043b1 = 0;
  DAT_200043b5 = 0;
  DAT_200043c1 = 0;
  DAT_200043bd = 0;
  __aeabi_memclr(&DAT_200043cf,0x2e);
  DAT_20004425 = 0x14630000;
  DAT_20004429 = 0x89;
  DAT_200043fd = 0x18380640;
  DAT_2000442d = 0x212c8000;
  DAT_20004411 = 0x19210000;
  DAT_20004431 = 0x1ed0089;
  DAT_20004435 = 0x7fff;
  DAT_20004415 = 0x1921000c;
  DAT_20004439 = 0x20000000;
  DAT_20004419 = 0xc;
  DAT_2000443d = 0x2000;
  DAT_2000441d = 0x10001;
  DAT_20004421 = 0x10001;
  DAT_20004449 = 0x10001;
  DAT_20004441 = 0x3d700000;
  DAT_20004451 = 0xa3;
  DAT_20004445 = 0x2000200;
  DAT_20004455 = 0xd2000;
  DAT_2000445d = 0x200000;
  DAT_2000446d = 0x10960333;
  DAT_20004461 = 0xc80005;
  DAT_20004471 = 0x3330044;
  DAT_20004465 = 0x4b0096;
  DAT_20004479 = 0x2eb80001;
  DAT_20004469 = 0x440a31;
  DAT_20004499 = 0x440a31;
  DAT_2000447d = 0x12e14;
  DAT_20004489 = 0x1e001e;
  DAT_2000449d = 0x518001e;
  DAT_2000448d = 0xbb800c8;
  DAT_200044a1 = 0x1f40022;
  DAT_20004495 = 0xf5c0001;
  DAT_200044b1 = 0xc141b;
  DAT_200044b5 = 0xc141b;
  DAT_200044b9 = 0xc141b;
  DAT_20004405 = 0;
  DAT_20004401 = 0;
  DAT_20004409 = 0xa000a;
  DAT_2000440d = 0xa000a;
  DAT_2000444d = 0;
  DAT_20004459 = 0;
  DAT_20004475 = 0;
  DAT_20004485 = 0;
  DAT_20004481 = 0;
  DAT_20004491 = 0;
  DAT_200044ad = 0;
  DAT_200044a9 = 0;
  DAT_200044a5 = 0;
  __aeabi_memclr(&DAT_200044bd,0x4c);
  DAT_20004559 = 0xb0000;
  DAT_20004509 = 0x190000f;
  DAT_20004561 = 0xa90087;
  DAT_2000450d = 0xa00a5;
  DAT_20004565 = 0xdc00aa;
  DAT_20004511 = 0xa0001;
  DAT_20004569 = 0x12200e6;
  DAT_20004515 = 0x19000e;
  DAT_2000456d = 0xa50136;
  DAT_20004519 = 0xa0064;
  DAT_20004571 = 0x140019;
  DAT_2000451d = 0x37f001e;
  DAT_20004549 = 0x60004;
  DAT_200045dd = 0x60004;
  DAT_20004575 = 0x120001;
  DAT_20004521 = 0x14006d;
  _DAT_200045e1 = 0xbb8002f;
  DAT_20004579 = 0x9000f;
  DAT_20004525 = 0x1b120000;
  DAT_200045e5 = 0x16c0028;
  DAT_2000457d = 0xf0032;
  DAT_200045f3 = 2;
  DAT_20004529 = 0x9028f;
  DAT_20004585 = 0x140000;
  DAT_200045fb = 0x20003;
  DAT_2000452d = 0x3391b12;
  DAT_20004589 = 0x70002;
  DAT_200045ff = 0xc1333;
  DAT_20004531 = 0x294014a;
  DAT_2000458d = 0x50002;
  DAT_20004603 = 200;
  DAT_20004591 = 0x10;
  DAT_20004607 = 0x1f40000;
  DAT_20004535 = 0xce401f2;
  DAT_200045a3 = 0x12c0001;
  DAT_2000460b = 0x35202bc;
  DAT_20004539 = 0x76c07dd;
  DAT_200045a7 = 0xfa;
  DAT_2000460f = 0x2ee03e80;
  DAT_2000453d = 0x102bc;
  DAT_200045b9 = 0x640042;
  DAT_20004613 = 8000;
  DAT_200045bd = 0x1900000;
  DAT_20004545 = 0x3c0078;
  DAT_2000461b = 0xc801f4;
  DAT_200045c1 = 0x1e0003;
  DAT_2000454d = 0x30002;
  DAT_20004623 = 0x30001;
  DAT_200045c9 = 0xfdc0040;
  DAT_20004627 = 0x30003;
  DAT_20004551 = 0x50001;
  DAT_200045cd = 0x800000;
  _DAT_20004555 = 1;
  DAT_20004595 = 1;
  DAT_200045d1 = 0xfdc;
  DAT_20004639 = 0x1270003;
  _DAT_2000464d = 1;
  DAT_2000463d = 0xb4;
  DAT_200045d5 = 0xa0405;
  _DAT_20004649 = 0x14c;
  _DAT_20004651 = 0x190001;
  DAT_20004541 = 0x10000;
  DAT_2000455d = 0;
  DAT_20004581 = 0;
  DAT_2000459f = 0;
  DAT_2000459b = 0;
  DAT_20004597 = 0;
  DAT_200045a9 = 0;
  DAT_200045ad = 0;
  DAT_200045b1 = 0;
  DAT_200045b5 = 0;
  DAT_200045c5 = 0;
  DAT_200045d9 = 0x40000;
  DAT_200045f1 = 0;
  DAT_200045ed = 0;
  DAT_200045e9 = 0;
  DAT_200045f7 = 0x10000;
  DAT_20004617 = 0;
  DAT_2000461f = 0;
  DAT_20004637 = 0;
  DAT_20004633 = 0;
  DAT_2000462f = 0;
  DAT_2000462b = 0;
  DAT_20004647 = 0;
  DAT_20004643 = 0;
  DAT_2000463f = 0;
  __aeabi_memclr(&DAT_20004655,0x34);
  return;
}



/* =========================================================================
 * 0x08021566  profile0_memset_zero  [flash_crc]
 * size=22 bytes
 * ========================================================================= */

/* MISFILED: memsets profile0 block 0x2000417B length 0x50E [high] */

void profile0_memset_zero(void)

{
  __aeabi_memclr(&DAT_2000417b,0x50e);
  return;
}



/* =========================================================================
 * 0x0802157C  eeprom_flag_clear  [flash_crc]
 * size=20 bytes
 * ========================================================================= */

/* Writes 0xFFFFFFFF to EEPROM flag [low] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void eeprom_flag_clear(void)

{
  _DAT_20008c54 = 0xffffffff;
  return;
}



/* =========================================================================
 * 0x08021590  param_profile_write_variant  [flash_crc]
 * size=146 bytes
 * ========================================================================= */

/* Writes profile variant defaults (1/2/3) [high] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void param_profile_write_variant(int param_1)

{
  char *pcVar1;
  int iVar2;
  
  if (param_1 != 3) {
    if (param_1 == 2) goto LAB_0802189a;
    if (param_1 != 1) {
      return;
    }
  }
  DAT_200050ad = 0x1c009c4;
  DAT_200050b1 = 0x8b6;
  DAT_200050f3 = 0x64646464;
  DAT_200050f7 = 0x64646464;
  DAT_200050fb = 0x64646464;
  DAT_200050ff = 0x64646464;
  DAT_20005103 = 0x6464;
  DAT_20005107 = 0x9c4;
  DAT_20005109 = 0x8080808;
  DAT_2000510d = 0x8080808;
  DAT_20005111 = 0x1000108;
  DAT_20005115 = 0xc000000;
  uRam20005119 = 0x64640105;
  uRam2000511d = 0x64646464;
  uRam20005121 = 0x6464;
  uRam20005123 = 100;
  iVar2 = 0;
  uRam20005124 = 0;
  uRam20005128 = 0x8080808;
  uRam2000512c = 0x8080808;
  uRam20005130 = 0x32000008;
  uRam20005134 = 0x5050404;
  uRam20005138 = 0x8070606;
  uRam2000513c = 8;
  uRam2000513d = 0x3c001e;
  uRam20005141 = 0x8c0064;
  uRam20005145 = 0xc800aa;
  uRam20005149 = 0x15400f0;
  uRam2000514d = 0x1f40154;
  uRam20005151 = 0x1432;
  uRam20005155 = 0;
  uRam20005159 = 0x4000000;
  uRam2000515d = 0xf0f0f0f;
  uRam20005161 = 0x80a0a0f;
  uRam20005165 = 6;
  uRam20005166 = 0x5010002;
  uRam2000516a = 0x96001f4;
  uRam2000516e = 0x9600960;
  uRam20005172 = 0x3c0e3000;
  uRam20005176 = 0xb3b0a028;
  uRam2000517a = 15000;
  uRam2000517c = 0x51905;
  uRam20005180 = 0x2480000;
  uRam20005184 = 0x2a050100;
  uRam20005188 = 2;
  uRam20005189 = 0x15640e74;
  uRam2000518d = 0x11300a9;
  uRam20005191 = 0x60047;
  uRam20005195 = 0x1240c;
  uRam20005199 = 0x140f0000;
  uRam2000519d = 0x3c3c281e;
  uRam200051a1 = 0x64645046;
  uRam200051a5 = 0x64646464;
  uRam200051a9 = 0x64646464;
  uRam200051ad = 0;
  uRam200051b1 = 0;
  cRam200051b2 = '0';
  do {
    pcVar1 = (char *)(iVar2 + 0x20005174);
    iVar2 = iVar2 + 1;
    cRam200051b2 = cRam200051b2 + *pcVar1;
  } while (iVar2 != 0x3e);
  iVar2 = 0;
  uRam200051b3 = 0;
  uRam200051b7 = 0;
  uRam200051bb = 0;
  uRam200051bf = 0;
  uRam200051c3 = 0;
  uRam200051c7 = 0;
  uRam200051cb = 0;
  uRam200051cf = 0;
  uRam200051d3 = 0;
  uRam200051d7 = 4;
  uRam200051db = 0;
  uRam200051df = 0;
  uRam200051e3 = 0;
  uRam200051e7 = 0x82050000;
  uRam200051eb = 0x56e6496;
  uRam200051ef = 0;
  uRam200051f1 = 0;
  cRam200051f2 = '\0';
  do {
    pcVar1 = (char *)(iVar2 + 0x200051b4);
    iVar2 = iVar2 + 1;
    cRam200051f2 = cRam200051f2 + *pcVar1;
  } while (iVar2 != 0x3e);
  if (param_1 != 3) {
    return;
  }
LAB_0802189a:
  _DAT_200050a9 = 0x10100;
  uRam200051f3 = 0xa000a;
  uRam200051f7 = 0x80001f4;
  uRam200051fb = 0xf00000c8;
  uRam200051ff = 0x1000;
  uRam20005201 = 0;
  uRam20005205 = 0;
  uRam20005209 = 0x20002;
  uRam2000520d = 0;
  uRam20005211 = 100;
  uRam20005215 = 0x3c001e;
  uRam20005219 = 0xfa0000;
  uRam2000521d = 0x3c01f4;
  uRam20005221 = 900;
  uRam2000522f = 0;
  uRam2000522b = 0;
  uRam20005227 = 0;
  uRam20005223 = 0;
  uRam20005233 = 0x3c0001;
  uRam20005237 = 0x640032;
  uRam2000523b = 0x640055;
  uRam2000523f = 0x820064;
  uRam20005243 = 0xffff0000;
  uRam20005247 = 0;
  uRam2000524b = 0x280000;
  uRam2000524f = 500;
  uRam20005253 = 0;
  uRam20005257 = 300;
  uRam2000525b = 0x5000a;
  uRam2000525f = 0x640000;
  uRam20005263 = 0x2ee000a;
  uRam20005267 = 0xc800334;
  uRam2000526b = 0x19000a;
  uRam2000526f = 0x1400fa;
  uRam20005273 = 0xc80064;
  uRam20005277 = 300;
  uRam2000527b = 0x600040;
  uRam2000527f = 1000;
  uRam20005283 = 0x1d4c0001;
  uRam20005287 = 0x204b0;
  uRam2000528b = 100;
  uRam2000528f = 0xa5a0a5a;
  uRam20005293 = 0x100400;
  uRam20005297 = 0x500100;
  uRam2000529b = 0x9600c8;
  uRam2000529f = 0xc80000;
  uRam200052a3 = 0x10000;
  uRam200052a7 = 0;
  uRam200052ab = 0xa0032;
  uRam200052af = 0x500100;
  __aeabi_memclr(0x200052b3,0x1a);
  uRam200052cd = 0x1e000a;
  uRam200052d1 = 0x60014;
  uRam200052d5 = 0x50064;
  uRam200052d9 = 0x19;
  uRam200052db = 0;
  uRam200052df = 0;
  uRam200052e3 = 0x3e80000;
  uRam200052e7 = 0;
  uRam200052eb = 0;
  uRam200052ef = 0x10352;
  uRam200052f3 = 0x1900001;
  uRam200052f7 = 600;
  __aeabi_memclr(0x200052f9,0x2e);
  uRam20005327 = 0x18380640;
  uRam2000532b = 0;
  uRam2000532f = 0;
  uRam20005333 = 0xa000a;
  uRam20005337 = 0xa000a;
  uRam2000533b = 0x19210000;
  uRam2000533f = 0x1921000c;
  uRam20005343 = 0xc;
  uRam20005347 = 0x10001;
  uRam2000534b = 0x10001;
  uRam2000534f = 0x14630000;
  uRam20005353 = 0x89;
  uRam20005357 = 0x212c8000;
  uRam2000535b = 0x1ed0089;
  uRam2000535f = 0x7fff;
  uRam20005363 = 0x20000000;
  uRam20005367 = 0x2000;
  uRam2000536b = 0x3d700000;
  uRam2000536f = 0x2000200;
  uRam20005373 = 0x10001;
  uRam20005377 = 0;
  uRam2000537b = 0xa3;
  uRam2000537f = 0xd2000;
  uRam20005383 = 0;
  uRam20005387 = 0x200000;
  uRam2000538b = 0xc80005;
  uRam2000538f = 0x4b0096;
  uRam20005393 = 0x440a31;
  uRam20005397 = 0x10960333;
  uRam2000539b = 0x3330044;
  uRam2000539f = 0;
  uRam200053a3 = 0x2eb80001;
  uRam200053a7 = 0x12e14;
  uRam200053b1 = 0x1e0000;
  uRam200053b5 = 0xc8001e;
  uRam200053b9 = 3000;
  uRam200053bd = 0x10000;
  uRam200053c1 = 0xa310f5c;
  uRam200053c5 = 0x1e0044;
  uRam200053c9 = 0x220518;
  uRam200053cd = 500;
  uRam200053d7 = 0;
  uRam200053d3 = 0;
  uRam200053cf = 0;
  uRam200053db = 0xc141b;
  uRam200053df = 0xc141b;
  uRam200053e3 = 0xc141b;
  __aeabi_memclr(0x200053e7,0x4c);
  uRam20005433 = 0x190000f;
  uRam20005437 = 0xa00a5;
  uRam2000543b = 0xa0001;
  uRam2000543f = 0x19000e;
  uRam20005443 = 0xa0064;
  uRam20005447 = 0x37f001e;
  uRam2000544b = 0x14006d;
  uRam2000544f = 0x1b120000;
  uRam20005453 = 0x9028f;
  uRam20005457 = 0x3391b12;
  uRam2000545b = 0x294014a;
  uRam2000545f = 0xce401f2;
  uRam20005463 = 0x76c07dd;
  uRam20005467 = 0x102bc;
  uRam2000546b = 0x10000;
  uRam2000546f = 0x3c0078;
  uRam20005473 = 0x60004;
  uRam20005477 = 0x30002;
  uRam2000547b = 0x50001;
  uRam2000547f = 1;
  uRam20005483 = 0xb0000;
  uRam20005487 = 0;
  uRam2000548b = 0xa90087;
  uRam2000548f = 0xdc00aa;
  uRam20005493 = 0x12200e6;
  uRam20005497 = 0xa50136;
  uRam2000549b = 0x140019;
  uRam2000549f = 0x120001;
  uRam200054a3 = 0x9000f;
  uRam200054a7 = 0xf0032;
  uRam200054ab = 0;
  uRam200054af = 0x140000;
  uRam200054b3 = 0x70002;
  uRam200054b7 = 0x50002;
  uRam200054bb = 0x10;
  uRam200054bf = 1;
  uRam200054c9 = 0;
  uRam200054c5 = 0;
  uRam200054c1 = 0;
  uRam200054cd = 0x12c0001;
  uRam200054d1 = 0xfa;
  uRam200054d3 = 0;
  uRam200054d7 = 0;
  uRam200054db = 0;
  uRam200054df = 0;
  uRam200054e3 = 0x640042;
  uRam200054e7 = 0x1900000;
  uRam200054eb = 0x1e0003;
  uRam200054ef = 0;
  uRam200054f3 = 0xfdc0040;
  uRam200054f7 = 0x800000;
  uRam200054fb = 0xfdc;
  uRam200054ff = 0xa0405;
  uRam20005503 = 0x40000;
  uRam20005507 = 0x60004;
  uRam2000550b = 0xbb8002f;
  uRam2000550f = 0x16c0028;
  uRam2000551b = 0;
  uRam20005517 = 0;
  uRam20005513 = 0;
  uRam2000551d = 2;
  uRam20005521 = 0x10000;
  uRam20005525 = 0x20003;
  uRam20005529 = 0xc1333;
  uRam2000552d = 200;
  uRam20005531 = 0x1f40000;
  uRam20005535 = 0x35202bc;
  uRam20005539 = 0x2ee03e80;
  uRam2000553d = 8000;
  uRam20005541 = 0;
  uRam20005545 = 0xc801f4;
  uRam20005549 = 0;
  uRam2000554d = 0x30001;
  uRam20005551 = 0x30003;
  uRam20005561 = 0;
  uRam2000555d = 0;
  uRam20005559 = 0;
  uRam20005555 = 0;
  uRam20005563 = 0x1270003;
  uRam20005567 = 0xb4;
  uRam20005571 = 0;
  uRam2000556d = 0;
  uRam20005569 = 0;
  uRam20005573 = 0x14c;
  uRam20005577 = 1;
  uRam2000557b = 0x190001;
  __aeabi_memclr(0x2000557f,0x34);
  return;
}



/* =========================================================================
 * 0x08021622  profile3_default_writer  [flash_crc]
 * size=2606 bytes
 * ========================================================================= */

/* MISFILED: writes factory defaults (profile3 0x200050A5) [high] */

void profile3_default_writer(int param_1,undefined4 param_2,undefined4 param_3)

{
  char cVar1;
  int iVar2;
  int unaff_r4;
  undefined4 unaff_r6;
  int iVar3;
  undefined2 unaff_r7;
  
  *(undefined4 *)(unaff_r4 + 0x1095) = 0x64640105;
  *(undefined4 *)(unaff_r4 + 0x1099) = param_3;
  *(undefined2 *)(unaff_r4 + 0x109d) = unaff_r7;
  *(undefined1 *)(unaff_r4 + 0x109f) = 100;
  iVar2 = 0;
  *(undefined4 *)(unaff_r4 + 0x10a0) = 0;
  *(undefined4 *)(unaff_r4 + 0x10a4) = unaff_r6;
  *(undefined4 *)(unaff_r4 + 0x10a8) = unaff_r6;
  *(undefined4 *)(unaff_r4 + 0x10ac) = 0x32000008;
  *(undefined4 *)(unaff_r4 + 0x10b0) = 0x5050404;
  *(undefined4 *)(unaff_r4 + 0x10b4) = 0x8070606;
  *(undefined1 *)(unaff_r4 + 0x10b8) = 8;
  *(undefined4 *)(unaff_r4 + 0x10b9) = param_2;
  *(undefined4 *)(unaff_r4 + 0x10bd) = 0x8c0064;
  *(undefined4 *)(unaff_r4 + 0x10c1) = 0xc800aa;
  *(undefined4 *)(unaff_r4 + 0x10c5) = 0x15400f0;
  *(undefined4 *)(unaff_r4 + 0x10c9) = 0x1f40154;
  *(undefined4 *)(unaff_r4 + 0x10cd) = 0x1432;
  *(undefined4 *)(unaff_r4 + 0x10d1) = 0;
  *(undefined4 *)(unaff_r4 + 0x10d5) = 0x4000000;
  *(undefined4 *)(unaff_r4 + 0x10d9) = 0xf0f0f0f;
  *(undefined4 *)(unaff_r4 + 0x10dd) = 0x80a0a0f;
  *(undefined1 *)(unaff_r4 + 0x10e1) = 6;
  *(undefined4 *)(unaff_r4 + 0x10e2) = 0x5010002;
  *(undefined4 *)(unaff_r4 + 0x10e6) = 0x96001f4;
  *(undefined4 *)(unaff_r4 + 0x10ea) = 0x9600960;
  *(undefined4 *)(unaff_r4 + 0x10ee) = 0x3c0e3000;
  *(undefined4 *)(unaff_r4 + 0x10f2) = 0xb3b0a028;
  *(undefined2 *)(unaff_r4 + 0x10f6) = 15000;
  *(undefined4 *)(unaff_r4 + 0x10f8) = 0x51905;
  *(undefined4 *)(unaff_r4 + 0x10fc) = 0x2480000;
  *(undefined4 *)(unaff_r4 + 0x1100) = 0x2a050100;
  *(undefined1 *)(unaff_r4 + 0x1104) = 2;
  *(undefined4 *)(unaff_r4 + 0x1105) = 0x15640e74;
  *(undefined4 *)(unaff_r4 + 0x1109) = 0x11300a9;
  *(undefined4 *)(unaff_r4 + 0x110d) = 0x60047;
  *(undefined4 *)(unaff_r4 + 0x1111) = 0x1240c;
  *(undefined4 *)(unaff_r4 + 0x1115) = 0x140f0000;
  *(undefined4 *)(unaff_r4 + 0x1119) = 0x3c3c281e;
  *(undefined4 *)(unaff_r4 + 0x111d) = 0x64645046;
  *(undefined4 *)(unaff_r4 + 0x1121) = param_3;
  *(undefined4 *)(unaff_r4 + 0x1125) = param_3;
  *(undefined4 *)(unaff_r4 + 0x1129) = 0;
  *(undefined1 *)(unaff_r4 + 0x112d) = 0;
  cVar1 = '0';
  do {
    iVar3 = unaff_r4 + iVar2;
    iVar2 = iVar2 + 1;
    cVar1 = cVar1 + *(char *)(iVar3 + 0x10f0);
  } while (iVar2 != 0x3e);
  *(char *)(unaff_r4 + 0x112e) = cVar1;
  iVar2 = 0;
  *(undefined4 *)(unaff_r4 + 0x112f) = 0;
  *(undefined4 *)(unaff_r4 + 0x1133) = 0;
  *(undefined4 *)(unaff_r4 + 0x1137) = 0;
  *(undefined4 *)(unaff_r4 + 0x113b) = 0;
  *(undefined4 *)(unaff_r4 + 0x113f) = 0;
  *(undefined4 *)(unaff_r4 + 0x1143) = 0;
  *(undefined4 *)(unaff_r4 + 0x1147) = 0;
  *(undefined4 *)(unaff_r4 + 0x114b) = 0;
  *(undefined4 *)(unaff_r4 + 0x114f) = 0;
  *(undefined4 *)(unaff_r4 + 0x1153) = 4;
  *(undefined4 *)(unaff_r4 + 0x1157) = 0;
  *(undefined4 *)(unaff_r4 + 0x115b) = 0;
  *(undefined4 *)(unaff_r4 + 0x115f) = 0;
  *(undefined4 *)(unaff_r4 + 0x1163) = 0x82050000;
  *(undefined4 *)(unaff_r4 + 0x1167) = 0x56e6496;
  *(undefined2 *)(unaff_r4 + 0x116b) = 0;
  *(undefined1 *)(unaff_r4 + 0x116d) = 0;
  cVar1 = '\0';
  do {
    iVar3 = unaff_r4 + iVar2;
    iVar2 = iVar2 + 1;
    cVar1 = cVar1 + *(char *)(iVar3 + 0x1130);
  } while (iVar2 != 0x3e);
  *(char *)(unaff_r4 + 0x116e) = cVar1;
  if (param_1 != 3) {
    return;
  }
  *(undefined4 *)(unaff_r4 + 0x1025) = 0x10100;
  *(undefined4 *)(unaff_r4 + 0x116f) = 0xa000a;
  *(undefined4 *)(unaff_r4 + 0x1173) = 0x80001f4;
  *(undefined4 *)(unaff_r4 + 0x1177) = 0xf00000c8;
  *(undefined2 *)(unaff_r4 + 0x117b) = 0x1000;
  *(undefined4 *)(unaff_r4 + 0x117d) = 0;
  *(undefined4 *)(unaff_r4 + 0x1181) = 0;
  *(undefined4 *)(unaff_r4 + 0x1185) = 0x20002;
  *(undefined4 *)(unaff_r4 + 0x1189) = 0;
  *(undefined4 *)(unaff_r4 + 0x118d) = 100;
  *(undefined4 *)(unaff_r4 + 0x1191) = param_2;
  *(undefined4 *)(unaff_r4 + 0x1195) = 0xfa0000;
  *(undefined4 *)(unaff_r4 + 0x1199) = 0x3c01f4;
  *(undefined2 *)(unaff_r4 + 0x119d) = 900;
  *(undefined4 *)(unaff_r4 + 0x11ab) = 0;
  *(undefined4 *)(unaff_r4 + 0x11a7) = 0;
  *(undefined4 *)(unaff_r4 + 0x11a3) = 0;
  *(undefined4 *)(unaff_r4 + 0x119f) = 0;
  *(undefined4 *)(unaff_r4 + 0x11af) = 0x3c0001;
  *(undefined4 *)(unaff_r4 + 0x11b3) = 0x640032;
  *(undefined4 *)(unaff_r4 + 0x11b7) = 0x640055;
  *(undefined4 *)(unaff_r4 + 0x11bb) = 0x820064;
  *(undefined4 *)(unaff_r4 + 0x11bf) = 0xffff0000;
  *(undefined4 *)(unaff_r4 + 0x11c3) = 0;
  *(undefined4 *)(unaff_r4 + 0x11c7) = 0x280000;
  *(undefined4 *)(unaff_r4 + 0x11cb) = 500;
  *(undefined4 *)(unaff_r4 + 0x11cf) = 0;
  *(undefined4 *)(unaff_r4 + 0x11d3) = 300;
  *(undefined4 *)(unaff_r4 + 0x11d7) = 0x5000a;
  *(undefined4 *)(unaff_r4 + 0x11db) = 0x640000;
  *(undefined4 *)(unaff_r4 + 0x11df) = 0x2ee000a;
  *(undefined4 *)(unaff_r4 + 0x11e3) = 0xc800334;
  *(undefined4 *)(unaff_r4 + 0x11e7) = 0x19000a;
  *(undefined4 *)(unaff_r4 + 0x11eb) = 0x1400fa;
  *(undefined4 *)(unaff_r4 + 0x11ef) = 0xc80064;
  *(undefined4 *)(unaff_r4 + 0x11f3) = 300;
  *(undefined4 *)(unaff_r4 + 0x11f7) = 0x600040;
  *(undefined4 *)(unaff_r4 + 0x11fb) = 1000;
  *(undefined4 *)(unaff_r4 + 0x11ff) = 0x1d4c0001;
  *(undefined4 *)(unaff_r4 + 0x1203) = 0x204b0;
  *(undefined4 *)(unaff_r4 + 0x1207) = 100;
  *(undefined4 *)(unaff_r4 + 0x120b) = 0xa5a0a5a;
  *(undefined4 *)(unaff_r4 + 0x120f) = 0x100400;
  *(undefined4 *)(unaff_r4 + 0x1213) = 0x500100;
  *(undefined4 *)(unaff_r4 + 0x1217) = 0x9600c8;
  *(undefined4 *)(unaff_r4 + 0x121b) = 0xc80000;
  *(undefined4 *)(unaff_r4 + 0x121f) = 0x10000;
  *(undefined4 *)(unaff_r4 + 0x1223) = 0;
  *(undefined4 *)(unaff_r4 + 0x1227) = 0xa0032;
  *(undefined4 *)(unaff_r4 + 0x122b) = 0x500100;
  __aeabi_memclr(unaff_r4 + 0x122f,0x1a);
  *(undefined4 *)(unaff_r4 + 0x1249) = 0x1e000a;
  *(undefined4 *)(unaff_r4 + 0x124d) = 0x60014;
  *(undefined4 *)(unaff_r4 + 0x1251) = 0x50064;
  *(undefined2 *)(unaff_r4 + 0x1255) = 0x19;
  *(undefined4 *)(unaff_r4 + 0x1257) = 0;
  *(undefined4 *)(unaff_r4 + 0x125b) = 0;
  *(undefined4 *)(unaff_r4 + 0x125f) = 0x3e80000;
  *(undefined4 *)(unaff_r4 + 0x1263) = 0;
  *(undefined4 *)(unaff_r4 + 0x1267) = 0;
  *(undefined4 *)(unaff_r4 + 0x126b) = 0x10352;
  *(undefined4 *)(unaff_r4 + 0x126f) = 0x1900001;
  *(undefined2 *)(unaff_r4 + 0x1273) = 600;
  __aeabi_memclr(unaff_r4 + 0x1275,0x2e);
  *(undefined4 *)(unaff_r4 + 0x12a3) = 0x18380640;
  *(undefined4 *)(unaff_r4 + 0x12a7) = 0;
  *(undefined4 *)(unaff_r4 + 0x12ab) = 0;
  *(undefined4 *)(unaff_r4 + 0x12af) = 0xa000a;
  *(undefined4 *)(unaff_r4 + 0x12b3) = 0xa000a;
  *(undefined4 *)(unaff_r4 + 0x12b7) = 0x19210000;
  *(undefined4 *)(unaff_r4 + 0x12bb) = 0x1921000c;
  *(undefined4 *)(unaff_r4 + 0x12bf) = 0xc;
  *(undefined4 *)(unaff_r4 + 0x12c3) = 0x10001;
  *(undefined4 *)(unaff_r4 + 0x12c7) = 0x10001;
  *(undefined4 *)(unaff_r4 + 0x12cb) = 0x14630000;
  *(undefined4 *)(unaff_r4 + 0x12cf) = 0x89;
  *(undefined4 *)(unaff_r4 + 0x12d3) = 0x212c8000;
  *(undefined4 *)(unaff_r4 + 0x12d7) = 0x1ed0089;
  *(undefined4 *)(unaff_r4 + 0x12db) = 0x7fff;
  *(undefined4 *)(unaff_r4 + 0x12df) = 0x20000000;
  *(undefined4 *)(unaff_r4 + 0x12e3) = 0x2000;
  *(undefined4 *)(unaff_r4 + 0x12e7) = 0x3d700000;
  *(undefined4 *)(unaff_r4 + 0x12eb) = 0x2000200;
  *(undefined4 *)(unaff_r4 + 0x12ef) = 0x10001;
  *(undefined4 *)(unaff_r4 + 0x12f3) = 0;
  *(undefined4 *)(unaff_r4 + 0x12f7) = 0xa3;
  *(undefined4 *)(unaff_r4 + 0x12fb) = 0xd2000;
  *(undefined4 *)(unaff_r4 + 0x12ff) = 0;
  *(undefined4 *)(unaff_r4 + 0x1303) = 0x200000;
  *(undefined4 *)(unaff_r4 + 0x1307) = 0xc80005;
  *(undefined4 *)(unaff_r4 + 0x130b) = 0x4b0096;
  *(undefined4 *)(unaff_r4 + 0x130f) = 0x440a31;
  *(undefined4 *)(unaff_r4 + 0x1313) = 0x10960333;
  *(undefined4 *)(unaff_r4 + 0x1317) = 0x3330044;
  *(undefined4 *)(unaff_r4 + 0x131b) = 0;
  *(undefined4 *)(unaff_r4 + 0x131f) = 0x2eb80001;
  *(undefined4 *)(unaff_r4 + 0x1323) = 0x12e14;
  *(undefined4 *)(unaff_r4 + 0x132d) = 0x1e0000;
  *(undefined4 *)(unaff_r4 + 0x1331) = 0xc8001e;
  *(undefined4 *)(unaff_r4 + 0x1335) = 3000;
  *(undefined4 *)(unaff_r4 + 0x1339) = 0x10000;
  *(undefined4 *)(unaff_r4 + 0x133d) = 0xa310f5c;
  *(undefined4 *)(unaff_r4 + 0x1341) = 0x1e0044;
  *(undefined4 *)(unaff_r4 + 0x1345) = 0x220518;
  *(undefined2 *)(unaff_r4 + 0x1349) = 500;
  *(undefined4 *)(unaff_r4 + 0x1353) = 0;
  *(undefined4 *)(unaff_r4 + 0x134f) = 0;
  *(undefined4 *)(unaff_r4 + 0x134b) = 0;
  *(undefined4 *)(unaff_r4 + 0x1357) = 0xc141b;
  *(undefined4 *)(unaff_r4 + 0x135b) = 0xc141b;
  *(undefined4 *)(unaff_r4 + 0x135f) = 0xc141b;
  __aeabi_memclr(unaff_r4 + 0x1363,0x4c);
  *(undefined4 *)(unaff_r4 + 0x13af) = 0x190000f;
  *(undefined4 *)(unaff_r4 + 0x13b3) = 0xa00a5;
  *(undefined4 *)(unaff_r4 + 0x13b7) = 0xa0001;
  *(undefined4 *)(unaff_r4 + 0x13bb) = 0x19000e;
  *(undefined4 *)(unaff_r4 + 0x13bf) = 0xa0064;
  *(undefined4 *)(unaff_r4 + 0x13c3) = 0x37f001e;
  *(undefined4 *)(unaff_r4 + 0x13c7) = 0x14006d;
  *(undefined4 *)(unaff_r4 + 0x13cb) = 0x1b120000;
  *(undefined4 *)(unaff_r4 + 0x13cf) = 0x9028f;
  *(undefined4 *)(unaff_r4 + 0x13d3) = 0x3391b12;
  *(undefined4 *)(unaff_r4 + 0x13d7) = 0x294014a;
  *(undefined4 *)(unaff_r4 + 0x13db) = 0xce401f2;
  *(undefined4 *)(unaff_r4 + 0x13df) = 0x76c07dd;
  *(undefined4 *)(unaff_r4 + 0x13e3) = 0x102bc;
  *(undefined4 *)(unaff_r4 + 0x13e7) = 0x10000;
  *(undefined4 *)(unaff_r4 + 0x13eb) = 0x3c0078;
  *(undefined4 *)(unaff_r4 + 0x13ef) = 0x60004;
  *(undefined4 *)(unaff_r4 + 0x13f3) = 0x30002;
  *(undefined4 *)(unaff_r4 + 0x13f7) = 0x50001;
  *(undefined4 *)(unaff_r4 + 0x13fb) = 1;
  *(undefined4 *)(unaff_r4 + 0x13ff) = 0xb0000;
  *(undefined4 *)(unaff_r4 + 0x1403) = 0;
  *(undefined4 *)(unaff_r4 + 0x1407) = 0xa90087;
  *(undefined4 *)(unaff_r4 + 0x140b) = 0xdc00aa;
  *(undefined4 *)(unaff_r4 + 0x140f) = 0x12200e6;
  *(undefined4 *)(unaff_r4 + 0x1413) = 0xa50136;
  *(undefined4 *)(unaff_r4 + 0x1417) = 0x140019;
  *(undefined4 *)(unaff_r4 + 0x141b) = 0x120001;
  *(undefined4 *)(unaff_r4 + 0x141f) = 0x9000f;
  *(undefined4 *)(unaff_r4 + 0x1423) = 0xf0032;
  *(undefined4 *)(unaff_r4 + 0x1427) = 0;
  *(undefined4 *)(unaff_r4 + 0x142b) = 0x140000;
  *(undefined4 *)(unaff_r4 + 0x142f) = 0x70002;
  *(undefined4 *)(unaff_r4 + 0x1433) = 0x50002;
  *(undefined4 *)(unaff_r4 + 0x1437) = 0x10;
  *(undefined2 *)(unaff_r4 + 0x143b) = 1;
  *(undefined4 *)(unaff_r4 + 0x1445) = 0;
  *(undefined4 *)(unaff_r4 + 0x1441) = 0;
  *(undefined4 *)(unaff_r4 + 0x143d) = 0;
  *(undefined4 *)(unaff_r4 + 0x1449) = 0x12c0001;
  *(undefined2 *)(unaff_r4 + 0x144d) = 0xfa;
  *(undefined4 *)(unaff_r4 + 0x144f) = 0;
  *(undefined4 *)(unaff_r4 + 0x1453) = 0;
  *(undefined4 *)(unaff_r4 + 0x1457) = 0;
  *(undefined4 *)(unaff_r4 + 0x145b) = 0;
  *(undefined4 *)(unaff_r4 + 0x145f) = 0x640042;
  *(undefined4 *)(unaff_r4 + 0x1463) = 0x1900000;
  *(undefined4 *)(unaff_r4 + 0x1467) = 0x1e0003;
  *(undefined4 *)(unaff_r4 + 0x146b) = 0;
  *(undefined4 *)(unaff_r4 + 0x146f) = 0xfdc0040;
  *(undefined4 *)(unaff_r4 + 0x1473) = 0x800000;
  *(undefined4 *)(unaff_r4 + 0x1477) = 0xfdc;
  *(undefined4 *)(unaff_r4 + 0x147b) = 0xa0405;
  *(undefined4 *)(unaff_r4 + 0x147f) = 0x40000;
  *(undefined4 *)(unaff_r4 + 0x1483) = 0x60004;
  *(undefined4 *)(unaff_r4 + 0x1487) = 0xbb8002f;
  *(undefined4 *)(unaff_r4 + 0x148b) = 0x16c0028;
  *(undefined2 *)(unaff_r4 + 0x1497) = 0;
  *(undefined4 *)(unaff_r4 + 0x1493) = 0;
  *(undefined4 *)(unaff_r4 + 0x148f) = 0;
  *(undefined4 *)(unaff_r4 + 0x1499) = 2;
  *(undefined4 *)(unaff_r4 + 0x149d) = 0x10000;
  *(undefined4 *)(unaff_r4 + 0x14a1) = 0x20003;
  *(undefined4 *)(unaff_r4 + 0x14a5) = 0xc1333;
  *(undefined4 *)(unaff_r4 + 0x14a9) = 200;
  *(undefined4 *)(unaff_r4 + 0x14ad) = 0x1f40000;
  *(undefined4 *)(unaff_r4 + 0x14b1) = 0x35202bc;
  *(undefined4 *)(unaff_r4 + 0x14b5) = 0x2ee03e80;
  *(undefined4 *)(unaff_r4 + 0x14b9) = 8000;
  *(undefined4 *)(unaff_r4 + 0x14bd) = 0;
  *(undefined4 *)(unaff_r4 + 0x14c1) = 0xc801f4;
  *(undefined4 *)(unaff_r4 + 0x14c5) = 0;
  *(undefined4 *)(unaff_r4 + 0x14c9) = 0x30001;
  *(undefined4 *)(unaff_r4 + 0x14cd) = 0x30003;
  *(undefined2 *)(unaff_r4 + 0x14dd) = 0;
  *(undefined4 *)(unaff_r4 + 0x14d9) = 0;
  *(undefined4 *)(unaff_r4 + 0x14d5) = 0;
  *(undefined4 *)(unaff_r4 + 0x14d1) = 0;
  *(undefined4 *)(unaff_r4 + 0x14df) = 0x1270003;
  *(undefined2 *)(unaff_r4 + 0x14e3) = 0xb4;
  *(undefined2 *)(unaff_r4 + 0x14ed) = 0;
  *(undefined4 *)(unaff_r4 + 0x14e9) = 0;
  *(undefined4 *)(unaff_r4 + 0x14e5) = 0;
  *(undefined4 *)(unaff_r4 + 0x14ef) = 0x14c;
  *(undefined4 *)(unaff_r4 + 0x14f3) = 1;
  *(undefined4 *)(unaff_r4 + 0x14f7) = 0x190001;
  __aeabi_memclr(unaff_r4 + 0x14fb,0x34);
  return;
}



/* =========================================================================
 * 0x08022050  profile3_memset_zero  [flash_crc]
 * size=26 bytes
 * ========================================================================= */

/* MISFILED: memsets profile3 block 0x200050A5 length 0x50E [high] */

void profile3_memset_zero(void)

{
  __aeabi_memclr(&DAT_200050a5,0x50e);
  return;
}



/* =========================================================================
 * 0x08022322  can_config_apply_flash_cmd  [flash_crc]
 * size=404 bytes
 * ========================================================================= */

/* Applies CAN mailbox config to flash, forwards flash-save cmd [med] */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
void can_config_apply_flash_cmd(void)

{
  undefined2 *puVar1;
  undefined4 uVar2;
  
  g_hw_state._0_2_ = DAT_20003e16;
  g_hw_state._2_2_ = DAT_20003e19;
  _DAT_200009f0 = _DAT_20003dfd;
  DAT_200009f2 = *DAT_20003e3c;
  DAT_200009f3 = DAT_20003e48;
  DAT_20000a08 = DAT_20003dfc;
  DAT_200009fa = DAT_20003e04;
  DAT_200009fb = DAT_20003e03;
  if (DAT_20004160 != '\0') {
    if (DAT_20004160 == '\x02') {
      puVar1 = (undefined2 *)&DAT_20008bd4;
      uVar2 = 0x200;
    }
    else {
      __aeabi_memclr(&DAT_20008be6,0x2e);
      puVar1 = &DAT_20008c54;
      uVar2 = 0x180;
    }
    __aeabi_memclr(puVar1,uVar2);
    _DAT_20008c54 = 0xffffffff;
    DAT_20004160 = -1;
  }
  if ((short)DAT_20008bdc != (short)DAT_20003e8c) {
    DAT_20008bdc._0_2_ = (short)DAT_20003e8c;
    DAT_20008bdc._2_2_ = DAT_20003e8c._2_2_;
    DAT_20008be0 = DAT_20003e90;
    _DAT_20008c14 = _DAT_20003e9c;
    _DAT_20008c18 = _DAT_20003ea0;
    ram0x20008c1c = ram0x20003ea4;
    ram0x20008c20 = ram0x20003ea8;
    DAT_20008c22._2_2_ = DAT_20003eaa._2_2_;
    DAT_20008c28._0_2_ = (undefined2)DAT_20003eae;
    ram0x20008c2a = ram0x20003eb0;
    DAT_20008c30 = DAT_20003eb4;
    DAT_20008c2e = DAT_20003eb6;
    DAT_20008c46 = DAT_20003eb8;
    DAT_20008bd8 = DAT_20003e88;
    DAT_20008c26 = DAT_20003eba;
    DAT_20008c34 = DAT_20003ebc;
    DAT_20008c38 = DAT_20003ec0;
    DAT_20008c3c._0_2_ = (undefined2)DAT_20003ec4;
    ram0x20008c3e = ram0x20003ec6;
    ram0x20008c42 = ram0x20003eca;
    _DAT_20008c4a = _DAT_20003ece;
    _DAT_20008c4e = _DAT_20003ed2;
    _DAT_20008c54 = (uint)CONCAT12(DAT_200040f6,(ushort)DAT_200040f7);
  }
  if (*DAT_20003ed8 != '\0') {
    DAT_20000a2e = *DAT_20003ed8;
    *DAT_20003ed8 = '\0';
  }
  return;
}



