; Subsystem Disassembly: flash_crc_eeprom.asm
; Re-generate via: python tools/disassemble.py

; ===========================================================================
; Function: crc32_hw_calc @ 0x080112AC (size=62 bytes, subsystem=flash_crc)
; Note:     Feed data buffer into hardware CRC->DR (0x40023000) and return CRC32
; Callers:  flash_param_sub_080147d4, flash_crc_sub_08015294
; Periphs:  CRC->DR
crc32_hw_calc:
  0x080112ac: 10b5      push     {r4, lr}
  0x080112ae: 43f2000e  movw     lr, #0x3000
  0x080112b2: 0022      movs     r2, #0
  0x080112b4: c4f2020e  movt     lr, #0x4002 ; =0x40023000 (CRC->DR)
  0x080112b8: b2eb510f  cmp.w    r2, r1, lsr #1
  0x080112bc: 4fea510c  lsr.w    ip, r1, #1
  0x080112c0: 08d0      beq      #0x80112d4
  0x080112c2: 0346      mov      r3, r0
  0x080112c4: 6246      mov      r2, ip
  0x080112c6: 00bf      nop      
  0x080112c8: 53f8044b  ldr      r4, [r3], #4
  0x080112cc: 013a      subs     r2, #1
  0x080112ce: cef80040  str.w    r4, [lr]
  0x080112d2: f9d1      bne      #0x80112c8
  0x080112d4: c907      lsls     r1, r1, #0x1f
  0x080112d6: 05d0      beq      #0x80112e4
  0x080112d8: 50f82c00  ldr.w    r0, [r0, ip, lsl #2]
  0x080112dc: cff6ff70  movt     r0, #0xffff
  0x080112e0: cef80000  str.w    r0, [lr]
  0x080112e4: def80000  ldr.w    r0, [lr]
  0x080112e8: 10bd      pop      {r4, pc}

; ===========================================================================
; Function: crc_hw_init_reset @ 0x080112EA (size=24 bytes, subsystem=flash_crc)
; Note:     Enable AHB CRC clock and reset CRC->CR
; Callers:  system_app_init
; Callees:  rcc_ahb_clock_cmd
; Periphs:  CRC->CR
crc_hw_init_reset:
  0x080112ea: 10b5      push     {r4, lr}
  0x080112ec: 4020      movs     r0, #0x40
  0x080112ee: 0121      movs     r1, #1
  0x080112f0: 0124      movs     r4, #1
  0x080112f2: 09f0adfb  bl       #0x801aa50 ; rcc_ahb_clock_cmd
  0x080112f6: 43f20800  movw     r0, #0x3008
  0x080112fa: c4f20200  movt     r0, #0x4002 ; =0x40023008 (CRC->CR)
  0x080112fe: 0460      str      r4, [r0]
  0x08011300: 10bd      pop      {r4, pc}

; ===========================================================================
; Function: crc_hw_reset @ 0x08011302 (size=14 bytes, subsystem=flash_crc)
; Note:     Reset hardware CRC->CR = 1
; Callers:  flash_param_sub_080147d4, flash_crc_sub_08015294
; Periphs:  CRC->CR
crc_hw_reset:
  0x08011302: 43f20800  movw     r0, #0x3008
  0x08011306: c4f20200  movt     r0, #0x4002 ; =0x40023008 (CRC->CR)
  0x0801130a: 0121      movs     r1, #1
  0x0801130c: 0160      str      r1, [r0]
  0x0801130e: 7047      bx       lr

; ===========================================================================
; Function: flash_clear_flag @ 0x080121C8 (size=12 bytes, subsystem=flash_crc)
; Note:     Clear FLASH->SR flags
; Callers:  flash_crc_sub_08014784, flash_crc_sub_08015294
; Periphs:  FLASH->SR
flash_clear_flag:
  0x080121c8: 42f20c01  movw     r1, #0x200c
  0x080121cc: c4f20201  movt     r1, #0x4002 ; =0x4002200C (FLASH->SR)
  0x080121d0: 0860      str      r0, [r1]
  0x080121d2: 7047      bx       lr

; ===========================================================================
; Function: flash_erase_page @ 0x080121D4 (size=64 bytes, subsystem=flash_crc)
; Note:     Erase 1 flash page via FLASH->CR/AR
; Callers:  flash_param_sub_08015e1c
; Callees:  flash_wait_for_last_operation
; Periphs:  FLASH->CR
flash_erase_page:
  0x080121d4: b0b5      push     {r4, r5, r7, lr}
  0x080121d6: 0446      mov      r4, r0
  0x080121d8: 4ff43020  mov.w    r0, #0xb0000
  0x080121dc: 00f064f8  bl       #0x80122a8 ; flash_wait_for_last_operation
  0x080121e0: 0428      cmp      r0, #4
  0x080121e2: 18bf      it       ne
  0x080121e4: b0bd      popne    {r4, r5, r7, pc}
  0x080121e6: 42f21005  movw     r5, #0x2010
  0x080121ea: c4f20205  movt     r5, #0x4002 ; =0x40022010 (FLASH->CR)
  0x080121ee: 2868      ldr      r0, [r5]
  0x080121f0: 40f00200  orr      r0, r0, #2
  0x080121f4: 2860      str      r0, [r5]
  0x080121f6: 6c60      str      r4, [r5, #4]
  0x080121f8: 2868      ldr      r0, [r5]
  0x080121fa: 40f04000  orr      r0, r0, #0x40
  0x080121fe: 2860      str      r0, [r5]
  0x08012200: 4ff43020  mov.w    r0, #0xb0000
  0x08012204: 00f050f8  bl       #0x80122a8 ; flash_wait_for_last_operation
  0x08012208: 2968      ldr      r1, [r5]
  0x0801220a: 41f6fd72  movw     r2, #0x1ffd
  0x0801220e: 1140      ands     r1, r2
  0x08012210: 2960      str      r1, [r5]
  0x08012212: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: flash_get_status @ 0x08012214 (size=42 bytes, subsystem=flash_crc)
; Note:     Read FLASH->SR busy/error status
; Callers:  flash_crc_sub_080146ca, flash_crc_sub_08014784, flash_crc_sub_08015294
; Periphs:  FLASH->SR
flash_get_status:
  0x08012214: 42f20c00  movw     r0, #0x200c
  0x08012218: c4f20200  movt     r0, #0x4002 ; =0x4002200C (FLASH->SR)
  0x0801221c: 0168      ldr      r1, [r0]
  0x0801221e: c907      lsls     r1, r1, #0x1f
  0x08012220: 1cbf      itt      ne
  0x08012222: 0120      movne    r0, #1
  0x08012224: 7047      bxne     lr
  0x08012226: 0168      ldr      r1, [r0]
  0x08012228: 4907      lsls     r1, r1, #0x1d
  0x0801222a: 44bf      itt      mi
  0x0801222c: 0220      movmi    r0, #2
  0x0801222e: 7047      bxmi     lr
  0x08012230: 0068      ldr      r0, [r0]
  0x08012232: c006      lsls     r0, r0, #0x1b
  0x08012234: 4ff00300  mov.w    r0, #3
  0x08012238: 58bf      it       pl
  0x0801223a: 0420      movpl    r0, #4
  0x0801223c: 7047      bx       lr

; ===========================================================================
; Function: flash_program_halfword @ 0x0801223E (size=18 bytes, subsystem=flash_crc)
; Note:     Program 16-bit halfword to Flash via FLASH->CR PG bit
; Callers:  flash_crc_sub_080146ca, flash_param_sub_080147d4, flash_crc_sub_08015294, flash_param_sub_08015e1c
; Periphs:  FLASH->CR
flash_program_halfword:
  0x0801223e: 42f21000  movw     r0, #0x2010
  0x08012242: c4f20200  movt     r0, #0x4002 ; =0x40022010 (FLASH->CR)
  0x08012246: 0168      ldr      r1, [r0]
  0x08012248: 41f08001  orr      r1, r1, #0x80
  0x0801224c: 0160      str      r1, [r0]
  0x0801224e: 7047      bx       lr

; ===========================================================================
; Function: flash_program_word @ 0x08012264 (size=38 bytes, subsystem=flash_crc)
; Note:     Program 32-bit word to Flash via two halfword operations
; Callees:  flash_wait_for_last_operation
; Periphs:  FLASH->CR
flash_program_word:
  0x08012264: 42f21006  movw     r6, #0x2010
  0x08012268: c4f20206  movt     r6, #0x4002 ; =0x40022010 (FLASH->CR)
  0x0801226c: 3068      ldr      r0, [r6]
  0x0801226e: 40f00100  orr      r0, r0, #1
  0x08012272: 3060      str      r0, [r6]
  0x08012274: 4ff40050  mov.w    r0, #0x2000
  0x08012278: 2c80      strh     r4, [r5]
  0x0801227a: 00f015f8  bl       #0x80122a8 ; flash_wait_for_last_operation
  0x0801227e: 3168      ldr      r1, [r6]
  0x08012280: 41f6fe72  movw     r2, #0x1ffe
  0x08012284: 1140      ands     r1, r2
  0x08012286: 3160      str      r1, [r6]
  0x08012288: 70bd      pop      {r4, r5, r6, pc}

; ===========================================================================
; Function: flash_unlock @ 0x0801228E (size=26 bytes, subsystem=flash_crc)
; Note:     Unlock Flash controller (KEYR = 0x45670123 / 0xCDEF89AB)
flash_unlock:
  0x0801228e: 40f22311  movw     r1, #0x123
  0x08012292: c4f20200  movt     r0, #0x4002
  0x08012296: c4f26751  movt     r1, #0x4567 ; =0x45670123
  0x0801229a: 0160      str      r1, [r0]
  0x0801229c: 48f6ab11  movw     r1, #0x89ab
  0x080122a0: ccf6ef51  movt     r1, #0xcdef ; =0xCDEF89AB
  0x080122a4: 0160      str      r1, [r0]
  0x080122a6: 7047      bx       lr

; ===========================================================================
; Function: flash_wait_for_last_operation @ 0x080122A8 (size=88 bytes, subsystem=flash_crc)
; Note:     Poll flash_get_status with timeout
; Callers:  flash_erase_page, sub_08012250, flash_program_word
; Periphs:  FLASH->SR
flash_wait_for_last_operation:
  0x080122a8: 42f20c01  movw     r1, #0x200c
  0x080122ac: c4f20201  movt     r1, #0x4002 ; =0x4002200C (FLASH->SR)
  0x080122b0: 0a68      ldr      r2, [r1]
  0x080122b2: d207      lsls     r2, r2, #0x1f
  0x080122b4: 09d1      bne      #0x80122ca
  0x080122b6: 0a68      ldr      r2, [r1]
  0x080122b8: 5207      lsls     r2, r2, #0x1d
  0x080122ba: 0ed4      bmi      #0x80122da
  0x080122bc: 0968      ldr      r1, [r1]
  0x080122be: c906      lsls     r1, r1, #0x1b
  0x080122c0: 4ff00301  mov.w    r1, #3
  0x080122c4: 58bf      it       pl
  0x080122c6: 0421      movpl    r1, #4
  0x080122c8: 15e0      b        #0x80122f6
  0x080122ca: 20b1      cbz      r0, #0x80122d6
  0x080122cc: 0a68      ldr      r2, [r1]
  0x080122ce: d207      lsls     r2, r2, #0x1f
  0x080122d0: 05d0      beq      #0x80122de
  0x080122d2: 0138      subs     r0, #1
  0x080122d4: fad1      bne      #0x80122cc
  0x080122d6: 0121      movs     r1, #1
  0x080122d8: 0de0      b        #0x80122f6
  0x080122da: 0221      movs     r1, #2
  0x080122dc: 0be0      b        #0x80122f6
  0x080122de: 0a68      ldr      r2, [r1]
  0x080122e0: 5207      lsls     r2, r2, #0x1d
  0x080122e2: 06d4      bmi      #0x80122f2
  0x080122e4: 0968      ldr      r1, [r1]
  0x080122e6: c906      lsls     r1, r1, #0x1b
  0x080122e8: 4ff00301  mov.w    r1, #3
  0x080122ec: 58bf      it       pl
  0x080122ee: 0421      movpl    r1, #4
  0x080122f0: 00e0      b        #0x80122f4
  0x080122f2: 0221      movs     r1, #2
  0x080122f4: 0138      subs     r0, #1
  0x080122f6: 0028      cmp      r0, #0
  0x080122f8: 08bf      it       eq
  0x080122fa: 0521      moveq    r1, #5
  0x080122fc: 0846      mov      r0, r1
  0x080122fe: 7047      bx       lr

; ===========================================================================
; Function: flash_crc_sub_080146ca @ 0x080146CA (size=76 bytes, subsystem=flash_crc)
; Note:     Accesses Flash/FMC or CRC peripheral
; Callers:  sub_08014716, flash_crc_sub_08015294
; Callees:  flash_get_status, flash_program_halfword, 0x0801470C
; Periphs:  FLASH->CR
flash_crc_sub_080146ca:
  0x080146ca: 10b5      push     {r4, lr}
  0x080146cc: fdf7a2fd  bl       #0x8012214 ; flash_get_status
  0x080146d0: 0428      cmp      r0, #4
  0x080146d2: 0cd1      bne      #0x80146ee
  0x080146d4: 42f21000  movw     r0, #0x2010
  0x080146d8: c4f20200  movt     r0, #0x4002 ; =0x40022010 (FLASH->CR)
  0x080146dc: 0168      ldr      r1, [r0]
  0x080146de: 41f6fd72  movw     r2, #0x1ffd
  0x080146e2: 1140      ands     r1, r2
  0x080146e4: 0160      str      r1, [r0]
  0x080146e6: fdf7aafd  bl       #0x801223e ; flash_program_halfword
  0x080146ea: 0020      movs     r0, #0
  0x080146ec: 10bd      pop      {r4, pc}
  0x080146ee: 43f29834  movw     r4, #0x3398
  0x080146f2: c2f20004  movt     r4, #0x2000 ; =0x20003398 (g_bss_20003398)
  0x080146f6: b4f85600  ldrh.w   r0, [r4, #0x56]
  0x080146fa: 0b28      cmp      r0, #0xb
  0x080146fc: 06d3      blo      #0x801470c
  0x080146fe: fdf79efd  bl       #0x801223e ; flash_program_halfword
  0x08014702: 0020      movs     r0, #0
  0x08014704: a4f85600  strh.w   r0, [r4, #0x56]
  0x08014708: 0620      movs     r0, #6
  0x0801470a: 10bd      pop      {r4, pc}
  0x0801470c: 0130      adds     r0, #1
  0x0801470e: a4f85600  strh.w   r0, [r4, #0x56]
  0x08014712: 0120      movs     r0, #1
  0x08014714: 10bd      pop      {r4, pc}

; ===========================================================================
; Function: flash_crc_sub_08014784 @ 0x08014784 (size=80 bytes, subsystem=flash_crc)
; Note:     Accesses Flash/FMC or CRC peripheral
; Callers:  sub_08014716, flash_crc_sub_08015294
; Callees:  flash_clear_flag, flash_get_status, sub_0801228a
; Periphs:  FLASH->CR
flash_crc_sub_08014784:
  0x08014784: 10b5      push     {r4, lr}
  0x08014786: 0446      mov      r4, r0
  0x08014788: 4005      lsls     r0, r0, #0x15
  0x0801478a: 1cbf      itt      ne
  0x0801478c: 0220      movne    r0, #2
  0x0801478e: 10bd      popne    {r4, pc}
  0x08014790: fdf740fd  bl       #0x8012214 ; flash_get_status
  0x08014794: 43f29831  movw     r1, #0x3398
  0x08014798: c2f20001  movt     r1, #0x2000 ; =0x20003398 (g_bss_20003398)
  0x0801479c: 0228      cmp      r0, #2
  0x0801479e: 81f84800  strb.w   r0, [r1, #0x48]
  0x080147a2: 03d0      beq      #0x80147ac
  0x080147a4: 0428      cmp      r0, #4
  0x080147a6: 04d0      beq      #0x80147b2
  0x080147a8: 0620      movs     r0, #6
  0x080147aa: 10bd      pop      {r4, pc}
  0x080147ac: 0220      movs     r0, #2
  0x080147ae: fdf70bfd  bl       #0x80121c8 ; flash_clear_flag
  0x080147b2: fdf76afd  bl       #0x801228a ; sub_0801228a
  0x080147b6: 42f21000  movw     r0, #0x2010
  0x080147ba: c4f20200  movt     r0, #0x4002 ; =0x40022010 (FLASH->CR)
  0x080147be: 0168      ldr      r1, [r0]
  0x080147c0: 41f00201  orr      r1, r1, #2
  0x080147c4: 0160      str      r1, [r0]
  0x080147c6: 4460      str      r4, [r0, #4]
  0x080147c8: 0168      ldr      r1, [r0]
  0x080147ca: 41f04001  orr      r1, r1, #0x40
  0x080147ce: 0160      str      r1, [r0]
  0x080147d0: 0020      movs     r0, #0
  0x080147d2: 10bd      pop      {r4, pc}

; ===========================================================================
; Function: flash_param_sub_080147d4 @ 0x080147D4 (size=2752 bytes, subsystem=flash_crc)
; Note:     Calls Flash or CRC32 helpers
; Callers:  main_state_machine_tick
; Callees:  rcc_apb2_clock_cmd, crc32_hw_calc, crc_hw_reset, flash_program_halfword, sub_08012250, sub_0801228a, 0x08014BA8, 0x08014CC6, 0x08014CEE, 0x08014D1E, 0x08014D46, 0x08014D6E ...
flash_param_sub_080147d4:
  0x080147d4: 2de9f04f  push.w   {r4, r5, r6, r7, r8, sb, sl, fp, lr}
  0x080147d8: fdb0      sub      sp, #0x1f4
  0x080147da: 40f60a61  movw     r1, #0xe0a
  0x080147de: c2f20001  movt     r1, #0x2000 ; =0x20000E0A (g_hw_model_str ('CR X10N.510.FC 4.0'))
  0x080147e2: 09a8      add      r0, sp, #0x24
  0x080147e4: 4ff4e772  mov.w    r2, #0x1ce
  0x080147e8: f6f730f9  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x080147ec: 40f6ec1a  movw     sl, #0x9ec
  0x080147f0: c2f2000a  movt     sl, #0x2000 ; =0x200009EC (g_hw_state)
  0x080147f4: 43f29838  movw     r8, #0x3398
  0x080147f8: dae91812  ldrd     r1, r2, [sl, #0x60]
  0x080147fc: c2f20008  movt     r8, #0x2000 ; =0x20003398 (g_bss_20003398)
  0x08014800: c8f82010  str.w    r1, [r8, #0x20]
  0x08014804: daf86810  ldr.w    r1, [sl, #0x68]
  0x08014808: c8f82420  str.w    r2, [r8, #0x24]
  0x0801480c: daf86c20  ldr.w    r2, [sl, #0x6c]
  0x08014810: c8f82810  str.w    r1, [r8, #0x28]
  0x08014814: daf87010  ldr.w    r1, [sl, #0x70]
  0x08014818: c8f82c20  str.w    r2, [r8, #0x2c]
  0x0801481c: daf87420  ldr.w    r2, [sl, #0x74]
  0x08014820: 44f2840b  movw     fp, #0x4084
  0x08014824: c8f83010  str.w    r1, [r8, #0x30]
  0x08014828: daf87810  ldr.w    r1, [sl, #0x78]
  0x0801482c: c2f2000b  movt     fp, #0x2000 ; =0x20004084 (g_param_store)
  0x08014830: 0120      movs     r0, #1
  0x08014832: c8f83420  str.w    r2, [r8, #0x34]
  0x08014836: daf88020  ldr.w    r2, [sl, #0x80]
  0x0801483a: 8bf84f00  strb.w   r0, [fp, #0x4f]
  0x0801483e: daf84400  ldr.w    r0, [sl, #0x44]
  0x08014842: c8f83810  str.w    r1, [r8, #0x38]
  0x08014846: daf84810  ldr.w    r1, [sl, #0x48]
  0x0801484a: c8f83c20  str.w    r2, [r8, #0x3c]
  0x0801484e: daf84c20  ldr.w    r2, [sl, #0x4c]
  0x08014852: c8f80400  str.w    r0, [r8, #4]
  0x08014856: daf85000  ldr.w    r0, [sl, #0x50]
  0x0801485a: c8f80810  str.w    r1, [r8, #8]
  0x0801485e: daf85410  ldr.w    r1, [sl, #0x54]
  0x08014862: c8f80c20  str.w    r2, [r8, #0xc]
  0x08014866: daf85820  ldr.w    r2, [sl, #0x58]
  0x0801486a: c8f81000  str.w    r0, [r8, #0x10]
  0x0801486e: daf88400  ldr.w    r0, [sl, #0x84]
  0x08014872: c8f81410  str.w    r1, [r8, #0x14]
  0x08014876: daf85c10  ldr.w    r1, [sl, #0x5c]
  0x0801487a: c8f81820  str.w    r2, [r8, #0x18]
  0x0801487e: 0af14202  add.w    r2, sl, #0x42
  0x08014882: c8f80020  str.w    r2, [r8]
  0x08014886: c8f81c10  str.w    r1, [r8, #0x1c]
  0x0801488a: c8f87420  str.w    r2, [r8, #0x74]
  0x0801488e: 011d      adds     r1, r0, #4
  0x08014890: 00f11e02  add.w    r2, r0, #0x1e
  0x08014894: cae9db12  strd     r1, r2, [sl, #0x36c]
  0x08014898: 00f10c01  add.w    r1, r0, #0xc
  0x0801489c: 43f20002  movw     r2, #0x3000
  0x080148a0: caf85c13  str.w    r1, [sl, #0x35c]
  0x080148a4: 0021      movs     r1, #0
  0x080148a6: c0f60002  movt     r2, #0x800 ; =0x08003000
  0x080148aa: c8f84400  str.w    r0, [r8, #0x44]
  0x080148ae: 00bf      nop      
  0x080148b0: 8b5a      ldrh     r3, [r1, r2]
  0x080148b2: 4352      strh     r3, [r0, r1]
  0x080148b4: 0231      adds     r1, #2
  0x080148b6: b1f5006f  cmp.w    r1, #0x800
  0x080148ba: f9d1      bne      #0x80148b0
  0x080148bc: 4ff6f224  movw     r4, #0xfaf2
  0x080148c0: 49f60007  movw     r7, #0x9800
  0x080148c4: cff6ff74  movt     r4, #0xffff ; =0xFFFFFAF2
  0x080148c8: c0f60007  movt     r7, #0x800 ; =0x08009800
  0x080148cc: 02f018fa  bl       #0x8016d00 ; sub_08016d00
  0x080148d0: d8f84400  ldr.w    r0, [r8, #0x44]
  0x080148d4: 4bf60041  movw     r1, #0xbc00
  0x080148d8: d0f82200  ldr.w    r0, [r0, #0x22]
  0x080148dc: c2f20001  movt     r1, #0x2000 ; =0x2000BC00
  0x080148e0: caf86003  str.w    r0, [sl, #0x360]
  0x080148e4: 0888      ldrh     r0, [r1]
  0x080148e6: aaf86403  strh.w   r0, [sl, #0x364]
  0x080148ea: 4a88      ldrh     r2, [r1, #2]
  0x080148ec: d8f81400  ldr.w    r0, [r8, #0x14]
  0x080148f0: 0431      adds     r1, #4
  0x080148f2: aaf86623  strh.w   r2, [sl, #0x366]
  0x080148f6: caf86813  str.w    r1, [sl, #0x368]
  0x080148fa: 07f53a32  add.w    r2, r7, #0x2e800
  0x080148fe: 2146      mov      r1, r4
  0x08014900: 0592      str      r2, [sp, #0x14]
  0x08014902: 00bf      nop      
  0x08014904: 32f8023b  ldrh     r3, [r2], #2
  0x08014908: 4618      adds     r6, r0, r1
  0x0801490a: 0231      adds     r1, #2
  0x0801490c: a6f80e35  strh.w   r3, [r6, #0x50e]
  0x08014910: f8d1      bne      #0x8014904
  0x08014912: d8f81000  ldr.w    r0, [r8, #0x10]
  0x08014916: 07f53e32  add.w    r2, r7, #0x2f800
  0x0801491a: 2146      mov      r1, r4
  0x0801491c: 0692      str      r2, [sp, #0x18]
  0x0801491e: 00bf      nop      
  0x08014920: 32f8023b  ldrh     r3, [r2], #2
  0x08014924: 4618      adds     r6, r0, r1
  0x08014926: 0231      adds     r1, #2
  0x08014928: a6f80e35  strh.w   r3, [r6, #0x50e]
  0x0801492c: f8d1      bne      #0x8014920
  0x0801492e: 02f0e7f9  bl       #0x8016d00 ; sub_08016d00
  0x08014932: d8f80c00  ldr.w    r0, [r8, #0xc]
  0x08014936: 07f54432  add.w    r2, r7, #0x31000
  0x0801493a: 2146      mov      r1, r4
  0x0801493c: 0792      str      r2, [sp, #0x1c]
  0x0801493e: 00bf      nop      
  0x08014940: 32f8023b  ldrh     r3, [r2], #2
  0x08014944: 4618      adds     r6, r0, r1
  0x08014946: 0231      adds     r1, #2
  0x08014948: a6f80e35  strh.w   r3, [r6, #0x50e]
  0x0801494c: f8d1      bne      #0x8014940
  0x0801494e: d8f80800  ldr.w    r0, [r8, #8]
  0x08014952: 07f54831  add.w    r1, r7, #0x32000
  0x08014956: 0491      str      r1, [sp, #0x10]
  0x08014958: 31f8022b  ldrh     r2, [r1], #2
  0x0801495c: 0319      adds     r3, r0, r4
  0x0801495e: 0234      adds     r4, #2
  0x08014960: a3f80e25  strh.w   r2, [r3, #0x50e]
  0x08014964: f8d1      bne      #0x8014958
  0x08014966: 4ff6ff74  movw     r4, #0xffff
  0x0801496a: 02f0c9f9  bl       #0x8016d00 ; sub_08016d00
  0x0801496e: fcf7c8fc  bl       #0x8011302 ; crc_hw_reset
  0x08014972: d8f80800  ldr.w    r0, [r8, #8]
  0x08014976: 40f28521  movw     r1, #0x285
  0x0801497a: 0430      adds     r0, #4
  0x0801497c: fcf796fc  bl       #0x80112ac ; crc32_hw_calc
  0x08014980: 0290      str      r0, [sp, #8]
  0x08014982: fcf7befc  bl       #0x8011302 ; crc_hw_reset
  0x08014986: d8f81400  ldr.w    r0, [r8, #0x14]
  0x0801498a: 40f28521  movw     r1, #0x285
  0x0801498e: 0430      adds     r0, #4
  0x08014990: fcf78cfc  bl       #0x80112ac ; crc32_hw_calc
  0x08014994: 8146      mov      sb, r0
  0x08014996: fcf7b4fc  bl       #0x8011302 ; crc_hw_reset
  0x0801499a: d8f81000  ldr.w    r0, [r8, #0x10]
  0x0801499e: 40f28521  movw     r1, #0x285
  0x080149a2: 0430      adds     r0, #4
  0x080149a4: fcf782fc  bl       #0x80112ac ; crc32_hw_calc
  0x080149a8: 0390      str      r0, [sp, #0xc]
  0x080149aa: fcf7aafc  bl       #0x8011302 ; crc_hw_reset
  0x080149ae: d8f80c00  ldr.w    r0, [r8, #0xc]
  0x080149b2: 40f28521  movw     r1, #0x285
  0x080149b6: 0430      adds     r0, #4
  0x080149b8: fcf778fc  bl       #0x80112ac ; crc32_hw_calc
  0x080149bc: bbf80161  ldrh.w   r6, [fp, #0x101]
  0x080149c0: 8446      mov      ip, r0
  0x080149c2: a642      cmp      r6, r4
  0x080149c4: 08d1      bne      #0x80149d8
  0x080149c6: 0120      movs     r0, #1
  0x080149c8: 40f6c414  movw     r4, #0x9c4
  0x080149cc: 4ff4e076  mov.w    r6, #0x1c0
  0x080149d0: 40f6b605  movw     r5, #0x8b6
  0x080149d4: 0890      str      r0, [sp, #0x20]
  0x080149d6: 14e0      b        #0x8014a02
  0x080149d8: bbf80301  ldrh.w   r0, [fp, #0x103]
  0x080149dc: 40f6fe71  movw     r1, #0xffe
  0x080149e0: 0022      movs     r2, #0
  0x080149e2: 8842      cmp      r0, r1
  0x080149e4: 88bf      it       hi
  0x080149e6: 0122      movhi    r2, #1
  0x080149e8: bbf8ff40  ldrh.w   r4, [fp, #0xff]
  0x080149ec: 0546      mov      r5, r0
  0x080149ee: 0892      str      r2, [sp, #0x20]
  0x080149f0: 88bf      it       hi
  0x080149f2: 40f6b605  movwhi   r5, #0x8b6
  0x080149f6: 8842      cmp      r0, r1
  0x080149f8: 84bf      itt      hi
  0x080149fa: 4ff4e076  movhi.w  r6, #0x1c0
  0x080149fe: 40f6c414  movwhi   r4, #0x9c4
  0x08014a02: d8f81800  ldr.w    r0, [r8, #0x18]
  0x08014a06: 0021      movs     r1, #0
  0x08014a08: 4ff44232  mov.w    r2, #0x30800
  0x08014a0c: 7b18      adds     r3, r7, r1
  0x08014a0e: 9b5a      ldrh     r3, [r3, r2]
  0x08014a10: 4352      strh     r3, [r0, r1]
  0x08014a12: 0231      adds     r1, #2
  0x08014a14: b1f5e77f  cmp.w    r1, #0x1ce
  0x08014a18: f8d1      bne      #0x8014a0c
  0x08014a1a: daf87003  ldr.w    r0, [sl, #0x370]
  0x08014a1e: 0188      ldrh     r1, [r0]
  0x08014a20: 4088      ldrh     r0, [r0, #2]
  0x08014a22: 0844      add      r0, r1
  0x08014a24: 4df6dd51  movw     r1, #0xdddd
  0x08014a28: 8842      cmp      r0, r1
  0x08014a2a: 03d0      beq      #0x8014a34
  0x08014a2c: 4bf6bb31  movw     r1, #0xbbbb
  0x08014a30: 8842      cmp      r0, r1
  0x08014a32: 68d1      bne      #0x8014b06
  0x08014a34: d8f84400  ldr.w    r0, [r8, #0x44]
  0x08014a38: 418a      ldrh     r1, [r0, #0x12]
  0x08014a3a: c8b2      uxtb     r0, r1
  0x08014a3c: 0128      cmp      r0, #1
  0x08014a3e: 67d1      bne      #0x8014b10
  0x08014a40: 0cf091fd  bl       #0x8021566 ; adc_sub_08021566
  0x08014a44: 0bf0dcfc  bl       #0x8020400 ; sub_08020400
  0x08014a48: 02f05af9  bl       #0x8016d00 ; sub_08016d00
  0x08014a4c: fcf759fc  bl       #0x8011302 ; crc_hw_reset
  0x08014a50: d8f80800  ldr.w    r0, [r8, #8]
  0x08014a54: 40f28521  movw     r1, #0x285
  0x08014a58: 0430      adds     r0, #4
  0x08014a5a: fcf727fc  bl       #0x80112ac ; crc32_hw_calc
  0x08014a5e: d8f80810  ldr.w    r1, [r8, #8]
  0x08014a62: 0446      mov      r4, r0
  0x08014a64: 0880      strh     r0, [r1]
  0x08014a66: d8f80800  ldr.w    r0, [r8, #8]
  0x08014a6a: 210c      lsrs     r1, r4, #0x10
  0x08014a6c: 4180      strh     r1, [r0, #2]
  0x08014a6e: 41f22100  movw     r0, #0x1021
  0x08014a72: 0bf1f706  add.w    r6, fp, #0xf7
  0x08014a76: 5844      add      r0, fp
  0x08014a78: 3146      mov      r1, r6
  0x08014a7a: 40f20e52  movw     r2, #0x50e
  0x08014a7e: f5f7e5ff  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014a82: 0bf61330  addw     r0, fp, #0xb13
  0x08014a86: 3146      mov      r1, r6
  0x08014a88: 40f20e52  movw     r2, #0x50e
  0x08014a8c: f5f7deff  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014a90: 0bf20560  addw     r0, fp, #0x605
  0x08014a94: 3146      mov      r1, r6
  0x08014a96: 40f20e52  movw     r2, #0x50e
  0x08014a9a: f5f7d7ff  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014a9e: d8f80810  ldr.w    r1, [r8, #8]
  0x08014aa2: 0498      ldr      r0, [sp, #0x10]
  0x08014aa4: 40f28722  movw     r2, #0x287
  0x08014aa8: 01f0b8f9  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014aac: d8f81410  ldr.w    r1, [r8, #0x14]
  0x08014ab0: 0598      ldr      r0, [sp, #0x14]
  0x08014ab2: 40f28722  movw     r2, #0x287
  0x08014ab6: 01f0b1f9  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014aba: 02f021f9  bl       #0x8016d00 ; sub_08016d00
  0x08014abe: d8f81010  ldr.w    r1, [r8, #0x10]
  0x08014ac2: 0698      ldr      r0, [sp, #0x18]
  0x08014ac4: 40f28722  movw     r2, #0x287
  0x08014ac8: 01f0a8f9  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014acc: d8f80c10  ldr.w    r1, [r8, #0xc]
  0x08014ad0: 0798      ldr      r0, [sp, #0x1c]
  0x08014ad2: 40f28722  movw     r2, #0x287
  0x08014ad6: 01f0a1f9  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014ada: 02f011f9  bl       #0x8016d00 ; sub_08016d00
  0x08014ade: d8f81c10  ldr.w    r1, [r8, #0x1c]
  0x08014ae2: 4cf20000  movw     r0, #0xc000
  0x08014ae6: c0f60300  movt     r0, #0x803 ; =0x0803C000
  0x08014aea: 0322      movs     r2, #3
  0x08014aec: 01f096f9  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014af0: 0020      movs     r0, #0
  0x08014af2: a146      mov      sb, r4
  0x08014af4: 0890      str      r0, [sp, #0x20]
  0x08014af6: 0394      str      r4, [sp, #0xc]
  0x08014af8: cde90144  strd     r4, r4, [sp, #4]
  0x08014afc: 40f60a65  movw     r5, #0xe0a
  0x08014b00: c2f20005  movt     r5, #0x2000 ; =0x20000E0A (g_hw_model_str ('CR X10N.510.FC 4.0'))
  0x08014b04: b2e0      b        #0x8014c6c
  0x08014b06: 40f60a65  movw     r5, #0xe0a
  0x08014b0a: c2f20005  movt     r5, #0x2000 ; =0x20000E0A (g_hw_model_str ('CR X10N.510.FC 4.0'))
  0x08014b0e: 37e1      b        #0x8014d80
  0x08014b10: 01f00e01  and      r1, r1, #0xe
  0x08014b14: 0229      cmp      r1, #2
  0x08014b16: 40f04b83  bne.w    #0x80151b0
  0x08014b1a: 0df099fa  bl       #0x8022050 ; adc_sub_08022050
  0x08014b1e: 0320      movs     r0, #3
  0x08014b20: 0cf036fd  bl       #0x8021590 ; sub_08021590
  0x08014b24: 02f0ecf8  bl       #0x8016d00 ; sub_08016d00
  0x08014b28: fcf7ebfb  bl       #0x8011302 ; crc_hw_reset
  0x08014b2c: d8f81400  ldr.w    r0, [r8, #0x14]
  0x08014b30: 40f28521  movw     r1, #0x285
  0x08014b34: 0430      adds     r0, #4
  0x08014b36: fcf7b9fb  bl       #0x80112ac ; crc32_hw_calc
  0x08014b3a: d8f81410  ldr.w    r1, [r8, #0x14]
  0x08014b3e: 41f29c0c  movw     ip, #0x109c
  0x08014b42: 0880      strh     r0, [r1]
  0x08014b44: d8f81420  ldr.w    r2, [r8, #0x14]
  0x08014b48: 010c      lsrs     r1, r0, #0x10
  0x08014b4a: 5180      strh     r1, [r2, #2]
  0x08014b4c: 41f29401  movw     r1, #0x1094
  0x08014b50: 4cf20009  movw     sb, #0xc000
  0x08014b54: 0290      str      r0, [sp, #8]
  0x08014b56: 0020      movs     r0, #0
  0x08014b58: c2f20001  movt     r1, #0x2000 ; =0x20001094 (g_data_20001094)
  0x08014b5c: c2f2000c  movt     ip, #0x2000 ; =0x2000109C (g_data_2000109c)
  0x08014b60: 42f28273  movw     r3, #0x2782
  0x08014b64: c0f60309  movt     sb, #0x803 ; =0x0803C000
  0x08014b68: 0e68      ldr      r6, [r1]
  0x08014b6a: 0644      add      r6, r0
  0x08014b6c: 357b      ldrb     r5, [r6, #0xc]
  0x08014b6e: 05f03c04  and      r4, r5, #0x3c
  0x08014b72: 082c      cmp      r4, #8
  0x08014b74: 12d1      bne      #0x8014b9c
  0x08014b76: dcf80040  ldr.w    r4, [ip]
  0x08014b7a: 05f0c002  and      r2, r5, #0xc0
  0x08014b7e: 2518      adds     r5, r4, r0
  0x08014b80: d5f80250  ldr.w    r5, [r5, #2]
  0x08014b84: 802a      cmp      r2, #0x80
  0x08014b86: 05d1      bne      #0x8014b94
  0x08014b88: 2a88      ldrh     r2, [r5]
  0x08014b8a: d6f80260  ldr.w    r6, [r6, #2]
  0x08014b8e: 3280      strh     r2, [r6]
  0x08014b90: 04e0      b        #0x8014b9c
  0x08014b92: 00bf      nop      
  0x08014b94: 2a78      ldrb     r2, [r5]
  0x08014b96: d6f80260  ldr.w    r6, [r6, #2]
  0x08014b9a: 3270      strb     r2, [r6]
  0x08014b9c: 0d30      adds     r0, #0xd
  0x08014b9e: 9842      cmp      r0, r3
  0x08014ba0: e2d1      bne      #0x8014b68
  0x08014ba2: 6ff03e01  mvn      r1, #0x3e
  0x08014ba6: 00bf      nop      
  0x08014ba8: 0beb0103  add.w    r3, fp, r1
  0x08014bac: 93f8206c  ldrb.w   r6, [r3, #0xc20]
  0x08014bb0: 93f8603c  ldrb.w   r3, [r3, #0xc60]
  0x08014bb4: 3244      add      r2, r6
  0x08014bb6: 0131      adds     r1, #1
  0x08014bb8: 1844      add      r0, r3
  0x08014bba: f5d3      blo      #0x8014ba8
  0x08014bbc: 0bf61336  addw     r6, fp, #0xb13
  0x08014bc0: 8bf8202c  strb.w   r2, [fp, #0xc20]
  0x08014bc4: 8bf8600c  strb.w   r0, [fp, #0xc60]
  0x08014bc8: 0bf20560  addw     r0, fp, #0x605
  0x08014bcc: 3146      mov      r1, r6
  0x08014bce: 40f20e52  movw     r2, #0x50e
  0x08014bd2: f5f73bff  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014bd6: 0bf1f700  add.w    r0, fp, #0xf7
  0x08014bda: 3146      mov      r1, r6
  0x08014bdc: 40f20e52  movw     r2, #0x50e
  0x08014be0: f5f734ff  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014be4: d8f80810  ldr.w    r1, [r8, #8]
  0x08014be8: 0498      ldr      r0, [sp, #0x10]
  0x08014bea: 40f28722  movw     r2, #0x287
  0x08014bee: 01f015f9  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014bf2: d8f81410  ldr.w    r1, [r8, #0x14]
  0x08014bf6: 0598      ldr      r0, [sp, #0x14]
  0x08014bf8: 40f28722  movw     r2, #0x287
  0x08014bfc: 01f00ef9  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014c00: 02f07ef8  bl       #0x8016d00 ; sub_08016d00
  0x08014c04: d8f81010  ldr.w    r1, [r8, #0x10]
  0x08014c08: 0698      ldr      r0, [sp, #0x18]
  0x08014c0a: 40f28722  movw     r2, #0x287
  0x08014c0e: 01f005f9  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014c12: d8f80c10  ldr.w    r1, [r8, #0xc]
  0x08014c16: 0798      ldr      r0, [sp, #0x1c]
  0x08014c18: 40f28722  movw     r2, #0x287
  0x08014c1c: 01f0fef8  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014c20: 02f06ef8  bl       #0x8016d00 ; sub_08016d00
  0x08014c24: d8f84400  ldr.w    r0, [r8, #0x44]
  0x08014c28: 40f60a65  movw     r5, #0xe0a
  0x08014c2c: 408a      ldrh     r0, [r0, #0x12]
  0x08014c2e: c2f20005  movt     r5, #0x2000 ; =0x20000E0A (g_hw_model_str ('CR X10N.510.FC 4.0'))
  0x08014c32: 10f0f00f  tst.w    r0, #0xf0
  0x08014c36: 05d1      bne      #0x8014c44
  0x08014c38: d8f81c10  ldr.w    r1, [r8, #0x1c]
  0x08014c3c: 4846      mov      r0, sb
  0x08014c3e: 0322      movs     r2, #3
  0x08014c40: 01f0ecf8  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014c44: b5f88200  ldrh.w   r0, [r5, #0x82]
  0x08014c48: 4ff6ff71  movw     r1, #0xffff
  0x08014c4c: 8842      cmp      r0, r1
  0x08014c4e: 06d0      beq      #0x8014c5e
  0x08014c50: 09a8      add      r0, sp, #0x24
  0x08014c52: 4230      adds     r0, #0x42
  0x08014c54: 05f14201  add.w    r1, r5, #0x42
  0x08014c58: 4222      movs     r2, #0x42
  0x08014c5a: f5f7f7fe  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014c5e: 0020      movs     r0, #0
  0x08014c60: 0890      str      r0, [sp, #0x20]
  0x08014c62: 0298      ldr      r0, [sp, #8]
  0x08014c64: 8146      mov      sb, r0
  0x08014c66: 0146      mov      r1, r0
  0x08014c68: 0390      str      r0, [sp, #0xc]
  0x08014c6a: 0190      str      r0, [sp, #4]
  0x08014c6c: 09ac      add      r4, sp, #0x24
  0x08014c6e: 05f14206  add.w    r6, r5, #0x42
  0x08014c72: 04f14201  add.w    r1, r4, #0x42
  0x08014c76: 3046      mov      r0, r6
  0x08014c78: 4222      movs     r2, #0x42
  0x08014c7a: f5f7e7fe  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014c7e: 05f1840b  add.w    fp, r5, #0x84
  0x08014c82: 04f18401  add.w    r1, r4, #0x84
  0x08014c86: 5846      mov      r0, fp
  0x08014c88: 4222      movs     r2, #0x42
  0x08014c8a: f5f7dffe  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014c8e: 3046      mov      r0, r6
  0x08014c90: 4021      movs     r1, #0x40
  0x08014c92: 0df0ebf9  bl       #0x802206c ; sub_0802206c
  0x08014c96: a5f88200  strh.w   r0, [r5, #0x82]
  0x08014c9a: 5846      mov      r0, fp
  0x08014c9c: 4021      movs     r1, #0x40
  0x08014c9e: 0df0e5f9  bl       #0x802206c ; sub_0802206c
  0x08014ca2: b5f84010  ldrh.w   r1, [r5, #0x40]
  0x08014ca6: a5f8c400  strh.w   r0, [r5, #0xc4]
  0x08014caa: 0139      subs     r1, #1
  0x08014cac: 4029      cmp      r1, #0x40
  0x08014cae: 0ad3      blo      #0x8014cc6
  0x08014cb0: 09a9      add      r1, sp, #0x24
  0x08014cb2: 2846      mov      r0, r5
  0x08014cb4: 4222      movs     r2, #0x42
  0x08014cb6: f5f7c9fe  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014cba: 2846      mov      r0, r5
  0x08014cbc: 4021      movs     r1, #0x40
  0x08014cbe: 0df0d5f9  bl       #0x802206c ; sub_0802206c
  0x08014cc2: a5f84000  strh.w   r0, [r5, #0x40]
  0x08014cc6: b5f80601  ldrh.w   r0, [r5, #0x106]
  0x08014cca: 0138      subs     r0, #1
  0x08014ccc: 4028      cmp      r0, #0x40
  0x08014cce: 0ed3      blo      #0x8014cee
  0x08014cd0: 09a8      add      r0, sp, #0x24
  0x08014cd2: 05f1c606  add.w    r6, r5, #0xc6
  0x08014cd6: 00f1c601  add.w    r1, r0, #0xc6
  0x08014cda: 3046      mov      r0, r6
  0x08014cdc: 4222      movs     r2, #0x42
  0x08014cde: f5f7b5fe  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014ce2: 3046      mov      r0, r6
  0x08014ce4: 4021      movs     r1, #0x40
  0x08014ce6: 0df0c1f9  bl       #0x802206c ; sub_0802206c
  0x08014cea: a5f80601  strh.w   r0, [r5, #0x106]
  0x08014cee: b5f84801  ldrh.w   r0, [r5, #0x148]
  0x08014cf2: 44f2840b  movw     fp, #0x4084
  0x08014cf6: 0138      subs     r0, #1
  0x08014cf8: 4028      cmp      r0, #0x40
  0x08014cfa: c2f2000b  movt     fp, #0x2000 ; =0x20004084 (g_param_store)
  0x08014cfe: 0ed3      blo      #0x8014d1e
  0x08014d00: 09a8      add      r0, sp, #0x24
  0x08014d02: 05f58476  add.w    r6, r5, #0x108
  0x08014d06: 00f58471  add.w    r1, r0, #0x108
  0x08014d0a: 3046      mov      r0, r6
  0x08014d0c: 4222      movs     r2, #0x42
  0x08014d0e: f5f79dfe  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014d12: 3046      mov      r0, r6
  0x08014d14: 4021      movs     r1, #0x40
  0x08014d16: 0df0a9f9  bl       #0x802206c ; sub_0802206c
  0x08014d1a: a5f84801  strh.w   r0, [r5, #0x148]
  0x08014d1e: b5f88a01  ldrh.w   r0, [r5, #0x18a]
  0x08014d22: 0138      subs     r0, #1
  0x08014d24: 4028      cmp      r0, #0x40
  0x08014d26: 0ed3      blo      #0x8014d46
  0x08014d28: 09a8      add      r0, sp, #0x24
  0x08014d2a: 05f5a576  add.w    r6, r5, #0x14a
  0x08014d2e: 00f5a571  add.w    r1, r0, #0x14a
  0x08014d32: 3046      mov      r0, r6
  0x08014d34: 4222      movs     r2, #0x42
  0x08014d36: f5f789fe  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014d3a: 3046      mov      r0, r6
  0x08014d3c: 4021      movs     r1, #0x40
  0x08014d3e: 0df095f9  bl       #0x802206c ; sub_0802206c
  0x08014d42: a5f88a01  strh.w   r0, [r5, #0x18a]
  0x08014d46: b5f8cc01  ldrh.w   r0, [r5, #0x1cc]
  0x08014d4a: 0138      subs     r0, #1
  0x08014d4c: 4028      cmp      r0, #0x40
  0x08014d4e: 0ed3      blo      #0x8014d6e
  0x08014d50: 09a8      add      r0, sp, #0x24
  0x08014d52: 05f5c676  add.w    r6, r5, #0x18c
  0x08014d56: 00f5c671  add.w    r1, r0, #0x18c
  0x08014d5a: 3046      mov      r0, r6
  0x08014d5c: 4222      movs     r2, #0x42
  0x08014d5e: f5f775fe  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014d62: 3046      mov      r0, r6
  0x08014d64: 4021      movs     r1, #0x40
  0x08014d66: 0df081f9  bl       #0x802206c ; sub_0802206c
  0x08014d6a: a5f8cc01  strh.w   r0, [r5, #0x1cc]
  0x08014d6e: d8f81810  ldr.w    r1, [r8, #0x18]
  0x08014d72: 07f54230  add.w    r0, r7, #0x30800
  0x08014d76: e722      movs     r2, #0xe7
  0x08014d78: 01f050f8  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014d7c: ddf804c0  ldr.w    ip, [sp, #4]
  0x08014d80: d8f81400  ldr.w    r0, [r8, #0x14]
  0x08014d84: 0068      ldr      r0, [r0]
  0x08014d86: 4845      cmp      r0, sb
  0x08014d88: 40f08180  bne.w    #0x8014e8e
  0x08014d8c: d8f81000  ldr.w    r0, [r8, #0x10]
  0x08014d90: 0399      ldr      r1, [sp, #0xc]
  0x08014d92: 0068      ldr      r0, [r0]
  0x08014d94: 8842      cmp      r0, r1
  0x08014d96: 7ad1      bne      #0x8014e8e
  0x08014d98: d8f80c00  ldr.w    r0, [r8, #0xc]
  0x08014d9c: 0068      ldr      r0, [r0]
  0x08014d9e: 6045      cmp      r0, ip
  0x08014da0: 75d1      bne      #0x8014e8e
  0x08014da2: d8f80800  ldr.w    r0, [r8, #8]
  0x08014da6: 0299      ldr      r1, [sp, #8]
  0x08014da8: 0068      ldr      r0, [r0]
  0x08014daa: 8842      cmp      r0, r1
  0x08014dac: 6fd1      bne      #0x8014e8e
  0x08014dae: cdf804c0  str.w    ip, [sp, #4]
  0x08014db2: 00f087fe  bl       #0x8015ac4 ; param_apply_rodata_defaults_and_clamp
  0x08014db6: fcf7a4fa  bl       #0x8011302 ; crc_hw_reset
  0x08014dba: d8f80800  ldr.w    r0, [r8, #8]
  0x08014dbe: 40f28521  movw     r1, #0x285
  0x08014dc2: 0430      adds     r0, #4
  0x08014dc4: fcf772fa  bl       #0x80112ac ; crc32_hw_calc
  0x08014dc8: 0299      ldr      r1, [sp, #8]
  0x08014dca: 8842      cmp      r0, r1
  0x08014dcc: 0fd0      beq      #0x8014dee
  0x08014dce: d8f80810  ldr.w    r1, [r8, #8]
  0x08014dd2: 40f28722  movw     r2, #0x287
  0x08014dd6: 0880      strh     r0, [r1]
  0x08014dd8: d8f80810  ldr.w    r1, [r8, #8]
  0x08014ddc: 000c      lsrs     r0, r0, #0x10
  0x08014dde: 4880      strh     r0, [r1, #2]
  0x08014de0: d8f80810  ldr.w    r1, [r8, #8]
  0x08014de4: 0498      ldr      r0, [sp, #0x10]
  0x08014de6: 01f019f8  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014dea: 01f089ff  bl       #0x8016d00 ; sub_08016d00
  0x08014dee: fcf788fa  bl       #0x8011302 ; crc_hw_reset
  0x08014df2: d8f81400  ldr.w    r0, [r8, #0x14]
  0x08014df6: 40f28521  movw     r1, #0x285
  0x08014dfa: 0430      adds     r0, #4
  0x08014dfc: fcf756fa  bl       #0x80112ac ; crc32_hw_calc
  0x08014e00: 089c      ldr      r4, [sp, #0x20]
  0x08014e02: 4845      cmp      r0, sb
  0x08014e04: 0fd0      beq      #0x8014e26
  0x08014e06: d8f81410  ldr.w    r1, [r8, #0x14]
  0x08014e0a: 40f28722  movw     r2, #0x287
  0x08014e0e: 0880      strh     r0, [r1]
  0x08014e10: d8f81410  ldr.w    r1, [r8, #0x14]
  0x08014e14: 000c      lsrs     r0, r0, #0x10
  0x08014e16: 4880      strh     r0, [r1, #2]
  0x08014e18: d8f81410  ldr.w    r1, [r8, #0x14]
  0x08014e1c: 0598      ldr      r0, [sp, #0x14]
  0x08014e1e: 00f0fdff  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014e22: 01f06dff  bl       #0x8016d00 ; sub_08016d00
  0x08014e26: fcf76cfa  bl       #0x8011302 ; crc_hw_reset
  0x08014e2a: d8f81000  ldr.w    r0, [r8, #0x10]
  0x08014e2e: 40f28521  movw     r1, #0x285
  0x08014e32: 0430      adds     r0, #4
  0x08014e34: fcf73afa  bl       #0x80112ac ; crc32_hw_calc
  0x08014e38: 0399      ldr      r1, [sp, #0xc]
  0x08014e3a: 4cf20006  movw     r6, #0xc000
  0x08014e3e: 8842      cmp      r0, r1
  0x08014e40: c0f60306  movt     r6, #0x803 ; =0x0803C000
  0x08014e44: 0fd0      beq      #0x8014e66
  0x08014e46: d8f81010  ldr.w    r1, [r8, #0x10]
  0x08014e4a: 40f28722  movw     r2, #0x287
  0x08014e4e: 0880      strh     r0, [r1]
  0x08014e50: d8f81010  ldr.w    r1, [r8, #0x10]
  0x08014e54: 000c      lsrs     r0, r0, #0x10
  0x08014e56: 4880      strh     r0, [r1, #2]
  0x08014e58: d8f81010  ldr.w    r1, [r8, #0x10]
  0x08014e5c: 0698      ldr      r0, [sp, #0x18]
  0x08014e5e: 00f0ddff  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014e62: 01f04dff  bl       #0x8016d00 ; sub_08016d00
  0x08014e66: fcf74cfa  bl       #0x8011302 ; crc_hw_reset
  0x08014e6a: d8f80c00  ldr.w    r0, [r8, #0xc]
  0x08014e6e: 40f28521  movw     r1, #0x285
  0x08014e72: 0430      adds     r0, #4
  0x08014e74: fcf71afa  bl       #0x80112ac ; crc32_hw_calc
  0x08014e78: 0199      ldr      r1, [sp, #4]
  0x08014e7a: 8842      cmp      r0, r1
  0x08014e7c: 5ad0      beq      #0x8014f34
  0x08014e7e: d8f80c10  ldr.w    r1, [r8, #0xc]
  0x08014e82: 0880      strh     r0, [r1]
  0x08014e84: d8f80c10  ldr.w    r1, [r8, #0xc]
  0x08014e88: 000c      lsrs     r0, r0, #0x10
  0x08014e8a: 4880      strh     r0, [r1, #2]
  0x08014e8c: 49e0      b        #0x8014f22
  0x08014e8e: 0cf06afb  bl       #0x8021566 ; adc_sub_08021566
  0x08014e92: 0bf0b5fa  bl       #0x8020400 ; sub_08020400
  0x08014e96: 01f033ff  bl       #0x8016d00 ; sub_08016d00
  0x08014e9a: fcf732fa  bl       #0x8011302 ; crc_hw_reset
  0x08014e9e: d8f80800  ldr.w    r0, [r8, #8]
  0x08014ea2: 40f28521  movw     r1, #0x285
  0x08014ea6: 0430      adds     r0, #4
  0x08014ea8: fcf700fa  bl       #0x80112ac ; crc32_hw_calc
  0x08014eac: d8f80810  ldr.w    r1, [r8, #8]
  0x08014eb0: 0bf1f706  add.w    r6, fp, #0xf7
  0x08014eb4: 0880      strh     r0, [r1]
  0x08014eb6: d8f80810  ldr.w    r1, [r8, #8]
  0x08014eba: 000c      lsrs     r0, r0, #0x10
  0x08014ebc: 4880      strh     r0, [r1, #2]
  0x08014ebe: 41f22100  movw     r0, #0x1021
  0x08014ec2: 5844      add      r0, fp
  0x08014ec4: 3146      mov      r1, r6
  0x08014ec6: 40f20e52  movw     r2, #0x50e
  0x08014eca: f5f7bffd  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014ece: 0bf61330  addw     r0, fp, #0xb13
  0x08014ed2: 3146      mov      r1, r6
  0x08014ed4: 40f20e52  movw     r2, #0x50e
  0x08014ed8: f5f7b8fd  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014edc: 0bf20560  addw     r0, fp, #0x605
  0x08014ee0: 3146      mov      r1, r6
  0x08014ee2: 40f20e52  movw     r2, #0x50e
  0x08014ee6: f5f7b1fd  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014eea: d8f80810  ldr.w    r1, [r8, #8]
  0x08014eee: 0498      ldr      r0, [sp, #0x10]
  0x08014ef0: 40f28722  movw     r2, #0x287
  0x08014ef4: 00f092ff  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014ef8: d8f81410  ldr.w    r1, [r8, #0x14]
  0x08014efc: 0598      ldr      r0, [sp, #0x14]
  0x08014efe: 40f28722  movw     r2, #0x287
  0x08014f02: 00f08bff  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014f06: 01f0fbfe  bl       #0x8016d00 ; sub_08016d00
  0x08014f0a: d8f81010  ldr.w    r1, [r8, #0x10]
  0x08014f0e: 0698      ldr      r0, [sp, #0x18]
  0x08014f10: 40f28722  movw     r2, #0x287
  0x08014f14: 00f082ff  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014f18: 089c      ldr      r4, [sp, #0x20]
  0x08014f1a: 4cf20006  movw     r6, #0xc000
  0x08014f1e: c0f60306  movt     r6, #0x803 ; =0x0803C000
  0x08014f22: d8f80c10  ldr.w    r1, [r8, #0xc]
  0x08014f26: 0798      ldr      r0, [sp, #0x1c]
  0x08014f28: 40f28722  movw     r2, #0x287
  0x08014f2c: 00f076ff  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014f30: 01f0e6fe  bl       #0x8016d00 ; sub_08016d00
  0x08014f34: d8f81c10  ldr.w    r1, [r8, #0x1c]
  0x08014f38: 14b9      cbnz     r4, #0x8014f40
  0x08014f3a: 3068      ldr      r0, [r6]
  0x08014f3c: 0130      adds     r0, #1
  0x08014f3e: 1bd0      beq      #0x8014f78
  0x08014f40: 3088      ldrh     r0, [r6]
  0x08014f42: 4ff6ff72  movw     r2, #0xffff
  0x08014f46: 0880      strh     r0, [r1]
  0x08014f48: 7088      ldrh     r0, [r6, #2]
  0x08014f4a: 4880      strh     r0, [r1, #2]
  0x08014f4c: b088      ldrh     r0, [r6, #4]
  0x08014f4e: 8880      strh     r0, [r1, #4]
  0x08014f50: bbf80101  ldrh.w   r0, [fp, #0x101]
  0x08014f54: 9042      cmp      r0, r2
  0x08014f56: 05d0      beq      #0x8014f64
  0x08014f58: bbf80301  ldrh.w   r0, [fp, #0x103]
  0x08014f5c: 40f6fe72  movw     r2, #0xffe
  0x08014f60: 9042      cmp      r0, r2
  0x08014f62: 0dd9      bls      #0x8014f80
  0x08014f64: 40f6c410  movw     r0, #0x9c4
  0x08014f68: c0f2c010  movt     r0, #0x1c0 ; =0x01C009C4
  0x08014f6c: cbf8ff00  str.w    r0, [fp, #0xff]
  0x08014f70: 40f6b600  movw     r0, #0x8b6
  0x08014f74: abf80301  strh.w   r0, [fp, #0x103]
  0x08014f78: 3046      mov      r0, r6
  0x08014f7a: 0322      movs     r2, #3
  0x08014f7c: 00f04eff  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014f80: d6f80008  ldr.w    r0, [r6, #0x800]
  0x08014f84: 0130      adds     r0, #1
  0x08014f86: 05d0      beq      #0x8014f94
  0x08014f88: b6f84008  ldrh.w   r0, [r6, #0x840]
  0x08014f8c: 0138      subs     r0, #1
  0x08014f8e: 4028      cmp      r0, #0x40
  0x08014f90: c0f0df80  blo.w    #0x8015152
  0x08014f94: d8f82010  ldr.w    r1, [r8, #0x20]
  0x08014f98: 06f50060  add.w    r0, r6, #0x800
  0x08014f9c: 2122      movs     r2, #0x21
  0x08014f9e: 00f03dff  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08014fa2: 4ff6ff79  movw     sb, #0xffff
  0x08014fa6: 41f22f50  movw     r0, #0x152f
  0x08014faa: 4df20004  movw     r4, #0xd000
  0x08014fae: 5844      add      r0, fp
  0x08014fb0: 0bf1f701  add.w    r1, fp, #0xf7
  0x08014fb4: 40f20e52  movw     r2, #0x50e
  0x08014fb8: c0f60304  movt     r4, #0x803 ; =0x0803D000
  0x08014fbc: f5f746fd  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08014fc0: d4f80008  ldr.w    r0, [r4, #0x800]
  0x08014fc4: 0130      adds     r0, #1
  0x08014fc6: 0bd0      beq      #0x8014fe0
  0x08014fc8: d8f82400  ldr.w    r0, [r8, #0x24]
  0x08014fcc: 0021      movs     r1, #0
  0x08014fce: 00bf      nop      
  0x08014fd0: 6218      adds     r2, r4, r1
  0x08014fd2: b2f80028  ldrh.w   r2, [r2, #0x800]
  0x08014fd6: 4252      strh     r2, [r0, r1]
  0x08014fd8: 0231      adds     r1, #2
  0x08014fda: 0a29      cmp      r1, #0xa
  0x08014fdc: f8d1      bne      #0x8014fd0
  0x08014fde: 01e0      b        #0x8014fe4
  0x08014fe0: 0bf011fa  bl       #0x8020406 ; sub_08020406
  0x08014fe4: 3868      ldr      r0, [r7]
  0x08014fe6: 0130      adds     r0, #1
  0x08014fe8: 15d0      beq      #0x8015016
  0x08014fea: d8f82c00  ldr.w    r0, [r8, #0x2c]
  0x08014fee: 2e21      movs     r1, #0x2e
  0x08014ff0: 4173      strb     r1, [r0, #0xd]
  0x08014ff2: 0020      movs     r0, #0
  0x08014ff4: d8f82c20  ldr.w    r2, [r8, #0x2c]
  0x08014ff8: 3918      adds     r1, r7, r0
  0x08014ffa: 4978      ldrb     r1, [r1, #1]
  0x08014ffc: 0244      add      r2, r0
  0x08014ffe: 0130      adds     r0, #1
  0x08015000: 0328      cmp      r0, #3
  0x08015002: 9173      strb     r1, [r2, #0xe]
  0x08015004: f6d1      bne      #0x8014ff4
  0x08015006: d8f82c00  ldr.w    r0, [r8, #0x2c]
  0x0801500a: 817b      ldrb     r1, [r0, #0xe]
  0x0801500c: 007c      ldrb     r0, [r0, #0x10]
  0x0801500e: 40ea0120  orr.w    r0, r0, r1, lsl #8
  0x08015012: aaf87603  strh.w   r0, [sl, #0x376]
  0x08015016: 01f038f9  bl       #0x801628a ; sub_0801628a
  0x0801501a: d8f82800  ldr.w    r0, [r8, #0x28]
  0x0801501e: 0021      movs     r1, #0
  0x08015020: 4ff44032  mov.w    r2, #0x30000
  0x08015024: 7b18      adds     r3, r7, r1
  0x08015026: 9b5a      ldrh     r3, [r3, r2]
  0x08015028: 4352      strh     r3, [r0, r1]
  0x0801502a: 0231      adds     r1, #2
  0x0801502c: b1f5817f  cmp.w    r1, #0x102
  0x08015030: f8d1      bne      #0x8015024
  0x08015032: 0188      ldrh     r1, [r0]
  0x08015034: 4ef20006  movw     r6, #0xe000
  0x08015038: 4945      cmp      r1, sb
  0x0801503a: 04bf      itt      eq
  0x0801503c: 0021      moveq    r1, #0
  0x0801503e: 0180      strheq   r1, [r0]
  0x08015040: c0f60306  movt     r6, #0x803 ; =0x0803E000
  0x08015044: d8f83c00  ldr.w    r0, [r8, #0x3c]
  0x08015048: b6f80018  ldrh.w   r1, [r6, #0x800]
  0x0801504c: 4ef60205  movw     r5, #0xe802
  0x08015050: c0f60305  movt     r5, #0x803 ; =0x0803E802
  0x08015054: 0180      strh     r1, [r0]
  0x08015056: 2a88      ldrh     r2, [r5]
  0x08015058: 4945      cmp      r1, sb
  0x0801505a: 4280      strh     r2, [r0, #2]
  0x0801505c: 6b88      ldrh     r3, [r5, #2]
  0x0801505e: 8380      strh     r3, [r0, #4]
  0x08015060: 02d0      beq      #0x8015068
  0x08015062: b2eb413f  cmp.w    r2, r1, lsl #13
  0x08015066: 13d0      beq      #0x8015090
  0x08015068: 0021      movs     r1, #0
  0x0801506a: 0160      str      r1, [r0]
  0x0801506c: 8180      strh     r1, [r0, #4]
  0x0801506e: fdf70cf9  bl       #0x801228a ; sub_0801228a
  0x08015072: 06f50060  add.w    r0, r6, #0x800
  0x08015076: 0021      movs     r1, #0
  0x08015078: fdf7eaf8  bl       #0x8012250 ; sub_08012250
  0x0801507c: 2846      mov      r0, r5
  0x0801507e: 0021      movs     r1, #0
  0x08015080: fdf7e6f8  bl       #0x8012250 ; sub_08012250
  0x08015084: a81c      adds     r0, r5, #2
  0x08015086: 0021      movs     r1, #0
  0x08015088: fdf7e2f8  bl       #0x8012250 ; sub_08012250
  0x0801508c: fdf7d7f8  bl       #0x801223e ; flash_program_halfword
  0x08015090: d8f83410  ldr.w    r1, [r8, #0x34]
  0x08015094: 2088      ldrh     r0, [r4]
  0x08015096: 40f6e543  movw     r3, #0xce5
  0x0801509a: 0880      strh     r0, [r1]
  0x0801509c: 6088      ldrh     r0, [r4, #2]
  0x0801509e: 4880      strh     r0, [r1, #2]
  0x080150a0: a288      ldrh     r2, [r4, #4]
  0x080150a2: a0f6e440  subw     r0, r0, #0xce4
  0x080150a6: 9842      cmp      r0, r3
  0x080150a8: 8a80      strh     r2, [r1, #4]
  0x080150aa: 0ad3      blo      #0x80150c2
  0x080150ac: 0220      movs     r0, #2
  0x080150ae: c1f20000  movt     r0, #0x1000
  0x080150b2: 0860      str      r0, [r1]
  0x080150b4: 4ff48050  mov.w    r0, #0x1000
  0x080150b8: 8880      strh     r0, [r1, #4]
  0x080150ba: 2046      mov      r0, r4
  0x080150bc: 0322      movs     r2, #3
  0x080150be: 00f0adfe  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x080150c2: 3068      ldr      r0, [r6]
  0x080150c4: 0130      adds     r0, #1
  0x080150c6: 16d0      beq      #0x80150f6
  0x080150c8: d8f83000  ldr.w    r0, [r8, #0x30]
  0x080150cc: 0021      movs     r1, #0
  0x080150ce: 00bf      nop      
  0x080150d0: 8a5b      ldrh     r2, [r1, r6]
  0x080150d2: 4252      strh     r2, [r0, r1]
  0x080150d4: 0231      adds     r1, #2
  0x080150d6: b1f5007f  cmp.w    r1, #0x200
  0x080150da: f9d1      bne      #0x80150d0
  0x080150dc: daf87003  ldr.w    r0, [sl, #0x370]
  0x080150e0: 0188      ldrh     r1, [r0]
  0x080150e2: 4088      ldrh     r0, [r0, #2]
  0x080150e4: 0844      add      r0, r1
  0x080150e6: 4df6dd51  movw     r1, #0xdddd
  0x080150ea: 8842      cmp      r0, r1
  0x080150ec: 03d0      beq      #0x80150f6
  0x080150ee: 4bf6bb31  movw     r1, #0xbbbb
  0x080150f2: 8842      cmp      r0, r1
  0x080150f4: 01d1      bne      #0x80150fa
  0x080150f6: 0cf041fa  bl       #0x802157c ; sub_0802157c
  0x080150fa: 44f6d430  movw     r0, #0x4bd4
  0x080150fe: 3bf80010  ldrh.w   r1, [fp, r0]
  0x08015102: 4945      cmp      r1, sb
  0x08015104: 0cd0      beq      #0x8015120
  0x08015106: 44f6d632  movw     r2, #0x4bd6
  0x0801510a: 3bf80220  ldrh.w   r2, [fp, r2]
  0x0801510e: 4a45      cmp      r2, sb
  0x08015110: 06d0      beq      #0x8015120
  0x08015112: 44f6d833  movw     r3, #0x4bd8
  0x08015116: 3bf80370  ldrh.w   r7, [fp, r3]
  0x0801511a: 4f45      cmp      r7, sb
  0x0801511c: 40f0a280  bne.w    #0x8015264
  0x08015120: 4ff00821  mov.w    r1, #0x8000800
  0x08015124: 4bf80010  str.w    r1, [fp, r0]
  0x08015128: 40f60001  movw     r1, #0x800
  0x0801512c: 44f6d830  movw     r0, #0x4bd8
  0x08015130: c0f24851  movt     r1, #0x548 ; =0x05480800
  0x08015134: 4bf80010  str.w    r1, [fp, r0]
  0x08015138: d8f83000  ldr.w    r0, [r8, #0x30]
  0x0801513c: 018a      ldrh     r1, [r0, #0x10]
  0x0801513e: 0131      adds     r1, #1
  0x08015140: 0182      strh     r1, [r0, #0x10]
  0x08015142: ff20      movs     r0, #0xff
  0x08015144: 08f8700f  strb     r0, [r8, #0x70]!
  0x08015148: caf8d483  str.w    r8, [sl, #0x3d4]
  0x0801514c: 7db0      add      sp, #0x1f4
  0x0801514e: bde8f08f  pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
  0x08015152: fcf7d6f8  bl       #0x8011302 ; crc_hw_reset
  0x08015156: d8f82000  ldr.w    r0, [r8, #0x20]
  0x0801515a: 2121      movs     r1, #0x21
  0x0801515c: fcf7a6f8  bl       #0x80112ac ; crc32_hw_calc
  0x08015160: 0446      mov      r4, r0
  0x08015162: b5f88a01  ldrh.w   r0, [r5, #0x18a]
  0x08015166: 0021      movs     r1, #0
  0x08015168: 0890      str      r0, [sp, #0x20]
  0x0801516a: d8f82000  ldr.w    r0, [r8, #0x20]
  0x0801516e: 00bf      nop      
  0x08015170: 7218      adds     r2, r6, r1
  0x08015172: b2f80028  ldrh.w   r2, [r2, #0x800]
  0x08015176: 4252      strh     r2, [r0, r1]
  0x08015178: 0231      adds     r1, #2
  0x0801517a: 4229      cmp      r1, #0x42
  0x0801517c: f8d1      bne      #0x8015170
  0x0801517e: fcf7c0f8  bl       #0x8011302 ; crc_hw_reset
  0x08015182: d8f82000  ldr.w    r0, [r8, #0x20]
  0x08015186: 2121      movs     r1, #0x21
  0x08015188: fcf790f8  bl       #0x80112ac ; crc32_hw_calc
  0x0801518c: 8442      cmp      r4, r0
  0x0801518e: 4ff6ff79  movw     sb, #0xffff
  0x08015192: 05d1      bne      #0x80151a0
  0x08015194: b5f88a01  ldrh.w   r0, [r5, #0x18a]
  0x08015198: 0899      ldr      r1, [sp, #0x20]
  0x0801519a: 8142      cmp      r1, r0
  0x0801519c: 3ff403af  beq.w    #0x8014fa6
  0x080151a0: d8f81810  ldr.w    r1, [r8, #0x18]
  0x080151a4: 07f54230  add.w    r0, r7, #0x30800
  0x080151a8: e722      movs     r2, #0xe7
  0x080151aa: 00f037fe  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x080151ae: fae6      b        #0x8014fa6
  0x080151b0: 0428      cmp      r0, #4
  0x080151b2: 6bd1      bne      #0x801528c
  0x080151b4: 0cf0d7f9  bl       #0x8021566 ; adc_sub_08021566
  0x080151b8: 0bf022f9  bl       #0x8020400 ; sub_08020400
  0x080151bc: 01f0a0fd  bl       #0x8016d00 ; sub_08016d00
  0x080151c0: 0898      ldr      r0, [sp, #0x20]
  0x080151c2: 28b9      cbnz     r0, #0x80151d0
  0x080151c4: abf8ff40  strh.w   r4, [fp, #0xff]
  0x080151c8: abf80161  strh.w   r6, [fp, #0x101]
  0x080151cc: abf80351  strh.w   r5, [fp, #0x103]
  0x080151d0: fcf797f8  bl       #0x8011302 ; crc_hw_reset
  0x080151d4: d8f80800  ldr.w    r0, [r8, #8]
  0x080151d8: 40f28521  movw     r1, #0x285
  0x080151dc: 0430      adds     r0, #4
  0x080151de: fcf765f8  bl       #0x80112ac ; crc32_hw_calc
  0x080151e2: d8f80810  ldr.w    r1, [r8, #8]
  0x080151e6: 0446      mov      r4, r0
  0x080151e8: 0880      strh     r0, [r1]
  0x080151ea: d8f80800  ldr.w    r0, [r8, #8]
  0x080151ee: 210c      lsrs     r1, r4, #0x10
  0x080151f0: 4180      strh     r1, [r0, #2]
  0x080151f2: 41f22100  movw     r0, #0x1021
  0x080151f6: 0bf1f706  add.w    r6, fp, #0xf7
  0x080151fa: 5844      add      r0, fp
  0x080151fc: 3146      mov      r1, r6
  0x080151fe: 40f20e52  movw     r2, #0x50e
  0x08015202: f5f723fc  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08015206: 0bf61330  addw     r0, fp, #0xb13
  0x0801520a: 3146      mov      r1, r6
  0x0801520c: 40f20e52  movw     r2, #0x50e
  0x08015210: f5f71cfc  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08015214: 0bf20560  addw     r0, fp, #0x605
  0x08015218: 3146      mov      r1, r6
  0x0801521a: 40f20e52  movw     r2, #0x50e
  0x0801521e: f5f715fc  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x08015222: d8f80810  ldr.w    r1, [r8, #8]
  0x08015226: 0498      ldr      r0, [sp, #0x10]
  0x08015228: 40f28722  movw     r2, #0x287
  0x0801522c: 00f0f6fd  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08015230: d8f81410  ldr.w    r1, [r8, #0x14]
  0x08015234: 0598      ldr      r0, [sp, #0x14]
  0x08015236: 40f28722  movw     r2, #0x287
  0x0801523a: 00f0effd  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x0801523e: 01f05ffd  bl       #0x8016d00 ; sub_08016d00
  0x08015242: d8f81010  ldr.w    r1, [r8, #0x10]
  0x08015246: 0698      ldr      r0, [sp, #0x18]
  0x08015248: 40f28722  movw     r2, #0x287
  0x0801524c: 00f0e6fd  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x08015250: d8f80c10  ldr.w    r1, [r8, #0xc]
  0x08015254: 0798      ldr      r0, [sp, #0x1c]
  0x08015256: 40f28722  movw     r2, #0x287
  0x0801525a: 00f0dffd  bl       #0x8015e1c ; flash_param_sub_08015e1c
  0x0801525e: 01f04ffd  bl       #0x8016d00 ; sub_08016d00
  0x08015262: 45e4      b        #0x8014af0
  0x08015264: 44f6da33  movw     r3, #0x4bda
  0x08015268: 3bf80330  ldrh.w   r3, [fp, r3]
  0x0801526c: 002b      cmp      r3, #0
  0x0801526e: 3ff457af  beq.w    #0x8015120
  0x08015272: 002f      cmp      r7, #0
  0x08015274: 3ff454af  beq.w    #0x8015120
  0x08015278: 002a      cmp      r2, #0
  0x0801527a: 3ff451af  beq.w    #0x8015120
  0x0801527e: 0029      cmp      r1, #0
  0x08015280: 3ff44eaf  beq.w    #0x8015120
  0x08015284: 4b45      cmp      r3, sb
  0x08015286: 7ff457af  bne.w    #0x8015138
  0x0801528a: 49e7      b        #0x8015120
  0x0801528c: cdf804c0  str.w    ip, [sp, #4]
  0x08015290: fff734bc  b.w      #0x8014afc

; ===========================================================================
; Function: flash_crc_sub_08015294 @ 0x08015294 (size=2096 bytes, subsystem=flash_crc)
; Note:     Accesses Flash/FMC or CRC peripheral
; Callers:  main_state_machine_tick, hw_sensor_comms_scheduler_1ms
; Callees:  rcc_apb2_clock_cmd, crc32_hw_calc, crc_hw_reset, flash_clear_flag, flash_get_status, flash_program_halfword, sub_0801228a, flash_crc_sub_080146ca, sub_08014716, flash_crc_sub_08014784, 0x08015670, 0x080156A6 ...
; Periphs:  FLASH->CR
flash_crc_sub_08015294:
  0x08015294: 2de9f043  push.w   {r4, r5, r6, r7, r8, sb, lr}
  0x08015298: 81b0      sub      sp, #4
  0x0801529a: 43f29839  movw     sb, #0x3398
  0x0801529e: c2f20009  movt     sb, #0x2000 ; =0x20003398 (g_bss_20003398)
  0x080152a2: d9f80000  ldr.w    r0, [sb]
  0x080152a6: 0178      ldrb     r1, [r0]
  0x080152a8: 4a1e      subs     r2, r1, #1
  0x080152aa: 122a      cmp      r2, #0x12
  0x080152ac: 00f2d383  bhi.w    #0x8015a56
  0x080152b0: dfe802f0  tbb      [pc, r2]
  0x080152b4: 4d4d      .hword   0x4D4D ; switch_tbl
  0x080152b6: 0a0a      .hword   0x0A0A ; switch_tbl
  0x080152b8: 0a0a      .hword   0x0A0A ; switch_tbl
  0x080152ba: 430a      .hword   0x430A ; switch_tbl
  0x080152bc: 4343      .hword   0x4343 ; switch_tbl
  0x080152be: 7443      .hword   0x7443 ; switch_tbl
  0x080152c0: 0a0a      .hword   0x0A0A ; switch_tbl
  0x080152c2: 0a0a      .hword   0x0A0A ; switch_tbl
  0x080152c4: 0a0a      .hword   0x0A0A ; switch_tbl
  0x080152c6: 000a      .hword   0x000A ; switch_tbl
  0x080152c8: 99f85320  ldrb.w   r2, [sb, #0x53]
  0x080152cc: 0d2a      cmp      r2, #0xd
  0x080152ce: 00f2b883  bhi.w    #0x8015a42
  0x080152d2: dfe812f0  tbh      [pc, r2, lsl #1]
  0x080152d6: 000e      .hword   0x000E ; switch_tbl
  0x080152d8: 0066      .hword   0x0066 ; switch_tbl
  0x080152da: 0073      .hword   0x0073 ; switch_tbl
  0x080152dc: 03b6      .hword   0x03B6 ; switch_tbl
  0x080152de: 03b6      .hword   0x03B6 ; switch_tbl
  0x080152e0: 0091      .hword   0x0091 ; switch_tbl
  0x080152e2: 009e      .hword   0x009E ; switch_tbl
  0x080152e4: 00b9      .hword   0x00B9 ; switch_tbl
  0x080152e6: 00e1      .hword   0x00E1 ; switch_tbl
  0x080152e8: 010e      .hword   0x010E ; switch_tbl
  0x080152ea: 011b      .hword   0x011B ; switch_tbl
  0x080152ec: 0126      .hword   0x0126 ; switch_tbl
  0x080152ee: 014c      .hword   0x014C ; switch_tbl
  0x080152f0: 0175      .hword   0x0175 ; switch_tbl
  0x080152f2: c81e      subs     r0, r1, #3
  0x080152f4: 1028      cmp      r0, #0x10
  0x080152f6: 00f28f83  bhi.w    #0x8015a18
  0x080152fa: dfe810f0  tbh      [pc, r0, lsl #1]
  0x080152fe: 0011      .hword   0x0011 ; switch_tbl
  0x08015300: 02f8      .hword   0x02F8 ; switch_tbl
  0x08015302: 0304      .hword   0x0304 ; switch_tbl
  0x08015304: 0311      .hword   0x0311 ; switch_tbl
  0x08015306: 031f      .hword   0x031F ; switch_tbl
  0x08015308: 038d      .hword   0x038D ; switch_tbl
  0x0801530a: 038d      .hword   0x038D ; switch_tbl
  0x0801530c: 038d      .hword   0x038D ; switch_tbl
  0x0801530e: 038d      .hword   0x038D ; switch_tbl
  0x08015310: 038d      .hword   0x038D ; switch_tbl
  0x08015312: 0338      .hword   0x0338 ; switch_tbl
  0x08015314: 0343      .hword   0x0343 ; switch_tbl
  0x08015316: 0350      .hword   0x0350 ; switch_tbl
  0x08015318: 0360      .hword   0x0360 ; switch_tbl
  0x0801531a: 036e      .hword   0x036E ; switch_tbl
  0x0801531c: 02ec      .hword   0x02EC ; switch_tbl
  0x0801531e: 037a      .hword   0x037A ; switch_tbl
  0x08015320: 48f20000  movw     r0, #0x8000
  0x08015324: 40f28721  movw     r1, #0x287
  0x08015328: c0f60300  movt     r0, #0x803 ; =0x08038000
  0x0801532c: a9f85e10  strh.w   r1, [sb, #0x5e]
  0x08015330: d9f80810  ldr.w    r1, [sb, #8]
  0x08015334: 00f56050  add.w    r0, r0, #0x3800
  0x08015338: 3de3      b        #0x80159b6
  0x0801533a: a1f10800  sub.w    r0, r1, #8
  0x0801533e: c0b2      uxtb     r0, r0
  0x08015340: 0bf0c4fc  bl       #0x8020ccc ; adc_sub_08020ccc
  0x08015344: d9f87400  ldr.w    r0, [sb, #0x74]
  0x08015348: 0321      movs     r1, #3
  0x0801534a: 0170      strb     r1, [r0]
  0x0801534c: b6e2      b        #0x80158bc
  0x0801534e: 99f85320  ldrb.w   r2, [sb, #0x53]
  0x08015352: 032a      cmp      r2, #3
  0x08015354: 00f06381  beq.w    #0x801561e
  0x08015358: 002a      cmp      r2, #0
  0x0801535a: 40f07283  bne.w    #0x8015a42
  0x0801535e: 0229      cmp      r1, #2
  0x08015360: 40f06f83  bne.w    #0x8015a42
  0x08015364: 40f6ec10  movw     r0, #0x9ec
  0x08015368: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_hw_state)
  0x0801536c: c06f      ldr      r0, [r0, #0x7c]
  0x0801536e: 0078      ldrb     r0, [r0]
  0x08015370: 411e      subs     r1, r0, #1
  0x08015372: 1729      cmp      r1, #0x17
  0x08015374: 89f84000  strb.w   r0, [sb, #0x40]
  0x08015378: 00f24882  bhi.w    #0x801580c
  0x0801537c: 4ef60000  movw     r0, #0xe800
  0x08015380: c0f60300  movt     r0, #0x803 ; =0x0803E800
  0x08015384: 00f50060  add.w    r0, r0, #0x800
  0x08015388: c9f86400  str.w    r0, [sb, #0x64]
  0x0801538c: 0320      movs     r0, #3
  0x0801538e: 89f85300  strb.w   r0, [sb, #0x53]
  0x08015392: 4ff40060  mov.w    r0, #0x800
  0x08015396: a9f85e00  strh.w   r0, [sb, #0x5e]
  0x0801539a: 8fe2      b        #0x80158bc
  0x0801539c: fff7bbf9  bl       #0x8014716 ; sub_08014716
  0x080153a0: 4fe3      b        #0x8015a42
  0x080153a2: 0024      movs     r4, #0
  0x080153a4: a9f85840  strh.w   r4, [sb, #0x58]
  0x080153a8: c9f84c40  str.w    r4, [sb, #0x4c]
  0x080153ac: fbf7a9ff  bl       #0x8011302 ; crc_hw_reset
  0x080153b0: 0220      movs     r0, #2
  0x080153b2: 89f85300  strb.w   r0, [sb, #0x53]
  0x080153b6: 89f87040  strb.w   r4, [sb, #0x70]
  0x080153ba: 4ce3      b        #0x8015a56
  0x080153bc: b9f85e30  ldrh.w   r3, [sb, #0x5e]
  0x080153c0: b9f85810  ldrh.w   r1, [sb, #0x58]
  0x080153c4: d9f86800  ldr.w    r0, [sb, #0x68]
  0x080153c8: 6ff00202  mvn      r2, #2
  0x080153cc: 9d1e      subs     r5, r3, #2
  0x080153ce: 02ea4102  and.w    r2, r2, r1, lsl #1
  0x080153d2: aeb2      uxth     r6, r5
  0x080153d4: 1044      add      r0, r2
  0x080153d6: 711a      subs     r1, r6, r1
  0x080153d8: 1f29      cmp      r1, #0x1f
  0x080153da: 00f10400  add.w    r0, r0, #4
  0x080153de: c0f24781  blt.w    #0x8015670
  0x080153e2: 1e21      movs     r1, #0x1e
  0x080153e4: fbf762ff  bl       #0x80112ac ; crc32_hw_calc
  0x080153e8: b9f85810  ldrh.w   r1, [sb, #0x58]
  0x080153ec: c9f84c00  str.w    r0, [sb, #0x4c]
  0x080153f0: 01f11e05  add.w    r5, r1, #0x1e
  0x080153f4: aeb2      uxth     r6, r5
  0x080153f6: 3fe1      b        #0x8015678
  0x080153f8: d9f86400  ldr.w    r0, [sb, #0x64]
  0x080153fc: b9f85c10  ldrh.w   r1, [sb, #0x5c]
  0x08015400: 00ebc120  add.w    r0, r0, r1, lsl #11
  0x08015404: fff7bef9  bl       #0x8014784 ; flash_crc_sub_08014784
  0x08015408: 0028      cmp      r0, #0
  0x0801540a: 40f0ff80  bne.w    #0x801560c
  0x0801540e: 0620      movs     r0, #6
  0x08015410: 4ae1      b        #0x80156a8
  0x08015412: fff75af9  bl       #0x80146ca ; flash_crc_sub_080146ca
  0x08015416: 0628      cmp      r0, #6
  0x08015418: 89f84800  strb.w   r0, [sb, #0x48]
  0x0801541c: 00f0f680  beq.w    #0x801560c
  0x08015420: 0028      cmp      r0, #0
  0x08015422: 40f04b82  bne.w    #0x80158bc
  0x08015426: d9f80000  ldr.w    r0, [sb]
  0x0801542a: 0078      ldrb     r0, [r0]
  0x0801542c: 1328      cmp      r0, #0x13
  0x0801542e: 00f20883  bhi.w    #0x8015a42
  0x08015432: 0121      movs     r1, #1
  0x08015434: 4ef27802  movw     r2, #0xe078
  0x08015438: 8140      lsls     r1, r0
  0x0801543a: c0f20f02  movt     r2, #0xf ; =0x000FE078
  0x0801543e: 1142      tst      r1, r2
  0x08015440: 00f00c83  beq.w    #0x8015a5c
  0x08015444: 0720      movs     r0, #7
  0x08015446: 2fe1      b        #0x80156a8
  0x08015448: 4ff00008  mov.w    r8, #0
  0x0801544c: a9f85a80  strh.w   r8, [sb, #0x5a]
  0x08015450: fcf71bff  bl       #0x801228a ; sub_0801228a
  0x08015454: d9f86800  ldr.w    r0, [sb, #0x68]
  0x08015458: b9f85a50  ldrh.w   r5, [sb, #0x5a]
  0x0801545c: d9f86460  ldr.w    r6, [sb, #0x64]
  0x08015460: 30f83570  ldrh.w   r7, [r0, r5, lsl #3]
  0x08015464: fcf7d6fe  bl       #0x8012214 ; flash_get_status
  0x08015468: 0428      cmp      r0, #4
  0x0801546a: 40f01181  bne.w    #0x8015690
  0x0801546e: 42f21000  movw     r0, #0x2010
  0x08015472: c4f20200  movt     r0, #0x4002 ; =0x40022010 (FLASH->CR)
  0x08015476: 0168      ldr      r1, [r0]
  0x08015478: 6a00      lsls     r2, r5, #1
  0x0801547a: 41f00101  orr      r1, r1, #1
  0x0801547e: 0160      str      r1, [r0]
  0x08015480: 0420      movs     r0, #4
  0x08015482: 9753      strh     r7, [r2, r6]
  0x08015484: 89f84800  strb.w   r0, [sb, #0x48]
  0x08015488: 0820      movs     r0, #8
  0x0801548a: 89f85080  strb.w   r8, [sb, #0x50]
  0x0801548e: 89f87080  strb.w   r8, [sb, #0x70]
  0x08015492: 89f85300  strb.w   r0, [sb, #0x53]
  0x08015496: dee2      b        #0x8015a56
  0x08015498: fcf7bcfe  bl       #0x8012214 ; flash_get_status
  0x0801549c: 0428      cmp      r0, #4
  0x0801549e: 40f00681  bne.w    #0x80156ae
  0x080154a2: 42f21005  movw     r5, #0x2010
  0x080154a6: c4f20205  movt     r5, #0x4002 ; =0x40022010 (FLASH->CR)
  0x080154aa: 2868      ldr      r0, [r5]
  0x080154ac: 41f6fe71  movw     r1, #0x1ffe
  0x080154b0: 0840      ands     r0, r1
  0x080154b2: 2860      str      r0, [r5]
  0x080154b4: b9f85e00  ldrh.w   r0, [sb, #0x5e]
  0x080154b8: b9f85a10  ldrh.w   r1, [sb, #0x5a]
  0x080154bc: 421e      subs     r2, r0, #1
  0x080154be: 8a42      cmp      r2, r1
  0x080154c0: 4ff00402  mov.w    r2, #4
  0x080154c4: 89f84820  strb.w   r2, [sb, #0x48]
  0x080154c8: 40f37a81  ble.w    #0x80157c0
  0x080154cc: d9e91960  ldrd     r6, r0, [sb, #0x64]
  0x080154d0: 30f81170  ldrh.w   r7, [r0, r1, lsl #1]
  0x080154d4: 36f81120  ldrh.w   r2, [r6, r1, lsl #1]
  0x080154d8: 9742      cmp      r7, r2
  0x080154da: 40f0a481  bne.w    #0x8015826
  0x080154de: 0131      adds     r1, #1
  0x080154e0: a9f85a10  strh.w   r1, [sb, #0x5a]
  0x080154e4: 89b2      uxth     r1, r1
  0x080154e6: 30f81170  ldrh.w   r7, [r0, r1, lsl #1]
  0x080154ea: 4fea4108  lsl.w    r8, r1, #1
  0x080154ee: 0020      movs     r0, #0
  0x080154f0: a0e1      b        #0x8015834
  0x080154f2: 4ef60000  movw     r0, #0xe800
  0x080154f6: c0f60300  movt     r0, #0x803 ; =0x0803E800
  0x080154fa: fff743f9  bl       #0x8014784 ; flash_crc_sub_08014784
  0x080154fe: 0028      cmp      r0, #0
  0x08015500: 89f84800  strb.w   r0, [sb, #0x48]
  0x08015504: 40f08480  bne.w    #0x8015610
  0x08015508: 0a20      movs     r0, #0xa
  0x0801550a: cde0      b        #0x80156a8
  0x0801550c: fff7ddf8  bl       #0x80146ca ; flash_crc_sub_080146ca
  0x08015510: 0628      cmp      r0, #6
  0x08015512: 89f84800  strb.w   r0, [sb, #0x48]
  0x08015516: 7bd0      beq      #0x8015610
  0x08015518: 0028      cmp      r0, #0
  0x0801551a: 40f0cf81  bne.w    #0x80158bc
  0x0801551e: 0b20      movs     r0, #0xb
  0x08015520: c2e0      b        #0x80156a8
  0x08015522: 0025      movs     r5, #0
  0x08015524: a9f85a50  strh.w   r5, [sb, #0x5a]
  0x08015528: fcf7affe  bl       #0x801228a ; sub_0801228a
  0x0801552c: b9f85a60  ldrh.w   r6, [sb, #0x5a]
  0x08015530: d9f83c00  ldr.w    r0, [sb, #0x3c]
  0x08015534: 30f81670  ldrh.w   r7, [r0, r6, lsl #1]
  0x08015538: fcf76cfe  bl       #0x8012214 ; flash_get_status
  0x0801553c: 0428      cmp      r0, #4
  0x0801553e: 40f0b681  bne.w    #0x80158ae
  0x08015542: 42f21000  movw     r0, #0x2010
  0x08015546: c4f20200  movt     r0, #0x4002 ; =0x40022010 (FLASH->CR)
  0x0801554a: 0168      ldr      r1, [r0]
  0x0801554c: 41f00101  orr      r1, r1, #1
  0x08015550: 0160      str      r1, [r0]
  0x08015552: 4ef60000  movw     r0, #0xe800
  0x08015556: c0f60300  movt     r0, #0x803 ; =0x0803E800
  0x0801555a: 20f81670  strh.w   r7, [r0, r6, lsl #1]
  0x0801555e: 0c20      movs     r0, #0xc
  0x08015560: 89f85050  strb.w   r5, [sb, #0x50]
  0x08015564: 89f85300  strb.w   r0, [sb, #0x53]
  0x08015568: 89f87050  strb.w   r5, [sb, #0x70]
  0x0801556c: 73e2      b        #0x8015a56
  0x0801556e: fcf751fe  bl       #0x8012214 ; flash_get_status
  0x08015572: 0028      cmp      r0, #0
  0x08015574: 00f09b81  beq.w    #0x80158ae
  0x08015578: 0428      cmp      r0, #4
  0x0801557a: 08d1      bne      #0x801558e
  0x0801557c: 42f21000  movw     r0, #0x2010
  0x08015580: c4f20200  movt     r0, #0x4002 ; =0x40022010 (FLASH->CR)
  0x08015584: 0168      ldr      r1, [r0]
  0x08015586: 41f6fe72  movw     r2, #0x1ffe
  0x0801558a: 1140      ands     r1, r2
  0x0801558c: 0160      str      r1, [r0]
  0x0801558e: b9f85a60  ldrh.w   r6, [sb, #0x5a]
  0x08015592: 012e      cmp      r6, #1
  0x08015594: 00f20881  bhi.w    #0x80157a8
  0x08015598: d9f83c00  ldr.w    r0, [sb, #0x3c]
  0x0801559c: 4ef60005  movw     r5, #0xe800
  0x080155a0: c0f60305  movt     r5, #0x803 ; =0x0803E800
  0x080155a4: 30f81610  ldrh.w   r1, [r0, r6, lsl #1]
  0x080155a8: 35f81620  ldrh.w   r2, [r5, r6, lsl #1]
  0x080155ac: 9142      cmp      r1, r2
  0x080155ae: 40f02f81  bne.w    #0x8015810
  0x080155b2: 0136      adds     r6, #1
  0x080155b4: 0021      movs     r1, #0
  0x080155b6: a9f85a60  strh.w   r6, [sb, #0x5a]
  0x080155ba: 89f85010  strb.w   r1, [sb, #0x50]
  0x080155be: 62e1      b        #0x8015886
  0x080155c0: b9f85a10  ldrh.w   r1, [sb, #0x5a]
  0x080155c4: b9f85ec0  ldrh.w   ip, [sb, #0x5e]
  0x080155c8: ca43      mvns     r2, r1
  0x080155ca: 6244      add      r2, ip
  0x080155cc: 4ff0000e  mov.w    lr, #0
  0x080155d0: 3b2a      cmp      r2, #0x3b
  0x080155d2: a9f854e0  strh.w   lr, [sb, #0x54]
  0x080155d6: 79dd      ble      #0x80156cc
  0x080155d8: d9e91926  ldrd     r2, r6, [sb, #0x64]
  0x080155dc: 0825      movs     r5, #8
  0x080155de: 02eb8107  add.w    r7, r2, r1, lsl #2
  0x080155e2: 06eb8106  add.w    r6, r6, r1, lsl #2
  0x080155e6: 0022      movs     r2, #0
  0x080155e8: b458      ldr      r4, [r6, r2]
  0x080155ea: bb58      ldr      r3, [r7, r2]
  0x080155ec: 0432      adds     r2, #4
  0x080155ee: 9c42      cmp      r4, r3
  0x080155f0: 1cbf      itt      ne
  0x080155f2: 89f853e0  strbne.w lr, [sb, #0x53]
  0x080155f6: 89f87050  strbne.w r5, [sb, #0x70]
  0x080155fa: f02a      cmp      r2, #0xf0
  0x080155fc: f4d1      bne      #0x80155e8
  0x080155fe: 3c22      movs     r2, #0x3c
  0x08015600: 3c31      adds     r1, #0x3c
  0x08015602: acf1010c  sub.w    ip, ip, #1
  0x08015606: a9f85420  strh.w   r2, [sb, #0x54]
  0x0801560a: 7fe0      b        #0x801570c
  0x0801560c: 0620      movs     r0, #6
  0x0801560e: 5fe1      b        #0x80158d0
  0x08015610: 0620      movs     r0, #6
  0x08015612: 89f87000  strb.w   r0, [sb, #0x70]
  0x08015616: 0020      movs     r0, #0
  0x08015618: 89f85300  strb.w   r0, [sb, #0x53]
  0x0801561c: 14e2      b        #0x8015a48
  0x0801561e: b9f85e10  ldrh.w   r1, [sb, #0x5e]
  0x08015622: b9f85ce0  ldrh.w   lr, [sb, #0x5c]
  0x08015626: d9f86460  ldr.w    r6, [sb, #0x64]
  0x0801562a: 99f84050  ldrb.w   r5, [sb, #0x40]
  0x0801562e: d9f80430  ldr.w    r3, [sb, #4]
  0x08015632: ceeb9107  rsb      r7, lr, r1, lsr #2
  0x08015636: 3d2f      cmp      r7, #0x3d
  0x08015638: 4fea910c  lsr.w    ip, r1, #2
  0x0801563c: c0f29580  blt.w    #0x801576a
  0x08015640: e902      lsls     r1, r5, #0xb
  0x08015642: 3144      add      r1, r6
  0x08015644: 01eb8e01  add.w    r1, r1, lr, lsl #2
  0x08015648: a1f50067  sub.w    r7, r1, #0x800
  0x0801564c: 03eb8e03  add.w    r3, r3, lr, lsl #2
  0x08015650: 0026      movs     r6, #0
  0x08015652: 00bf      nop      
  0x08015654: b959      ldr      r1, [r7, r6]
  0x08015656: 9951      str      r1, [r3, r6]
  0x08015658: 0436      adds     r6, #4
  0x0801565a: f02e      cmp      r6, #0xf0
  0x0801565c: fad1      bne      #0x8015654
  0x0801565e: 0ef13c01  add.w    r1, lr, #0x3c
  0x08015662: 8ab2      uxth     r2, r1
  0x08015664: 6245      cmp      r2, ip
  0x08015666: a9f85c10  strh.w   r1, [sb, #0x5c]
  0x0801566a: 00f09380  beq.w    #0x8015794
  0x0801566e: 25e1      b        #0x80158bc
  0x08015670: fbf71cfe  bl       #0x80112ac ; crc32_hw_calc
  0x08015674: c9f84c00  str.w    r0, [sb, #0x4c]
  0x08015678: b9f85e10  ldrh.w   r1, [sb, #0x5e]
  0x0801567c: a9f85850  strh.w   r5, [sb, #0x58]
  0x08015680: 0239      subs     r1, #2
  0x08015682: b142      cmp      r1, r6
  0x08015684: 40f0dd81  bne.w    #0x8015a42
  0x08015688: d9f86810  ldr.w    r1, [sb, #0x68]
  0x0801568c: 0860      str      r0, [r1]
  0x0801568e: 0ae0      b        #0x80156a6
  0x08015690: 0128      cmp      r0, #1
  0x08015692: 89f84800  strb.w   r0, [sb, #0x48]
  0x08015696: 00f00a81  beq.w    #0x80158ae
  0x0801569a: 0228      cmp      r0, #2
  0x0801569c: 40f0c180  bne.w    #0x8015822
  0x080156a0: 0220      movs     r0, #2
  0x080156a2: fcf791fd  bl       #0x80121c8 ; flash_clear_flag
  0x080156a6: 0520      movs     r0, #5
  0x080156a8: 89f85300  strb.w   r0, [sb, #0x53]
  0x080156ac: 06e1      b        #0x80158bc
  0x080156ae: 0228      cmp      r0, #2
  0x080156b0: 89f84800  strb.w   r0, [sb, #0x48]
  0x080156b4: 40f0fb80  bne.w    #0x80158ae
  0x080156b8: 0420      movs     r0, #4
  0x080156ba: fcf785fd  bl       #0x80121c8 ; flash_clear_flag
  0x080156be: 0520      movs     r0, #5
  0x080156c0: 89f85300  strb.w   r0, [sb, #0x53]
  0x080156c4: 0020      movs     r0, #0
  0x080156c6: a9f85a00  strh.w   r0, [sb, #0x5a]
  0x080156ca: c2e1      b        #0x8015a52
  0x080156cc: acf1010c  sub.w    ip, ip, #1
  0x080156d0: aceb0103  sub.w    r3, ip, r1
  0x080156d4: 012b      cmp      r3, #1
  0x080156d6: 18db      blt      #0x801570a
  0x080156d8: d9e91976  ldrd     r7, r6, [sb, #0x64]
  0x080156dc: 4ff0000e  mov.w    lr, #0
  0x080156e0: 4ff00808  mov.w    r8, #8
  0x080156e4: 0022      movs     r2, #0
  0x080156e6: 0025      movs     r5, #0
  0x080156e8: 0a44      add      r2, r1
  0x080156ea: 56f82240  ldr.w    r4, [r6, r2, lsl #2]
  0x080156ee: 57f82220  ldr.w    r2, [r7, r2, lsl #2]
  0x080156f2: 0135      adds     r5, #1
  0x080156f4: 9442      cmp      r4, r2
  0x080156f6: aab2      uxth     r2, r5
  0x080156f8: 1cbf      itt      ne
  0x080156fa: 89f853e0  strbne.w lr, [sb, #0x53]
  0x080156fe: 89f87080  strbne.w r8, [sb, #0x70]
  0x08015702: 9342      cmp      r3, r2
  0x08015704: f0dc      bgt      #0x80156e8
  0x08015706: a9f85450  strh.w   r5, [sb, #0x54]
  0x0801570a: 6146      mov      r1, ip
  0x0801570c: 8ab2      uxth     r2, r1
  0x0801570e: 6245      cmp      r2, ip
  0x08015710: a9f85a10  strh.w   r1, [sb, #0x5a]
  0x08015714: 40f09581  bne.w    #0x8015a42
  0x08015718: 99f85120  ldrb.w   r2, [sb, #0x51]
  0x0801571c: 0021      movs     r1, #0
  0x0801571e: 022a      cmp      r2, #2
  0x08015720: a9f85a10  strh.w   r1, [sb, #0x5a]
  0x08015724: c0f06e80  blo.w    #0x8015804
  0x08015728: 89f85110  strb.w   r1, [sb, #0x51]
  0x0801572c: 89f85310  strb.w   r1, [sb, #0x53]
  0x08015730: ff21      movs     r1, #0xff
  0x08015732: 89f87010  strb.w   r1, [sb, #0x70]
  0x08015736: 44f28401  movw     r1, #0x4084
  0x0801573a: c2f20001  movt     r1, #0x2000 ; =0x20004084 (g_param_store)
  0x0801573e: aa25      movs     r5, #0xaa
  0x08015740: 81f8de50  strb.w   r5, [r1, #0xde]
  0x08015744: 0078      ldrb     r0, [r0]
  0x08015746: 0328      cmp      r0, #3
  0x08015748: 40f07e81  bne.w    #0x8015a48
  0x0801574c: 41f22f50  movw     r0, #0x152f
  0x08015750: 0844      add      r0, r1
  0x08015752: f731      adds     r1, #0xf7
  0x08015754: 40f20e52  movw     r2, #0x50e
  0x08015758: f5f778f9  bl       #0x800aa4c ; rcc_apb2_clock_cmd
  0x0801575c: 40f6ec10  movw     r0, #0x9ec
  0x08015760: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_hw_state)
  0x08015764: 80f85353  strb.w   r5, [r0, #0x353]
  0x08015768: 6be1      b        #0x8015a42
  0x0801576a: 012f      cmp      r7, #1
  0x0801576c: 10db      blt      #0x8015790
  0x0801576e: 06ebc521  add.w    r1, r6, r5, lsl #11
  0x08015772: a1f50066  sub.w    r6, r1, #0x800
  0x08015776: 0021      movs     r1, #0
  0x08015778: 0025      movs     r5, #0
  0x0801577a: 00bf      nop      
  0x0801577c: 01eb0e04  add.w    r4, r1, lr
  0x08015780: 0135      adds     r5, #1
  0x08015782: 56f82420  ldr.w    r2, [r6, r4, lsl #2]
  0x08015786: e9b2      uxtb     r1, r5
  0x08015788: 8f42      cmp      r7, r1
  0x0801578a: 43f82420  str.w    r2, [r3, r4, lsl #2]
  0x0801578e: f5dc      bgt      #0x801577c
  0x08015790: a9f85cc0  strh.w   ip, [sb, #0x5c]
  0x08015794: ff21      movs     r1, #0xff
  0x08015796: 89f87010  strb.w   r1, [sb, #0x70]
  0x0801579a: 0021      movs     r1, #0
  0x0801579c: 89f85310  strb.w   r1, [sb, #0x53]
  0x080157a0: 0170      strb     r1, [r0]
  0x080157a2: a9f85c10  strh.w   r1, [sb, #0x5c]
  0x080157a6: 4ce1      b        #0x8015a42
  0x080157a8: 0020      movs     r0, #0
  0x080157aa: 89f85300  strb.w   r0, [sb, #0x53]
  0x080157ae: a9f85a00  strh.w   r0, [sb, #0x5a]
  0x080157b2: 0120      movs     r0, #1
  0x080157b4: 89f85100  strb.w   r0, [sb, #0x51]
  0x080157b8: ff20      movs     r0, #0xff
  0x080157ba: 89f87000  strb.w   r0, [sb, #0x70]
  0x080157be: 3ee1      b        #0x8015a3e
  0x080157c0: d9f80010  ldr.w    r1, [sb]
  0x080157c4: 0978      ldrb     r1, [r1]
  0x080157c6: 0339      subs     r1, #3
  0x080157c8: 1029      cmp      r1, #0x10
  0x080157ca: 00f23281  bhi.w    #0x8015a32
  0x080157ce: dfe811f0  tbh      [pc, r1, lsl #1]
  0x080157d2: 0127      .hword   0x0127 ; switch_tbl
  0x080157d4: 0011      .hword   0x0011 ; switch_tbl
  0x080157d6: 0011      .hword   0x0011 ; switch_tbl
  0x080157d8: 0011      .hword   0x0011 ; switch_tbl
  0x080157da: 0159      .hword   0x0159 ; switch_tbl
  0x080157dc: 0130      .hword   0x0130 ; switch_tbl
  0x080157de: 0130      .hword   0x0130 ; switch_tbl
  0x080157e0: 0130      .hword   0x0130 ; switch_tbl
  0x080157e2: 0130      .hword   0x0130 ; switch_tbl
  0x080157e4: 0130      .hword   0x0130 ; switch_tbl
  0x080157e6: 0127      .hword   0x0127 ; switch_tbl
  0x080157e8: 0127      .hword   0x0127 ; switch_tbl
  0x080157ea: 0127      .hword   0x0127 ; switch_tbl
  0x080157ec: 0011      .hword   0x0011 ; switch_tbl
  0x080157ee: 0166      .hword   0x0166 ; switch_tbl
  0x080157f0: 0011      .hword   0x0011 ; switch_tbl
  0x080157f2: 0011      .hword   0x0011 ; switch_tbl
  0x080157f4: 0021      movs     r1, #0
  0x080157f6: 4008      lsrs     r0, r0, #1
  0x080157f8: 89f85310  strb.w   r1, [sb, #0x53]
  0x080157fc: a9f85e00  strh.w   r0, [sb, #0x5e]
  0x08015800: ff20      movs     r0, #0xff
  0x08015802: 14e1      b        #0x8015a2e
  0x08015804: 501c      adds     r0, r2, #1
  0x08015806: 89f85100  strb.w   r0, [sb, #0x51]
  0x0801580a: 1ae1      b        #0x8015a42
  0x0801580c: 0520      movs     r0, #5
  0x0801580e: 5fe0      b        #0x80158d0
  0x08015810: 99f85010  ldrb.w   r1, [sb, #0x50]
  0x08015814: 0229      cmp      r1, #2
  0x08015816: 28d8      bhi      #0x801586a
  0x08015818: 0131      adds     r1, #1
  0x0801581a: 89f85010  strb.w   r1, [sb, #0x50]
  0x0801581e: 0021      movs     r1, #0
  0x08015820: 2fe0      b        #0x8015882
  0x08015822: 0020      movs     r0, #0
  0x08015824: 51e0      b        #0x80158ca
  0x08015826: 99f85000  ldrb.w   r0, [sb, #0x50]
  0x0801582a: 0228      cmp      r0, #2
  0x0801582c: 48d8      bhi      #0x80158c0
  0x0801582e: 4fea4108  lsl.w    r8, r1, #1
  0x08015832: 0130      adds     r0, #1
  0x08015834: 89f85000  strb.w   r0, [sb, #0x50]
  0x08015838: 0020      movs     r0, #0
  0x0801583a: 89f87000  strb.w   r0, [sb, #0x70]
  0x0801583e: fcf7e9fc  bl       #0x8012214 ; flash_get_status
  0x08015842: 0428      cmp      r0, #4
  0x08015844: 09d1      bne      #0x801585a
  0x08015846: 2868      ldr      r0, [r5]
  0x08015848: 40f00100  orr      r0, r0, #1
  0x0801584c: 2860      str      r0, [r5]
  0x0801584e: 0420      movs     r0, #4
  0x08015850: 28f80670  strh.w   r7, [r8, r6]
  0x08015854: 89f84800  strb.w   r0, [sb, #0x48]
  0x08015858: 25e0      b        #0x80158a6
  0x0801585a: 0228      cmp      r0, #2
  0x0801585c: 89f84800  strb.w   r0, [sb, #0x48]
  0x08015860: 3ff41eaf  beq.w    #0x80156a0
  0x08015864: 0128      cmp      r0, #1
  0x08015866: 22d0      beq      #0x80158ae
  0x08015868: 1de0      b        #0x80158a6
  0x0801586a: fcf7e8fc  bl       #0x801223e ; flash_program_halfword
  0x0801586e: 0020      movs     r0, #0
  0x08015870: 89f85000  strb.w   r0, [sb, #0x50]
  0x08015874: 89f85300  strb.w   r0, [sb, #0x53]
  0x08015878: b9f85a60  ldrh.w   r6, [sb, #0x5a]
  0x0801587c: d9f83c00  ldr.w    r0, [sb, #0x3c]
  0x08015880: 0721      movs     r1, #7
  0x08015882: 89f87010  strb.w   r1, [sb, #0x70]
  0x08015886: 30f81670  ldrh.w   r7, [r0, r6, lsl #1]
  0x0801588a: fcf7c3fc  bl       #0x8012214 ; flash_get_status
  0x0801588e: 0428      cmp      r0, #4
  0x08015890: 0dd1      bne      #0x80158ae
  0x08015892: 42f21000  movw     r0, #0x2010
  0x08015896: c4f20200  movt     r0, #0x4002 ; =0x40022010 (FLASH->CR)
  0x0801589a: 0168      ldr      r1, [r0]
  0x0801589c: 41f00101  orr      r1, r1, #1
  0x080158a0: 0160      str      r1, [r0]
  0x080158a2: 25f81670  strh.w   r7, [r5, r6, lsl #1]
  0x080158a6: 0020      movs     r0, #0
  0x080158a8: 89f85000  strb.w   r0, [sb, #0x50]
  0x080158ac: d1e0      b        #0x8015a52
  0x080158ae: 99f85000  ldrb.w   r0, [sb, #0x50]
  0x080158b2: 0228      cmp      r0, #2
  0x080158b4: 04d8      bhi      #0x80158c0
  0x080158b6: 0130      adds     r0, #1
  0x080158b8: 89f85000  strb.w   r0, [sb, #0x50]
  0x080158bc: 0020      movs     r0, #0
  0x080158be: c8e0      b        #0x8015a52
  0x080158c0: fcf7bdfc  bl       #0x801223e ; flash_program_halfword
  0x080158c4: 0020      movs     r0, #0
  0x080158c6: 89f85000  strb.w   r0, [sb, #0x50]
  0x080158ca: 89f85300  strb.w   r0, [sb, #0x53]
  0x080158ce: 0720      movs     r0, #7
  0x080158d0: 89f87000  strb.w   r0, [sb, #0x70]
  0x080158d4: b8e0      b        #0x8015a48
  0x080158d6: 48f20000  movw     r0, #0x8000
  0x080158da: 8121      movs     r1, #0x81
  0x080158dc: c0f60300  movt     r0, #0x803 ; =0x08038000
  0x080158e0: a9f85e10  strh.w   r1, [sb, #0x5e]
  0x080158e4: d9f82810  ldr.w    r1, [sb, #0x28]
  0x080158e8: 00f5c050  add.w    r0, r0, #0x1800
  0x080158ec: 8ce0      b        #0x8015a08
  0x080158ee: 48f20000  movw     r0, #0x8000
  0x080158f2: e721      movs     r1, #0xe7
  0x080158f4: c0f60300  movt     r0, #0x803 ; =0x08038000
  0x080158f8: a9f85e10  strh.w   r1, [sb, #0x5e]
  0x080158fc: d9f81810  ldr.w    r1, [sb, #0x18]
  0x08015900: 00f50050  add.w    r0, r0, #0x2000
  0x08015904: 80e0      b        #0x8015a08
  0x08015906: 48f20000  movw     r0, #0x8000
  0x0801590a: c0f60300  movt     r0, #0x803 ; =0x08038000
  0x0801590e: d9f83010  ldr.w    r1, [sb, #0x30]
  0x08015912: 00f5c040  add.w    r0, r0, #0x6000
  0x08015916: c9e91901  strd     r0, r1, [sb, #0x64]
  0x0801591a: 4ff48070  mov.w    r0, #0x100
  0x0801591e: 0ae0      b        #0x8015936
  0x08015920: 48f20000  movw     r0, #0x8000
  0x08015924: c0f60300  movt     r0, #0x803 ; =0x08038000
  0x08015928: d9f83410  ldr.w    r1, [sb, #0x34]
  0x0801592c: 00f5a040  add.w    r0, r0, #0x5000
  0x08015930: c9e91901  strd     r0, r1, [sb, #0x64]
  0x08015934: 0320      movs     r0, #3
  0x08015936: a9f85e00  strh.w   r0, [sb, #0x5e]
  0x0801593a: 67e0      b        #0x8015a0c
  0x0801593c: 4ef60000  movw     r0, #0xe800
  0x08015940: c0f60300  movt     r0, #0x803 ; =0x0803E800
  0x08015944: 0188      ldrh     r1, [r0]
  0x08015946: d9f83c20  ldr.w    r2, [sb, #0x3c]
  0x0801594a: 1180      strh     r1, [r2]
  0x0801594c: 4388      ldrh     r3, [r0, #2]
  0x0801594e: b3eb413f  cmp.w    r3, r1, lsl #13
  0x08015952: 5380      strh     r3, [r2, #2]
  0x08015954: 40f09480  bne.w    #0x8015a80
  0x08015958: 4903      lsls     r1, r1, #0xd
  0x0801595a: 0844      add      r0, r1
  0x0801595c: 4ff48051  mov.w    r1, #0x1000
  0x08015960: a9f85e10  strh.w   r1, [sb, #0x5e]
  0x08015964: d9f83810  ldr.w    r1, [sb, #0x38]
  0x08015968: 00f50060  add.w    r0, r0, #0x800
  0x0801596c: 4ce0      b        #0x8015a08
  0x0801596e: 40f28721  movw     r1, #0x287
  0x08015972: 48f20000  movw     r0, #0x8000
  0x08015976: a9f85e10  strh.w   r1, [sb, #0x5e]
  0x0801597a: d9f81410  ldr.w    r1, [sb, #0x14]
  0x0801597e: c0f60300  movt     r0, #0x803 ; =0x08038000
  0x08015982: 18e0      b        #0x80159b6
  0x08015984: 48f20000  movw     r0, #0x8000
  0x08015988: 40f28721  movw     r1, #0x287
  0x0801598c: c0f60300  movt     r0, #0x803 ; =0x08038000
  0x08015990: a9f85e10  strh.w   r1, [sb, #0x5e]
  0x08015994: d9f81010  ldr.w    r1, [sb, #0x10]
  0x08015998: 00f58050  add.w    r0, r0, #0x1000
  0x0801599c: 0be0      b        #0x80159b6
  0x0801599e: 48f20000  movw     r0, #0x8000
  0x080159a2: 40f28721  movw     r1, #0x287
  0x080159a6: c0f60300  movt     r0, #0x803 ; =0x08038000
  0x080159aa: a9f85e10  strh.w   r1, [sb, #0x5e]
  0x080159ae: d9f80c10  ldr.w    r1, [sb, #0xc]
  0x080159b2: 00f52050  add.w    r0, r0, #0x2800
  0x080159b6: c9e91901  strd     r0, r1, [sb, #0x64]
  0x080159ba: 0120      movs     r0, #1
  0x080159bc: 27e0      b        #0x8015a0e
  0x080159be: 48f20000  movw     r0, #0x8000
  0x080159c2: c0f60300  movt     r0, #0x803 ; =0x08038000
  0x080159c6: d9f82420  ldr.w    r2, [sb, #0x24]
  0x080159ca: 00f5b041  add.w    r1, r0, #0x5800
  0x080159ce: 0520      movs     r0, #5
  0x080159d0: a9f85e00  strh.w   r0, [sb, #0x5e]
  0x080159d4: c9e91912  strd     r1, r2, [sb, #0x64]
  0x080159d8: 19e0      b        #0x8015a0e
  0x080159da: 48f20000  movw     r0, #0x8000
  0x080159de: 0321      movs     r1, #3
  0x080159e0: c0f60300  movt     r0, #0x803 ; =0x08038000
  0x080159e4: a9f85e10  strh.w   r1, [sb, #0x5e]
  0x080159e8: d9f81c10  ldr.w    r1, [sb, #0x1c]
  0x080159ec: 00f58040  add.w    r0, r0, #0x4000
  0x080159f0: 0ae0      b        #0x8015a08
  0x080159f2: 48f20000  movw     r0, #0x8000
  0x080159f6: 2121      movs     r1, #0x21
  0x080159f8: c0f60300  movt     r0, #0x803 ; =0x08038000
  0x080159fc: a9f85e10  strh.w   r1, [sb, #0x5e]
  0x08015a00: d9f82010  ldr.w    r1, [sb, #0x20]
  0x08015a04: 00f59040  add.w    r0, r0, #0x4800
  0x08015a08: c9e91901  strd     r0, r1, [sb, #0x64]
  0x08015a0c: 0520      movs     r0, #5
  0x08015a0e: 89f85300  strb.w   r0, [sb, #0x53]
  0x08015a12: 0020      movs     r0, #0
  0x08015a14: 89f87000  strb.w   r0, [sb, #0x70]
  0x08015a18: 0020      movs     r0, #0
  0x08015a1a: a9f85c00  strh.w   r0, [sb, #0x5c]
  0x08015a1e: 10e0      b        #0x8015a42
  0x08015a20: 0d21      movs     r1, #0xd
  0x08015a22: 4008      lsrs     r0, r0, #1
  0x08015a24: 89f85310  strb.w   r1, [sb, #0x53]
  0x08015a28: a9f85e00  strh.w   r0, [sb, #0x5e]
  0x08015a2c: 0020      movs     r0, #0
  0x08015a2e: 89f87000  strb.w   r0, [sb, #0x70]
  0x08015a32: 0020      movs     r0, #0
  0x08015a34: a9f85a00  strh.w   r0, [sb, #0x5a]
  0x08015a38: 0120      movs     r0, #1
  0x08015a3a: 89f85100  strb.w   r0, [sb, #0x51]
  0x08015a3e: fcf7fefb  bl       #0x801223e ; flash_program_halfword
  0x08015a42: 99f87000  ldrb.w   r0, [sb, #0x70]
  0x08015a46: 30b1      cbz      r0, #0x8015a56
  0x08015a48: d9f87400  ldr.w    r0, [sb, #0x74]
  0x08015a4c: 0021      movs     r1, #0
  0x08015a4e: 0170      strb     r1, [r0]
  0x08015a50: ff20      movs     r0, #0xff
  0x08015a52: 89f87000  strb.w   r0, [sb, #0x70]
  0x08015a56: 01b0      add      sp, #4
  0x08015a58: bde8f083  pop.w    {r4, r5, r6, r7, r8, sb, pc}
  0x08015a5c: 0728      cmp      r0, #7
  0x08015a5e: f0d1      bne      #0x8015a42
  0x08015a60: b9f85c00  ldrh.w   r0, [sb, #0x5c]
  0x08015a64: 0130      adds     r0, #1
  0x08015a66: 81b2      uxth     r1, r0
  0x08015a68: 0329      cmp      r1, #3
  0x08015a6a: a9f85c00  strh.w   r0, [sb, #0x5c]
  0x08015a6e: 7ff61aae  bls.w    #0x80156a6
  0x08015a72: 0020      movs     r0, #0
  0x08015a74: 0721      movs     r1, #7
  0x08015a76: a9f85c00  strh.w   r0, [sb, #0x5c]
  0x08015a7a: 89f85310  strb.w   r1, [sb, #0x53]
  0x08015a7e: e8e7      b        #0x8015a52
  0x08015a80: 0220      movs     r0, #2
  0x08015a82: c7e7      b        #0x8015a14
  0x08015a84: d9f83c00  ldr.w    r0, [sb, #0x3c]
  0x08015a88: 0188      ldrh     r1, [r0]
  0x08015a8a: 0131      adds     r1, #1
  0x08015a8c: 8ab2      uxth     r2, r1
  0x08015a8e: 052a      cmp      r2, #5
  0x08015a90: 0180      strh     r1, [r0]
  0x08015a92: 0cd8      bhi      #0x8015aae
  0x08015a94: 4188      ldrh     r1, [r0, #2]
  0x08015a96: 01f50051  add.w    r1, r1, #0x2000
  0x08015a9a: 4180      strh     r1, [r0, #2]
  0x08015a9c: 09e0      b        #0x8015ab2
  0x08015a9e: 40f6ec11  movw     r1, #0x9ec
  0x08015aa2: c2f20001  movt     r1, #0x2000 ; =0x200009EC (g_hw_state)
  0x08015aa6: aa22      movs     r2, #0xaa
  0x08015aa8: 81f85323  strb.w   r2, [r1, #0x353]
  0x08015aac: a2e6      b        #0x80157f4
  0x08015aae: 0021      movs     r1, #0
  0x08015ab0: 0160      str      r1, [r0]
  0x08015ab2: 8188      ldrh     r1, [r0, #4]
  0x08015ab4: 1729      cmp      r1, #0x17
  0x08015ab6: 9cbf      itt      ls
  0x08015ab8: 0431      addls    r1, #4
  0x08015aba: 8180      strhls   r1, [r0, #4]
  0x08015abc: 0920      movs     r0, #9
  0x08015abe: 89f85300  strb.w   r0, [sb, #0x53]
  0x08015ac2: b3e7      b        #0x8015a2c

; ===========================================================================
; Function: flash_param_sub_08015e1c @ 0x08015E1C (size=56 bytes, subsystem=flash_crc)
; Note:     Calls Flash or CRC32 helpers
; Callers:  flash_param_sub_080147d4, sub_0801f240
; Callees:  flash_erase_page, flash_program_halfword, sub_08012250, sub_0801228a
flash_param_sub_08015e1c:
  0x08015e1c: 70b5      push     {r4, r5, r6, lr}
  0x08015e1e: 1646      mov      r6, r2
  0x08015e20: 0c46      mov      r4, r1
  0x08015e22: 0546      mov      r5, r0
  0x08015e24: fcf731fa  bl       #0x801228a ; sub_0801228a
  0x08015e28: 2846      mov      r0, r5
  0x08015e2a: fcf7d3f9  bl       #0x80121d4 ; flash_erase_page
  0x08015e2e: 6eb1      cbz      r6, #0x8015e4c
  0x08015e30: 013e      subs     r6, #1
  0x08015e32: 00bf      nop      
  0x08015e34: 34f8021b  ldrh     r1, [r4], #2
  0x08015e38: 2846      mov      r0, r5
  0x08015e3a: fcf709fa  bl       #0x8012250 ; sub_08012250
  0x08015e3e: 0428      cmp      r0, #4
  0x08015e40: 04d1      bne      #0x8015e4c
  0x08015e42: 0235      adds     r5, #2
  0x08015e44: 002e      cmp      r6, #0
  0x08015e46: a6f10106  sub.w    r6, r6, #1
  0x08015e4a: f3d1      bne      #0x8015e34
  0x08015e4c: bde87040  pop.w    {r4, r5, r6, lr}
  0x08015e50: fcf7f5b9  b.w      #0x801223e ; flash_program_halfword

; ===========================================================================
; Function: flash_crc_sub_0801b4e4 @ 0x0801B4E4 (size=148 bytes, subsystem=flash_crc)
; Note:     Accesses Flash/FMC or CRC peripheral
; Callers:  NMI_Handler, SystemInit
; Periphs:  FLASH->ACR, RCC->CFGR
flash_crc_sub_0801b4e4:
  0x0801b4e4: 42f20001  movw     r1, #0x2000
  0x0801b4e8: c4f20201  movt     r1, #0x4002 ; =0x40022000 (FLASH->ACR)
  0x0801b4ec: 0868      ldr      r0, [r1]
  0x0801b4ee: 40f01000  orr      r0, r0, #0x10
  0x0801b4f2: 0860      str      r0, [r1]
  0x0801b4f4: 0868      ldr      r0, [r1]
  0x0801b4f6: 20f00300  bic      r0, r0, #3
  0x0801b4fa: 0860      str      r0, [r1]
  0x0801b4fc: 0a68      ldr      r2, [r1]
  0x0801b4fe: 41f20400  movw     r0, #0x1004
  0x0801b502: 42f00202  orr      r2, r2, #2
  0x0801b506: c4f20200  movt     r0, #0x4002 ; =0x40021004 (RCC->CFGR)
  0x0801b50a: 0a60      str      r2, [r1]
  0x0801b50c: 0168      ldr      r1, [r0]
  0x0801b50e: 0160      str      r1, [r0]
  0x0801b510: 0168      ldr      r1, [r0]
  0x0801b512: 0160      str      r1, [r0]
  0x0801b514: 0168      ldr      r1, [r0]
  0x0801b516: 41f48061  orr      r1, r1, #0x400
  0x0801b51a: 0160      str      r1, [r0]
  0x0801b51c: 50f8041c  ldr      r1, [r0, #-0x4]
  0x0801b520: 21f48031  bic      r1, r1, #0x10000
  0x0801b524: 40f8041c  str      r1, [r0, #-0x4]
  0x0801b528: 50f8041c  ldr      r1, [r0, #-0x4]
  0x0801b52c: 41f00101  orr      r1, r1, #1
  0x0801b530: 40f8041c  str      r1, [r0, #-0x4]
  0x0801b534: 0168      ldr      r1, [r0]
  0x0801b536: 21f47411  bic      r1, r1, #0x3d0000
  0x0801b53a: 0160      str      r1, [r0]
  0x0801b53c: 0168      ldr      r1, [r0]
  0x0801b53e: 41f00061  orr      r1, r1, #0x8000000
  0x0801b542: 41f42011  orr      r1, r1, #0x280000
  0x0801b546: 0160      str      r1, [r0]
  0x0801b548: 50f8041c  ldr      r1, [r0, #-0x4]
  0x0801b54c: 41f08071  orr      r1, r1, #0x1000000
  0x0801b550: 40f8041c  str      r1, [r0, #-0x4]
  0x0801b554: 50f8041c  ldr      r1, [r0, #-0x4]
  0x0801b558: 8901      lsls     r1, r1, #6
  0x0801b55a: fbd5      bpl      #0x801b554
  0x0801b55c: 0168      ldr      r1, [r0]
  0x0801b55e: 21f00301  bic      r1, r1, #3
  0x0801b562: 0160      str      r1, [r0]
  0x0801b564: 0168      ldr      r1, [r0]
  0x0801b566: 41f00201  orr      r1, r1, #2
  0x0801b56a: 0160      str      r1, [r0]
  0x0801b56c: 0168      ldr      r1, [r0]
  0x0801b56e: 01f00c01  and      r1, r1, #0xc
  0x0801b572: 0829      cmp      r1, #8
  0x0801b574: fad1      bne      #0x801b56c
  0x0801b576: 7047      bx       lr
