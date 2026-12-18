/* Decompiled C: subsystem stdlib (firmware.elf) */

/* Function names, comments and grouping refreshed from symbols.json after the
 * Ghidra export; the decompiled code itself is unchanged. */

/* =========================================================================
 * 0x0800AA4C  memcpy  [stdlib]
 * size=36 bytes
 * ========================================================================= */

/* ARMCC memcpy entry; copies src->dst for n bytes, returns dst [high] */

undefined8 memcpy(uint *param_1,uint *param_2,uint param_3,uint param_4)

{
  bool bVar1;
  uint *puVar2;
  uint *puVar3;
  uint *puVar4;
  byte *pbVar5;
  byte bVar6;
  undefined2 uVar7;
  byte in_r12;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  bool bVar13;
  
  puVar4 = param_2;
  if (3 < param_3) {
    uVar8 = (uint)param_1 & 3;
    puVar2 = param_1;
    uVar9 = uVar8;
    if (uVar8 != 0) {
      bVar6 = (byte)*param_2;
      puVar4 = (uint *)((int)param_2 + 1);
      if (uVar8 < 3) {
        puVar4 = (uint *)((int)param_2 + 2);
        uVar9 = (uint)*(byte *)((int)param_2 + 1);
      }
      *(byte *)param_1 = bVar6;
      param_2 = puVar4;
      if (uVar8 < 2) {
        param_2 = (uint *)((int)puVar4 + 1);
        bVar6 = (byte)*puVar4;
      }
      param_3 = (param_3 + uVar8) - 4;
      puVar4 = (uint *)((int)param_1 + 1);
      if (uVar8 < 3) {
        puVar4 = (uint *)((int)param_1 + 2);
        *(byte *)((int)param_1 + 1) = (byte)uVar9;
      }
      puVar2 = puVar4;
      if (uVar8 < 2) {
        puVar2 = (uint *)((int)puVar4 + 1);
        *(byte *)puVar4 = bVar6;
      }
    }
    param_4 = (uint)param_2 & 3;
    if (param_4 == 0) {
      uVar9 = 0;
      while (uVar8 = param_3 - 0x20, 0x1f < param_3) {
        uVar9 = param_2[1];
        uVar10 = param_2[2];
        uVar11 = param_2[3];
        *puVar2 = *param_2;
        puVar2[1] = uVar9;
        puVar2[2] = uVar10;
        puVar2[3] = uVar11;
        uVar9 = param_2[4];
        uVar10 = param_2[5];
        uVar11 = param_2[6];
        uVar12 = param_2[7];
        param_2 = param_2 + 8;
        puVar2[4] = uVar9;
        puVar2[5] = uVar10;
        puVar2[6] = uVar11;
        puVar2[7] = uVar12;
        puVar2 = puVar2 + 8;
        param_3 = uVar8;
      }
      if ((uVar8 & 0x10) != 0) {
        uVar9 = *param_2;
        uVar10 = param_2[1];
        uVar11 = param_2[2];
        uVar12 = param_2[3];
        param_2 = param_2 + 4;
        *puVar2 = uVar9;
        puVar2[1] = uVar10;
        puVar2[2] = uVar11;
        puVar2[3] = uVar12;
        puVar2 = puVar2 + 4;
      }
      if ((int)(param_3 << 0x1c) < 0) {
        uVar9 = *param_2;
        uVar10 = param_2[1];
        param_2 = param_2 + 2;
        *puVar2 = uVar9;
        puVar2[1] = uVar10;
        puVar2 = puVar2 + 2;
      }
      puVar3 = puVar2;
      puVar4 = param_2;
      if ((uVar8 & 4) != 0) {
        puVar4 = param_2 + 1;
        uVar9 = *param_2;
        puVar3 = puVar2 + 1;
        *puVar2 = uVar9;
      }
      uVar7 = (undefined2)uVar9;
      if ((uVar8 & 3) != 0) {
        bVar1 = (uVar8 & 2) != 0;
        param_3 = param_3 << 0x1f;
        bVar13 = (int)param_3 < 0;
        puVar2 = puVar4;
        if (bVar1) {
          puVar2 = (uint *)((int)puVar4 + 2);
          uVar7 = (undefined2)*puVar4;
        }
        puVar4 = puVar2;
        if (bVar13) {
          puVar4 = (uint *)((int)puVar2 + 1);
          param_3 = (uint)(byte)*puVar2;
        }
        puVar2 = puVar3;
        if (bVar1) {
          puVar2 = (uint *)((int)puVar3 + 2);
          *(undefined2 *)puVar3 = uVar7;
        }
        puVar3 = puVar2;
        if (bVar13) {
          puVar3 = (uint *)((int)puVar2 + 1);
          *(byte *)puVar2 = (byte)param_3;
        }
        return CONCAT44(puVar4,puVar3);
      }
      return CONCAT44(puVar4,puVar3);
    }
    while( true ) {
      in_r12 = (byte)uVar9;
      if (param_3 < 8) break;
      puVar4 = param_2 + 1;
      param_4 = *param_2;
      param_2 = param_2 + 2;
      uVar9 = *puVar4;
      *puVar2 = param_4;
      puVar2[1] = uVar9;
      puVar2 = puVar2 + 2;
      param_3 = param_3 - 8;
    }
    param_3 = param_3 - 4;
    param_1 = puVar2;
    puVar4 = param_2;
    if (-1 < (int)param_3) {
      puVar4 = param_2 + 1;
      param_4 = *param_2;
      param_1 = puVar2 + 1;
      *puVar2 = param_4;
    }
  }
  bVar6 = (byte)param_4;
  bVar1 = (param_3 & 2) != 0;
  param_3 = param_3 << 0x1f;
  bVar13 = (int)param_3 < 0;
  if (bVar1) {
    pbVar5 = (byte *)((int)puVar4 + 1);
    bVar6 = (byte)*puVar4;
    puVar4 = (uint *)((int)puVar4 + 2);
    in_r12 = *pbVar5;
  }
  puVar2 = puVar4;
  if (bVar13) {
    puVar2 = (uint *)((int)puVar4 + 1);
    param_3 = (uint)(byte)*puVar4;
  }
  if (bVar1) {
    pbVar5 = (byte *)((int)param_1 + 1);
    *(byte *)param_1 = bVar6;
    param_1 = (uint *)((int)param_1 + 2);
    *pbVar5 = in_r12;
  }
  puVar4 = param_1;
  if (bVar13) {
    puVar4 = (uint *)((int)param_1 + 1);
    *(byte *)param_1 = (byte)param_3;
  }
  return CONCAT44(puVar2,puVar4);
}



