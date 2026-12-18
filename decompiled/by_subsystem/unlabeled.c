/* Decompiled C: subsystem unlabeled (firmware.elf) */

/* Function names, comments and grouping refreshed from symbols.json after the
 * Ghidra export; the decompiled code itself is unchanged. */

/* =========================================================================
 * 0x08022F20  FUN_08022f20  [unlabeled]
 * size=92 bytes  (auto-discovered, not in symbols.json)
 * ========================================================================= */

uint FUN_08022f20(uint param_1,int param_2)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  undefined2 *unaff_r4;
  uint uVar4;
  bool bVar5;
  bool bVar6;
  
  iVar2 = ((uint)(param_2 << 1) >> 0x15) - 0x400;
  bVar6 = SBORROW4(0x1e,iVar2);
  iVar1 = -iVar2;
  uVar3 = iVar1 + 0x1e;
  bVar5 = uVar3 == 0;
  uVar4 = uVar3;
  if (!bVar5 && iVar2 < 0x1f) {
    bVar6 = SBORROW4(0x21,uVar3);
    uVar4 = 0x21 - uVar3;
    bVar5 = uVar3 == 0x21;
  }
  if (!bVar5 && (int)uVar4 < 0 == bVar6) {
    return ((param_2 << 0xb | 0x80000000U | param_1 >> 0x15) >> (uVar3 & 0xff) ^ param_2 >> 0x1f) -
           (param_2 >> 0x1f);
  }
  if (0x10 < (int)uVar3) {
    param_1 = 0;
  }
  if (uVar3 == 0x10 || iVar1 + 0xe < 0 != SBORROW4(uVar3,0x10)) {
    if (iVar1 == -0x3ff) {
      __aeabi_dadd_core(param_1);
      do {
        *unaff_r4 = (short)unaff_r4;
      } while( true );
    }
    return param_2 >> 0x20 ^ 0x7fffffff;
  }
  return param_1;
}



/* =========================================================================
 * 0x08022F7E  FUN_08022f7e  [unlabeled]
 * size=46 bytes  (auto-discovered, not in symbols.json)
 * ========================================================================= */

undefined8 FUN_08022f7e(uint param_1)

{
  uint uVar1;
  uint uVar2;
  
  uVar2 = param_1 & 0x80000000;
  if ((int)uVar2 < 0) {
    param_1 = -param_1;
  }
  uVar1 = param_1 << LZCOUNT(param_1);
  if (uVar1 != 0) {
    return CONCAT44(uVar2 + (0x41d - LZCOUNT(param_1)) * 0x100000 + (uVar1 >> 0xb),uVar1 << 0x15);
  }
  return 0;
}