/* =========================================================================
 * 0x0800AA70  memcpy_dst_align_loop  [stdlib]
 * size=100 bytes
 * ========================================================================= */

/* INTERIOR of memcpy; dst-aligned fast loop for n>=4 [high] */

undefined8 memcpy_dst_align_loop(uint *param_1,uint *param_2,int param_3,byte param_4)

{
  bool bVar1;
  byte bVar2;
  uint *puVar3;
  uint *puVar4;
  uint *puVar5;
  uint *puVar6;
  byte *pbVar7;
  uint uVar8;
  undefined2 uVar9;
  uint uVar10;
  byte bVar11;
  uint in_r12;
  uint uVar12;
  uint uVar13;
  uint uVar14;
  bool in_ZR;
  bool in_CY;
  bool bVar15;
  
  puVar6 = param_2;
  if (in_CY == false) {
    puVar6 = (uint *)((int)param_2 + 1);
    param_4 = (byte)*param_2;
  }
  puVar3 = param_1;
  if (!in_CY || in_ZR) {
    puVar3 = (uint *)((int)param_1 + 1);
    *(byte *)param_1 = (byte)in_r12;
  }
  puVar4 = puVar3;
  if (in_CY == false) {
    puVar4 = (uint *)((int)puVar3 + 1);
    *(byte *)puVar3 = param_4;
  }
  uVar10 = (uint)puVar6 & 3;
  if (uVar10 != 0) {
    uVar12 = param_3 - 0xc;
    uVar13 = param_3 - 4U;
    while (uVar8 = uVar12, bVar11 = (byte)in_r12, 7 < uVar13) {
      puVar3 = puVar6 + 1;
      uVar10 = *puVar6;
      puVar6 = puVar6 + 2;
      in_r12 = *puVar3;
      *puVar4 = uVar10;
      puVar4[1] = in_r12;
      puVar4 = puVar4 + 2;
      uVar12 = uVar8 - 8;
      uVar13 = uVar8;
    }
    puVar5 = puVar4;
    puVar3 = puVar6;
    if (-1 < (int)(uVar8 + 4)) {
      puVar3 = puVar6 + 1;
      uVar10 = *puVar6;
      puVar5 = puVar4 + 1;
      *puVar4 = uVar10;
    }
    bVar2 = (byte)uVar10;
    bVar1 = (uVar8 + 4 & 2) != 0;
    uVar8 = uVar8 << 0x1f;
    bVar15 = (int)uVar8 < 0;
    if (bVar1) {
      pbVar7 = (byte *)((int)puVar3 + 1);
      bVar2 = (byte)*puVar3;
      puVar3 = (uint *)((int)puVar3 + 2);
      bVar11 = *pbVar7;
    }
    puVar6 = puVar3;
    if (bVar15) {
      puVar6 = (uint *)((int)puVar3 + 1);
      uVar8 = (uint)(byte)*puVar3;
    }
    if (bVar1) {
      pbVar7 = (byte *)((int)puVar5 + 1);
      *(byte *)puVar5 = bVar2;
      puVar5 = (uint *)((int)puVar5 + 2);
      *pbVar7 = bVar11;
    }
    puVar3 = puVar5;
    if (bVar15) {
      puVar3 = (uint *)((int)puVar5 + 1);
      *(byte *)puVar5 = (byte)uVar8;
    }
    return CONCAT44(puVar6,puVar3);
  }
  uVar10 = 0;
  uVar12 = param_3 - 0x24;
  uVar13 = param_3 - 4U;
  while (uVar8 = uVar12, 0x1f < uVar13) {
    uVar10 = puVar6[1];
    uVar12 = puVar6[2];
    uVar13 = puVar6[3];
    *puVar4 = *puVar6;
    puVar4[1] = uVar10;
    puVar4[2] = uVar12;
    puVar4[3] = uVar13;
    uVar10 = puVar6[4];
    uVar12 = puVar6[5];
    uVar13 = puVar6[6];
    uVar14 = puVar6[7];
    puVar6 = puVar6 + 8;
    puVar4[4] = uVar10;
    puVar4[5] = uVar12;
    puVar4[6] = uVar13;
    puVar4[7] = uVar14;
    puVar4 = puVar4 + 8;
    uVar12 = uVar8 - 0x20;
    uVar13 = uVar8;
  }
  if ((uVar8 & 0x10) != 0) {
    uVar10 = *puVar6;
    uVar12 = puVar6[1];
    uVar13 = puVar6[2];
    uVar14 = puVar6[3];
    puVar6 = puVar6 + 4;
    *puVar4 = uVar10;
    puVar4[1] = uVar12;
    puVar4[2] = uVar13;
    puVar4[3] = uVar14;
    puVar4 = puVar4 + 4;
  }
  if ((int)(uVar8 << 0x1c) < 0) {
    uVar10 = *puVar6;
    uVar12 = puVar6[1];
    puVar6 = puVar6 + 2;
    *puVar4 = uVar10;
    puVar4[1] = uVar12;
    puVar4 = puVar4 + 2;
  }
  puVar5 = puVar4;
  puVar3 = puVar6;
  if ((uVar8 & 4) != 0) {
    puVar3 = puVar6 + 1;
    uVar10 = *puVar6;
    puVar5 = puVar4 + 1;
    *puVar4 = uVar10;
  }
  uVar9 = (undefined2)uVar10;
  if ((uVar8 & 3) == 0) {
    return CONCAT44(puVar3,puVar5);
  }
  bVar1 = (uVar8 & 2) != 0;
  uVar8 = uVar8 << 0x1f;
  bVar15 = (int)uVar8 < 0;
  puVar6 = puVar3;
  if (bVar1) {
    puVar6 = (uint *)((int)puVar3 + 2);
    uVar9 = (undefined2)*puVar3;
  }
  puVar3 = puVar6;
  if (bVar15) {
    puVar3 = (uint *)((int)puVar6 + 1);
    uVar8 = (uint)(byte)*puVar6;
  }
  puVar6 = puVar5;
  if (bVar1) {
    puVar6 = (uint *)((int)puVar5 + 2);
    *(undefined2 *)puVar5 = uVar9;
  }
  puVar4 = puVar6;
  if (bVar15) {
    puVar4 = (uint *)((int)puVar6 + 1);
    *(byte *)puVar6 = (byte)uVar8;
  }
  return CONCAT44(puVar3,puVar4);
}



/* =========================================================================
 * 0x0800AA94  memcpy_src_align_loop  [stdlib]
 * size=1 bytes
 * ========================================================================= */

/* INTERIOR of memcpy; src-aligned word-copy loop [high] */

undefined8 memcpy_src_align_loop(uint *param_1,uint *param_2,uint param_3,int param_4)

{
  bool bVar1;
  byte bVar2;
  uint *puVar3;
  uint *puVar4;
  byte *pbVar5;
  uint *puVar6;
  uint *puVar7;
  uint uVar8;
  uint uVar9;
  bool bVar10;
  
  uVar8 = param_4 - 4;
  while( true ) {
    puVar7 = param_2 + 1;
    uVar9 = *param_2;
    *param_1 = uVar8;
    param_1[1] = uVar9;
    puVar4 = param_1 + 2;
    if (param_3 < 8) break;
    param_2 = param_2 + 2;
    uVar8 = *puVar7;
    param_1 = puVar4;
    param_3 = param_3 - 8;
  }
  puVar3 = puVar4;
  puVar6 = puVar7;
  if (-1 < (int)(param_3 - 4)) {
    puVar6 = param_2 + 2;
    uVar8 = *puVar7;
    puVar3 = param_1 + 3;
    *puVar4 = uVar8;
  }
  bVar2 = (byte)uVar8;
  bVar1 = (param_3 - 4 & 2) != 0;
  param_3 = param_3 * -0x80000000;
  bVar10 = (int)param_3 < 0;
  if (bVar1) {
    pbVar5 = (byte *)((int)puVar6 + 1);
    bVar2 = (byte)*puVar6;
    puVar6 = (uint *)((int)puVar6 + 2);
    uVar9 = (uint)*pbVar5;
  }
  puVar7 = puVar6;
  if (bVar10) {
    puVar7 = (uint *)((int)puVar6 + 1);
    param_3 = (uint)(byte)*puVar6;
  }
  if (bVar1) {
    pbVar5 = (byte *)((int)puVar3 + 1);
    *(byte *)puVar3 = bVar2;
    puVar3 = (uint *)((int)puVar3 + 2);
    *pbVar5 = (byte)uVar9;
  }
  puVar4 = puVar3;
  if (bVar10) {
    puVar4 = (uint *)((int)puVar3 + 1);
    *(byte *)puVar3 = (byte)param_3;
  }
  return CONCAT44(puVar7,puVar4);
}



/* =========================================================================
 * 0x0800AAB8  memcpy_tail_bytes  [stdlib]
 * size=1 bytes
 * ========================================================================= */

/* INTERIOR of memcpy; tail copy of remaining 1-3 bytes [high] */

undefined8
memcpy_tail_bytes(undefined1 *param_1,undefined1 *param_2,undefined1 param_3,int param_4)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined1 in_r12;
  
  iVar3 = param_4 + -1;
  puVar1 = param_2;
  if (param_4 != 0) {
    puVar1 = param_2 + 1;
    in_r12 = *param_2;
  }
  puVar2 = puVar1;
  if (iVar3 < 0) {
    puVar2 = puVar1 + 1;
    param_3 = *puVar1;
  }
  if (param_4 != 0) {
    puVar1 = param_1 + 1;
    *param_1 = (char)iVar3;
    param_1 = param_1 + 2;
    *puVar1 = in_r12;
  }
  puVar1 = param_1;
  if (iVar3 < 0) {
    puVar1 = param_1 + 1;
    *param_1 = param_3;
  }
  return CONCAT44(puVar2,puVar1);
}



/* =========================================================================
 * 0x0800AAD6  __aeabi_memclr  [stdlib]
 * size=68 bytes
 * ========================================================================= */

/* ARMCC memclr(dst, n): TWO args, always zeroes; not C memset(dst, v, n) [high] */

undefined4 * __aeabi_memclr(undefined4 *param_1,uint param_2)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined1 *puVar3;
  uint uVar4;
  int iVar5;
  bool bVar6;
  
  if (param_2 < 4) {
    if ((param_2 & 2) != 0) {
      puVar3 = (undefined1 *)((int)param_1 + 1);
      *(undefined1 *)param_1 = 0;
      param_1 = (undefined4 *)((int)param_1 + 2);
      *puVar3 = 0;
    }
    puVar1 = param_1;
    if ((int)(param_2 << 0x1f) < 0) {
      puVar1 = (undefined4 *)((int)param_1 + 1);
      *(undefined1 *)param_1 = 0;
    }
    return puVar1;
  }
  if (((uint)param_1 & 3) == 0) {
    bVar6 = 0x1f < param_2;
    param_2 = param_2 - 0x20;
    do {
      if (bVar6) {
        *param_1 = 0;
        param_1[1] = 0;
        param_1[2] = 0;
        param_1[3] = 0;
        param_1[4] = 0;
        param_1[5] = 0;
        param_1[6] = 0;
        param_1[7] = 0;
        param_1 = param_1 + 8;
        bVar6 = 0x1f < param_2;
        param_2 = param_2 - 0x20;
      }
    } while (bVar6);
    if ((param_2 & 0x10) != 0) {
      *param_1 = 0;
      param_1[1] = 0;
      param_1[2] = 0;
      param_1[3] = 0;
      param_1 = param_1 + 4;
    }
    if ((int)(param_2 << 0x1c) < 0) {
      *param_1 = 0;
      param_1[1] = 0;
      param_1 = param_1 + 2;
    }
    uVar4 = param_2 << 0x1e;
    puVar1 = param_1;
    if ((param_2 << 0x1c & 0x40000000) != 0) {
      puVar1 = param_1 + 1;
      *param_1 = 0;
    }
    if (uVar4 != 0) {
      puVar2 = puVar1;
      if ((int)uVar4 < 0) {
        puVar2 = (undefined4 *)((int)puVar1 + 2);
        *(undefined2 *)puVar1 = 0;
      }
      puVar1 = puVar2;
      if ((uVar4 & 0x40000000) != 0) {
        puVar1 = (undefined4 *)((int)puVar2 + 1);
        *(undefined1 *)puVar2 = 0;
      }
      return puVar1;
    }
    return puVar1;
  }
  iVar5 = 4 - ((uint)param_1 & 3);
  puVar1 = param_1;
  if (iVar5 != 2) {
    puVar1 = (undefined4 *)((int)param_1 + 1);
    *(undefined1 *)param_1 = 0;
  }
  puVar2 = puVar1;
  if (1 < iVar5) {
    puVar2 = (undefined4 *)((int)puVar1 + 2);
    *(undefined2 *)puVar1 = 0;
  }
  puVar1 = (undefined4 *)memset_aligned_loop(puVar2,param_2 - iVar5);
  return puVar1;
}



/* =========================================================================
 * 0x0800AB1A  __aeabi_memclr4  [stdlib]
 * size=4 bytes
 * ========================================================================= */

/* ARMCC memclr4(dst, n): TWO args, word-aligned dst; also a branch target of memclr [high] */

undefined4 * __aeabi_memclr4(undefined4 *param_1,uint param_2)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  uint uVar3;
  bool bVar4;
  
  bVar4 = 0x1f < param_2;
  param_2 = param_2 - 0x20;
  do {
    if (bVar4) {
      *param_1 = 0;
      param_1[1] = 0;
      param_1[2] = 0;
      param_1[3] = 0;
      param_1[4] = 0;
      param_1[5] = 0;
      param_1[6] = 0;
      param_1[7] = 0;
      param_1 = param_1 + 8;
      bVar4 = 0x1f < param_2;
      param_2 = param_2 - 0x20;
    }
  } while (bVar4);
  if ((param_2 & 0x10) != 0) {
    *param_1 = 0;
    param_1[1] = 0;
    param_1[2] = 0;
    param_1[3] = 0;
    param_1 = param_1 + 4;
  }
  if ((int)(param_2 << 0x1c) < 0) {
    *param_1 = 0;
    param_1[1] = 0;
    param_1 = param_1 + 2;
  }
  uVar3 = param_2 << 0x1e;
  puVar2 = param_1;
  if ((param_2 << 0x1c & 0x40000000) != 0) {
    puVar2 = param_1 + 1;
    *param_1 = 0;
  }
  if (uVar3 != 0) {
    puVar1 = puVar2;
    if ((int)uVar3 < 0) {
      puVar1 = (undefined4 *)((int)puVar2 + 2);
      *(undefined2 *)puVar2 = 0;
    }
    puVar2 = puVar1;
    if ((uVar3 & 0x40000000) != 0) {
      puVar2 = (undefined4 *)((int)puVar1 + 1);
      *(undefined1 *)puVar1 = 0;
    }
    return puVar2;
  }
  return puVar2;
}



/* =========================================================================
 * 0x0800AB1E  memset_aligned_loop  [stdlib]
 * size=74 bytes
 * ========================================================================= */

/* INTERIOR of memset; aligned store loop for n>=4 [high] */

undefined4 * memset_aligned_loop(undefined4 *param_1,uint param_2,undefined4 param_3)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  uint uVar3;
  bool bVar4;
  
  bVar4 = 0x1f < param_2;
  param_2 = param_2 - 0x20;
  do {
    if (bVar4) {
      *param_1 = param_3;
      param_1[1] = param_3;
      param_1[2] = param_3;
      param_1[3] = param_3;
      param_1[4] = param_3;
      param_1[5] = param_3;
      param_1[6] = param_3;
      param_1[7] = param_3;
      param_1 = param_1 + 8;
      bVar4 = 0x1f < param_2;
      param_2 = param_2 - 0x20;
    }
  } while (bVar4);
  if ((param_2 & 0x10) != 0) {
    *param_1 = param_3;
    param_1[1] = param_3;
    param_1[2] = param_3;
    param_1[3] = param_3;
    param_1 = param_1 + 4;
  }
  if ((int)(param_2 << 0x1c) < 0) {
    *param_1 = param_3;
    param_1[1] = param_3;
    param_1 = param_1 + 2;
  }
  uVar3 = param_2 << 0x1e;
  puVar2 = param_1;
  if ((param_2 << 0x1c & 0x40000000) != 0) {
    puVar2 = param_1 + 1;
    *param_1 = param_3;
  }
  if (uVar3 != 0) {
    puVar1 = puVar2;
    if ((int)uVar3 < 0) {
      puVar1 = (undefined4 *)((int)puVar2 + 2);
      *(short *)puVar2 = (short)param_3;
    }
    puVar2 = puVar1;
    if ((uVar3 & 0x40000000) != 0) {
      puVar2 = (undefined4 *)((int)puVar1 + 1);
      *(char *)puVar1 = (char)param_3;
    }
    return puVar2;
  }
  return puVar2;
}



/* =========================================================================
 * 0x0800AB6E  memcpy_both_aligned_loop  [stdlib]
 * size=100 bytes
 * ========================================================================= */

/* INTERIOR of memcpy; both-aligned 8-byte copy loop [high] */

undefined8 memcpy_both_aligned_loop(undefined4 *param_1,byte *param_2,uint param_3,undefined4 param_4)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  byte *pbVar3;
  byte *pbVar4;
  uint uVar5;
  undefined2 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  undefined4 uVar9;
  bool bVar10;
  bool bVar11;
  
  uVar5 = param_3 - 0x20;
  if (0x1f < param_3) {
    do {
      uVar7 = *(undefined4 *)(param_2 + 4);
      uVar8 = *(undefined4 *)(param_2 + 8);
      uVar9 = *(undefined4 *)(param_2 + 0xc);
      *param_1 = *(undefined4 *)param_2;
      param_1[1] = uVar7;
      param_1[2] = uVar8;
      param_1[3] = uVar9;
      param_4 = *(undefined4 *)(param_2 + 0x10);
      uVar7 = *(undefined4 *)(param_2 + 0x14);
      uVar8 = *(undefined4 *)(param_2 + 0x18);
      uVar9 = *(undefined4 *)(param_2 + 0x1c);
      param_2 = param_2 + 0x20;
      param_1[4] = param_4;
      param_1[5] = uVar7;
      param_1[6] = uVar8;
      param_1[7] = uVar9;
      param_1 = param_1 + 8;
      bVar11 = 0x1f < uVar5;
      uVar5 = uVar5 - 0x20;
    } while (bVar11);
  }
  if ((uVar5 & 0x10) != 0) {
    param_4 = *(undefined4 *)param_2;
    uVar7 = *(undefined4 *)(param_2 + 4);
    uVar8 = *(undefined4 *)(param_2 + 8);
    uVar9 = *(undefined4 *)(param_2 + 0xc);
    param_2 = param_2 + 0x10;
    *param_1 = param_4;
    param_1[1] = uVar7;
    param_1[2] = uVar8;
    param_1[3] = uVar9;
    param_1 = param_1 + 4;
  }
  if ((int)(uVar5 << 0x1c) < 0) {
    param_4 = *(undefined4 *)param_2;
    uVar7 = *(undefined4 *)(param_2 + 4);
    param_2 = param_2 + 8;
    *param_1 = param_4;
    param_1[1] = uVar7;
    param_1 = param_1 + 2;
  }
  puVar2 = param_1;
  pbVar3 = param_2;
  if ((uVar5 & 4) != 0) {
    pbVar3 = param_2 + 4;
    param_4 = *(undefined4 *)param_2;
    puVar2 = param_1 + 1;
    *param_1 = param_4;
  }
  uVar6 = (undefined2)param_4;
  if ((uVar5 & 3) != 0) {
    bVar11 = (uVar5 & 2) != 0;
    uVar5 = uVar5 << 0x1f;
    bVar10 = (int)uVar5 < 0;
    pbVar4 = pbVar3;
    if (bVar11) {
      pbVar4 = pbVar3 + 2;
      uVar6 = *(undefined2 *)pbVar3;
    }
    pbVar3 = pbVar4;
    if (bVar10) {
      pbVar3 = pbVar4 + 1;
      uVar5 = (uint)*pbVar4;
    }
    puVar1 = puVar2;
    if (bVar11) {
      puVar1 = (undefined4 *)((int)puVar2 + 2);
      *(undefined2 *)puVar2 = uVar6;
    }
    puVar2 = puVar1;
    if (bVar10) {
      puVar2 = (undefined4 *)((int)puVar1 + 1);
      *(char *)puVar1 = (char)uVar5;
    }
    return CONCAT44(pbVar3,puVar2);
  }
  return CONCAT44(pbVar3,puVar2);
}



/* =========================================================================
 * 0x08022C70  __aeabi_ddiv  [stdlib]
 * size=502 bytes
 * ========================================================================= */

/* ARM EABI software double-precision floating-point division */

longlong __aeabi_ddiv(uint param_1,uint param_2,uint param_3,uint param_4)

{
  longlong lVar1;
  ulonglong uVar2;
  uint uVar3;
  uint extraout_r3;
  uint uVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  int iVar8;
  uint uVar9;
  int iVar10;
  int iVar11;
  uint unaff_lr;
  uint uVar12;
  bool bVar13;
  
  if ((~(param_2 >> 4) & 0x7ff0000) == 0 || (~(param_4 >> 4) & 0x7ff0000) == 0) {
    __aeabi_dadd_core();
    param_2 = extraout_r3;
  }
  else {
    uVar4 = param_2 >> 4 & 0x7ff0000;
    bVar13 = uVar4 == 0;
    uVar7 = param_2 ^ param_4;
    uVar6 = uVar7 >> 0x1f;
    if (!bVar13) {
      uVar7 = param_4 >> 4 & 0x7ff0000;
      bVar13 = uVar7 == 0;
    }
    if (bVar13) {
      if ((param_2 & 0x7ff00000) == 0) {
        if ((param_4 & 0x7ff00000) == 0) {
          return 0x7ff8000000000000;
        }
        return (ulonglong)((param_2 ^ param_4) & 0x80000000) << 0x20;
      }
      param_2 = param_2 ^ param_4;
    }
    else {
      iVar5 = (uVar4 | uVar6) - uVar7;
      uVar6 = iVar5 + 0x3fe0000;
      uVar7 = param_4 << 0xb | 0x80000000;
      uVar4 = param_2 << 0xb | 0x80000000 | param_1 >> 0x15;
      uVar3 = uVar7 | param_3 >> 0x15;
      if (uVar4 == uVar3 && param_1 * 0x800 == param_3 * 0x800) {
        uVar3 = 0x100000;
        uVar4 = 0;
      }
      else {
        uVar9 = (uint)*(byte *)((uVar7 >> 0x18) + 0x8022e18);
        uVar9 = uVar9 * (0x1000000 - uVar9 * (uVar7 >> 0x10)) >> 0xf;
        iVar10 = (int)((ulonglong)uVar9 * (ulonglong)uVar3);
        iVar8 = -(int)((ulonglong)uVar9 * (ulonglong)uVar3 >> 0x20);
        iVar11 = iVar8 + 0x10000;
        if (iVar10 != 0) {
          iVar11 = iVar8 + 0xffff;
        }
        uVar9 = uVar9 * iVar11 + (int)((ulonglong)uVar9 * (ulonglong)(uint)-iVar10 >> 0x20);
        lVar1 = (ulonglong)uVar9 * (ulonglong)uVar3 +
                ((ulonglong)uVar9 * (ulonglong)(param_3 * 0x800) >> 0x20);
        iVar10 = (int)lVar1;
        iVar8 = -(int)((ulonglong)lVar1 >> 0x20);
        uVar3 = iVar8 + 0x80000000;
        if (iVar10 != 0) {
          uVar3 = iVar8 + 0x7fffffff;
        }
        uVar2 = (ulonglong)uVar9 * (ulonglong)uVar3 +
                ((ulonglong)uVar9 * (ulonglong)(uint)-iVar10 >> 0x20);
        uVar9 = (uint)(uVar2 >> 0x20);
        uVar3 = (uint)((ulonglong)uVar4 * (uVar2 & 0xffffffff) >> 0x20);
        uVar12 = (uint)((ulonglong)(param_1 * 0x800) * (ulonglong)uVar9 >> 0x20);
        uVar2 = (ulonglong)uVar4 * (ulonglong)uVar9 +
                (ulonglong)CONCAT14(CARRY4(uVar3,uVar12),uVar3 + uVar12);
        iVar8 = (int)(uVar2 >> 0x20);
        unaff_lr = iVar8 + 0x70000000;
        if (!SCARRY4(iVar8,0x70000000)) {
          uVar6 = iVar5 + 0x3fd0000;
          uVar2 = CONCAT44(iVar8 * 2 + (uint)((uVar2 & 0x80000000) != 0),(int)uVar2 << 1);
        }
        uVar3 = (uint)(uVar2 + 0x80 >> 0x20);
        uVar4 = (uint)(uVar2 + 0x80) >> 8 | uVar3 * 0x1000000;
        uVar3 = uVar3 >> 8;
        if ((int)uVar2 * 0x1000000 + 0x91000000U < 0x10000001) {
          uVar9 = param_3 & 0x1fffff | (param_3 >> 0x15) << 0x15;
          iVar5 = uVar3 * uVar9 +
                  uVar4 * (uVar7 >> 0xb) + (int)((ulonglong)uVar4 * (ulonglong)uVar9 >> 0x20);
          if (-1 < (int)unaff_lr) {
            iVar5 = iVar5 + (param_1 & 0x1fffff) * -0x100000;
          }
          unaff_lr = iVar5 + (param_1 & 0x1fffff) * -0x100000 +
                     (uVar7 >> 0xc) +
                     (uint)CARRY4((uint)((ulonglong)uVar4 * (ulonglong)uVar9),
                                  uVar9 >> 1 | (uVar7 >> 0xb) << 0x1f);
          if ((int)unaff_lr < 0) {
            bVar13 = 0xfffffffe < uVar4;
            uVar4 = uVar4 + 1;
            uVar3 = uVar3 + bVar13;
          }
        }
      }
      iVar5 = uVar3 + uVar6 * -0x80000000 + (uVar6 & 0xfffffffe) * 0x10;
      if ((uVar6 & 0xfffffffe) < 0x7f00001) {
        return CONCAT44(iVar5,uVar4);
      }
      if (-1 < (int)uVar6) {
        unaff_lr = iVar5 + 0x100000;
      }
      if (-1 < (int)uVar6 && -1 < (int)(unaff_lr ^ uVar6 << 0x1f)) {
        return CONCAT44(iVar5,uVar4);
      }
      if ((int)uVar6 < 0) {
        return (ulonglong)(iVar5 + 0x60000000U & 0x80000000) << 0x20;
      }
      param_2 = iVar5 + 0xa0000000;
    }
  }
  return (ulonglong)((uint)((int)param_2 < 0) << 0x1f | 0x7ff00000) << 0x20;
}



/* =========================================================================
 * 0x08022E66  __aeabi_dadd  [stdlib]
 * size=22 bytes
 * ========================================================================= */

/* Software double add; delegates to dadd_core, fixes NaN/Inf [high] */

void __aeabi_dadd(void)

{
  __aeabi_dadd_core();
  return;
}



/* =========================================================================
 * 0x08022FAC  __aeabi_ui2d  [stdlib]
 * size=38 bytes
 * ========================================================================= */

/* Software unsigned-int->double conversion [high] */

undefined8 __aeabi_ui2d(int param_1)

{
  uint uVar1;
  
  uVar1 = param_1 << LZCOUNT(param_1);
  if (uVar1 != 0) {
    return CONCAT44((0x41d - LZCOUNT(param_1)) * 0x100000 + (uVar1 >> 0xb),uVar1 << 0x15);
  }
  return 0;
}



/* =========================================================================
 * 0x08022FD4  __aeabi_dmul  [stdlib]
 * size=312 bytes
 * ========================================================================= */

/* Software double multiply; 64-bit mantissa product [high] */

longlong __aeabi_dmul(uint param_1,uint param_2,uint param_3,uint param_4)

{
  longlong lVar1;
  longlong lVar2;
  longlong lVar3;
  longlong lVar4;
  longlong lVar5;
  int extraout_r1;
  int iVar6;
  uint uVar7;
  uint extraout_r3;
  uint unaff_r5;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  int iVar14;
  int iVar15;
  bool bVar16;
  
  uVar13 = param_2 >> 4 & 0x7ff0000;
  bVar16 = uVar13 == 0;
  if (!bVar16) {
    unaff_r5 = param_4 >> 4 & 0x7ff0000;
    bVar16 = unaff_r5 == 0;
  }
  if (!bVar16) {
    bVar16 = uVar13 == 0x7ff0000;
  }
  if (!bVar16) {
    bVar16 = unaff_r5 == 0x7ff0000;
  }
  if (bVar16) {
    if (uVar13 != 0x7ff0000 && (param_4 >> 4 & 0x7ff0000) != 0x7ff0000) {
      return (ulonglong)((param_2 ^ param_4) & 0x80000000) << 0x20;
    }
    __aeabi_dadd_core();
    uVar13 = extraout_r1 << 2 ^ extraout_r3;
  }
  else {
    iVar14 = (uVar13 | (param_2 ^ param_4) >> 0x1f) + unaff_r5;
    uVar13 = param_2 & 0x1fffff | 0x100000;
    uVar7 = param_4 & 0x1fffff | 0x100000;
    iVar15 = iVar14 + -0x3fc0000;
    lVar1 = (ulonglong)uVar13 * (ulonglong)param_3;
    uVar11 = (uint)((ulonglong)lVar1 >> 0x20);
    lVar2 = (ulonglong)param_1 * (ulonglong)uVar7;
    uVar8 = (uint)((ulonglong)lVar2 >> 0x20);
    lVar4 = lVar1 + lVar2;
    uVar9 = (uint)((ulonglong)lVar4 >> 0x20);
    lVar3 = (ulonglong)uVar13 * (ulonglong)uVar7;
    uVar13 = (uint)lVar3;
    uVar12 = (uint)((ulonglong)param_1 * (ulonglong)param_3 >> 0x20);
    lVar5 = lVar4 + CONCAT44(uVar13,uVar12);
    uVar7 = (uint)lVar5;
    uVar10 = (uint)((ulonglong)lVar5 >> 0x20);
    uVar13 = (int)((ulonglong)lVar3 >> 0x20) +
             (uint)(CARRY4(uVar8,uVar11) ||
                   CARRY4(uVar8 + uVar11,(uint)CARRY4((uint)lVar2,(uint)lVar1))) +
             (uint)(CARRY4(uVar9,uVar13) || CARRY4(uVar9 + uVar13,(uint)CARRY4((uint)lVar4,uVar12)))
    ;
    if ((int)((ulonglong)param_1 * (ulonglong)param_3) != 0) {
      uVar7 = uVar7 | 1;
    }
    if ((uVar13 & 0x200) == 0) {
      uVar13 = uVar13 * 0x1000 | uVar10 >> 0x14;
      uVar8 = uVar10 << 0xc | uVar7 >> 0x14;
      uVar7 = uVar7 << 0xc;
      iVar6 = -4;
    }
    else {
      uVar13 = uVar13 * 0x800 | uVar10 >> 0x15;
      uVar8 = uVar10 << 0xb | uVar7 >> 0x15;
      uVar7 = uVar7 << 0xb;
      iVar6 = -3;
    }
    uVar9 = iVar6 + (iVar15 >> 0x10);
    uVar13 = uVar13 + uVar9 * 0x100000 ^ iVar14 * -0x80000000;
    if (uVar7 != 0) {
      bVar16 = (uVar7 & 0x80000000) != 0;
      if ((uVar7 & 0x7fffffff) != 0) {
        uVar7 = 0;
      }
      uVar13 = uVar13 + CARRY4(uVar8,(uint)bVar16);
      uVar8 = uVar8 + bVar16 & ~(uVar7 >> 0x1f);
    }
    if (uVar9 < 0x7fe) {
      return CONCAT44(uVar13,uVar8);
    }
    if (0x3ffffff < iVar15) {
      uVar13 = uVar13 + 0xa0000000;
    }
    if (iVar14 + -0x7fc0000 < 0 != SBORROW4(iVar15,0x4000000)) {
      return (ulonglong)(uVar13 + 0x60000000 & 0x80000000) << 0x20;
    }
  }
  return (ulonglong)((uint)((int)uVar13 < 0) << 0x1f | 0x7ff00000) << 0x20;
}



/* =========================================================================
 * 0x08023128  __aeabi_dadd_core  [stdlib]
 * size=152 bytes
 * ========================================================================= */

/* ARM EABI software double-precision add/sub core */

int __aeabi_dadd_core(int param_1,uint param_2,int param_3,uint param_4)

{
  int iVar1;
  uint unaff_r5;
  uint uVar2;
  uint uVar3;
  int unaff_lr;
  uint *puVar4;
  bool bVar5;
  
  puVar4 = (uint *)(unaff_lr + 2U & 0xfffffffc);
  uVar2 = *puVar4;
  if ((((int)uVar2 < 0) || (unaff_r5 = param_4 * 2 + (uint)(param_3 != 0), unaff_r5 < 0xffe00001))
     && (uVar3 = param_2 * 2 + (uint)(param_1 != 0), uVar3 < 0xffe00001)) {
    if (uVar3 == 0xffe00000) {
      uVar3 = ((int)param_2 >> 0x1f) * -3 + 2;
      if (unaff_r5 == 0xffe00000) {
        uVar3 = uVar3 + ((uint)(0xffdfffff < unaff_r5) - ((int)param_4 >> 0x1f));
      }
    }
    else {
      uVar3 = param_4 >> 0x1f;
    }
  }
  else {
    uVar3 = 8;
  }
  uVar2 = uVar2 >> (uVar3 * 3 & 0xff) & 7;
  switch(uVar2) {
  case 4:
    param_1 = param_3;
    param_2 = param_4;
switchD_08023194_caseD_5:
    bVar5 = CARRY4(param_2,param_2) || CARRY4(param_2 * 2,(uint)(param_1 != 0));
    uVar2 = param_2 * 2 + (uint)(param_1 != 0);
    if (uVar2 != 0) {
      bVar5 = uVar2 < 0x200001;
    }
    if (bVar5 && (uVar2 != 0 && uVar2 != 0x200000)) {
      param_1 = 0;
    }
    return param_1;
  case 5:
    goto switchD_08023194_caseD_5;
  case 6:
  case 7:
    return 0;
  default:
                    /* WARNING: Could not recover jumptable at 0x08023192. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    iVar1 = (*(code *)(puVar4 + uVar2 + 1))();
    return iVar1;
  }
}



