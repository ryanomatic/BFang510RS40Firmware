; Subsystem Disassembly: flash_crc_eeprom.asm
; Re-generate via: python tools/disassemble.py

; ===========================================================================
; Function: crc32_hw_calc @ 0x080112AC (size=62 bytes, subsystem=flash_crc)
; Note:     Feed data buffer into hardware CRC->DR (0x40023000) and return CRC32
; Callers:  flash_param_boot_load_verify, flash_param_service_state_machine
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
; Callers:  flash_param_boot_load_verify, flash_param_service_state_machine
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
; Callers:  flash_erase_page_start, flash_param_service_state_machine
; Periphs:  FLASH->SR
flash_clear_flag:
  0x080121c8: 42f20c01  movw     r1, #0x200c
  0x080121cc: c4f20201  movt     r1, #0x4002 ; =0x4002200C (FLASH->SR)
  0x080121d0: 0860      str      r0, [r1]
  0x080121d2: 7047      bx       lr

; ===========================================================================
; Function: flash_erase_page @ 0x080121D4 (size=64 bytes, subsystem=flash_crc)
; Note:     Erase 1 flash page via FLASH->CR/AR
; Callers:  flash_erase_and_program_block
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
; Callers:  flash_erase_wait_step, flash_erase_page_start, flash_param_service_state_machine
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
; Function: flash_lock @ 0x0801223E (size=18 bytes, subsystem=flash_crc)
; Note:     Locks flash: sets FLASH->CR LOCK (bit 7) [high]
; Callers:  flash_erase_wait_step, flash_param_boot_load_verify, flash_param_service_state_machine, flash_erase_and_program_block
; Periphs:  FLASH->CR
flash_lock:
  0x0801223e: 42f21000  movw     r0, #0x2010
  0x08012242: c4f20200  movt     r0, #0x4002 ; =0x40022010 (FLASH->CR)
  0x08012246: 0168      ldr      r1, [r0]
  0x08012248: 41f08001  orr      r1, r1, #0x80
  0x0801224c: 0160      str      r1, [r0]
  0x0801224e: 7047      bx       lr

; ===========================================================================
; Function: flash_program_halfword @ 0x08012250 (size=20 bytes, subsystem=flash_crc)
; Note:     Programs one halfword: args (addr, data), waits, returns on status != 4 [high]
; Callers:  flash_param_boot_load_verify, flash_erase_and_program_block
; Callees:  flash_wait_for_last_operation
flash_program_halfword:
  0x08012250: 70b5      push     {r4, r5, r6, lr}
  0x08012252: 0546      mov      r5, r0
  0x08012254: 4ff40050  mov.w    r0, #0x2000
  0x08012258: 0c46      mov      r4, r1
  0x0801225a: 00f025f8  bl       #0x80122a8 ; flash_wait_for_last_operation
  0x0801225e: 0428      cmp      r0, #4
  0x08012260: 18bf      it       ne
  0x08012262: 70bd      popne    {r4, r5, r6, pc}

; ===========================================================================
; Function: flash_program_halfword_interior @ 0x08012264 (size=38 bytes, subsystem=flash_crc)
; Note:     INTERIOR of flash_program_halfword (0x08012250); not a callable entry [high]
; Callees:  flash_wait_for_last_operation
; Periphs:  FLASH->CR
flash_program_halfword_interior:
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
; Function: flash_unlock @ 0x0801228A (size=4 bytes, subsystem=flash_crc)
; Note:     UNLOCKS flash: KEYR = 0x45670123 then 0xCDEF89AB [high]
; Callers:  flash_erase_page_start, flash_param_boot_load_verify, flash_param_service_state_machine, flash_erase_and_program_block
flash_unlock:
  0x0801228a: 42f20400  movw     r0, #0x2004

; ===========================================================================
; Function: flash_unlock_interior @ 0x0801228E (size=26 bytes, subsystem=flash_crc)
; Note:     INTERIOR of flash_unlock (0x0801228A); not a callable entry [high]
flash_unlock_interior:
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
; Callers:  flash_erase_page, flash_program_halfword, flash_program_halfword_interior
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
; Function: flash_erase_wait_step @ 0x080146CA (size=76 bytes, subsystem=flash_crc)
; Note:     Polls page-erase completion; clears PER and locks flash when done [high]
; Callers:  flash_param_rewrite_0c, flash_param_service_state_machine
; Callees:  flash_get_status, flash_lock, 0x0801470C
; Periphs:  FLASH->CR
flash_erase_wait_step:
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
  0x080146e6: fdf7aafd  bl       #0x801223e ; flash_lock
  0x080146ea: 0020      movs     r0, #0
  0x080146ec: 10bd      pop      {r4, pc}
  0x080146ee: 43f29834  movw     r4, #0x3398
  0x080146f2: c2f20004  movt     r4, #0x2000 ; =0x20003398 (g_bss_20003398)
  0x080146f6: b4f85600  ldrh.w   r0, [r4, #0x56]
  0x080146fa: 0b28      cmp      r0, #0xb
  0x080146fc: 06d3      blo      #0x801470c
  0x080146fe: fdf79efd  bl       #0x801223e ; flash_lock
  0x08014702: 0020      movs     r0, #0
  0x08014704: a4f85600  strh.w   r0, [r4, #0x56]
  0x08014708: 0620      movs     r0, #6
  0x0801470a: 10bd      pop      {r4, pc}
  0x0801470c: 0130      adds     r0, #1
  0x0801470e: a4f85600  strh.w   r0, [r4, #0x56]
  0x08014712: 0120      movs     r0, #1
  0x08014714: 10bd      pop      {r4, pc}

; ===========================================================================
; Function: flash_param_rewrite_0c @ 0x08014716 (size=110 bytes, subsystem=flash_crc)
; Note:     Cmd 0x0C erase+rewrite of 0x0803E000 [high]
; Callers:  flash_param_service_state_machine
; Callees:  flash_erase_wait_step, flash_erase_page_start
flash_param_rewrite_0c:
  0x08014716: 10b5      push     {r4, lr}
  0x08014718: 43f29834  movw     r4, #0x3398
  0x0801471c: c2f20004  movt     r4, #0x2000 ; =0x20003398 (g_bss_20003398)
  0x08014720: 94f85300  ldrb.w   r0, [r4, #0x53]
  0x08014724: 0628      cmp      r0, #6
  0x08014726: 0fd0      beq      #0x8014748
  0x08014728: 0528      cmp      r0, #5
  0x0801472a: 1cd0      beq      #0x8014766
  0x0801472c: 38bb      cbnz     r0, #0x801477e
  0x0801472e: 2068      ldr      r0, [r4]
  0x08014730: 0078      ldrb     r0, [r0]
  0x08014732: 1328      cmp      r0, #0x13
  0x08014734: 23d8      bhi      #0x801477e
  0x08014736: 0c28      cmp      r0, #0xc
  0x08014738: 13d1      bne      #0x8014762
  0x0801473a: 4ef20000  movw     r0, #0xe000
  0x0801473e: c0f60300  movt     r0, #0x803 ; =0x0803E000
  0x08014742: 6066      str      r0, [r4, #0x64]
  0x08014744: 0520      movs     r0, #5
  0x08014746: 15e0      b        #0x8014774
  0x08014748: fff7bfff  bl       #0x80146ca ; flash_erase_wait_step
  0x0801474c: 0628      cmp      r0, #6
  0x0801474e: 84f84800  strb.w   r0, [r4, #0x48]
  0x08014752: 0cd0      beq      #0x801476e
  0x08014754: 80b9      cbnz     r0, #0x8014778
  0x08014756: 2068      ldr      r0, [r4]
  0x08014758: 0078      ldrb     r0, [r0]
  0x0801475a: 1328      cmp      r0, #0x13
  0x0801475c: 0fd8      bhi      #0x801477e
  0x0801475e: 0c28      cmp      r0, #0xc
  0x08014760: 0ed0      beq      #0x8014780
  0x08014762: 0920      movs     r0, #9
  0x08014764: 09e0      b        #0x801477a
  0x08014766: 606e      ldr      r0, [r4, #0x64]
  0x08014768: 00f00cf8  bl       #0x8014784 ; flash_erase_page_start
  0x0801476c: 08b1      cbz      r0, #0x8014772
  0x0801476e: 0620      movs     r0, #6
  0x08014770: 03e0      b        #0x801477a
  0x08014772: 0620      movs     r0, #6
  0x08014774: 84f85300  strb.w   r0, [r4, #0x53]
  0x08014778: 0020      movs     r0, #0
  0x0801477a: 84f87000  strb.w   r0, [r4, #0x70]
  0x0801477e: 10bd      pop      {r4, pc}
  0x08014780: ff20      movs     r0, #0xff
  0x08014782: fae7      b        #0x801477a

; ===========================================================================
; Function: flash_erase_page_start @ 0x08014784 (size=80 bytes, subsystem=flash_crc)
; Note:     Unlocks flash and starts a page erase (PER+STRT), non-blocking [high]
; Callers:  flash_param_rewrite_0c, flash_param_service_state_machine
; Callees:  flash_clear_flag, flash_get_status, flash_unlock
; Periphs:  FLASH->CR
flash_erase_page_start:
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
  0x080147b2: fdf76afd  bl       #0x801228a ; flash_unlock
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
; Function: flash_param_boot_load_verify @ 0x080147D4 (size=2752 bytes, subsystem=flash_crc)
; Note:     Boot param load, CRC32 verify, defaults fallback [high]
; Callers:  main_state_machine_tick
; Callees:  memcpy, crc32_hw_calc, crc_hw_reset, flash_lock, flash_program_halfword, flash_unlock, 0x08014BA8, 0x08014CC6, 0x08014CEE, 0x08014D1E, 0x08014D46, 0x08014D6E ...
flash_param_boot_load_verify:
  0x080147d4: 2de9f04f  push.w   {r4, r5, r6, r7, r8, sb, sl, fp, lr}
  0x080147d8: fdb0      sub      sp, #0x1f4
  0x080147da: 40f60a61  movw     r1, #0xe0a
  0x080147de: c2f20001  movt     r1, #0x2000 ; =0x20000E0A (g_hw_model_str ('CR X10N.510.FC 4.0'))
  0x080147e2: 09a8      add      r0, sp, #0x24
  0x080147e4: 4ff4e772  mov.w    r2, #0x1ce
  0x080147e8: f6f730f9  bl       #0x800aa4c ; memcpy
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
  0x080148cc: 02f018fa  bl       #0x8016d00 ; iwdg_feed_thunk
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
  0x0801492e: 02f0e7f9  bl       #0x8016d00 ; iwdg_feed_thunk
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
  0x0801496a: 02f0c9f9  bl       #0x8016d00 ; iwdg_feed_thunk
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
  0x08014a40: 0cf091fd  bl       #0x8021566 ; profile0_memset_zero
  0x08014a44: 0bf0dcfc  bl       #0x8020400 ; profile0_default_variant3_thunk
  0x08014a48: 02f05af9  bl       #0x8016d00 ; iwdg_feed_thunk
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
  0x08014a7e: f5f7e5ff  bl       #0x800aa4c ; memcpy
  0x08014a82: 0bf61330  addw     r0, fp, #0xb13
  0x08014a86: 3146      mov      r1, r6
  0x08014a88: 40f20e52  movw     r2, #0x50e
  0x08014a8c: f5f7deff  bl       #0x800aa4c ; memcpy
  0x08014a90: 0bf20560  addw     r0, fp, #0x605
  0x08014a94: 3146      mov      r1, r6
  0x08014a96: 40f20e52  movw     r2, #0x50e
  0x08014a9a: f5f7d7ff  bl       #0x800aa4c ; memcpy
  0x08014a9e: d8f80810  ldr.w    r1, [r8, #8]
  0x08014aa2: 0498      ldr      r0, [sp, #0x10]
  0x08014aa4: 40f28722  movw     r2, #0x287
  0x08014aa8: 01f0b8f9  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014aac: d8f81410  ldr.w    r1, [r8, #0x14]
  0x08014ab0: 0598      ldr      r0, [sp, #0x14]
  0x08014ab2: 40f28722  movw     r2, #0x287
  0x08014ab6: 01f0b1f9  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014aba: 02f021f9  bl       #0x8016d00 ; iwdg_feed_thunk
  0x08014abe: d8f81010  ldr.w    r1, [r8, #0x10]
  0x08014ac2: 0698      ldr      r0, [sp, #0x18]
  0x08014ac4: 40f28722  movw     r2, #0x287
  0x08014ac8: 01f0a8f9  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014acc: d8f80c10  ldr.w    r1, [r8, #0xc]
  0x08014ad0: 0798      ldr      r0, [sp, #0x1c]
  0x08014ad2: 40f28722  movw     r2, #0x287
  0x08014ad6: 01f0a1f9  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014ada: 02f011f9  bl       #0x8016d00 ; iwdg_feed_thunk
  0x08014ade: d8f81c10  ldr.w    r1, [r8, #0x1c]
  0x08014ae2: 4cf20000  movw     r0, #0xc000
  0x08014ae6: c0f60300  movt     r0, #0x803 ; =0x0803C000
  0x08014aea: 0322      movs     r2, #3
  0x08014aec: 01f096f9  bl       #0x8015e1c ; flash_erase_and_program_block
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
  0x08014b1a: 0df099fa  bl       #0x8022050 ; profile3_memset_zero
  0x08014b1e: 0320      movs     r0, #3
  0x08014b20: 0cf036fd  bl       #0x8021590 ; param_profile_write_variant
  0x08014b24: 02f0ecf8  bl       #0x8016d00 ; iwdg_feed_thunk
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
  0x08014bd2: f5f73bff  bl       #0x800aa4c ; memcpy
  0x08014bd6: 0bf1f700  add.w    r0, fp, #0xf7
  0x08014bda: 3146      mov      r1, r6
  0x08014bdc: 40f20e52  movw     r2, #0x50e
  0x08014be0: f5f734ff  bl       #0x800aa4c ; memcpy
  0x08014be4: d8f80810  ldr.w    r1, [r8, #8]
  0x08014be8: 0498      ldr      r0, [sp, #0x10]
  0x08014bea: 40f28722  movw     r2, #0x287
  0x08014bee: 01f015f9  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014bf2: d8f81410  ldr.w    r1, [r8, #0x14]
  0x08014bf6: 0598      ldr      r0, [sp, #0x14]
  0x08014bf8: 40f28722  movw     r2, #0x287
  0x08014bfc: 01f00ef9  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014c00: 02f07ef8  bl       #0x8016d00 ; iwdg_feed_thunk
  0x08014c04: d8f81010  ldr.w    r1, [r8, #0x10]
  0x08014c08: 0698      ldr      r0, [sp, #0x18]
  0x08014c0a: 40f28722  movw     r2, #0x287
  0x08014c0e: 01f005f9  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014c12: d8f80c10  ldr.w    r1, [r8, #0xc]
  0x08014c16: 0798      ldr      r0, [sp, #0x1c]
  0x08014c18: 40f28722  movw     r2, #0x287
  0x08014c1c: 01f0fef8  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014c20: 02f06ef8  bl       #0x8016d00 ; iwdg_feed_thunk
  0x08014c24: d8f84400  ldr.w    r0, [r8, #0x44]
  0x08014c28: 40f60a65  movw     r5, #0xe0a
  0x08014c2c: 408a      ldrh     r0, [r0, #0x12]
  0x08014c2e: c2f20005  movt     r5, #0x2000 ; =0x20000E0A (g_hw_model_str ('CR X10N.510.FC 4.0'))
  0x08014c32: 10f0f00f  tst.w    r0, #0xf0
  0x08014c36: 05d1      bne      #0x8014c44
  0x08014c38: d8f81c10  ldr.w    r1, [r8, #0x1c]
  0x08014c3c: 4846      mov      r0, sb
  0x08014c3e: 0322      movs     r2, #3
  0x08014c40: 01f0ecf8  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014c44: b5f88200  ldrh.w   r0, [r5, #0x82]
  0x08014c48: 4ff6ff71  movw     r1, #0xffff
  0x08014c4c: 8842      cmp      r0, r1
  0x08014c4e: 06d0      beq      #0x8014c5e
  0x08014c50: 09a8      add      r0, sp, #0x24
  0x08014c52: 4230      adds     r0, #0x42
  0x08014c54: 05f14201  add.w    r1, r5, #0x42
  0x08014c58: 4222      movs     r2, #0x42
  0x08014c5a: f5f7f7fe  bl       #0x800aa4c ; memcpy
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
  0x08014c7a: f5f7e7fe  bl       #0x800aa4c ; memcpy
  0x08014c7e: 05f1840b  add.w    fp, r5, #0x84
  0x08014c82: 04f18401  add.w    r1, r4, #0x84
  0x08014c86: 5846      mov      r0, fp
  0x08014c88: 4222      movs     r2, #0x42
  0x08014c8a: f5f7dffe  bl       #0x800aa4c ; memcpy
  0x08014c8e: 3046      mov      r0, r6
  0x08014c90: 4021      movs     r1, #0x40
  0x08014c92: 0df0ebf9  bl       #0x802206c ; param_string_scan
  0x08014c96: a5f88200  strh.w   r0, [r5, #0x82]
  0x08014c9a: 5846      mov      r0, fp
  0x08014c9c: 4021      movs     r1, #0x40
  0x08014c9e: 0df0e5f9  bl       #0x802206c ; param_string_scan
  0x08014ca2: b5f84010  ldrh.w   r1, [r5, #0x40]
  0x08014ca6: a5f8c400  strh.w   r0, [r5, #0xc4]
  0x08014caa: 0139      subs     r1, #1
  0x08014cac: 4029      cmp      r1, #0x40
  0x08014cae: 0ad3      blo      #0x8014cc6
  0x08014cb0: 09a9      add      r1, sp, #0x24
  0x08014cb2: 2846      mov      r0, r5
  0x08014cb4: 4222      movs     r2, #0x42
  0x08014cb6: f5f7c9fe  bl       #0x800aa4c ; memcpy
  0x08014cba: 2846      mov      r0, r5
  0x08014cbc: 4021      movs     r1, #0x40
  0x08014cbe: 0df0d5f9  bl       #0x802206c ; param_string_scan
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
  0x08014cde: f5f7b5fe  bl       #0x800aa4c ; memcpy
  0x08014ce2: 3046      mov      r0, r6
  0x08014ce4: 4021      movs     r1, #0x40
  0x08014ce6: 0df0c1f9  bl       #0x802206c ; param_string_scan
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
  0x08014d0e: f5f79dfe  bl       #0x800aa4c ; memcpy
  0x08014d12: 3046      mov      r0, r6
  0x08014d14: 4021      movs     r1, #0x40
  0x08014d16: 0df0a9f9  bl       #0x802206c ; param_string_scan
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
  0x08014d36: f5f789fe  bl       #0x800aa4c ; memcpy
  0x08014d3a: 3046      mov      r0, r6
  0x08014d3c: 4021      movs     r1, #0x40
  0x08014d3e: 0df095f9  bl       #0x802206c ; param_string_scan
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
  0x08014d5e: f5f775fe  bl       #0x800aa4c ; memcpy
  0x08014d62: 3046      mov      r0, r6
  0x08014d64: 4021      movs     r1, #0x40
  0x08014d66: 0df081f9  bl       #0x802206c ; param_string_scan
  0x08014d6a: a5f8cc01  strh.w   r0, [r5, #0x1cc]
  0x08014d6e: d8f81810  ldr.w    r1, [r8, #0x18]
  0x08014d72: 07f54230  add.w    r0, r7, #0x30800
  0x08014d76: e722      movs     r2, #0xe7
  0x08014d78: 01f050f8  bl       #0x8015e1c ; flash_erase_and_program_block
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
  0x08014de6: 01f019f8  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014dea: 01f089ff  bl       #0x8016d00 ; iwdg_feed_thunk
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
  0x08014e1e: 00f0fdff  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014e22: 01f06dff  bl       #0x8016d00 ; iwdg_feed_thunk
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
  0x08014e5e: 00f0ddff  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014e62: 01f04dff  bl       #0x8016d00 ; iwdg_feed_thunk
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
  0x08014e8e: 0cf06afb  bl       #0x8021566 ; profile0_memset_zero
  0x08014e92: 0bf0b5fa  bl       #0x8020400 ; profile0_default_variant3_thunk
  0x08014e96: 01f033ff  bl       #0x8016d00 ; iwdg_feed_thunk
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
  0x08014eca: f5f7bffd  bl       #0x800aa4c ; memcpy
  0x08014ece: 0bf61330  addw     r0, fp, #0xb13
  0x08014ed2: 3146      mov      r1, r6
  0x08014ed4: 40f20e52  movw     r2, #0x50e
  0x08014ed8: f5f7b8fd  bl       #0x800aa4c ; memcpy
  0x08014edc: 0bf20560  addw     r0, fp, #0x605
  0x08014ee0: 3146      mov      r1, r6
  0x08014ee2: 40f20e52  movw     r2, #0x50e
  0x08014ee6: f5f7b1fd  bl       #0x800aa4c ; memcpy
  0x08014eea: d8f80810  ldr.w    r1, [r8, #8]
  0x08014eee: 0498      ldr      r0, [sp, #0x10]
  0x08014ef0: 40f28722  movw     r2, #0x287
  0x08014ef4: 00f092ff  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014ef8: d8f81410  ldr.w    r1, [r8, #0x14]
  0x08014efc: 0598      ldr      r0, [sp, #0x14]
  0x08014efe: 40f28722  movw     r2, #0x287
  0x08014f02: 00f08bff  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014f06: 01f0fbfe  bl       #0x8016d00 ; iwdg_feed_thunk
  0x08014f0a: d8f81010  ldr.w    r1, [r8, #0x10]
  0x08014f0e: 0698      ldr      r0, [sp, #0x18]
  0x08014f10: 40f28722  movw     r2, #0x287
  0x08014f14: 00f082ff  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014f18: 089c      ldr      r4, [sp, #0x20]
  0x08014f1a: 4cf20006  movw     r6, #0xc000
  0x08014f1e: c0f60306  movt     r6, #0x803 ; =0x0803C000
  0x08014f22: d8f80c10  ldr.w    r1, [r8, #0xc]
  0x08014f26: 0798      ldr      r0, [sp, #0x1c]
  0x08014f28: 40f28722  movw     r2, #0x287
  0x08014f2c: 00f076ff  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014f30: 01f0e6fe  bl       #0x8016d00 ; iwdg_feed_thunk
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
  0x08014f7c: 00f04eff  bl       #0x8015e1c ; flash_erase_and_program_block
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
  0x08014f9e: 00f03dff  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08014fa2: 4ff6ff79  movw     sb, #0xffff
  0x08014fa6: 41f22f50  movw     r0, #0x152f
  0x08014faa: 4df20004  movw     r4, #0xd000
  0x08014fae: 5844      add      r0, fp
  0x08014fb0: 0bf1f701  add.w    r1, fp, #0xf7
  0x08014fb4: 40f20e52  movw     r2, #0x50e
  0x08014fb8: c0f60304  movt     r4, #0x803 ; =0x0803D000
  0x08014fbc: f5f746fd  bl       #0x800aa4c ; memcpy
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
  0x08014fe0: 0bf011fa  bl       #0x8020406 ; boot_config_block_init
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
  0x0801506e: fdf70cf9  bl       #0x801228a ; flash_unlock
  0x08015072: 06f50060  add.w    r0, r6, #0x800
  0x08015076: 0021      movs     r1, #0
  0x08015078: fdf7eaf8  bl       #0x8012250 ; flash_program_halfword
  0x0801507c: 2846      mov      r0, r5
  0x0801507e: 0021      movs     r1, #0
  0x08015080: fdf7e6f8  bl       #0x8012250 ; flash_program_halfword
  0x08015084: a81c      adds     r0, r5, #2
  0x08015086: 0021      movs     r1, #0
  0x08015088: fdf7e2f8  bl       #0x8012250 ; flash_program_halfword
  0x0801508c: fdf7d7f8  bl       #0x801223e ; flash_lock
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
  0x080150be: 00f0adfe  bl       #0x8015e1c ; flash_erase_and_program_block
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
  0x080150f6: 0cf041fa  bl       #0x802157c ; eeprom_flag_clear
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
  0x080151aa: 00f037fe  bl       #0x8015e1c ; flash_erase_and_program_block
  0x080151ae: fae6      b        #0x8014fa6
  0x080151b0: 0428      cmp      r0, #4
  0x080151b2: 6bd1      bne      #0x801528c
  0x080151b4: 0cf0d7f9  bl       #0x8021566 ; profile0_memset_zero
  0x080151b8: 0bf022f9  bl       #0x8020400 ; profile0_default_variant3_thunk
  0x080151bc: 01f0a0fd  bl       #0x8016d00 ; iwdg_feed_thunk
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
  0x08015202: f5f723fc  bl       #0x800aa4c ; memcpy
  0x08015206: 0bf61330  addw     r0, fp, #0xb13
  0x0801520a: 3146      mov      r1, r6
  0x0801520c: 40f20e52  movw     r2, #0x50e
  0x08015210: f5f71cfc  bl       #0x800aa4c ; memcpy
  0x08015214: 0bf20560  addw     r0, fp, #0x605
  0x08015218: 3146      mov      r1, r6
  0x0801521a: 40f20e52  movw     r2, #0x50e
  0x0801521e: f5f715fc  bl       #0x800aa4c ; memcpy
  0x08015222: d8f80810  ldr.w    r1, [r8, #8]
  0x08015226: 0498      ldr      r0, [sp, #0x10]
  0x08015228: 40f28722  movw     r2, #0x287
  0x0801522c: 00f0f6fd  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08015230: d8f81410  ldr.w    r1, [r8, #0x14]
  0x08015234: 0598      ldr      r0, [sp, #0x14]
  0x08015236: 40f28722  movw     r2, #0x287
  0x0801523a: 00f0effd  bl       #0x8015e1c ; flash_erase_and_program_block
  0x0801523e: 01f05ffd  bl       #0x8016d00 ; iwdg_feed_thunk
  0x08015242: d8f81010  ldr.w    r1, [r8, #0x10]
  0x08015246: 0698      ldr      r0, [sp, #0x18]
  0x08015248: 40f28722  movw     r2, #0x287
  0x0801524c: 00f0e6fd  bl       #0x8015e1c ; flash_erase_and_program_block
  0x08015250: d8f80c10  ldr.w    r1, [r8, #0xc]
  0x08015254: 0798      ldr      r0, [sp, #0x1c]
  0x08015256: 40f28722  movw     r2, #0x287
  0x0801525a: 00f0dffd  bl       #0x8015e1c ; flash_erase_and_program_block
  0x0801525e: 01f04ffd  bl       #0x8016d00 ; iwdg_feed_thunk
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
; Function: flash_param_service_state_machine @ 0x08015294 (size=2096 bytes, subsystem=flash_crc)
; Note:     Flash save/erase service state machine (cmd 0x20000A2E) [high]
; Callers:  main_state_machine_tick, hw_sensor_comms_scheduler_1ms
; Callees:  memcpy, crc32_hw_calc, crc_hw_reset, flash_clear_flag, flash_get_status, flash_lock, flash_unlock, flash_erase_wait_step, flash_param_rewrite_0c, flash_erase_page_start, 0x08015670, 0x080156A6 ...
; Periphs:  FLASH->CR
flash_param_service_state_machine:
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
  0x08015340: 0bf0c4fc  bl       #0x8020ccc ; profile0_default_writer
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
  0x0801539c: fff7bbf9  bl       #0x8014716 ; flash_param_rewrite_0c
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
  0x08015404: fff7bef9  bl       #0x8014784 ; flash_erase_page_start
  0x08015408: 0028      cmp      r0, #0
  0x0801540a: 40f0ff80  bne.w    #0x801560c
  0x0801540e: 0620      movs     r0, #6
  0x08015410: 4ae1      b        #0x80156a8
  0x08015412: fff75af9  bl       #0x80146ca ; flash_erase_wait_step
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
  0x08015450: fcf71bff  bl       #0x801228a ; flash_unlock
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
  0x080154fa: fff743f9  bl       #0x8014784 ; flash_erase_page_start
  0x080154fe: 0028      cmp      r0, #0
  0x08015500: 89f84800  strb.w   r0, [sb, #0x48]
  0x08015504: 40f08480  bne.w    #0x8015610
  0x08015508: 0a20      movs     r0, #0xa
  0x0801550a: cde0      b        #0x80156a8
  0x0801550c: fff7ddf8  bl       #0x80146ca ; flash_erase_wait_step
  0x08015510: 0628      cmp      r0, #6
  0x08015512: 89f84800  strb.w   r0, [sb, #0x48]
  0x08015516: 7bd0      beq      #0x8015610
  0x08015518: 0028      cmp      r0, #0
  0x0801551a: 40f0cf81  bne.w    #0x80158bc
  0x0801551e: 0b20      movs     r0, #0xb
  0x08015520: c2e0      b        #0x80156a8
  0x08015522: 0025      movs     r5, #0
  0x08015524: a9f85a50  strh.w   r5, [sb, #0x5a]
  0x08015528: fcf7affe  bl       #0x801228a ; flash_unlock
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
  0x08015758: f5f778f9  bl       #0x800aa4c ; memcpy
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
  0x0801586a: fcf7e8fc  bl       #0x801223e ; flash_lock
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
  0x080158c0: fcf7bdfc  bl       #0x801223e ; flash_lock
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
  0x08015a3e: fcf7fefb  bl       #0x801223e ; flash_lock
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
; Function: flash_erase_and_program_block @ 0x08015E1C (size=56 bytes, subsystem=flash_crc)
; Note:     Erase page then program N halfwords [high]
; Callers:  flash_param_boot_load_verify, bootloader_flash_program
; Callees:  flash_erase_page, flash_lock, flash_program_halfword, flash_unlock
flash_erase_and_program_block:
  0x08015e1c: 70b5      push     {r4, r5, r6, lr}
  0x08015e1e: 1646      mov      r6, r2
  0x08015e20: 0c46      mov      r4, r1
  0x08015e22: 0546      mov      r5, r0
  0x08015e24: fcf731fa  bl       #0x801228a ; flash_unlock
  0x08015e28: 2846      mov      r0, r5
  0x08015e2a: fcf7d3f9  bl       #0x80121d4 ; flash_erase_page
  0x08015e2e: 6eb1      cbz      r6, #0x8015e4c
  0x08015e30: 013e      subs     r6, #1
  0x08015e32: 00bf      nop      
  0x08015e34: 34f8021b  ldrh     r1, [r4], #2
  0x08015e38: 2846      mov      r0, r5
  0x08015e3a: fcf709fa  bl       #0x8012250 ; flash_program_halfword
  0x08015e3e: 0428      cmp      r0, #4
  0x08015e40: 04d1      bne      #0x8015e4c
  0x08015e42: 0235      adds     r5, #2
  0x08015e44: 002e      cmp      r6, #0
  0x08015e46: a6f10106  sub.w    r6, r6, #1
  0x08015e4a: f3d1      bne      #0x8015e34
  0x08015e4c: bde87040  pop.w    {r4, r5, r6, lr}
  0x08015e50: fcf7f5b9  b.w      #0x801223e ; flash_lock

; ===========================================================================
; Function: bootloader_flash_program @ 0x0801F240 (size=84 bytes, subsystem=flash_crc)
; Note:     Erases and programs 0x800 bytes at 0x08003000; the caller does the bootloader jump [high]
; Callers:  uart_can_bridge_boot_handshake
; Callees:  flash_erase_and_program_block
bootloader_flash_program:
  0x0801f240: 43f29830  movw     r0, #0x3398
  0x0801f244: c2f20000  movt     r0, #0x2000 ; =0x20003398 (g_bss_20003398)
  0x0801f248: 436c      ldr      r3, [r0, #0x44]
  0x0801f24a: 4cf63341  movw     r1, #0xcc33
  0x0801f24e: c3f2cc31  movt     r1, #0x33cc ; =0x33CCCC33
  0x0801f252: 5960      str      r1, [r3, #4]
  0x0801f254: c3f81e10  str.w    r1, [r3, #0x1e]
  0x0801f258: 44f28401  movw     r1, #0x4084
  0x0801f25c: c2f20001  movt     r1, #0x2000 ; =0x20004084 (g_param_store)
  0x0801f260: 91f8dd10  ldrb.w   r1, [r1, #0xdd]
  0x0801f264: 0022      movs     r2, #0
  0x0801f266: 4ff0000c  mov.w    ip, #0
  0x0801f26a: 0129      cmp      r1, #1
  0x0801f26c: 02bf      ittt     eq
  0x0801f26e: 49f6551c  movweq   ip, #0x9955
  0x0801f272: cff6ff7c  movteq   ip, #0xffff ; =0xFFFF9955
  0x0801f276: 45f29952  movweq   r2, #0x5599
  0x0801f27a: 5a81      strh     r2, [r3, #0xa]
  0x0801f27c: 416c      ldr      r1, [r0, #0x44]
  0x0801f27e: 43f20000  movw     r0, #0x3000
  0x0801f282: c0f60000  movt     r0, #0x800 ; =0x08003000
  0x0801f286: 4ff48062  mov.w    r2, #0x400
  0x0801f28a: a3f808c0  strh.w   ip, [r3, #8]
  0x0801f28e: f6f7c5bd  b.w      #0x8015e1c ; flash_erase_and_program_block
  0x0801f292: 0000      movs     r0, r0

; ===========================================================================
; Function: profile2_default_writer @ 0x0801FB60 (size=2208 bytes, subsystem=flash_crc)
; Note:     MISFILED: writes factory defaults to profile2 RAM 0x20004B97 [high]
; Callers:  model_dispatch_tick_1ms
; Callees:  __aeabi_memclr
profile2_default_writer:
  0x0801fb60: 2de9f041  push.w   {r4, r5, r6, r7, r8, lr}
  0x0801fb64: 44f28404  movw     r4, #0x4084
  0x0801fb68: 1e21      movs     r1, #0x1e
  0x0801fb6a: 0328      cmp      r0, #3
  0x0801fb6c: c2f20004  movt     r4, #0x2000 ; =0x20004084 (g_param_store)
  0x0801fb70: c0f23c01  movt     r1, #0x3c
  0x0801fb74: 05d0      beq      #0x801fb82
  0x0801fb76: 0228      cmp      r0, #2
  0x0801fb78: 00f02d81  beq.w    #0x801fdd6
  0x0801fb7c: 0128      cmp      r0, #1
  0x0801fb7e: 40f03d84  bne.w    #0x80203fc
  0x0801fb82: 40f6c417  movw     r7, #0x9c4
  0x0801fb86: a4f8757b  strh.w   r7, [r4, #0xb75]
  0x0801fb8a: 4ff00837  mov.w    r7, #0x8080808
  0x0801fb8e: c4f8777b  str.w    r7, [r4, #0xb77]
  0x0801fb92: c4f87b7b  str.w    r7, [r4, #0xb7b]
  0x0801fb96: c4f8967b  str.w    r7, [r4, #0xb96]
  0x0801fb9a: c4f89a7b  str.w    r7, [r4, #0xb9a]
  0x0801fb9e: 0827      movs     r7, #8
  0x0801fba0: c3f20027  movt     r7, #0x3200 ; =0x320009C4
  0x0801fba4: c4f89e7b  str.w    r7, [r4, #0xb9e]
  0x0801fba8: 40f20447  movw     r7, #0x404
  0x0801fbac: c0f20557  movt     r7, #0x505 ; =0x05050404
  0x0801fbb0: c4f8a27b  str.w    r7, [r4, #0xba2]
  0x0801fbb4: 40f20667  movw     r7, #0x606
  0x0801fbb8: c0f60707  movt     r7, #0x807 ; =0x08070606
  0x0801fbbc: c4f8a67b  str.w    r7, [r4, #0xba6]
  0x0801fbc0: 0827      movs     r7, #8
  0x0801fbc2: 84f8aa7b  strb.w   r7, [r4, #0xbaa]
  0x0801fbc6: 6427      movs     r7, #0x64
  0x0801fbc8: c0f28c07  movt     r7, #0x8c
  0x0801fbcc: c4f8af7b  str.w    r7, [r4, #0xbaf]
  0x0801fbd0: aa27      movs     r7, #0xaa
  0x0801fbd2: c0f2c807  movt     r7, #0xc8
  0x0801fbd6: c4f8b37b  str.w    r7, [r4, #0xbb3]
  0x0801fbda: f027      movs     r7, #0xf0
  0x0801fbdc: c0f25417  movt     r7, #0x154
  0x0801fbe0: c4f8b77b  str.w    r7, [r4, #0xbb7]
  0x0801fbe4: 40f25417  movw     r7, #0x154
  0x0801fbe8: c0f2f417  movt     r7, #0x1f4 ; =0x01F40154
  0x0801fbec: c4f8bb7b  str.w    r7, [r4, #0xbbb]
  0x0801fbf0: 41f23247  movw     r7, #0x1432
  0x0801fbf4: c4f8bf7b  str.w    r7, [r4, #0xbbf]
  0x0801fbf8: 4ff08067  mov.w    r7, #0x4000000
  0x0801fbfc: c4f8c77b  str.w    r7, [r4, #0xbc7]
  0x0801fc00: 4ff00f37  mov.w    r7, #0xf0f0f0f
  0x0801fc04: c4f8cb7b  str.w    r7, [r4, #0xbcb]
  0x0801fc08: 40f60f27  movw     r7, #0xa0f
  0x0801fc0c: c0f60a07  movt     r7, #0x80a ; =0x080A0A0F
  0x0801fc10: c4f8cf7b  str.w    r7, [r4, #0xbcf]
  0x0801fc14: 0627      movs     r7, #6
  0x0801fc16: 84f8d37b  strb.w   r7, [r4, #0xbd3]
  0x0801fc1a: 0227      movs     r7, #2
  0x0801fc1c: c0f20157  movt     r7, #0x501
  0x0801fc20: c4f8d47b  str.w    r7, [r4, #0xbd4]
  0x0801fc24: 40f2f417  movw     r7, #0x1f4
  0x0801fc28: c0f66017  movt     r7, #0x960 ; =0x096001F4
  0x0801fc2c: c4f8d87b  str.w    r7, [r4, #0xbd8]
  0x0801fc30: 40f66017  movw     r7, #0x960
  0x0801fc34: c0f66017  movt     r7, #0x960 ; =0x09600960
  0x0801fc38: c4f8dc7b  str.w    r7, [r4, #0xbdc]
  0x0801fc3c: 43f20007  movw     r7, #0x3000
  0x0801fc40: c3f60e47  movt     r7, #0x3c0e ; =0x3C0E3000
  0x0801fc44: c4f8e07b  str.w    r7, [r4, #0xbe0]
  0x0801fc48: 4af22807  movw     r7, #0xa028
  0x0801fc4c: cbf2b037  movt     r7, #0xb3b0 ; =0xB3B0A028
  0x0801fc50: c4f8e47b  str.w    r7, [r4, #0xbe4]
  0x0801fc54: 43f69827  movw     r7, #0x3a98
  0x0801fc58: a4f8e87b  strh.w   r7, [r4, #0xbe8]
  0x0801fc5c: 41f60517  movw     r7, #0x1905
  0x0801fc60: c0f20507  movt     r7, #5 ; =0x00051905
  0x0801fc64: c4f8ea7b  str.w    r7, [r4, #0xbea]
  0x0801fc68: 4ff01277  mov.w    r7, #0x2480000
  0x0801fc6c: c4f8ee7b  str.w    r7, [r4, #0xbee]
  0x0801fc70: 40f20017  movw     r7, #0x100
  0x0801fc74: c2f60527  movt     r7, #0x2a05 ; =0x2A050100
  0x0801fc78: c4f8f27b  str.w    r7, [r4, #0xbf2]
  0x0801fc7c: 0227      movs     r7, #2
  0x0801fc7e: 84f8f67b  strb.w   r7, [r4, #0xbf6]
  0x0801fc82: 40f67467  movw     r7, #0xe74
  0x0801fc86: c1f26457  movt     r7, #0x1564 ; =0x15640E74
  0x0801fc8a: c4f8f77b  str.w    r7, [r4, #0xbf7]
  0x0801fc8e: a927      movs     r7, #0xa9
  0x0801fc90: c0f21317  movt     r7, #0x113
  0x0801fc94: c4f8fb7b  str.w    r7, [r4, #0xbfb]
  0x0801fc98: 4727      movs     r7, #0x47
  0x0801fc9a: c0f20607  movt     r7, #6
  0x0801fc9e: c4f8ff7b  str.w    r7, [r4, #0xbff]
  0x0801fca2: 42f20c47  movw     r7, #0x240c
  0x0801fca6: c0f20107  movt     r7, #1 ; =0x0001240C
  0x0801fcaa: 40f6c412  movw     r2, #0x9c4
  0x0801fcae: c4f8037c  str.w    r7, [r4, #0xc03]
  0x0801fcb2: 0027      movs     r7, #0
  0x0801fcb4: c0f2c012  movt     r2, #0x1c0 ; =0x01C009C4
  0x0801fcb8: 40f20816  movw     r6, #0x108
  0x0801fcbc: c1f20f47  movt     r7, #0x140f
  0x0801fcc0: c4f81b2b  str.w    r2, [r4, #0xb1b]
  0x0801fcc4: 40f6b602  movw     r2, #0x8b6
  0x0801fcc8: c0f20016  movt     r6, #0x100 ; =0x01000108
  0x0801fccc: c4f8077c  str.w    r7, [r4, #0xc07]
  0x0801fcd0: 42f61e07  movw     r7, #0x281e
  0x0801fcd4: a4f81f2b  strh.w   r2, [r4, #0xb1f]
  0x0801fcd8: 46f26442  movw     r2, #0x6464
  0x0801fcdc: c4f87f6b  str.w    r6, [r4, #0xb7f]
  0x0801fce0: 4ff04066  mov.w    r6, #0xc000000
  0x0801fce4: c3f63c47  movt     r7, #0x3c3c ; =0x3C3C281E
  0x0801fce8: 4ff06433  mov.w    r3, #0x64646464
  0x0801fcec: c4f8712b  str.w    r2, [r4, #0xb71]
  0x0801fcf0: c4f8836b  str.w    r6, [r4, #0xb83]
  0x0801fcf4: 40f20516  movw     r6, #0x105
  0x0801fcf8: a4f88f2b  strh.w   r2, [r4, #0xb8f]
  0x0801fcfc: 6422      movs     r2, #0x64
  0x0801fcfe: c4f80b7c  str.w    r7, [r4, #0xc0b]
  0x0801fd02: 45f24607  movw     r7, #0x5046
  0x0801fd06: c4f8613b  str.w    r3, [r4, #0xb61]
  0x0801fd0a: c4f8653b  str.w    r3, [r4, #0xb65]
  0x0801fd0e: c4f8693b  str.w    r3, [r4, #0xb69]
  0x0801fd12: c4f86d3b  str.w    r3, [r4, #0xb6d]
  0x0801fd16: c6f26446  movt     r6, #0x6464
  0x0801fd1a: c4f88b3b  str.w    r3, [r4, #0xb8b]
  0x0801fd1e: 84f8912b  strb.w   r2, [r4, #0xb91]
  0x0801fd22: 0022      movs     r2, #0
  0x0801fd24: c6f26447  movt     r7, #0x6464
  0x0801fd28: c4f8133c  str.w    r3, [r4, #0xc13]
  0x0801fd2c: c4f8173c  str.w    r3, [r4, #0xc17]
  0x0801fd30: 3023      movs     r3, #0x30
  0x0801fd32: c4f8876b  str.w    r6, [r4, #0xb87]
  0x0801fd36: c4f8922b  str.w    r2, [r4, #0xb92]
  0x0801fd3a: c4f8ab1b  str.w    r1, [r4, #0xbab]
  0x0801fd3e: c4f8c32b  str.w    r2, [r4, #0xbc3]
  0x0801fd42: c4f80f7c  str.w    r7, [r4, #0xc0f]
  0x0801fd46: c4f81b2c  str.w    r2, [r4, #0xc1b]
  0x0801fd4a: 84f81f2c  strb.w   r2, [r4, #0xc1f]
  0x0801fd4e: 00bf      nop      
  0x0801fd50: a718      adds     r7, r4, r2
  0x0801fd52: 97f8e27b  ldrb.w   r7, [r7, #0xbe2]
  0x0801fd56: 0132      adds     r2, #1
  0x0801fd58: 3e2a      cmp      r2, #0x3e
  0x0801fd5a: 3b44      add      r3, r7
  0x0801fd5c: f8d1      bne      #0x801fd50
  0x0801fd5e: 84f8203c  strb.w   r3, [r4, #0xc20]
  0x0801fd62: 0423      movs     r3, #4
  0x0801fd64: c4f8453c  str.w    r3, [r4, #0xc45]
  0x0801fd68: 0023      movs     r3, #0
  0x0801fd6a: c8f20523  movt     r3, #0x8205
  0x0801fd6e: c4f8553c  str.w    r3, [r4, #0xc55]
  0x0801fd72: 46f29643  movw     r3, #0x6496
  0x0801fd76: c0f26e53  movt     r3, #0x56e ; =0x056E6496
  0x0801fd7a: 0022      movs     r2, #0
  0x0801fd7c: c4f8593c  str.w    r3, [r4, #0xc59]
  0x0801fd80: 0023      movs     r3, #0
  0x0801fd82: c4f8212c  str.w    r2, [r4, #0xc21]
  0x0801fd86: c4f8252c  str.w    r2, [r4, #0xc25]
  0x0801fd8a: c4f8292c  str.w    r2, [r4, #0xc29]
  0x0801fd8e: c4f82d2c  str.w    r2, [r4, #0xc2d]
  0x0801fd92: c4f8312c  str.w    r2, [r4, #0xc31]
  0x0801fd96: c4f8352c  str.w    r2, [r4, #0xc35]
  0x0801fd9a: c4f8392c  str.w    r2, [r4, #0xc39]
  0x0801fd9e: c4f83d2c  str.w    r2, [r4, #0xc3d]
  0x0801fda2: c4f8412c  str.w    r2, [r4, #0xc41]
  0x0801fda6: c4f8492c  str.w    r2, [r4, #0xc49]
  0x0801fdaa: c4f84d2c  str.w    r2, [r4, #0xc4d]
  0x0801fdae: c4f8512c  str.w    r2, [r4, #0xc51]
  0x0801fdb2: a4f85d2c  strh.w   r2, [r4, #0xc5d]
  0x0801fdb6: 84f85f2c  strb.w   r2, [r4, #0xc5f]
  0x0801fdba: 00bf      nop      
  0x0801fdbc: a718      adds     r7, r4, r2
  0x0801fdbe: 97f8227c  ldrb.w   r7, [r7, #0xc22]
  0x0801fdc2: 0132      adds     r2, #1
  0x0801fdc4: 3e2a      cmp      r2, #0x3e
  0x0801fdc6: 3b44      add      r3, r7
  0x0801fdc8: f8d1      bne      #0x801fdbc
  0x0801fdca: 0328      cmp      r0, #3
  0x0801fdcc: 84f8603c  strb.w   r3, [r4, #0xc60]
  0x0801fdd0: 18bf      it       ne
  0x0801fdd2: bde8f081  popne.w  {r4, r5, r6, r7, r8, pc}
  0x0801fdd6: c4f8831c  str.w    r1, [r4, #0xc83]
  0x0801fdda: 4ff47a01  mov.w    r1, #0xfa0000
  0x0801fdde: c4f8871c  str.w    r1, [r4, #0xc87]
  0x0801fde2: 40f2f411  movw     r1, #0x1f4
  0x0801fde6: c0f23c01  movt     r1, #0x3c ; =0x003C01F4
  0x0801fdea: c4f88b1c  str.w    r1, [r4, #0xc8b]
  0x0801fdee: 4ff46171  mov.w    r1, #0x384
  0x0801fdf2: a4f88f1c  strh.w   r1, [r4, #0xc8f]
  0x0801fdf6: 0121      movs     r1, #1
  0x0801fdf8: c0f23c01  movt     r1, #0x3c
  0x0801fdfc: c4f8a11c  str.w    r1, [r4, #0xca1]
  0x0801fe00: 3221      movs     r1, #0x32
  0x0801fe02: c0f26401  movt     r1, #0x64
  0x0801fe06: c4f8a51c  str.w    r1, [r4, #0xca5]
  0x0801fe0a: 5521      movs     r1, #0x55
  0x0801fe0c: c0f26401  movt     r1, #0x64
  0x0801fe10: c4f8a91c  str.w    r1, [r4, #0xca9]
  0x0801fe14: 6421      movs     r1, #0x64
  0x0801fe16: c0f28201  movt     r1, #0x82
  0x0801fe1a: c4f8ad1c  str.w    r1, [r4, #0xcad]
  0x0801fe1e: 0021      movs     r1, #0
  0x0801fe20: 40f20010  movw     r0, #0x100
  0x0801fe24: cff6ff71  movt     r1, #0xffff
  0x0801fe28: c0f20100  movt     r0, #1 ; =0x00010100
  0x0801fe2c: c4f8b11c  str.w    r1, [r4, #0xcb1]
  0x0801fe30: 4ff42011  mov.w    r1, #0x280000
  0x0801fe34: c4f8170b  str.w    r0, [r4, #0xb17]
  0x0801fe38: 40f2f410  movw     r0, #0x1f4
  0x0801fe3c: c4f8b91c  str.w    r1, [r4, #0xcb9]
  0x0801fe40: 4ff49671  mov.w    r1, #0x12c
  0x0801fe44: c0f60000  movt     r0, #0x800 ; =0x080001F4
  0x0801fe48: c4f8c51c  str.w    r1, [r4, #0xcc5]
  0x0801fe4c: 0a22      movs     r2, #0xa
  0x0801fe4e: c4f8e51c  str.w    r1, [r4, #0xce5]
  0x0801fe52: 4021      movs     r1, #0x40
  0x0801fe54: c4f8650c  str.w    r0, [r4, #0xc65]
  0x0801fe58: c820      movs     r0, #0xc8
  0x0801fe5a: c0f20502  movt     r2, #5
  0x0801fe5e: c0f26001  movt     r1, #0x60
  0x0801fe62: cff20000  movt     r0, #0xf000
  0x0801fe66: c4f8c92c  str.w    r2, [r4, #0xcc9]
  0x0801fe6a: 4ff4c802  mov.w    r2, #0x640000
  0x0801fe6e: c4f8e91c  str.w    r1, [r4, #0xce9]
  0x0801fe72: 4ff47a71  mov.w    r1, #0x3e8
  0x0801fe76: c4f8690c  str.w    r0, [r4, #0xc69]
  0x0801fe7a: 4ff48050  mov.w    r0, #0x1000
  0x0801fe7e: c4f8cd2c  str.w    r2, [r4, #0xccd]
  0x0801fe82: 0a22      movs     r2, #0xa
  0x0801fe84: c4f8ed1c  str.w    r1, [r4, #0xced]
  0x0801fe88: 0121      movs     r1, #1
  0x0801fe8a: a4f86d0c  strh.w   r0, [r4, #0xc6d]
  0x0801fe8e: 4ff00210  mov.w    r0, #0x20002
  0x0801fe92: c0f2ee22  movt     r2, #0x2ee
  0x0801fe96: c1f64c51  movt     r1, #0x1d4c
  0x0801fe9a: c4f8770c  str.w    r0, [r4, #0xc77]
  0x0801fe9e: 6420      movs     r0, #0x64
  0x0801fea0: c4f8d12c  str.w    r2, [r4, #0xcd1]
  0x0801fea4: 40f23432  movw     r2, #0x334
  0x0801fea8: c4f8f11c  str.w    r1, [r4, #0xcf1]
  0x0801feac: 40f2b041  movw     r1, #0x4b0
  0x0801feb0: c4f87f0c  str.w    r0, [r4, #0xc7f]
  0x0801feb4: c0f68042  movt     r2, #0xc80 ; =0x0C800334
  0x0801feb8: c0f20201  movt     r1, #2 ; =0x000204B0
  0x0801febc: c4f8f90c  str.w    r0, [r4, #0xcf9]
  0x0801fec0: 40f65a20  movw     r0, #0xa5a
  0x0801fec4: c4f8d52c  str.w    r2, [r4, #0xcd5]
  0x0801fec8: 0a22      movs     r2, #0xa
  0x0801feca: c4f8f51c  str.w    r1, [r4, #0xcf5]
  0x0801fece: c0f65a20  movt     r0, #0xa5a ; =0x0A5A0A5A
  0x0801fed2: c821      movs     r1, #0xc8
  0x0801fed4: c0f21902  movt     r2, #0x19
  0x0801fed8: c4f8fd0c  str.w    r0, [r4, #0xcfd]
  0x0801fedc: 40f20040  movw     r0, #0x400
  0x0801fee0: c0f29601  movt     r1, #0x96
  0x0801fee4: c4f8d92c  str.w    r2, [r4, #0xcd9]
  0x0801fee8: fa22      movs     r2, #0xfa
  0x0801feea: c0f21000  movt     r0, #0x10 ; =0x00100400
  0x0801feee: c4f8091d  str.w    r1, [r4, #0xd09]
  0x0801fef2: 4ff44801  mov.w    r1, #0xc80000
  0x0801fef6: c0f21402  movt     r2, #0x14
  0x0801fefa: c4f8010d  str.w    r0, [r4, #0xd01]
  0x0801fefe: 40f20010  movw     r0, #0x100
  0x0801ff02: c4f80d1d  str.w    r1, [r4, #0xd0d]
  0x0801ff06: 3221      movs     r1, #0x32
  0x0801ff08: c4f8dd2c  str.w    r2, [r4, #0xcdd]
  0x0801ff0c: 6422      movs     r2, #0x64
  0x0801ff0e: c0f25000  movt     r0, #0x50 ; =0x00500100
  0x0801ff12: c0f20a01  movt     r1, #0xa
  0x0801ff16: 4ff00a17  mov.w    r7, #0xa000a
  0x0801ff1a: 0025      movs     r5, #0
  0x0801ff1c: 4ff4fa78  mov.w    r8, #0x1f4
  0x0801ff20: c0f2c802  movt     r2, #0xc8
  0x0801ff24: c4f8050d  str.w    r0, [r4, #0xd05]
  0x0801ff28: 4ff48036  mov.w    r6, #0x10000
  0x0801ff2c: c4f8191d  str.w    r1, [r4, #0xd19]
  0x0801ff30: c4f81d0d  str.w    r0, [r4, #0xd1d]
  0x0801ff34: 04f62150  addw     r0, r4, #0xd21
  0x0801ff38: 1a21      movs     r1, #0x1a
  0x0801ff3a: c4f8617c  str.w    r7, [r4, #0xc61]
  0x0801ff3e: c4f8735c  str.w    r5, [r4, #0xc73]
  0x0801ff42: c4f86f5c  str.w    r5, [r4, #0xc6f]
  0x0801ff46: c4f87b5c  str.w    r5, [r4, #0xc7b]
  0x0801ff4a: c4f89d5c  str.w    r5, [r4, #0xc9d]
  0x0801ff4e: c4f8995c  str.w    r5, [r4, #0xc99]
  0x0801ff52: c4f8955c  str.w    r5, [r4, #0xc95]
  0x0801ff56: c4f8915c  str.w    r5, [r4, #0xc91]
  0x0801ff5a: c4f8b55c  str.w    r5, [r4, #0xcb5]
  0x0801ff5e: c4f8bd8c  str.w    r8, [r4, #0xcbd]
  0x0801ff62: c4f8c15c  str.w    r5, [r4, #0xcc1]
  0x0801ff66: c4f8e12c  str.w    r2, [r4, #0xce1]
  0x0801ff6a: c4f8116d  str.w    r6, [r4, #0xd11]
  0x0801ff6e: c4f8155d  str.w    r5, [r4, #0xd15]
  0x0801ff72: eaf7b0fd  bl       #0x800aad6 ; __aeabi_memclr
  0x0801ff76: 0a20      movs     r0, #0xa
  0x0801ff78: c0f21e00  movt     r0, #0x1e
  0x0801ff7c: c4f83b0d  str.w    r0, [r4, #0xd3b]
  0x0801ff80: 1420      movs     r0, #0x14
  0x0801ff82: c0f20600  movt     r0, #6
  0x0801ff86: c4f83f0d  str.w    r0, [r4, #0xd3f]
  0x0801ff8a: 6420      movs     r0, #0x64
  0x0801ff8c: c0f20500  movt     r0, #5
  0x0801ff90: c4f8430d  str.w    r0, [r4, #0xd43]
  0x0801ff94: 1920      movs     r0, #0x19
  0x0801ff96: a4f8470d  strh.w   r0, [r4, #0xd47]
  0x0801ff9a: 4ff07a70  mov.w    r0, #0x3e80000
  0x0801ff9e: c4f8510d  str.w    r0, [r4, #0xd51]
  0x0801ffa2: 40f25230  movw     r0, #0x352
  0x0801ffa6: c0f20100  movt     r0, #1 ; =0x00010352
  0x0801ffaa: c4f85d0d  str.w    r0, [r4, #0xd5d]
  0x0801ffae: 0120      movs     r0, #1
  0x0801ffb0: c0f29010  movt     r0, #0x190
  0x0801ffb4: c4f8610d  str.w    r0, [r4, #0xd61]
  0x0801ffb8: 4ff41670  mov.w    r0, #0x258
  0x0801ffbc: a4f8650d  strh.w   r0, [r4, #0xd65]
  0x0801ffc0: 04f66750  addw     r0, r4, #0xd67
  0x0801ffc4: 2e21      movs     r1, #0x2e
  0x0801ffc6: c4f8495d  str.w    r5, [r4, #0xd49]
  0x0801ffca: c4f84d5d  str.w    r5, [r4, #0xd4d]
  0x0801ffce: c4f8595d  str.w    r5, [r4, #0xd59]
  0x0801ffd2: c4f8555d  str.w    r5, [r4, #0xd55]
  0x0801ffd6: eaf77efd  bl       #0x800aad6 ; __aeabi_memclr
  0x0801ffda: 40f24060  movw     r0, #0x640
  0x0801ffde: c1f63800  movt     r0, #0x1838 ; =0x18380640
  0x0801ffe2: c4f8950d  str.w    r0, [r4, #0xd95]
  0x0801ffe6: 0020      movs     r0, #0
  0x0801ffe8: c1f62110  movt     r0, #0x1921
  0x0801ffec: c4f8a90d  str.w    r0, [r4, #0xda9]
  0x0801fff0: 0c20      movs     r0, #0xc
  0x0801fff2: c1f62110  movt     r0, #0x1921
  0x0801fff6: c4f8ad0d  str.w    r0, [r4, #0xdad]
  0x0801fffa: 0c20      movs     r0, #0xc
  0x0801fffc: c4f8b10d  str.w    r0, [r4, #0xdb1]
  0x08020000: 4ff00110  mov.w    r0, #0x10001
  0x08020004: c4f8b50d  str.w    r0, [r4, #0xdb5]
  0x08020008: c4f8b90d  str.w    r0, [r4, #0xdb9]
  0x0802000c: c4f8e10d  str.w    r0, [r4, #0xde1]
  0x08020010: a320      movs     r0, #0xa3
  0x08020012: c4f8e90d  str.w    r0, [r4, #0xde9]
  0x08020016: 4ff45220  mov.w    r0, #0xd2000
  0x0802001a: c4f8ed0d  str.w    r0, [r4, #0xded]
  0x0802001e: 4ff40010  mov.w    r0, #0x200000
  0x08020022: c4f8f50d  str.w    r0, [r4, #0xdf5]
  0x08020026: 0520      movs     r0, #5
  0x08020028: c0f2c800  movt     r0, #0xc8
  0x0802002c: c4f8f90d  str.w    r0, [r4, #0xdf9]
  0x08020030: 9620      movs     r0, #0x96
  0x08020032: c0f24b00  movt     r0, #0x4b
  0x08020036: c4f8fd0d  str.w    r0, [r4, #0xdfd]
  0x0802003a: 40f63120  movw     r0, #0xa31
  0x0802003e: c0f24400  movt     r0, #0x44 ; =0x00440A31
  0x08020042: c4f8010e  str.w    r0, [r4, #0xe01]
  0x08020046: 40f23330  movw     r0, #0x333
  0x0802004a: c1f29600  movt     r0, #0x1096 ; =0x10960333
  0x0802004e: c4f8050e  str.w    r0, [r4, #0xe05]
  0x08020052: 4420      movs     r0, #0x44
  0x08020054: c0f23330  movt     r0, #0x333
  0x08020058: c4f8090e  str.w    r0, [r4, #0xe09]
  0x0802005c: 0120      movs     r0, #1
  0x0802005e: c2f6b860  movt     r0, #0x2eb8
  0x08020062: c4f8110e  str.w    r0, [r4, #0xe11]
  0x08020066: 42f61460  movw     r0, #0x2e14
  0x0802006a: 0021      movs     r1, #0
  0x0802006c: c0f20100  movt     r0, #1 ; =0x00012E14
  0x08020070: c1f26341  movt     r1, #0x1463
  0x08020074: c4f8150e  str.w    r0, [r4, #0xe15]
  0x08020078: 4ff4f010  mov.w    r0, #0x1e0000
  0x0802007c: c4f8bd1d  str.w    r1, [r4, #0xdbd]
  0x08020080: 8921      movs     r1, #0x89
  0x08020082: c4f81f0e  str.w    r0, [r4, #0xe1f]
  0x08020086: 1e20      movs     r0, #0x1e
  0x08020088: c4f8c11d  str.w    r1, [r4, #0xdc1]
  0x0802008c: 48f20001  movw     r1, #0x8000
  0x08020090: c0f2c800  movt     r0, #0xc8
  0x08020094: c2f22c11  movt     r1, #0x212c ; =0x212C8000
  0x08020098: c4f8230e  str.w    r0, [r4, #0xe23]
  0x0802009c: 40f6b830  movw     r0, #0xbb8
  0x080200a0: c4f8c51d  str.w    r1, [r4, #0xdc5]
  0x080200a4: 8921      movs     r1, #0x89
  0x080200a6: c4f8270e  str.w    r0, [r4, #0xe27]
  0x080200aa: 40f65c70  movw     r0, #0xf5c
  0x080200ae: c0f2ed11  movt     r1, #0x1ed
  0x080200b2: c0f63120  movt     r0, #0xa31 ; =0x0A310F5C
  0x080200b6: c4f8c91d  str.w    r1, [r4, #0xdc9]
  0x080200ba: 47f6ff71  movw     r1, #0x7fff
  0x080200be: c4f82f0e  str.w    r0, [r4, #0xe2f]
  0x080200c2: 4420      movs     r0, #0x44
  0x080200c4: c4f8cd1d  str.w    r1, [r4, #0xdcd]
  0x080200c8: 4ff00051  mov.w    r1, #0x20000000
  0x080200cc: c0f21e00  movt     r0, #0x1e
  0x080200d0: c4f8d11d  str.w    r1, [r4, #0xdd1]
  0x080200d4: 4ff40051  mov.w    r1, #0x2000
  0x080200d8: c4f8330e  str.w    r0, [r4, #0xe33]
  0x080200dc: 40f21850  movw     r0, #0x518
  0x080200e0: c4f8d51d  str.w    r1, [r4, #0xdd5]
  0x080200e4: 0021      movs     r1, #0
  0x080200e6: c0f22200  movt     r0, #0x22 ; =0x00220518
  0x080200ea: c3f67051  movt     r1, #0x3d70
  0x080200ee: c4f8370e  str.w    r0, [r4, #0xe37]
  0x080200f2: 41f21b40  movw     r0, #0x141b
  0x080200f6: c4f8d91d  str.w    r1, [r4, #0xdd9]
  0x080200fa: 4ff00221  mov.w    r1, #0x2000200
  0x080200fe: c0f20c00  movt     r0, #0xc ; =0x000C141B
  0x08020102: c4f8dd1d  str.w    r1, [r4, #0xddd]
  0x08020106: c4f8490e  str.w    r0, [r4, #0xe49]
  0x0802010a: c4f84d0e  str.w    r0, [r4, #0xe4d]
  0x0802010e: c4f8510e  str.w    r0, [r4, #0xe51]
  0x08020112: 04f65560  addw     r0, r4, #0xe55
  0x08020116: 4c21      movs     r1, #0x4c
  0x08020118: c4f89d5d  str.w    r5, [r4, #0xd9d]
  0x0802011c: c4f8995d  str.w    r5, [r4, #0xd99]
  0x08020120: c4f8a17d  str.w    r7, [r4, #0xda1]
  0x08020124: c4f8a57d  str.w    r7, [r4, #0xda5]
  0x08020128: c4f8e55d  str.w    r5, [r4, #0xde5]
  0x0802012c: c4f8f15d  str.w    r5, [r4, #0xdf1]
  0x08020130: c4f80d5e  str.w    r5, [r4, #0xe0d]
  0x08020134: c4f82b6e  str.w    r6, [r4, #0xe2b]
  0x08020138: a4f83b8e  strh.w   r8, [r4, #0xe3b]
  0x0802013c: c4f8455e  str.w    r5, [r4, #0xe45]
  0x08020140: c4f8415e  str.w    r5, [r4, #0xe41]
  0x08020144: c4f83d5e  str.w    r5, [r4, #0xe3d]
  0x08020148: eaf7c5fc  bl       #0x800aad6 ; __aeabi_memclr
  0x0802014c: 0f20      movs     r0, #0xf
  0x0802014e: 4ff43022  mov.w    r2, #0xb0000
  0x08020152: c0f29010  movt     r0, #0x190
  0x08020156: c4f8f12e  str.w    r2, [r4, #0xef1]
  0x0802015a: 8722      movs     r2, #0x87
  0x0802015c: c4f8a10e  str.w    r0, [r4, #0xea1]
  0x08020160: a520      movs     r0, #0xa5
  0x08020162: c0f2a902  movt     r2, #0xa9
  0x08020166: c0f20a00  movt     r0, #0xa
  0x0802016a: c4f8f92e  str.w    r2, [r4, #0xef9]
  0x0802016e: aa22      movs     r2, #0xaa
  0x08020170: c4f8a50e  str.w    r0, [r4, #0xea5]
  0x08020174: 0120      movs     r0, #1
  0x08020176: c0f2dc02  movt     r2, #0xdc
  0x0802017a: c0f20a00  movt     r0, #0xa
  0x0802017e: c4f8fd2e  str.w    r2, [r4, #0xefd]
  0x08020182: e622      movs     r2, #0xe6
  0x08020184: c4f8a90e  str.w    r0, [r4, #0xea9]
  0x08020188: 0e20      movs     r0, #0xe
  0x0802018a: c0f22212  movt     r2, #0x122
  0x0802018e: c0f21900  movt     r0, #0x19
  0x08020192: c4f8012f  str.w    r2, [r4, #0xf01]
  0x08020196: 40f23612  movw     r2, #0x136
  0x0802019a: c4f8ad0e  str.w    r0, [r4, #0xead]
  0x0802019e: 6420      movs     r0, #0x64
  0x080201a0: c0f2a502  movt     r2, #0xa5 ; =0x00A50136
  0x080201a4: c0f20a00  movt     r0, #0xa
  0x080201a8: c4f8052f  str.w    r2, [r4, #0xf05]
  0x080201ac: 1922      movs     r2, #0x19
  0x080201ae: c4f8b10e  str.w    r0, [r4, #0xeb1]
  0x080201b2: 1e20      movs     r0, #0x1e
  0x080201b4: 0421      movs     r1, #4
  0x080201b6: c0f21402  movt     r2, #0x14
  0x080201ba: c0f27f30  movt     r0, #0x37f
  0x080201be: c0f20601  movt     r1, #6
  0x080201c2: c4f8092f  str.w    r2, [r4, #0xf09]
  0x080201c6: 0122      movs     r2, #1
  0x080201c8: c4f8b50e  str.w    r0, [r4, #0xeb5]
  0x080201cc: 6d20      movs     r0, #0x6d
  0x080201ce: c4f8e11e  str.w    r1, [r4, #0xee1]
  0x080201d2: c0f21202  movt     r2, #0x12
  0x080201d6: c4f8751f  str.w    r1, [r4, #0xf75]
  0x080201da: 2f21      movs     r1, #0x2f
  0x080201dc: c0f21400  movt     r0, #0x14
  0x080201e0: c4f80d2f  str.w    r2, [r4, #0xf0d]
  0x080201e4: 0f22      movs     r2, #0xf
  0x080201e6: c0f6b831  movt     r1, #0xbb8
  0x080201ea: c4f8b90e  str.w    r0, [r4, #0xeb9]
  0x080201ee: 0020      movs     r0, #0
  0x080201f0: c0f20902  movt     r2, #9
  0x080201f4: c4f8791f  str.w    r1, [r4, #0xf79]
  0x080201f8: 2821      movs     r1, #0x28
  0x080201fa: c1f61230  movt     r0, #0x1b12
  0x080201fe: c4f8112f  str.w    r2, [r4, #0xf11]
  0x08020202: 3222      movs     r2, #0x32
  0x08020204: c0f26c11  movt     r1, #0x16c
  0x08020208: c4f8bd0e  str.w    r0, [r4, #0xebd]
  0x0802020c: 40f28f20  movw     r0, #0x28f
  0x08020210: c0f20f02  movt     r2, #0xf
  0x08020214: c4f87d1f  str.w    r1, [r4, #0xf7d]
  0x08020218: 0221      movs     r1, #2
  0x0802021a: c0f20900  movt     r0, #9 ; =0x0009028F
  0x0802021e: c4f8152f  str.w    r2, [r4, #0xf15]
  0x08020222: 4ff4a012  mov.w    r2, #0x140000
  0x08020226: c4f88b1f  str.w    r1, [r4, #0xf8b]
  0x0802022a: 0321      movs     r1, #3
  0x0802022c: c4f8c10e  str.w    r0, [r4, #0xec1]
  0x08020230: 41f61230  movw     r0, #0x1b12
  0x08020234: c4f81d2f  str.w    r2, [r4, #0xf1d]
  0x08020238: 0222      movs     r2, #2
  0x0802023a: c0f20201  movt     r1, #2
  0x0802023e: c0f23930  movt     r0, #0x339 ; =0x03391B12
  0x08020242: c0f20702  movt     r2, #7
  0x08020246: c4f8931f  str.w    r1, [r4, #0xf93]
  0x0802024a: 41f23331  movw     r1, #0x1333
  0x0802024e: c4f8c50e  str.w    r0, [r4, #0xec5]
  0x08020252: 40f24a10  movw     r0, #0x14a
  0x08020256: c4f8212f  str.w    r2, [r4, #0xf21]
  0x0802025a: 0222      movs     r2, #2
  0x0802025c: c0f20c01  movt     r1, #0xc ; =0x000C1333
  0x08020260: c0f29420  movt     r0, #0x294 ; =0x0294014A
  0x08020264: c0f20502  movt     r2, #5
  0x08020268: c4f8971f  str.w    r1, [r4, #0xf97]
  0x0802026c: c821      movs     r1, #0xc8
  0x0802026e: c4f8c90e  str.w    r0, [r4, #0xec9]
  0x08020272: 40f2f210  movw     r0, #0x1f2
  0x08020276: c4f8252f  str.w    r2, [r4, #0xf25]
  0x0802027a: 1022      movs     r2, #0x10
  0x0802027c: c4f89b1f  str.w    r1, [r4, #0xf9b]
  0x08020280: 4ff0fa71  mov.w    r1, #0x1f40000
  0x08020284: c0f6e440  movt     r0, #0xce4 ; =0x0CE401F2
  0x08020288: c4f8292f  str.w    r2, [r4, #0xf29]
  0x0802028c: 0122      movs     r2, #1
  0x0802028e: c4f89f1f  str.w    r1, [r4, #0xf9f]
  0x08020292: 40f2bc21  movw     r1, #0x2bc
  0x08020296: c4f8cd0e  str.w    r0, [r4, #0xecd]
  0x0802029a: 40f2dd70  movw     r0, #0x7dd
  0x0802029e: c0f22c12  movt     r2, #0x12c
  0x080202a2: c0f25231  movt     r1, #0x352 ; =0x035202BC
  0x080202a6: c0f26c70  movt     r0, #0x76c ; =0x076C07DD
  0x080202aa: c4f83b2f  str.w    r2, [r4, #0xf3b]
  0x080202ae: fa22      movs     r2, #0xfa
  0x080202b0: c4f8a31f  str.w    r1, [r4, #0xfa3]
  0x080202b4: 43f68061  movw     r1, #0x3e80
  0x080202b8: c4f8d10e  str.w    r0, [r4, #0xed1]
  0x080202bc: 40f2bc20  movw     r0, #0x2bc
  0x080202c0: a4f83f2f  strh.w   r2, [r4, #0xf3f]
  0x080202c4: 4222      movs     r2, #0x42
  0x080202c6: c2f6e061  movt     r1, #0x2ee0 ; =0x2EE03E80
  0x080202ca: c0f20100  movt     r0, #1 ; =0x000102BC
  0x080202ce: c0f26402  movt     r2, #0x64
  0x080202d2: c4f8a71f  str.w    r1, [r4, #0xfa7]
  0x080202d6: 4ff4fa51  mov.w    r1, #0x1f40
  0x080202da: c4f8d50e  str.w    r0, [r4, #0xed5]
  0x080202de: 7820      movs     r0, #0x78
  0x080202e0: c4f8512f  str.w    r2, [r4, #0xf51]
  0x080202e4: 4ff0c872  mov.w    r2, #0x1900000
  0x080202e8: c4f8ab1f  str.w    r1, [r4, #0xfab]
  0x080202ec: 40f2f411  movw     r1, #0x1f4
  0x080202f0: c0f23c00  movt     r0, #0x3c
  0x080202f4: c4f8552f  str.w    r2, [r4, #0xf55]
  0x080202f8: 0322      movs     r2, #3
  0x080202fa: c0f2c801  movt     r1, #0xc8 ; =0x00C801F4
  0x080202fe: c4f8dd0e  str.w    r0, [r4, #0xedd]
  0x08020302: 0220      movs     r0, #2
  0x08020304: c0f21e02  movt     r2, #0x1e
  0x08020308: c4f8b31f  str.w    r1, [r4, #0xfb3]
  0x0802030c: 0121      movs     r1, #1
  0x0802030e: c0f20300  movt     r0, #3
  0x08020312: c4f8592f  str.w    r2, [r4, #0xf59]
  0x08020316: 4022      movs     r2, #0x40
  0x08020318: c0f20301  movt     r1, #3
  0x0802031c: c4f8e50e  str.w    r0, [r4, #0xee5]
  0x08020320: 0120      movs     r0, #1
  0x08020322: c0f6dc72  movt     r2, #0xfdc
  0x08020326: c4f8bb1f  str.w    r1, [r4, #0xfbb]
  0x0802032a: 4ff00311  mov.w    r1, #0x30003
  0x0802032e: c0f20500  movt     r0, #5
  0x08020332: c4f8612f  str.w    r2, [r4, #0xf61]
  0x08020336: 4ff40002  mov.w    r2, #0x800000
  0x0802033a: c4f8bf1f  str.w    r1, [r4, #0xfbf]
  0x0802033e: 0321      movs     r1, #3
  0x08020340: c4f8e90e  str.w    r0, [r4, #0xee9]
  0x08020344: 0120      movs     r0, #1
  0x08020346: c4f8652f  str.w    r2, [r4, #0xf65]
  0x0802034a: 40f6dc72  movw     r2, #0xfdc
  0x0802034e: c0f22711  movt     r1, #0x127
  0x08020352: c4f8ed0e  str.w    r0, [r4, #0xeed]
  0x08020356: a4f82d0f  strh.w   r0, [r4, #0xf2d]
  0x0802035a: c4f8692f  str.w    r2, [r4, #0xf69]
  0x0802035e: 40f20542  movw     r2, #0x405
  0x08020362: c4f8d11f  str.w    r1, [r4, #0xfd1]
  0x08020366: b421      movs     r1, #0xb4
  0x08020368: c4f8e50f  str.w    r0, [r4, #0xfe5]
  0x0802036c: 0120      movs     r0, #1
  0x0802036e: c0f20a02  movt     r2, #0xa ; =0x000A0405
  0x08020372: a4f8d51f  strh.w   r1, [r4, #0xfd5]
  0x08020376: 4ff4a671  mov.w    r1, #0x14c
  0x0802037a: c0f21900  movt     r0, #0x19
  0x0802037e: c4f86d2f  str.w    r2, [r4, #0xf6d]
  0x08020382: 4ff48022  mov.w    r2, #0x40000
  0x08020386: c4f8e11f  str.w    r1, [r4, #0xfe1]
  0x0802038a: c4f8e90f  str.w    r0, [r4, #0xfe9]
  0x0802038e: 04f6ed70  addw     r0, r4, #0xfed
  0x08020392: 3421      movs     r1, #0x34
  0x08020394: c4f8d96e  str.w    r6, [r4, #0xed9]
  0x08020398: c4f8f55e  str.w    r5, [r4, #0xef5]
  0x0802039c: c4f8195f  str.w    r5, [r4, #0xf19]
  0x080203a0: c4f8375f  str.w    r5, [r4, #0xf37]
  0x080203a4: c4f8335f  str.w    r5, [r4, #0xf33]
  0x080203a8: c4f82f5f  str.w    r5, [r4, #0xf2f]
  0x080203ac: c4f8415f  str.w    r5, [r4, #0xf41]
  0x080203b0: c4f8455f  str.w    r5, [r4, #0xf45]
  0x080203b4: c4f8495f  str.w    r5, [r4, #0xf49]
  0x080203b8: c4f84d5f  str.w    r5, [r4, #0xf4d]
  0x080203bc: c4f85d5f  str.w    r5, [r4, #0xf5d]
  0x080203c0: c4f8712f  str.w    r2, [r4, #0xf71]
  0x080203c4: a4f8895f  strh.w   r5, [r4, #0xf89]
  0x080203c8: c4f8855f  str.w    r5, [r4, #0xf85]
  0x080203cc: c4f8815f  str.w    r5, [r4, #0xf81]
  0x080203d0: c4f88f6f  str.w    r6, [r4, #0xf8f]
  0x080203d4: c4f8af5f  str.w    r5, [r4, #0xfaf]
  0x080203d8: c4f8b75f  str.w    r5, [r4, #0xfb7]
  0x080203dc: a4f8cf5f  strh.w   r5, [r4, #0xfcf]
  0x080203e0: c4f8cb5f  str.w    r5, [r4, #0xfcb]
  0x080203e4: c4f8c75f  str.w    r5, [r4, #0xfc7]
  0x080203e8: c4f8c35f  str.w    r5, [r4, #0xfc3]
  0x080203ec: a4f8df5f  strh.w   r5, [r4, #0xfdf]
  0x080203f0: c4f8db5f  str.w    r5, [r4, #0xfdb]
  0x080203f4: c4f8d75f  str.w    r5, [r4, #0xfd7]
  0x080203f8: eaf76dfb  bl       #0x800aad6 ; __aeabi_memclr
  0x080203fc: bde8f081  pop.w    {r4, r5, r6, r7, r8, pc}

; ===========================================================================
; Function: profile0_default_variant3_thunk @ 0x08020400 (size=6 bytes, subsystem=flash_crc)
; Note:     Calls profile0_default_writer(3); does not touch profile 3 [high]
; Callers:  flash_param_boot_load_verify
; Callees:  profile0_default_writer
profile0_default_variant3_thunk:
  0x08020400: 0320      movs     r0, #3
  0x08020402: 00f063bc  b.w      #0x8020ccc ; profile0_default_writer

; ===========================================================================
; Function: boot_config_block_init @ 0x08020406 (size=38 bytes, subsystem=flash_crc)
; Note:     Inits boot config block constants [low]
; Callers:  flash_param_boot_load_verify
boot_config_block_init:
  0x08020406: 44f28400  movw     r0, #0x4084
  0x0802040a: c2f20000  movt     r0, #0x2000 ; =0x20004084 (g_param_store)
  0x0802040e: 42f23d21  movw     r1, #0x223d
  0x08020412: 0022      movs     r2, #0
  0x08020414: 4250      str      r2, [r0, r1]
  0x08020416: 0844      add      r0, r1
  0x08020418: 40f20461  movw     r1, #0x604
  0x0802041c: c0f20231  movt     r1, #0x302 ; =0x03020604
  0x08020420: 4160      str      r1, [r0, #4]
  0x08020422: 40f20151  movw     r1, #0x501
  0x08020426: 0181      strh     r1, [r0, #8]
  0x08020428: 7047      bx       lr
  0x0802042a: 0000      movs     r0, r0

; ===========================================================================
; Function: profile1_default_writer @ 0x0802042C (size=2208 bytes, subsystem=flash_crc)
; Note:     MISFILED: writes factory defaults to profile1 RAM 0x20004689 [high]
; Callers:  model_dispatch_tick_1ms
; Callees:  __aeabi_memclr
profile1_default_writer:
  0x0802042c: 2de9f041  push.w   {r4, r5, r6, r7, r8, lr}
  0x08020430: 44f28404  movw     r4, #0x4084
  0x08020434: 1e21      movs     r1, #0x1e
  0x08020436: 0328      cmp      r0, #3
  0x08020438: c2f20004  movt     r4, #0x2000 ; =0x20004084 (g_param_store)
  0x0802043c: c0f23c01  movt     r1, #0x3c
  0x08020440: 05d0      beq      #0x802044e
  0x08020442: 0228      cmp      r0, #2
  0x08020444: 00f02d81  beq.w    #0x80206a2
  0x08020448: 0128      cmp      r0, #1
  0x0802044a: 40f03d84  bne.w    #0x8020cc8
  0x0802044e: 40f6c417  movw     r7, #0x9c4
  0x08020452: a4f86776  strh.w   r7, [r4, #0x667]
  0x08020456: 4ff00837  mov.w    r7, #0x8080808
  0x0802045a: c4f86976  str.w    r7, [r4, #0x669]
  0x0802045e: c4f86d76  str.w    r7, [r4, #0x66d]
  0x08020462: c4f88876  str.w    r7, [r4, #0x688]
  0x08020466: c4f88c76  str.w    r7, [r4, #0x68c]
  0x0802046a: 0827      movs     r7, #8
  0x0802046c: c3f20027  movt     r7, #0x3200 ; =0x320009C4
  0x08020470: c4f89076  str.w    r7, [r4, #0x690]
  0x08020474: 40f20447  movw     r7, #0x404
  0x08020478: c0f20557  movt     r7, #0x505 ; =0x05050404
  0x0802047c: c4f89476  str.w    r7, [r4, #0x694]
  0x08020480: 40f20667  movw     r7, #0x606
  0x08020484: c0f60707  movt     r7, #0x807 ; =0x08070606
  0x08020488: c4f89876  str.w    r7, [r4, #0x698]
  0x0802048c: 0827      movs     r7, #8
  0x0802048e: 84f89c76  strb.w   r7, [r4, #0x69c]
  0x08020492: 6427      movs     r7, #0x64
  0x08020494: c0f28c07  movt     r7, #0x8c
  0x08020498: c4f8a176  str.w    r7, [r4, #0x6a1]
  0x0802049c: aa27      movs     r7, #0xaa
  0x0802049e: c0f2c807  movt     r7, #0xc8
  0x080204a2: c4f8a576  str.w    r7, [r4, #0x6a5]
  0x080204a6: f027      movs     r7, #0xf0
  0x080204a8: c0f25417  movt     r7, #0x154
  0x080204ac: c4f8a976  str.w    r7, [r4, #0x6a9]
  0x080204b0: 40f25417  movw     r7, #0x154
  0x080204b4: c0f2f417  movt     r7, #0x1f4 ; =0x01F40154
  0x080204b8: c4f8ad76  str.w    r7, [r4, #0x6ad]
  0x080204bc: 41f23247  movw     r7, #0x1432
  0x080204c0: c4f8b176  str.w    r7, [r4, #0x6b1]
  0x080204c4: 4ff08067  mov.w    r7, #0x4000000
  0x080204c8: c4f8b976  str.w    r7, [r4, #0x6b9]
  0x080204cc: 4ff00f37  mov.w    r7, #0xf0f0f0f
  0x080204d0: c4f8bd76  str.w    r7, [r4, #0x6bd]
  0x080204d4: 40f60f27  movw     r7, #0xa0f
  0x080204d8: c0f60a07  movt     r7, #0x80a ; =0x080A0A0F
  0x080204dc: c4f8c176  str.w    r7, [r4, #0x6c1]
  0x080204e0: 0627      movs     r7, #6
  0x080204e2: 84f8c576  strb.w   r7, [r4, #0x6c5]
  0x080204e6: 0227      movs     r7, #2
  0x080204e8: c0f20157  movt     r7, #0x501
  0x080204ec: c4f8c676  str.w    r7, [r4, #0x6c6]
  0x080204f0: 40f2f417  movw     r7, #0x1f4
  0x080204f4: c0f66017  movt     r7, #0x960 ; =0x096001F4
  0x080204f8: c4f8ca76  str.w    r7, [r4, #0x6ca]
  0x080204fc: 40f66017  movw     r7, #0x960
  0x08020500: c0f66017  movt     r7, #0x960 ; =0x09600960
  0x08020504: c4f8ce76  str.w    r7, [r4, #0x6ce]
  0x08020508: 43f20007  movw     r7, #0x3000
  0x0802050c: c3f60e47  movt     r7, #0x3c0e ; =0x3C0E3000
  0x08020510: c4f8d276  str.w    r7, [r4, #0x6d2]
  0x08020514: 4af22807  movw     r7, #0xa028
  0x08020518: cbf2b037  movt     r7, #0xb3b0 ; =0xB3B0A028
  0x0802051c: c4f8d676  str.w    r7, [r4, #0x6d6]
  0x08020520: 43f69827  movw     r7, #0x3a98
  0x08020524: a4f8da76  strh.w   r7, [r4, #0x6da]
  0x08020528: 41f60517  movw     r7, #0x1905
  0x0802052c: c0f20507  movt     r7, #5 ; =0x00051905
  0x08020530: c4f8dc76  str.w    r7, [r4, #0x6dc]
  0x08020534: 4ff01277  mov.w    r7, #0x2480000
  0x08020538: c4f8e076  str.w    r7, [r4, #0x6e0]
  0x0802053c: 40f20017  movw     r7, #0x100
  0x08020540: c2f60527  movt     r7, #0x2a05 ; =0x2A050100
  0x08020544: c4f8e476  str.w    r7, [r4, #0x6e4]
  0x08020548: 0227      movs     r7, #2
  0x0802054a: 84f8e876  strb.w   r7, [r4, #0x6e8]
  0x0802054e: 40f67467  movw     r7, #0xe74
  0x08020552: c1f26457  movt     r7, #0x1564 ; =0x15640E74
  0x08020556: c4f8e976  str.w    r7, [r4, #0x6e9]
  0x0802055a: a927      movs     r7, #0xa9
  0x0802055c: c0f21317  movt     r7, #0x113
  0x08020560: c4f8ed76  str.w    r7, [r4, #0x6ed]
  0x08020564: 4727      movs     r7, #0x47
  0x08020566: c0f20607  movt     r7, #6
  0x0802056a: c4f8f176  str.w    r7, [r4, #0x6f1]
  0x0802056e: 42f20c47  movw     r7, #0x240c
  0x08020572: c0f20107  movt     r7, #1 ; =0x0001240C
  0x08020576: 40f6c412  movw     r2, #0x9c4
  0x0802057a: c4f8f576  str.w    r7, [r4, #0x6f5]
  0x0802057e: 0027      movs     r7, #0
  0x08020580: c0f2c012  movt     r2, #0x1c0 ; =0x01C009C4
  0x08020584: 40f20816  movw     r6, #0x108
  0x08020588: c1f20f47  movt     r7, #0x140f
  0x0802058c: c4f80d26  str.w    r2, [r4, #0x60d]
  0x08020590: 40f6b602  movw     r2, #0x8b6
  0x08020594: c0f20016  movt     r6, #0x100 ; =0x01000108
  0x08020598: c4f8f976  str.w    r7, [r4, #0x6f9]
  0x0802059c: 42f61e07  movw     r7, #0x281e
  0x080205a0: a4f81126  strh.w   r2, [r4, #0x611]
  0x080205a4: 46f26442  movw     r2, #0x6464
  0x080205a8: c4f87166  str.w    r6, [r4, #0x671]
  0x080205ac: 4ff04066  mov.w    r6, #0xc000000
  0x080205b0: c3f63c47  movt     r7, #0x3c3c ; =0x3C3C281E
  0x080205b4: 4ff06433  mov.w    r3, #0x64646464
  0x080205b8: c4f86326  str.w    r2, [r4, #0x663]
  0x080205bc: c4f87566  str.w    r6, [r4, #0x675]
  0x080205c0: 40f20516  movw     r6, #0x105
  0x080205c4: a4f88126  strh.w   r2, [r4, #0x681]
  0x080205c8: 6422      movs     r2, #0x64
  0x080205ca: c4f8fd76  str.w    r7, [r4, #0x6fd]
  0x080205ce: 45f24607  movw     r7, #0x5046
  0x080205d2: c4f85336  str.w    r3, [r4, #0x653]
  0x080205d6: c4f85736  str.w    r3, [r4, #0x657]
  0x080205da: c4f85b36  str.w    r3, [r4, #0x65b]
  0x080205de: c4f85f36  str.w    r3, [r4, #0x65f]
  0x080205e2: c6f26446  movt     r6, #0x6464
  0x080205e6: c4f87d36  str.w    r3, [r4, #0x67d]
  0x080205ea: 84f88326  strb.w   r2, [r4, #0x683]
  0x080205ee: 0022      movs     r2, #0
  0x080205f0: c6f26447  movt     r7, #0x6464
  0x080205f4: c4f80537  str.w    r3, [r4, #0x705]
  0x080205f8: c4f80937  str.w    r3, [r4, #0x709]
  0x080205fc: 3023      movs     r3, #0x30
  0x080205fe: c4f87966  str.w    r6, [r4, #0x679]
  0x08020602: c4f88426  str.w    r2, [r4, #0x684]
  0x08020606: c4f89d16  str.w    r1, [r4, #0x69d]
  0x0802060a: c4f8b526  str.w    r2, [r4, #0x6b5]
  0x0802060e: c4f80177  str.w    r7, [r4, #0x701]
  0x08020612: c4f80d27  str.w    r2, [r4, #0x70d]
  0x08020616: 84f81127  strb.w   r2, [r4, #0x711]
  0x0802061a: 00bf      nop      
  0x0802061c: a718      adds     r7, r4, r2
  0x0802061e: 97f8d476  ldrb.w   r7, [r7, #0x6d4]
  0x08020622: 0132      adds     r2, #1
  0x08020624: 3e2a      cmp      r2, #0x3e
  0x08020626: 3b44      add      r3, r7
  0x08020628: f8d1      bne      #0x802061c
  0x0802062a: 84f81237  strb.w   r3, [r4, #0x712]
  0x0802062e: 0423      movs     r3, #4
  0x08020630: c4f83737  str.w    r3, [r4, #0x737]
  0x08020634: 0023      movs     r3, #0
  0x08020636: c8f20523  movt     r3, #0x8205
  0x0802063a: c4f84737  str.w    r3, [r4, #0x747]
  0x0802063e: 46f29643  movw     r3, #0x6496
  0x08020642: c0f26e53  movt     r3, #0x56e ; =0x056E6496
  0x08020646: 0022      movs     r2, #0
  0x08020648: c4f84b37  str.w    r3, [r4, #0x74b]
  0x0802064c: 0023      movs     r3, #0
  0x0802064e: c4f81327  str.w    r2, [r4, #0x713]
  0x08020652: c4f81727  str.w    r2, [r4, #0x717]
  0x08020656: c4f81b27  str.w    r2, [r4, #0x71b]
  0x0802065a: c4f81f27  str.w    r2, [r4, #0x71f]
  0x0802065e: c4f82327  str.w    r2, [r4, #0x723]
  0x08020662: c4f82727  str.w    r2, [r4, #0x727]
  0x08020666: c4f82b27  str.w    r2, [r4, #0x72b]
  0x0802066a: c4f82f27  str.w    r2, [r4, #0x72f]
  0x0802066e: c4f83327  str.w    r2, [r4, #0x733]
  0x08020672: c4f83b27  str.w    r2, [r4, #0x73b]
  0x08020676: c4f83f27  str.w    r2, [r4, #0x73f]
  0x0802067a: c4f84327  str.w    r2, [r4, #0x743]
  0x0802067e: a4f84f27  strh.w   r2, [r4, #0x74f]
  0x08020682: 84f85127  strb.w   r2, [r4, #0x751]
  0x08020686: 00bf      nop      
  0x08020688: a718      adds     r7, r4, r2
  0x0802068a: 97f81477  ldrb.w   r7, [r7, #0x714]
  0x0802068e: 0132      adds     r2, #1
  0x08020690: 3e2a      cmp      r2, #0x3e
  0x08020692: 3b44      add      r3, r7
  0x08020694: f8d1      bne      #0x8020688
  0x08020696: 0328      cmp      r0, #3
  0x08020698: 84f85237  strb.w   r3, [r4, #0x752]
  0x0802069c: 18bf      it       ne
  0x0802069e: bde8f081  popne.w  {r4, r5, r6, r7, r8, pc}
  0x080206a2: c4f87517  str.w    r1, [r4, #0x775]
  0x080206a6: 4ff47a01  mov.w    r1, #0xfa0000
  0x080206aa: c4f87917  str.w    r1, [r4, #0x779]
  0x080206ae: 40f2f411  movw     r1, #0x1f4
  0x080206b2: c0f23c01  movt     r1, #0x3c ; =0x003C01F4
  0x080206b6: c4f87d17  str.w    r1, [r4, #0x77d]
  0x080206ba: 4ff46171  mov.w    r1, #0x384
  0x080206be: a4f88117  strh.w   r1, [r4, #0x781]
  0x080206c2: 0121      movs     r1, #1
  0x080206c4: c0f23c01  movt     r1, #0x3c
  0x080206c8: c4f89317  str.w    r1, [r4, #0x793]
  0x080206cc: 3221      movs     r1, #0x32
  0x080206ce: c0f26401  movt     r1, #0x64
  0x080206d2: c4f89717  str.w    r1, [r4, #0x797]
  0x080206d6: 5521      movs     r1, #0x55
  0x080206d8: c0f26401  movt     r1, #0x64
  0x080206dc: c4f89b17  str.w    r1, [r4, #0x79b]
  0x080206e0: 6421      movs     r1, #0x64
  0x080206e2: c0f28201  movt     r1, #0x82
  0x080206e6: c4f89f17  str.w    r1, [r4, #0x79f]
  0x080206ea: 0021      movs     r1, #0
  0x080206ec: 40f20010  movw     r0, #0x100
  0x080206f0: cff6ff71  movt     r1, #0xffff
  0x080206f4: c0f20100  movt     r0, #1 ; =0x00010100
  0x080206f8: c4f8a317  str.w    r1, [r4, #0x7a3]
  0x080206fc: 4ff42011  mov.w    r1, #0x280000
  0x08020700: c4f80906  str.w    r0, [r4, #0x609]
  0x08020704: 40f2f410  movw     r0, #0x1f4
  0x08020708: c4f8ab17  str.w    r1, [r4, #0x7ab]
  0x0802070c: 4ff49671  mov.w    r1, #0x12c
  0x08020710: c0f60000  movt     r0, #0x800 ; =0x080001F4
  0x08020714: c4f8b717  str.w    r1, [r4, #0x7b7]
  0x08020718: 0a22      movs     r2, #0xa
  0x0802071a: c4f8d717  str.w    r1, [r4, #0x7d7]
  0x0802071e: 4021      movs     r1, #0x40
  0x08020720: c4f85707  str.w    r0, [r4, #0x757]
  0x08020724: c820      movs     r0, #0xc8
  0x08020726: c0f20502  movt     r2, #5
  0x0802072a: c0f26001  movt     r1, #0x60
  0x0802072e: cff20000  movt     r0, #0xf000
  0x08020732: c4f8bb27  str.w    r2, [r4, #0x7bb]
  0x08020736: 4ff4c802  mov.w    r2, #0x640000
  0x0802073a: c4f8db17  str.w    r1, [r4, #0x7db]
  0x0802073e: 4ff47a71  mov.w    r1, #0x3e8
  0x08020742: c4f85b07  str.w    r0, [r4, #0x75b]
  0x08020746: 4ff48050  mov.w    r0, #0x1000
  0x0802074a: c4f8bf27  str.w    r2, [r4, #0x7bf]
  0x0802074e: 0a22      movs     r2, #0xa
  0x08020750: c4f8df17  str.w    r1, [r4, #0x7df]
  0x08020754: 0121      movs     r1, #1
  0x08020756: a4f85f07  strh.w   r0, [r4, #0x75f]
  0x0802075a: 4ff00210  mov.w    r0, #0x20002
  0x0802075e: c0f2ee22  movt     r2, #0x2ee
  0x08020762: c1f64c51  movt     r1, #0x1d4c
  0x08020766: c4f86907  str.w    r0, [r4, #0x769]
  0x0802076a: 6420      movs     r0, #0x64
  0x0802076c: c4f8c327  str.w    r2, [r4, #0x7c3]
  0x08020770: 40f23432  movw     r2, #0x334
  0x08020774: c4f8e317  str.w    r1, [r4, #0x7e3]
  0x08020778: 40f2b041  movw     r1, #0x4b0
  0x0802077c: c4f87107  str.w    r0, [r4, #0x771]
  0x08020780: c0f68042  movt     r2, #0xc80 ; =0x0C800334
  0x08020784: c0f20201  movt     r1, #2 ; =0x000204B0
  0x08020788: c4f8eb07  str.w    r0, [r4, #0x7eb]
  0x0802078c: 40f65a20  movw     r0, #0xa5a
  0x08020790: c4f8c727  str.w    r2, [r4, #0x7c7]
  0x08020794: 0a22      movs     r2, #0xa
  0x08020796: c4f8e717  str.w    r1, [r4, #0x7e7]
  0x0802079a: c0f65a20  movt     r0, #0xa5a ; =0x0A5A0A5A
  0x0802079e: c821      movs     r1, #0xc8
  0x080207a0: c0f21902  movt     r2, #0x19
  0x080207a4: c4f8ef07  str.w    r0, [r4, #0x7ef]
  0x080207a8: 40f20040  movw     r0, #0x400
  0x080207ac: c0f29601  movt     r1, #0x96
  0x080207b0: c4f8cb27  str.w    r2, [r4, #0x7cb]
  0x080207b4: fa22      movs     r2, #0xfa
  0x080207b6: c0f21000  movt     r0, #0x10 ; =0x00100400
  0x080207ba: c4f8fb17  str.w    r1, [r4, #0x7fb]
  0x080207be: 4ff44801  mov.w    r1, #0xc80000
  0x080207c2: c0f21402  movt     r2, #0x14
  0x080207c6: c4f8f307  str.w    r0, [r4, #0x7f3]
  0x080207ca: 40f20010  movw     r0, #0x100
  0x080207ce: c4f8ff17  str.w    r1, [r4, #0x7ff]
  0x080207d2: 3221      movs     r1, #0x32
  0x080207d4: c4f8cf27  str.w    r2, [r4, #0x7cf]
  0x080207d8: 6422      movs     r2, #0x64
  0x080207da: c0f25000  movt     r0, #0x50 ; =0x00500100
  0x080207de: c0f20a01  movt     r1, #0xa
  0x080207e2: 4ff00a17  mov.w    r7, #0xa000a
  0x080207e6: 0025      movs     r5, #0
  0x080207e8: 4ff4fa78  mov.w    r8, #0x1f4
  0x080207ec: c0f2c802  movt     r2, #0xc8
  0x080207f0: c4f8f707  str.w    r0, [r4, #0x7f7]
  0x080207f4: 4ff48036  mov.w    r6, #0x10000
  0x080207f8: c4f80b18  str.w    r1, [r4, #0x80b]
  0x080207fc: c4f80f08  str.w    r0, [r4, #0x80f]
  0x08020800: 04f61300  addw     r0, r4, #0x813
  0x08020804: 1a21      movs     r1, #0x1a
  0x08020806: c4f85377  str.w    r7, [r4, #0x753]
  0x0802080a: c4f86557  str.w    r5, [r4, #0x765]
  0x0802080e: c4f86157  str.w    r5, [r4, #0x761]
  0x08020812: c4f86d57  str.w    r5, [r4, #0x76d]
  0x08020816: c4f88f57  str.w    r5, [r4, #0x78f]
  0x0802081a: c4f88b57  str.w    r5, [r4, #0x78b]
  0x0802081e: c4f88757  str.w    r5, [r4, #0x787]
  0x08020822: c4f88357  str.w    r5, [r4, #0x783]
  0x08020826: c4f8a757  str.w    r5, [r4, #0x7a7]
  0x0802082a: c4f8af87  str.w    r8, [r4, #0x7af]
  0x0802082e: c4f8b357  str.w    r5, [r4, #0x7b3]
  0x08020832: c4f8d327  str.w    r2, [r4, #0x7d3]
  0x08020836: c4f80368  str.w    r6, [r4, #0x803]
  0x0802083a: c4f80758  str.w    r5, [r4, #0x807]
  0x0802083e: eaf74af9  bl       #0x800aad6 ; __aeabi_memclr
  0x08020842: 0a20      movs     r0, #0xa
  0x08020844: c0f21e00  movt     r0, #0x1e
  0x08020848: c4f82d08  str.w    r0, [r4, #0x82d]
  0x0802084c: 1420      movs     r0, #0x14
  0x0802084e: c0f20600  movt     r0, #6
  0x08020852: c4f83108  str.w    r0, [r4, #0x831]
  0x08020856: 6420      movs     r0, #0x64
  0x08020858: c0f20500  movt     r0, #5
  0x0802085c: c4f83508  str.w    r0, [r4, #0x835]
  0x08020860: 1920      movs     r0, #0x19
  0x08020862: a4f83908  strh.w   r0, [r4, #0x839]
  0x08020866: 4ff07a70  mov.w    r0, #0x3e80000
  0x0802086a: c4f84308  str.w    r0, [r4, #0x843]
  0x0802086e: 40f25230  movw     r0, #0x352
  0x08020872: c0f20100  movt     r0, #1 ; =0x00010352
  0x08020876: c4f84f08  str.w    r0, [r4, #0x84f]
  0x0802087a: 0120      movs     r0, #1
  0x0802087c: c0f29010  movt     r0, #0x190
  0x08020880: c4f85308  str.w    r0, [r4, #0x853]
  0x08020884: 4ff41670  mov.w    r0, #0x258
  0x08020888: a4f85708  strh.w   r0, [r4, #0x857]
  0x0802088c: 04f65900  addw     r0, r4, #0x859
  0x08020890: 2e21      movs     r1, #0x2e
  0x08020892: c4f83b58  str.w    r5, [r4, #0x83b]
  0x08020896: c4f83f58  str.w    r5, [r4, #0x83f]
  0x0802089a: c4f84b58  str.w    r5, [r4, #0x84b]
  0x0802089e: c4f84758  str.w    r5, [r4, #0x847]
  0x080208a2: eaf718f9  bl       #0x800aad6 ; __aeabi_memclr
  0x080208a6: 40f24060  movw     r0, #0x640
  0x080208aa: c1f63800  movt     r0, #0x1838 ; =0x18380640
  0x080208ae: c4f88708  str.w    r0, [r4, #0x887]
  0x080208b2: 0020      movs     r0, #0
  0x080208b4: c1f62110  movt     r0, #0x1921
  0x080208b8: c4f89b08  str.w    r0, [r4, #0x89b]
  0x080208bc: 0c20      movs     r0, #0xc
  0x080208be: c1f62110  movt     r0, #0x1921
  0x080208c2: c4f89f08  str.w    r0, [r4, #0x89f]
  0x080208c6: 0c20      movs     r0, #0xc
  0x080208c8: c4f8a308  str.w    r0, [r4, #0x8a3]
  0x080208cc: 4ff00110  mov.w    r0, #0x10001
  0x080208d0: c4f8a708  str.w    r0, [r4, #0x8a7]
  0x080208d4: c4f8ab08  str.w    r0, [r4, #0x8ab]
  0x080208d8: c4f8d308  str.w    r0, [r4, #0x8d3]
  0x080208dc: a320      movs     r0, #0xa3
  0x080208de: c4f8db08  str.w    r0, [r4, #0x8db]
  0x080208e2: 4ff45220  mov.w    r0, #0xd2000
  0x080208e6: c4f8df08  str.w    r0, [r4, #0x8df]
  0x080208ea: 4ff40010  mov.w    r0, #0x200000
  0x080208ee: c4f8e708  str.w    r0, [r4, #0x8e7]
  0x080208f2: 0520      movs     r0, #5
  0x080208f4: c0f2c800  movt     r0, #0xc8
  0x080208f8: c4f8eb08  str.w    r0, [r4, #0x8eb]
  0x080208fc: 9620      movs     r0, #0x96
  0x080208fe: c0f24b00  movt     r0, #0x4b
  0x08020902: c4f8ef08  str.w    r0, [r4, #0x8ef]
  0x08020906: 40f63120  movw     r0, #0xa31
  0x0802090a: c0f24400  movt     r0, #0x44 ; =0x00440A31
  0x0802090e: c4f8f308  str.w    r0, [r4, #0x8f3]
  0x08020912: 40f23330  movw     r0, #0x333
  0x08020916: c1f29600  movt     r0, #0x1096 ; =0x10960333
  0x0802091a: c4f8f708  str.w    r0, [r4, #0x8f7]
  0x0802091e: 4420      movs     r0, #0x44
  0x08020920: c0f23330  movt     r0, #0x333
  0x08020924: c4f8fb08  str.w    r0, [r4, #0x8fb]
  0x08020928: 0120      movs     r0, #1
  0x0802092a: c2f6b860  movt     r0, #0x2eb8
  0x0802092e: c4f80309  str.w    r0, [r4, #0x903]
  0x08020932: 42f61460  movw     r0, #0x2e14
  0x08020936: 0021      movs     r1, #0
  0x08020938: c0f20100  movt     r0, #1 ; =0x00012E14
  0x0802093c: c1f26341  movt     r1, #0x1463
  0x08020940: c4f80709  str.w    r0, [r4, #0x907]
  0x08020944: 4ff4f010  mov.w    r0, #0x1e0000
  0x08020948: c4f8af18  str.w    r1, [r4, #0x8af]
  0x0802094c: 8921      movs     r1, #0x89
  0x0802094e: c4f81109  str.w    r0, [r4, #0x911]
  0x08020952: 1e20      movs     r0, #0x1e
  0x08020954: c4f8b318  str.w    r1, [r4, #0x8b3]
  0x08020958: 48f20001  movw     r1, #0x8000
  0x0802095c: c0f2c800  movt     r0, #0xc8
  0x08020960: c2f22c11  movt     r1, #0x212c ; =0x212C8000
  0x08020964: c4f81509  str.w    r0, [r4, #0x915]
  0x08020968: 40f6b830  movw     r0, #0xbb8
  0x0802096c: c4f8b718  str.w    r1, [r4, #0x8b7]
  0x08020970: 8921      movs     r1, #0x89
  0x08020972: c4f81909  str.w    r0, [r4, #0x919]
  0x08020976: 40f65c70  movw     r0, #0xf5c
  0x0802097a: c0f2ed11  movt     r1, #0x1ed
  0x0802097e: c0f63120  movt     r0, #0xa31 ; =0x0A310F5C
  0x08020982: c4f8bb18  str.w    r1, [r4, #0x8bb]
  0x08020986: 47f6ff71  movw     r1, #0x7fff
  0x0802098a: c4f82109  str.w    r0, [r4, #0x921]
  0x0802098e: 4420      movs     r0, #0x44
  0x08020990: c4f8bf18  str.w    r1, [r4, #0x8bf]
  0x08020994: 4ff00051  mov.w    r1, #0x20000000
  0x08020998: c0f21e00  movt     r0, #0x1e
  0x0802099c: c4f8c318  str.w    r1, [r4, #0x8c3]
  0x080209a0: 4ff40051  mov.w    r1, #0x2000
  0x080209a4: c4f82509  str.w    r0, [r4, #0x925]
  0x080209a8: 40f21850  movw     r0, #0x518
  0x080209ac: c4f8c718  str.w    r1, [r4, #0x8c7]
  0x080209b0: 0021      movs     r1, #0
  0x080209b2: c0f22200  movt     r0, #0x22 ; =0x00220518
  0x080209b6: c3f67051  movt     r1, #0x3d70
  0x080209ba: c4f82909  str.w    r0, [r4, #0x929]
  0x080209be: 41f21b40  movw     r0, #0x141b
  0x080209c2: c4f8cb18  str.w    r1, [r4, #0x8cb]
  0x080209c6: 4ff00221  mov.w    r1, #0x2000200
  0x080209ca: c0f20c00  movt     r0, #0xc ; =0x000C141B
  0x080209ce: c4f8cf18  str.w    r1, [r4, #0x8cf]
  0x080209d2: c4f83b09  str.w    r0, [r4, #0x93b]
  0x080209d6: c4f83f09  str.w    r0, [r4, #0x93f]
  0x080209da: c4f84309  str.w    r0, [r4, #0x943]
  0x080209de: 04f64710  addw     r0, r4, #0x947
  0x080209e2: 4c21      movs     r1, #0x4c
  0x080209e4: c4f88f58  str.w    r5, [r4, #0x88f]
  0x080209e8: c4f88b58  str.w    r5, [r4, #0x88b]
  0x080209ec: c4f89378  str.w    r7, [r4, #0x893]
  0x080209f0: c4f89778  str.w    r7, [r4, #0x897]
  0x080209f4: c4f8d758  str.w    r5, [r4, #0x8d7]
  0x080209f8: c4f8e358  str.w    r5, [r4, #0x8e3]
  0x080209fc: c4f8ff58  str.w    r5, [r4, #0x8ff]
  0x08020a00: c4f81d69  str.w    r6, [r4, #0x91d]
  0x08020a04: a4f82d89  strh.w   r8, [r4, #0x92d]
  0x08020a08: c4f83759  str.w    r5, [r4, #0x937]
  0x08020a0c: c4f83359  str.w    r5, [r4, #0x933]
  0x08020a10: c4f82f59  str.w    r5, [r4, #0x92f]
  0x08020a14: eaf75ff8  bl       #0x800aad6 ; __aeabi_memclr
  0x08020a18: 0f20      movs     r0, #0xf
  0x08020a1a: 4ff43022  mov.w    r2, #0xb0000
  0x08020a1e: c0f29010  movt     r0, #0x190
  0x08020a22: c4f8e329  str.w    r2, [r4, #0x9e3]
  0x08020a26: 8722      movs     r2, #0x87
  0x08020a28: c4f89309  str.w    r0, [r4, #0x993]
  0x08020a2c: a520      movs     r0, #0xa5
  0x08020a2e: c0f2a902  movt     r2, #0xa9
  0x08020a32: c0f20a00  movt     r0, #0xa
  0x08020a36: c4f8eb29  str.w    r2, [r4, #0x9eb]
  0x08020a3a: aa22      movs     r2, #0xaa
  0x08020a3c: c4f89709  str.w    r0, [r4, #0x997]
  0x08020a40: 0120      movs     r0, #1
  0x08020a42: c0f2dc02  movt     r2, #0xdc
  0x08020a46: c0f20a00  movt     r0, #0xa
  0x08020a4a: c4f8ef29  str.w    r2, [r4, #0x9ef]
  0x08020a4e: e622      movs     r2, #0xe6
  0x08020a50: c4f89b09  str.w    r0, [r4, #0x99b]
  0x08020a54: 0e20      movs     r0, #0xe
  0x08020a56: c0f22212  movt     r2, #0x122
  0x08020a5a: c0f21900  movt     r0, #0x19
  0x08020a5e: c4f8f329  str.w    r2, [r4, #0x9f3]
  0x08020a62: 40f23612  movw     r2, #0x136
  0x08020a66: c4f89f09  str.w    r0, [r4, #0x99f]
  0x08020a6a: 6420      movs     r0, #0x64
  0x08020a6c: c0f2a502  movt     r2, #0xa5 ; =0x00A50136
  0x08020a70: c0f20a00  movt     r0, #0xa
  0x08020a74: c4f8f729  str.w    r2, [r4, #0x9f7]
  0x08020a78: 1922      movs     r2, #0x19
  0x08020a7a: c4f8a309  str.w    r0, [r4, #0x9a3]
  0x08020a7e: 1e20      movs     r0, #0x1e
  0x08020a80: 0421      movs     r1, #4
  0x08020a82: c0f21402  movt     r2, #0x14
  0x08020a86: c0f27f30  movt     r0, #0x37f
  0x08020a8a: c0f20601  movt     r1, #6
  0x08020a8e: c4f8fb29  str.w    r2, [r4, #0x9fb]
  0x08020a92: 0122      movs     r2, #1
  0x08020a94: c4f8a709  str.w    r0, [r4, #0x9a7]
  0x08020a98: 6d20      movs     r0, #0x6d
  0x08020a9a: c4f8d319  str.w    r1, [r4, #0x9d3]
  0x08020a9e: c0f21202  movt     r2, #0x12
  0x08020aa2: c4f8671a  str.w    r1, [r4, #0xa67]
  0x08020aa6: 2f21      movs     r1, #0x2f
  0x08020aa8: c0f21400  movt     r0, #0x14
  0x08020aac: c4f8ff29  str.w    r2, [r4, #0x9ff]
  0x08020ab0: 0f22      movs     r2, #0xf
  0x08020ab2: c0f6b831  movt     r1, #0xbb8
  0x08020ab6: c4f8ab09  str.w    r0, [r4, #0x9ab]
  0x08020aba: 0020      movs     r0, #0
  0x08020abc: c0f20902  movt     r2, #9
  0x08020ac0: c4f86b1a  str.w    r1, [r4, #0xa6b]
  0x08020ac4: 2821      movs     r1, #0x28
  0x08020ac6: c1f61230  movt     r0, #0x1b12
  0x08020aca: c4f8032a  str.w    r2, [r4, #0xa03]
  0x08020ace: 3222      movs     r2, #0x32
  0x08020ad0: c0f26c11  movt     r1, #0x16c
  0x08020ad4: c4f8af09  str.w    r0, [r4, #0x9af]
  0x08020ad8: 40f28f20  movw     r0, #0x28f
  0x08020adc: c0f20f02  movt     r2, #0xf
  0x08020ae0: c4f86f1a  str.w    r1, [r4, #0xa6f]
  0x08020ae4: 0221      movs     r1, #2
  0x08020ae6: c0f20900  movt     r0, #9 ; =0x0009028F
  0x08020aea: c4f8072a  str.w    r2, [r4, #0xa07]
  0x08020aee: 4ff4a012  mov.w    r2, #0x140000
  0x08020af2: c4f87d1a  str.w    r1, [r4, #0xa7d]
  0x08020af6: 0321      movs     r1, #3
  0x08020af8: c4f8b309  str.w    r0, [r4, #0x9b3]
  0x08020afc: 41f61230  movw     r0, #0x1b12
  0x08020b00: c4f80f2a  str.w    r2, [r4, #0xa0f]
  0x08020b04: 0222      movs     r2, #2
  0x08020b06: c0f20201  movt     r1, #2
  0x08020b0a: c0f23930  movt     r0, #0x339 ; =0x03391B12
  0x08020b0e: c0f20702  movt     r2, #7
  0x08020b12: c4f8851a  str.w    r1, [r4, #0xa85]
  0x08020b16: 41f23331  movw     r1, #0x1333
  0x08020b1a: c4f8b709  str.w    r0, [r4, #0x9b7]
  0x08020b1e: 40f24a10  movw     r0, #0x14a
  0x08020b22: c4f8132a  str.w    r2, [r4, #0xa13]
  0x08020b26: 0222      movs     r2, #2
  0x08020b28: c0f20c01  movt     r1, #0xc ; =0x000C1333
  0x08020b2c: c0f29420  movt     r0, #0x294 ; =0x0294014A
  0x08020b30: c0f20502  movt     r2, #5
  0x08020b34: c4f8891a  str.w    r1, [r4, #0xa89]
  0x08020b38: c821      movs     r1, #0xc8
  0x08020b3a: c4f8bb09  str.w    r0, [r4, #0x9bb]
  0x08020b3e: 40f2f210  movw     r0, #0x1f2
  0x08020b42: c4f8172a  str.w    r2, [r4, #0xa17]
  0x08020b46: 1022      movs     r2, #0x10
  0x08020b48: c4f88d1a  str.w    r1, [r4, #0xa8d]
  0x08020b4c: 4ff0fa71  mov.w    r1, #0x1f40000
  0x08020b50: c0f6e440  movt     r0, #0xce4 ; =0x0CE401F2
  0x08020b54: c4f81b2a  str.w    r2, [r4, #0xa1b]
  0x08020b58: 0122      movs     r2, #1
  0x08020b5a: c4f8911a  str.w    r1, [r4, #0xa91]
  0x08020b5e: 40f2bc21  movw     r1, #0x2bc
  0x08020b62: c4f8bf09  str.w    r0, [r4, #0x9bf]
  0x08020b66: 40f2dd70  movw     r0, #0x7dd
  0x08020b6a: c0f22c12  movt     r2, #0x12c
  0x08020b6e: c0f25231  movt     r1, #0x352 ; =0x035202BC
  0x08020b72: c0f26c70  movt     r0, #0x76c ; =0x076C07DD
  0x08020b76: c4f82d2a  str.w    r2, [r4, #0xa2d]
  0x08020b7a: fa22      movs     r2, #0xfa
  0x08020b7c: c4f8951a  str.w    r1, [r4, #0xa95]
  0x08020b80: 43f68061  movw     r1, #0x3e80
  0x08020b84: c4f8c309  str.w    r0, [r4, #0x9c3]
  0x08020b88: 40f2bc20  movw     r0, #0x2bc
  0x08020b8c: a4f8312a  strh.w   r2, [r4, #0xa31]
  0x08020b90: 4222      movs     r2, #0x42
  0x08020b92: c2f6e061  movt     r1, #0x2ee0 ; =0x2EE03E80
  0x08020b96: c0f20100  movt     r0, #1 ; =0x000102BC
  0x08020b9a: c0f26402  movt     r2, #0x64
  0x08020b9e: c4f8991a  str.w    r1, [r4, #0xa99]
  0x08020ba2: 4ff4fa51  mov.w    r1, #0x1f40
  0x08020ba6: c4f8c709  str.w    r0, [r4, #0x9c7]
  0x08020baa: 7820      movs     r0, #0x78
  0x08020bac: c4f8432a  str.w    r2, [r4, #0xa43]
  0x08020bb0: 4ff0c872  mov.w    r2, #0x1900000
  0x08020bb4: c4f89d1a  str.w    r1, [r4, #0xa9d]
  0x08020bb8: 40f2f411  movw     r1, #0x1f4
  0x08020bbc: c0f23c00  movt     r0, #0x3c
  0x08020bc0: c4f8472a  str.w    r2, [r4, #0xa47]
  0x08020bc4: 0322      movs     r2, #3
  0x08020bc6: c0f2c801  movt     r1, #0xc8 ; =0x00C801F4
  0x08020bca: c4f8cf09  str.w    r0, [r4, #0x9cf]
  0x08020bce: 0220      movs     r0, #2
  0x08020bd0: c0f21e02  movt     r2, #0x1e
  0x08020bd4: c4f8a51a  str.w    r1, [r4, #0xaa5]
  0x08020bd8: 0121      movs     r1, #1
  0x08020bda: c0f20300  movt     r0, #3
  0x08020bde: c4f84b2a  str.w    r2, [r4, #0xa4b]
  0x08020be2: 4022      movs     r2, #0x40
  0x08020be4: c0f20301  movt     r1, #3
  0x08020be8: c4f8d709  str.w    r0, [r4, #0x9d7]
  0x08020bec: 0120      movs     r0, #1
  0x08020bee: c0f6dc72  movt     r2, #0xfdc
  0x08020bf2: c4f8ad1a  str.w    r1, [r4, #0xaad]
  0x08020bf6: 4ff00311  mov.w    r1, #0x30003
  0x08020bfa: c0f20500  movt     r0, #5
  0x08020bfe: c4f8532a  str.w    r2, [r4, #0xa53]
  0x08020c02: 4ff40002  mov.w    r2, #0x800000
  0x08020c06: c4f8b11a  str.w    r1, [r4, #0xab1]
  0x08020c0a: 0321      movs     r1, #3
  0x08020c0c: c4f8db09  str.w    r0, [r4, #0x9db]
  0x08020c10: 0120      movs     r0, #1
  0x08020c12: c4f8572a  str.w    r2, [r4, #0xa57]
  0x08020c16: 40f6dc72  movw     r2, #0xfdc
  0x08020c1a: c0f22711  movt     r1, #0x127
  0x08020c1e: c4f8df09  str.w    r0, [r4, #0x9df]
  0x08020c22: a4f81f0a  strh.w   r0, [r4, #0xa1f]
  0x08020c26: c4f85b2a  str.w    r2, [r4, #0xa5b]
  0x08020c2a: 40f20542  movw     r2, #0x405
  0x08020c2e: c4f8c31a  str.w    r1, [r4, #0xac3]
  0x08020c32: b421      movs     r1, #0xb4
  0x08020c34: c4f8d70a  str.w    r0, [r4, #0xad7]
  0x08020c38: 0120      movs     r0, #1
  0x08020c3a: c0f20a02  movt     r2, #0xa ; =0x000A0405
  0x08020c3e: a4f8c71a  strh.w   r1, [r4, #0xac7]
  0x08020c42: 4ff4a671  mov.w    r1, #0x14c
  0x08020c46: c0f21900  movt     r0, #0x19
  0x08020c4a: c4f85f2a  str.w    r2, [r4, #0xa5f]
  0x08020c4e: 4ff48022  mov.w    r2, #0x40000
  0x08020c52: c4f8d31a  str.w    r1, [r4, #0xad3]
  0x08020c56: c4f8db0a  str.w    r0, [r4, #0xadb]
  0x08020c5a: 04f6df20  addw     r0, r4, #0xadf
  0x08020c5e: 3421      movs     r1, #0x34
  0x08020c60: c4f8cb69  str.w    r6, [r4, #0x9cb]
  0x08020c64: c4f8e759  str.w    r5, [r4, #0x9e7]
  0x08020c68: c4f80b5a  str.w    r5, [r4, #0xa0b]
  0x08020c6c: c4f8295a  str.w    r5, [r4, #0xa29]
  0x08020c70: c4f8255a  str.w    r5, [r4, #0xa25]
  0x08020c74: c4f8215a  str.w    r5, [r4, #0xa21]
  0x08020c78: c4f8335a  str.w    r5, [r4, #0xa33]
  0x08020c7c: c4f8375a  str.w    r5, [r4, #0xa37]
  0x08020c80: c4f83b5a  str.w    r5, [r4, #0xa3b]
  0x08020c84: c4f83f5a  str.w    r5, [r4, #0xa3f]
  0x08020c88: c4f84f5a  str.w    r5, [r4, #0xa4f]
  0x08020c8c: c4f8632a  str.w    r2, [r4, #0xa63]
  0x08020c90: a4f87b5a  strh.w   r5, [r4, #0xa7b]
  0x08020c94: c4f8775a  str.w    r5, [r4, #0xa77]
  0x08020c98: c4f8735a  str.w    r5, [r4, #0xa73]
  0x08020c9c: c4f8816a  str.w    r6, [r4, #0xa81]
  0x08020ca0: c4f8a15a  str.w    r5, [r4, #0xaa1]
  0x08020ca4: c4f8a95a  str.w    r5, [r4, #0xaa9]
  0x08020ca8: a4f8c15a  strh.w   r5, [r4, #0xac1]
  0x08020cac: c4f8bd5a  str.w    r5, [r4, #0xabd]
  0x08020cb0: c4f8b95a  str.w    r5, [r4, #0xab9]
  0x08020cb4: c4f8b55a  str.w    r5, [r4, #0xab5]
  0x08020cb8: a4f8d15a  strh.w   r5, [r4, #0xad1]
  0x08020cbc: c4f8cd5a  str.w    r5, [r4, #0xacd]
  0x08020cc0: c4f8c95a  str.w    r5, [r4, #0xac9]
  0x08020cc4: e9f707ff  bl       #0x800aad6 ; __aeabi_memclr
  0x08020cc8: bde8f081  pop.w    {r4, r5, r6, r7, r8, pc}

; ===========================================================================
; Function: profile0_default_writer @ 0x08020CCC (size=2202 bytes, subsystem=flash_crc)
; Note:     MISFILED: writes factory defaults to profile0 RAM 0x2000417B [high]
; Callers:  model_dispatch_tick_1ms, flash_param_service_state_machine, profile0_default_variant3_thunk
; Callees:  __aeabi_memclr
profile0_default_writer:
  0x08020ccc: f0b5      push     {r4, r5, r6, r7, lr}
  0x08020cce: 81b0      sub      sp, #4
  0x08020cd0: 44f28404  movw     r4, #0x4084
  0x08020cd4: 1e21      movs     r1, #0x1e
  0x08020cd6: 0328      cmp      r0, #3
  0x08020cd8: c2f20004  movt     r4, #0x2000 ; =0x20004084 (g_param_store)
  0x08020cdc: c0f23c01  movt     r1, #0x3c
  0x08020ce0: 05d0      beq      #0x8020cee
  0x08020ce2: 0228      cmp      r0, #2
  0x08020ce4: 00f02c81  beq.w    #0x8020f40
  0x08020ce8: 0128      cmp      r0, #1
  0x08020cea: 40f03a84  bne.w    #0x8021562
  0x08020cee: 40f6c417  movw     r7, #0x9c4
  0x08020cf2: a4f85971  strh.w   r7, [r4, #0x159]
  0x08020cf6: 4ff00837  mov.w    r7, #0x8080808
  0x08020cfa: c4f85b71  str.w    r7, [r4, #0x15b]
  0x08020cfe: c4f85f71  str.w    r7, [r4, #0x15f]
  0x08020d02: c4f87a71  str.w    r7, [r4, #0x17a]
  0x08020d06: c4f87e71  str.w    r7, [r4, #0x17e]
  0x08020d0a: 0827      movs     r7, #8
  0x08020d0c: c3f20027  movt     r7, #0x3200 ; =0x320009C4
  0x08020d10: c4f88271  str.w    r7, [r4, #0x182]
  0x08020d14: 40f20447  movw     r7, #0x404
  0x08020d18: c0f20557  movt     r7, #0x505 ; =0x05050404
  0x08020d1c: c4f88671  str.w    r7, [r4, #0x186]
  0x08020d20: 40f20667  movw     r7, #0x606
  0x08020d24: c0f60707  movt     r7, #0x807 ; =0x08070606
  0x08020d28: c4f88a71  str.w    r7, [r4, #0x18a]
  0x08020d2c: 0827      movs     r7, #8
  0x08020d2e: 84f88e71  strb.w   r7, [r4, #0x18e]
  0x08020d32: 6427      movs     r7, #0x64
  0x08020d34: c0f28c07  movt     r7, #0x8c
  0x08020d38: c4f89371  str.w    r7, [r4, #0x193]
  0x08020d3c: aa27      movs     r7, #0xaa
  0x08020d3e: c0f2c807  movt     r7, #0xc8
  0x08020d42: c4f89771  str.w    r7, [r4, #0x197]
  0x08020d46: f027      movs     r7, #0xf0
  0x08020d48: c0f25417  movt     r7, #0x154
  0x08020d4c: c4f89b71  str.w    r7, [r4, #0x19b]
  0x08020d50: 40f25417  movw     r7, #0x154
  0x08020d54: c0f2f417  movt     r7, #0x1f4 ; =0x01F40154
  0x08020d58: c4f89f71  str.w    r7, [r4, #0x19f]
  0x08020d5c: 41f23247  movw     r7, #0x1432
  0x08020d60: c4f8a371  str.w    r7, [r4, #0x1a3]
  0x08020d64: 4ff08067  mov.w    r7, #0x4000000
  0x08020d68: c4f8ab71  str.w    r7, [r4, #0x1ab]
  0x08020d6c: 4ff00f37  mov.w    r7, #0xf0f0f0f
  0x08020d70: c4f8af71  str.w    r7, [r4, #0x1af]
  0x08020d74: 40f60f27  movw     r7, #0xa0f
  0x08020d78: c0f60a07  movt     r7, #0x80a ; =0x080A0A0F
  0x08020d7c: c4f8b371  str.w    r7, [r4, #0x1b3]
  0x08020d80: 0627      movs     r7, #6
  0x08020d82: 84f8b771  strb.w   r7, [r4, #0x1b7]
  0x08020d86: 0227      movs     r7, #2
  0x08020d88: c0f20157  movt     r7, #0x501
  0x08020d8c: c4f8b871  str.w    r7, [r4, #0x1b8]
  0x08020d90: 40f2f417  movw     r7, #0x1f4
  0x08020d94: c0f66017  movt     r7, #0x960 ; =0x096001F4
  0x08020d98: c4f8bc71  str.w    r7, [r4, #0x1bc]
  0x08020d9c: 40f66017  movw     r7, #0x960
  0x08020da0: c0f66017  movt     r7, #0x960 ; =0x09600960
  0x08020da4: c4f8c071  str.w    r7, [r4, #0x1c0]
  0x08020da8: 43f20007  movw     r7, #0x3000
  0x08020dac: c3f60e47  movt     r7, #0x3c0e ; =0x3C0E3000
  0x08020db0: c4f8c471  str.w    r7, [r4, #0x1c4]
  0x08020db4: 4af22807  movw     r7, #0xa028
  0x08020db8: cbf2b037  movt     r7, #0xb3b0 ; =0xB3B0A028
  0x08020dbc: c4f8c871  str.w    r7, [r4, #0x1c8]
  0x08020dc0: 43f69827  movw     r7, #0x3a98
  0x08020dc4: a4f8cc71  strh.w   r7, [r4, #0x1cc]
  0x08020dc8: 41f60517  movw     r7, #0x1905
  0x08020dcc: c0f20507  movt     r7, #5 ; =0x00051905
  0x08020dd0: c4f8ce71  str.w    r7, [r4, #0x1ce]
  0x08020dd4: 4ff01277  mov.w    r7, #0x2480000
  0x08020dd8: c4f8d271  str.w    r7, [r4, #0x1d2]
  0x08020ddc: 40f20017  movw     r7, #0x100
  0x08020de0: c2f60527  movt     r7, #0x2a05 ; =0x2A050100
  0x08020de4: c4f8d671  str.w    r7, [r4, #0x1d6]
  0x08020de8: 0227      movs     r7, #2
  0x08020dea: 84f8da71  strb.w   r7, [r4, #0x1da]
  0x08020dee: 40f67467  movw     r7, #0xe74
  0x08020df2: c1f26457  movt     r7, #0x1564 ; =0x15640E74
  0x08020df6: c4f8db71  str.w    r7, [r4, #0x1db]
  0x08020dfa: a927      movs     r7, #0xa9
  0x08020dfc: c0f21317  movt     r7, #0x113
  0x08020e00: c4f8df71  str.w    r7, [r4, #0x1df]
  0x08020e04: 4727      movs     r7, #0x47
  0x08020e06: c0f20607  movt     r7, #6
  0x08020e0a: c4f8e371  str.w    r7, [r4, #0x1e3]
  0x08020e0e: 42f20c47  movw     r7, #0x240c
  0x08020e12: c0f20107  movt     r7, #1 ; =0x0001240C
  0x08020e16: 40f6c412  movw     r2, #0x9c4
  0x08020e1a: c4f8e771  str.w    r7, [r4, #0x1e7]
  0x08020e1e: 0027      movs     r7, #0
  0x08020e20: c0f2c012  movt     r2, #0x1c0 ; =0x01C009C4
  0x08020e24: 40f20816  movw     r6, #0x108
  0x08020e28: c1f20f47  movt     r7, #0x140f
  0x08020e2c: c4f8ff20  str.w    r2, [r4, #0xff]
  0x08020e30: 40f6b602  movw     r2, #0x8b6
  0x08020e34: c0f20016  movt     r6, #0x100 ; =0x01000108
  0x08020e38: c4f8eb71  str.w    r7, [r4, #0x1eb]
  0x08020e3c: 42f61e07  movw     r7, #0x281e
  0x08020e40: a4f80321  strh.w   r2, [r4, #0x103]
  0x08020e44: 46f26442  movw     r2, #0x6464
  0x08020e48: c4f86361  str.w    r6, [r4, #0x163]
  0x08020e4c: 4ff04066  mov.w    r6, #0xc000000
  0x08020e50: c3f63c47  movt     r7, #0x3c3c ; =0x3C3C281E
  0x08020e54: 4ff06433  mov.w    r3, #0x64646464
  0x08020e58: c4f85521  str.w    r2, [r4, #0x155]
  0x08020e5c: c4f86761  str.w    r6, [r4, #0x167]
  0x08020e60: 40f20516  movw     r6, #0x105
  0x08020e64: a4f87321  strh.w   r2, [r4, #0x173]
  0x08020e68: 6422      movs     r2, #0x64
  0x08020e6a: c4f8ef71  str.w    r7, [r4, #0x1ef]
  0x08020e6e: 45f24607  movw     r7, #0x5046
  0x08020e72: c4f84531  str.w    r3, [r4, #0x145]
  0x08020e76: c4f84931  str.w    r3, [r4, #0x149]
  0x08020e7a: c4f84d31  str.w    r3, [r4, #0x14d]
  0x08020e7e: c4f85131  str.w    r3, [r4, #0x151]
  0x08020e82: c6f26446  movt     r6, #0x6464
  0x08020e86: c4f86f31  str.w    r3, [r4, #0x16f]
  0x08020e8a: 84f87521  strb.w   r2, [r4, #0x175]
  0x08020e8e: 0022      movs     r2, #0
  0x08020e90: c6f26447  movt     r7, #0x6464
  0x08020e94: c4f8f731  str.w    r3, [r4, #0x1f7]
  0x08020e98: c4f8fb31  str.w    r3, [r4, #0x1fb]
  0x08020e9c: 3023      movs     r3, #0x30
  0x08020e9e: c4f86b61  str.w    r6, [r4, #0x16b]
  0x08020ea2: c4f87621  str.w    r2, [r4, #0x176]
  0x08020ea6: c4f88f11  str.w    r1, [r4, #0x18f]
  0x08020eaa: c4f8a721  str.w    r2, [r4, #0x1a7]
  0x08020eae: c4f8f371  str.w    r7, [r4, #0x1f3]
  0x08020eb2: c4f8ff21  str.w    r2, [r4, #0x1ff]
  0x08020eb6: 84f80322  strb.w   r2, [r4, #0x203]
  0x08020eba: 00bf      nop      
  0x08020ebc: a718      adds     r7, r4, r2
  0x08020ebe: 97f8c671  ldrb.w   r7, [r7, #0x1c6]
  0x08020ec2: 0132      adds     r2, #1
  0x08020ec4: 3e2a      cmp      r2, #0x3e
  0x08020ec6: 3b44      add      r3, r7
  0x08020ec8: f8d1      bne      #0x8020ebc
  0x08020eca: 84f80432  strb.w   r3, [r4, #0x204]
  0x08020ece: 0423      movs     r3, #4
  0x08020ed0: c4f82932  str.w    r3, [r4, #0x229]
  0x08020ed4: 0023      movs     r3, #0
  0x08020ed6: c8f20523  movt     r3, #0x8205
  0x08020eda: c4f83932  str.w    r3, [r4, #0x239]
  0x08020ede: 46f29643  movw     r3, #0x6496
  0x08020ee2: c0f26e53  movt     r3, #0x56e ; =0x056E6496
  0x08020ee6: 0022      movs     r2, #0
  0x08020ee8: c4f83d32  str.w    r3, [r4, #0x23d]
  0x08020eec: 0023      movs     r3, #0
  0x08020eee: c4f80522  str.w    r2, [r4, #0x205]
  0x08020ef2: c4f80922  str.w    r2, [r4, #0x209]
  0x08020ef6: c4f80d22  str.w    r2, [r4, #0x20d]
  0x08020efa: c4f81122  str.w    r2, [r4, #0x211]
  0x08020efe: c4f81522  str.w    r2, [r4, #0x215]
  0x08020f02: c4f81922  str.w    r2, [r4, #0x219]
  0x08020f06: c4f81d22  str.w    r2, [r4, #0x21d]
  0x08020f0a: c4f82122  str.w    r2, [r4, #0x221]
  0x08020f0e: c4f82522  str.w    r2, [r4, #0x225]
  0x08020f12: c4f82d22  str.w    r2, [r4, #0x22d]
  0x08020f16: c4f83122  str.w    r2, [r4, #0x231]
  0x08020f1a: c4f83522  str.w    r2, [r4, #0x235]
  0x08020f1e: a4f84122  strh.w   r2, [r4, #0x241]
  0x08020f22: 84f84322  strb.w   r2, [r4, #0x243]
  0x08020f26: 00bf      nop      
  0x08020f28: a718      adds     r7, r4, r2
  0x08020f2a: 97f80672  ldrb.w   r7, [r7, #0x206]
  0x08020f2e: 0132      adds     r2, #1
  0x08020f30: 3e2a      cmp      r2, #0x3e
  0x08020f32: 3b44      add      r3, r7
  0x08020f34: f8d1      bne      #0x8020f28
  0x08020f36: 0328      cmp      r0, #3
  0x08020f38: 84f84432  strb.w   r3, [r4, #0x244]
  0x08020f3c: 40f01183  bne.w    #0x8021562
  0x08020f40: c4f86712  str.w    r1, [r4, #0x267]
  0x08020f44: 4ff47a01  mov.w    r1, #0xfa0000
  0x08020f48: c4f86b12  str.w    r1, [r4, #0x26b]
  0x08020f4c: 40f2f411  movw     r1, #0x1f4
  0x08020f50: c0f23c01  movt     r1, #0x3c ; =0x003C01F4
  0x08020f54: c4f86f12  str.w    r1, [r4, #0x26f]
  0x08020f58: 4ff46171  mov.w    r1, #0x384
  0x08020f5c: a4f87312  strh.w   r1, [r4, #0x273]
  0x08020f60: 0121      movs     r1, #1
  0x08020f62: c0f23c01  movt     r1, #0x3c
  0x08020f66: c4f88512  str.w    r1, [r4, #0x285]
  0x08020f6a: 3221      movs     r1, #0x32
  0x08020f6c: c0f26401  movt     r1, #0x64
  0x08020f70: c4f88912  str.w    r1, [r4, #0x289]
  0x08020f74: 5521      movs     r1, #0x55
  0x08020f76: c0f26401  movt     r1, #0x64
  0x08020f7a: c4f88d12  str.w    r1, [r4, #0x28d]
  0x08020f7e: 6421      movs     r1, #0x64
  0x08020f80: c0f28201  movt     r1, #0x82
  0x08020f84: c4f89112  str.w    r1, [r4, #0x291]
  0x08020f88: 0021      movs     r1, #0
  0x08020f8a: cff6ff71  movt     r1, #0xffff
  0x08020f8e: 40f20010  movw     r0, #0x100
  0x08020f92: c4f89512  str.w    r1, [r4, #0x295]
  0x08020f96: 4ff42011  mov.w    r1, #0x280000
  0x08020f9a: c0f20100  movt     r0, #1 ; =0x00010100
  0x08020f9e: c4f89d12  str.w    r1, [r4, #0x29d]
  0x08020fa2: 4ff4fa71  mov.w    r1, #0x1f4
  0x08020fa6: c4f8fb00  str.w    r0, [r4, #0xfb]
  0x08020faa: 40f2f410  movw     r0, #0x1f4
  0x08020fae: c4f8a112  str.w    r1, [r4, #0x2a1]
  0x08020fb2: 4ff49671  mov.w    r1, #0x12c
  0x08020fb6: c0f60000  movt     r0, #0x800 ; =0x080001F4
  0x08020fba: c4f8a912  str.w    r1, [r4, #0x2a9]
  0x08020fbe: 0a22      movs     r2, #0xa
  0x08020fc0: c4f8c912  str.w    r1, [r4, #0x2c9]
  0x08020fc4: 4021      movs     r1, #0x40
  0x08020fc6: c4f84902  str.w    r0, [r4, #0x249]
  0x08020fca: c820      movs     r0, #0xc8
  0x08020fcc: c0f20502  movt     r2, #5
  0x08020fd0: c0f26001  movt     r1, #0x60
  0x08020fd4: cff20000  movt     r0, #0xf000
  0x08020fd8: c4f8ad22  str.w    r2, [r4, #0x2ad]
  0x08020fdc: 4ff4c802  mov.w    r2, #0x640000
  0x08020fe0: c4f8cd12  str.w    r1, [r4, #0x2cd]
  0x08020fe4: 4ff47a71  mov.w    r1, #0x3e8
  0x08020fe8: c4f84d02  str.w    r0, [r4, #0x24d]
  0x08020fec: 4ff48050  mov.w    r0, #0x1000
  0x08020ff0: c4f8b122  str.w    r2, [r4, #0x2b1]
  0x08020ff4: 0a22      movs     r2, #0xa
  0x08020ff6: c4f8d112  str.w    r1, [r4, #0x2d1]
  0x08020ffa: 0121      movs     r1, #1
  0x08020ffc: a4f85102  strh.w   r0, [r4, #0x251]
  0x08021000: 4ff00210  mov.w    r0, #0x20002
  0x08021004: c0f2ee22  movt     r2, #0x2ee
  0x08021008: c1f64c51  movt     r1, #0x1d4c
  0x0802100c: c4f85b02  str.w    r0, [r4, #0x25b]
  0x08021010: 6420      movs     r0, #0x64
  0x08021012: c4f8b522  str.w    r2, [r4, #0x2b5]
  0x08021016: 40f23432  movw     r2, #0x334
  0x0802101a: c4f8d512  str.w    r1, [r4, #0x2d5]
  0x0802101e: 40f2b041  movw     r1, #0x4b0
  0x08021022: c4f86302  str.w    r0, [r4, #0x263]
  0x08021026: c0f68042  movt     r2, #0xc80 ; =0x0C800334
  0x0802102a: c0f20201  movt     r1, #2 ; =0x000204B0
  0x0802102e: c4f8dd02  str.w    r0, [r4, #0x2dd]
  0x08021032: 40f65a20  movw     r0, #0xa5a
  0x08021036: c4f8b922  str.w    r2, [r4, #0x2b9]
  0x0802103a: 0a22      movs     r2, #0xa
  0x0802103c: c4f8d912  str.w    r1, [r4, #0x2d9]
  0x08021040: c0f65a20  movt     r0, #0xa5a ; =0x0A5A0A5A
  0x08021044: c821      movs     r1, #0xc8
  0x08021046: c0f21902  movt     r2, #0x19
  0x0802104a: c4f8e102  str.w    r0, [r4, #0x2e1]
  0x0802104e: 40f20040  movw     r0, #0x400
  0x08021052: c0f29601  movt     r1, #0x96
  0x08021056: c4f8bd22  str.w    r2, [r4, #0x2bd]
  0x0802105a: fa22      movs     r2, #0xfa
  0x0802105c: c0f21000  movt     r0, #0x10 ; =0x00100400
  0x08021060: c4f8ed12  str.w    r1, [r4, #0x2ed]
  0x08021064: 4ff44801  mov.w    r1, #0xc80000
  0x08021068: c0f21402  movt     r2, #0x14
  0x0802106c: c4f8e502  str.w    r0, [r4, #0x2e5]
  0x08021070: 40f20010  movw     r0, #0x100
  0x08021074: c4f8f112  str.w    r1, [r4, #0x2f1]
  0x08021078: 3221      movs     r1, #0x32
  0x0802107a: c4f8c122  str.w    r2, [r4, #0x2c1]
  0x0802107e: 6422      movs     r2, #0x64
  0x08021080: c0f25000  movt     r0, #0x50 ; =0x00500100
  0x08021084: c0f20a01  movt     r1, #0xa
  0x08021088: 4ff00a17  mov.w    r7, #0xa000a
  0x0802108c: 0025      movs     r5, #0
  0x0802108e: c0f2c802  movt     r2, #0xc8
  0x08021092: c4f8e902  str.w    r0, [r4, #0x2e9]
  0x08021096: 4ff48036  mov.w    r6, #0x10000
  0x0802109a: c4f8fd12  str.w    r1, [r4, #0x2fd]
  0x0802109e: c4f80103  str.w    r0, [r4, #0x301]
  0x080210a2: 04f20530  addw     r0, r4, #0x305
  0x080210a6: 1a21      movs     r1, #0x1a
  0x080210a8: c4f84572  str.w    r7, [r4, #0x245]
  0x080210ac: c4f85752  str.w    r5, [r4, #0x257]
  0x080210b0: c4f85352  str.w    r5, [r4, #0x253]
  0x080210b4: c4f85f52  str.w    r5, [r4, #0x25f]
  0x080210b8: c4f88152  str.w    r5, [r4, #0x281]
  0x080210bc: c4f87d52  str.w    r5, [r4, #0x27d]
  0x080210c0: c4f87952  str.w    r5, [r4, #0x279]
  0x080210c4: c4f87552  str.w    r5, [r4, #0x275]
  0x080210c8: c4f89952  str.w    r5, [r4, #0x299]
  0x080210cc: c4f8a552  str.w    r5, [r4, #0x2a5]
  0x080210d0: c4f8c522  str.w    r2, [r4, #0x2c5]
  0x080210d4: c4f8f562  str.w    r6, [r4, #0x2f5]
  0x080210d8: c4f8f952  str.w    r5, [r4, #0x2f9]
  0x080210dc: e9f7fbfc  bl       #0x800aad6 ; __aeabi_memclr
  0x080210e0: 0a20      movs     r0, #0xa
  0x080210e2: c0f21e00  movt     r0, #0x1e
  0x080210e6: c4f81f03  str.w    r0, [r4, #0x31f]
  0x080210ea: 1420      movs     r0, #0x14
  0x080210ec: c0f20600  movt     r0, #6
  0x080210f0: c4f82303  str.w    r0, [r4, #0x323]
  0x080210f4: 6420      movs     r0, #0x64
  0x080210f6: c0f20500  movt     r0, #5
  0x080210fa: c4f82703  str.w    r0, [r4, #0x327]
  0x080210fe: 1920      movs     r0, #0x19
  0x08021100: a4f82b03  strh.w   r0, [r4, #0x32b]
  0x08021104: 4ff07a70  mov.w    r0, #0x3e80000
  0x08021108: c4f83503  str.w    r0, [r4, #0x335]
  0x0802110c: 40f25230  movw     r0, #0x352
  0x08021110: c0f20100  movt     r0, #1 ; =0x00010352
  0x08021114: c4f84103  str.w    r0, [r4, #0x341]
  0x08021118: 0120      movs     r0, #1
  0x0802111a: c0f29010  movt     r0, #0x190
  0x0802111e: c4f84503  str.w    r0, [r4, #0x345]
  0x08021122: 4ff41670  mov.w    r0, #0x258
  0x08021126: a4f84903  strh.w   r0, [r4, #0x349]
  0x0802112a: 04f24b30  addw     r0, r4, #0x34b
  0x0802112e: 2e21      movs     r1, #0x2e
  0x08021130: c4f82d53  str.w    r5, [r4, #0x32d]
  0x08021134: c4f83153  str.w    r5, [r4, #0x331]
  0x08021138: c4f83d53  str.w    r5, [r4, #0x33d]
  0x0802113c: c4f83953  str.w    r5, [r4, #0x339]
  0x08021140: e9f7c9fc  bl       #0x800aad6 ; __aeabi_memclr
  0x08021144: 0021      movs     r1, #0
  0x08021146: c1f26341  movt     r1, #0x1463
  0x0802114a: c4f8a113  str.w    r1, [r4, #0x3a1]
  0x0802114e: 8921      movs     r1, #0x89
  0x08021150: 40f24060  movw     r0, #0x640
  0x08021154: c4f8a513  str.w    r1, [r4, #0x3a5]
  0x08021158: 48f20001  movw     r1, #0x8000
  0x0802115c: c1f63800  movt     r0, #0x1838 ; =0x18380640
  0x08021160: c2f22c11  movt     r1, #0x212c ; =0x212C8000
  0x08021164: c4f87903  str.w    r0, [r4, #0x379]
  0x08021168: 0020      movs     r0, #0
  0x0802116a: c4f8a913  str.w    r1, [r4, #0x3a9]
  0x0802116e: 8921      movs     r1, #0x89
  0x08021170: c1f62110  movt     r0, #0x1921
  0x08021174: c0f2ed11  movt     r1, #0x1ed
  0x08021178: c4f88d03  str.w    r0, [r4, #0x38d]
  0x0802117c: 0c20      movs     r0, #0xc
  0x0802117e: c4f8ad13  str.w    r1, [r4, #0x3ad]
  0x08021182: 47f6ff71  movw     r1, #0x7fff
  0x08021186: c1f62110  movt     r0, #0x1921
  0x0802118a: c4f8b113  str.w    r1, [r4, #0x3b1]
  0x0802118e: 4ff00051  mov.w    r1, #0x20000000
  0x08021192: c4f89103  str.w    r0, [r4, #0x391]
  0x08021196: 0c20      movs     r0, #0xc
  0x08021198: c4f8b513  str.w    r1, [r4, #0x3b5]
  0x0802119c: 4ff40051  mov.w    r1, #0x2000
  0x080211a0: c4f89503  str.w    r0, [r4, #0x395]
  0x080211a4: 4ff00110  mov.w    r0, #0x10001
  0x080211a8: c4f8b913  str.w    r1, [r4, #0x3b9]
  0x080211ac: 0021      movs     r1, #0
  0x080211ae: c4f89903  str.w    r0, [r4, #0x399]
  0x080211b2: c4f89d03  str.w    r0, [r4, #0x39d]
  0x080211b6: c3f67051  movt     r1, #0x3d70
  0x080211ba: c4f8c503  str.w    r0, [r4, #0x3c5]
  0x080211be: a320      movs     r0, #0xa3
  0x080211c0: c4f8bd13  str.w    r1, [r4, #0x3bd]
  0x080211c4: 4ff00221  mov.w    r1, #0x2000200
  0x080211c8: c4f8cd03  str.w    r0, [r4, #0x3cd]
  0x080211cc: 4ff45220  mov.w    r0, #0xd2000
  0x080211d0: c4f8c113  str.w    r1, [r4, #0x3c1]
  0x080211d4: c4f8d103  str.w    r0, [r4, #0x3d1]
  0x080211d8: 4ff40010  mov.w    r0, #0x200000
  0x080211dc: 40f23331  movw     r1, #0x333
  0x080211e0: c4f8d903  str.w    r0, [r4, #0x3d9]
  0x080211e4: 0520      movs     r0, #5
  0x080211e6: c1f29601  movt     r1, #0x1096 ; =0x10960333
  0x080211ea: c0f2c800  movt     r0, #0xc8
  0x080211ee: c4f8e913  str.w    r1, [r4, #0x3e9]
  0x080211f2: 4421      movs     r1, #0x44
  0x080211f4: c4f8dd03  str.w    r0, [r4, #0x3dd]
  0x080211f8: 9620      movs     r0, #0x96
  0x080211fa: c0f23331  movt     r1, #0x333
  0x080211fe: c0f24b00  movt     r0, #0x4b
  0x08021202: c4f8ed13  str.w    r1, [r4, #0x3ed]
  0x08021206: 0121      movs     r1, #1
  0x08021208: c4f8e103  str.w    r0, [r4, #0x3e1]
  0x0802120c: 40f63120  movw     r0, #0xa31
  0x08021210: c2f6b861  movt     r1, #0x2eb8
  0x08021214: c0f24400  movt     r0, #0x44 ; =0x00440A31
  0x08021218: c4f8f513  str.w    r1, [r4, #0x3f5]
  0x0802121c: 42f61461  movw     r1, #0x2e14
  0x08021220: c4f8e503  str.w    r0, [r4, #0x3e5]
  0x08021224: c0f20101  movt     r1, #1 ; =0x00012E14
  0x08021228: c4f81504  str.w    r0, [r4, #0x415]
  0x0802122c: 1e20      movs     r0, #0x1e
  0x0802122e: c4f8f913  str.w    r1, [r4, #0x3f9]
  0x08021232: 4ff01e11  mov.w    r1, #0x1e001e
  0x08021236: c0f21850  movt     r0, #0x518
  0x0802123a: c4f80514  str.w    r1, [r4, #0x405]
  0x0802123e: c821      movs     r1, #0xc8
  0x08021240: c4f81904  str.w    r0, [r4, #0x419]
  0x08021244: 2220      movs     r0, #0x22
  0x08021246: c0f6b831  movt     r1, #0xbb8
  0x0802124a: c0f2f410  movt     r0, #0x1f4
  0x0802124e: c4f80914  str.w    r1, [r4, #0x409]
  0x08021252: 0121      movs     r1, #1
  0x08021254: c4f81d04  str.w    r0, [r4, #0x41d]
  0x08021258: 41f21b40  movw     r0, #0x141b
  0x0802125c: c0f65c71  movt     r1, #0xf5c
  0x08021260: c0f20c00  movt     r0, #0xc ; =0x000C141B
  0x08021264: c4f81114  str.w    r1, [r4, #0x411]
  0x08021268: c4f82d04  str.w    r0, [r4, #0x42d]
  0x0802126c: c4f83104  str.w    r0, [r4, #0x431]
  0x08021270: c4f83504  str.w    r0, [r4, #0x435]
  0x08021274: 04f23940  addw     r0, r4, #0x439
  0x08021278: 4c21      movs     r1, #0x4c
  0x0802127a: c4f88153  str.w    r5, [r4, #0x381]
  0x0802127e: c4f87d53  str.w    r5, [r4, #0x37d]
  0x08021282: c4f88573  str.w    r7, [r4, #0x385]
  0x08021286: c4f88973  str.w    r7, [r4, #0x389]
  0x0802128a: c4f8c953  str.w    r5, [r4, #0x3c9]
  0x0802128e: c4f8d553  str.w    r5, [r4, #0x3d5]
  0x08021292: c4f8f153  str.w    r5, [r4, #0x3f1]
  0x08021296: c4f80154  str.w    r5, [r4, #0x401]
  0x0802129a: c4f8fd53  str.w    r5, [r4, #0x3fd]
  0x0802129e: c4f80d54  str.w    r5, [r4, #0x40d]
  0x080212a2: c4f82954  str.w    r5, [r4, #0x429]
  0x080212a6: c4f82554  str.w    r5, [r4, #0x425]
  0x080212aa: c4f82154  str.w    r5, [r4, #0x421]
  0x080212ae: e9f712fc  bl       #0x800aad6 ; __aeabi_memclr
  0x080212b2: 0f20      movs     r0, #0xf
  0x080212b4: 4ff43022  mov.w    r2, #0xb0000
  0x080212b8: c0f29010  movt     r0, #0x190
  0x080212bc: c4f8d524  str.w    r2, [r4, #0x4d5]
  0x080212c0: 8722      movs     r2, #0x87
  0x080212c2: c4f88504  str.w    r0, [r4, #0x485]
  0x080212c6: a520      movs     r0, #0xa5
  0x080212c8: c0f2a902  movt     r2, #0xa9
  0x080212cc: c0f20a00  movt     r0, #0xa
  0x080212d0: c4f8dd24  str.w    r2, [r4, #0x4dd]
  0x080212d4: aa22      movs     r2, #0xaa
  0x080212d6: c4f88904  str.w    r0, [r4, #0x489]
  0x080212da: 0120      movs     r0, #1
  0x080212dc: c0f2dc02  movt     r2, #0xdc
  0x080212e0: c0f20a00  movt     r0, #0xa
  0x080212e4: c4f8e124  str.w    r2, [r4, #0x4e1]
  0x080212e8: e622      movs     r2, #0xe6
  0x080212ea: c4f88d04  str.w    r0, [r4, #0x48d]
  0x080212ee: 0e20      movs     r0, #0xe
  0x080212f0: c0f22212  movt     r2, #0x122
  0x080212f4: c0f21900  movt     r0, #0x19
  0x080212f8: c4f8e524  str.w    r2, [r4, #0x4e5]
  0x080212fc: 40f23612  movw     r2, #0x136
  0x08021300: c4f89104  str.w    r0, [r4, #0x491]
  0x08021304: 6420      movs     r0, #0x64
  0x08021306: c0f2a502  movt     r2, #0xa5 ; =0x00A50136
  0x0802130a: c0f20a00  movt     r0, #0xa
  0x0802130e: c4f8e924  str.w    r2, [r4, #0x4e9]
  0x08021312: 1922      movs     r2, #0x19
  0x08021314: c4f89504  str.w    r0, [r4, #0x495]
  0x08021318: 1e20      movs     r0, #0x1e
  0x0802131a: 0421      movs     r1, #4
  0x0802131c: c0f21402  movt     r2, #0x14
  0x08021320: c0f27f30  movt     r0, #0x37f
  0x08021324: c0f20601  movt     r1, #6
  0x08021328: c4f8ed24  str.w    r2, [r4, #0x4ed]
  0x0802132c: 0122      movs     r2, #1
  0x0802132e: c4f89904  str.w    r0, [r4, #0x499]
  0x08021332: 6d20      movs     r0, #0x6d
  0x08021334: c4f8c514  str.w    r1, [r4, #0x4c5]
  0x08021338: c0f21202  movt     r2, #0x12
  0x0802133c: c4f85915  str.w    r1, [r4, #0x559]
  0x08021340: 2f21      movs     r1, #0x2f
  0x08021342: c0f21400  movt     r0, #0x14
  0x08021346: c4f8f124  str.w    r2, [r4, #0x4f1]
  0x0802134a: 0f22      movs     r2, #0xf
  0x0802134c: c0f6b831  movt     r1, #0xbb8
  0x08021350: c4f89d04  str.w    r0, [r4, #0x49d]
  0x08021354: 0020      movs     r0, #0
  0x08021356: c0f20902  movt     r2, #9
  0x0802135a: c4f85d15  str.w    r1, [r4, #0x55d]
  0x0802135e: 2821      movs     r1, #0x28
  0x08021360: c1f61230  movt     r0, #0x1b12
  0x08021364: c4f8f524  str.w    r2, [r4, #0x4f5]
  0x08021368: 3222      movs     r2, #0x32
  0x0802136a: c0f26c11  movt     r1, #0x16c
  0x0802136e: c4f8a104  str.w    r0, [r4, #0x4a1]
  0x08021372: 40f28f20  movw     r0, #0x28f
  0x08021376: c0f20f02  movt     r2, #0xf
  0x0802137a: c4f86115  str.w    r1, [r4, #0x561]
  0x0802137e: 0221      movs     r1, #2
  0x08021380: c0f20900  movt     r0, #9 ; =0x0009028F
  0x08021384: c4f8f924  str.w    r2, [r4, #0x4f9]
  0x08021388: 4ff4a012  mov.w    r2, #0x140000
  0x0802138c: c4f86f15  str.w    r1, [r4, #0x56f]
  0x08021390: 0321      movs     r1, #3
  0x08021392: c4f8a504  str.w    r0, [r4, #0x4a5]
  0x08021396: 41f61230  movw     r0, #0x1b12
  0x0802139a: c4f80125  str.w    r2, [r4, #0x501]
  0x0802139e: 0222      movs     r2, #2
  0x080213a0: c0f20201  movt     r1, #2
  0x080213a4: c0f23930  movt     r0, #0x339 ; =0x03391B12
  0x080213a8: c0f20702  movt     r2, #7
  0x080213ac: c4f87715  str.w    r1, [r4, #0x577]
  0x080213b0: 41f23331  movw     r1, #0x1333
  0x080213b4: c4f8a904  str.w    r0, [r4, #0x4a9]
  0x080213b8: 40f24a10  movw     r0, #0x14a
  0x080213bc: c4f80525  str.w    r2, [r4, #0x505]
  0x080213c0: 0222      movs     r2, #2
  0x080213c2: c0f20c01  movt     r1, #0xc ; =0x000C1333
  0x080213c6: c0f29420  movt     r0, #0x294 ; =0x0294014A
  0x080213ca: c0f20502  movt     r2, #5
  0x080213ce: c4f87b15  str.w    r1, [r4, #0x57b]
  0x080213d2: c821      movs     r1, #0xc8
  0x080213d4: c4f8ad04  str.w    r0, [r4, #0x4ad]
  0x080213d8: 40f2f210  movw     r0, #0x1f2
  0x080213dc: c4f80925  str.w    r2, [r4, #0x509]
  0x080213e0: 1022      movs     r2, #0x10
  0x080213e2: c4f87f15  str.w    r1, [r4, #0x57f]
  0x080213e6: 4ff0fa71  mov.w    r1, #0x1f40000
  0x080213ea: c0f6e440  movt     r0, #0xce4 ; =0x0CE401F2
  0x080213ee: c4f80d25  str.w    r2, [r4, #0x50d]
  0x080213f2: 0122      movs     r2, #1
  0x080213f4: c4f88315  str.w    r1, [r4, #0x583]
  0x080213f8: 40f2bc21  movw     r1, #0x2bc
  0x080213fc: c4f8b104  str.w    r0, [r4, #0x4b1]
  0x08021400: 40f2dd70  movw     r0, #0x7dd
  0x08021404: c0f22c12  movt     r2, #0x12c
  0x08021408: c0f25231  movt     r1, #0x352 ; =0x035202BC
  0x0802140c: c0f26c70  movt     r0, #0x76c ; =0x076C07DD
  0x08021410: c4f81f25  str.w    r2, [r4, #0x51f]
  0x08021414: fa22      movs     r2, #0xfa
  0x08021416: c4f88715  str.w    r1, [r4, #0x587]
  0x0802141a: 43f68061  movw     r1, #0x3e80
  0x0802141e: c4f8b504  str.w    r0, [r4, #0x4b5]
  0x08021422: 40f2bc20  movw     r0, #0x2bc
  0x08021426: a4f82325  strh.w   r2, [r4, #0x523]
  0x0802142a: 4222      movs     r2, #0x42
  0x0802142c: c2f6e061  movt     r1, #0x2ee0 ; =0x2EE03E80
  0x08021430: c0f20100  movt     r0, #1 ; =0x000102BC
  0x08021434: c0f26402  movt     r2, #0x64
  0x08021438: c4f88b15  str.w    r1, [r4, #0x58b]
  0x0802143c: 4ff4fa51  mov.w    r1, #0x1f40
  0x08021440: c4f8b904  str.w    r0, [r4, #0x4b9]
  0x08021444: 7820      movs     r0, #0x78
  0x08021446: c4f83525  str.w    r2, [r4, #0x535]
  0x0802144a: 4ff0c872  mov.w    r2, #0x1900000
  0x0802144e: c4f88f15  str.w    r1, [r4, #0x58f]
  0x08021452: 40f2f411  movw     r1, #0x1f4
  0x08021456: c0f23c00  movt     r0, #0x3c
  0x0802145a: c4f83925  str.w    r2, [r4, #0x539]
  0x0802145e: 0322      movs     r2, #3
  0x08021460: c0f2c801  movt     r1, #0xc8 ; =0x00C801F4
  0x08021464: c4f8c104  str.w    r0, [r4, #0x4c1]
  0x08021468: 0220      movs     r0, #2
  0x0802146a: c0f21e02  movt     r2, #0x1e
  0x0802146e: c4f89715  str.w    r1, [r4, #0x597]
  0x08021472: 0121      movs     r1, #1
  0x08021474: c0f20300  movt     r0, #3
  0x08021478: c4f83d25  str.w    r2, [r4, #0x53d]
  0x0802147c: 4022      movs     r2, #0x40
  0x0802147e: c0f20301  movt     r1, #3
  0x08021482: c4f8c904  str.w    r0, [r4, #0x4c9]
  0x08021486: 0120      movs     r0, #1
  0x08021488: c0f6dc72  movt     r2, #0xfdc
  0x0802148c: c4f89f15  str.w    r1, [r4, #0x59f]
  0x08021490: 4ff00311  mov.w    r1, #0x30003
  0x08021494: c0f20500  movt     r0, #5
  0x08021498: c4f84525  str.w    r2, [r4, #0x545]
  0x0802149c: 4ff40002  mov.w    r2, #0x800000
  0x080214a0: c4f8a315  str.w    r1, [r4, #0x5a3]
  0x080214a4: 0321      movs     r1, #3
  0x080214a6: c4f8cd04  str.w    r0, [r4, #0x4cd]
  0x080214aa: 0120      movs     r0, #1
  0x080214ac: c4f84925  str.w    r2, [r4, #0x549]
  0x080214b0: 40f6dc72  movw     r2, #0xfdc
  0x080214b4: c0f22711  movt     r1, #0x127
  0x080214b8: c4f8d104  str.w    r0, [r4, #0x4d1]
  0x080214bc: a4f81105  strh.w   r0, [r4, #0x511]
  0x080214c0: c4f84d25  str.w    r2, [r4, #0x54d]
  0x080214c4: 40f20542  movw     r2, #0x405
  0x080214c8: c4f8b515  str.w    r1, [r4, #0x5b5]
  0x080214cc: b421      movs     r1, #0xb4
  0x080214ce: c4f8c905  str.w    r0, [r4, #0x5c9]
  0x080214d2: 0120      movs     r0, #1
  0x080214d4: c0f20a02  movt     r2, #0xa ; =0x000A0405
  0x080214d8: a4f8b915  strh.w   r1, [r4, #0x5b9]
  0x080214dc: 4ff4a671  mov.w    r1, #0x14c
  0x080214e0: c0f21900  movt     r0, #0x19
  0x080214e4: c4f85125  str.w    r2, [r4, #0x551]
  0x080214e8: 4ff48022  mov.w    r2, #0x40000
  0x080214ec: c4f8c515  str.w    r1, [r4, #0x5c5]
  0x080214f0: c4f8cd05  str.w    r0, [r4, #0x5cd]
  0x080214f4: 04f2d150  addw     r0, r4, #0x5d1
  0x080214f8: 3421      movs     r1, #0x34
  0x080214fa: c4f8bd64  str.w    r6, [r4, #0x4bd]
  0x080214fe: c4f8d954  str.w    r5, [r4, #0x4d9]
  0x08021502: c4f8fd54  str.w    r5, [r4, #0x4fd]
  0x08021506: c4f81b55  str.w    r5, [r4, #0x51b]
  0x0802150a: c4f81755  str.w    r5, [r4, #0x517]
  0x0802150e: c4f81355  str.w    r5, [r4, #0x513]
  0x08021512: c4f82555  str.w    r5, [r4, #0x525]
  0x08021516: c4f82955  str.w    r5, [r4, #0x529]
  0x0802151a: c4f82d55  str.w    r5, [r4, #0x52d]
  0x0802151e: c4f83155  str.w    r5, [r4, #0x531]
  0x08021522: c4f84155  str.w    r5, [r4, #0x541]
  0x08021526: c4f85525  str.w    r2, [r4, #0x555]
  0x0802152a: a4f86d55  strh.w   r5, [r4, #0x56d]
  0x0802152e: c4f86955  str.w    r5, [r4, #0x569]
  0x08021532: c4f86555  str.w    r5, [r4, #0x565]
  0x08021536: c4f87365  str.w    r6, [r4, #0x573]
  0x0802153a: c4f89355  str.w    r5, [r4, #0x593]
  0x0802153e: c4f89b55  str.w    r5, [r4, #0x59b]
  0x08021542: a4f8b355  strh.w   r5, [r4, #0x5b3]
  0x08021546: c4f8af55  str.w    r5, [r4, #0x5af]
  0x0802154a: c4f8ab55  str.w    r5, [r4, #0x5ab]
  0x0802154e: c4f8a755  str.w    r5, [r4, #0x5a7]
  0x08021552: a4f8c355  strh.w   r5, [r4, #0x5c3]
  0x08021556: c4f8bf55  str.w    r5, [r4, #0x5bf]
  0x0802155a: c4f8bb55  str.w    r5, [r4, #0x5bb]
  0x0802155e: e9f7bafa  bl       #0x800aad6 ; __aeabi_memclr
  0x08021562: 01b0      add      sp, #4
  0x08021564: f0bd      pop      {r4, r5, r6, r7, pc}

; ===========================================================================
; Function: profile0_memset_zero @ 0x08021566 (size=22 bytes, subsystem=flash_crc)
; Note:     MISFILED: memsets profile0 block 0x2000417B length 0x50E [high]
; Callers:  flash_param_boot_load_verify
; Callees:  __aeabi_memclr
profile0_memset_zero:
  0x08021566: 80b5      push     {r7, lr}
  0x08021568: 44f28400  movw     r0, #0x4084
  0x0802156c: c2f20000  movt     r0, #0x2000 ; =0x20004084 (g_param_store)
  0x08021570: f730      adds     r0, #0xf7
  0x08021572: 40f20e51  movw     r1, #0x50e
  0x08021576: e9f7aefa  bl       #0x800aad6 ; __aeabi_memclr
  0x0802157a: 80bd      pop      {r7, pc}

; ===========================================================================
; Function: eeprom_flag_clear @ 0x0802157C (size=20 bytes, subsystem=flash_crc)
; Note:     Writes 0xFFFFFFFF to EEPROM flag [low]
; Callers:  flash_param_boot_load_verify
eeprom_flag_clear:
  0x0802157c: 44f28400  movw     r0, #0x4084
  0x08021580: c2f20000  movt     r0, #0x2000 ; =0x20004084 (g_param_store)
  0x08021584: 44f6d031  movw     r1, #0x4bd0
  0x08021588: 4ff0ff32  mov.w    r2, #-1
  0x0802158c: 4250      str      r2, [r0, r1]
  0x0802158e: 7047      bx       lr

; ===========================================================================
; Function: param_profile_write_variant @ 0x08021590 (size=146 bytes, subsystem=flash_crc)
; Note:     Writes profile variant defaults (1/2/3) [high]
; Callers:  model_dispatch_tick_1ms, flash_param_boot_load_verify
param_profile_write_variant:
  0x08021590: 2de9f041  push.w   {r4, r5, r6, r7, r8, lr}
  0x08021594: 44f28404  movw     r4, #0x4084
  0x08021598: 1e21      movs     r1, #0x1e
  0x0802159a: 0328      cmp      r0, #3
  0x0802159c: c2f20004  movt     r4, #0x2000 ; =0x20004084 (g_param_store)
  0x080215a0: c0f23c01  movt     r1, #0x3c
  0x080215a4: 05d0      beq      #0x80215b2
  0x080215a6: 0228      cmp      r0, #2
  0x080215a8: 00f07781  beq.w    #0x802189a
  0x080215ac: 0128      cmp      r0, #1
  0x080215ae: 40f04d85  bne.w    #0x802204c
  0x080215b2: 40f6c413  movw     r3, #0x9c4
  0x080215b6: 41f22902  movw     r2, #0x1029
  0x080215ba: c0f2c013  movt     r3, #0x1c0 ; =0x01C009C4
  0x080215be: a350      str      r3, [r4, r2]
  0x080215c0: 41f22d02  movw     r2, #0x102d
  0x080215c4: 40f6b603  movw     r3, #0x8b6
  0x080215c8: a352      strh     r3, [r4, r2]
  0x080215ca: 41f26f03  movw     r3, #0x106f
  0x080215ce: 4ff06432  mov.w    r2, #0x64646464
  0x080215d2: e250      str      r2, [r4, r3]
  0x080215d4: 41f27303  movw     r3, #0x1073
  0x080215d8: e250      str      r2, [r4, r3]
  0x080215da: 41f27703  movw     r3, #0x1077
  0x080215de: e250      str      r2, [r4, r3]
  0x080215e0: 41f27b03  movw     r3, #0x107b
  0x080215e4: e250      str      r2, [r4, r3]
  0x080215e6: 41f27f03  movw     r3, #0x107f
  0x080215ea: 46f26447  movw     r7, #0x6464
  0x080215ee: e750      str      r7, [r4, r3]
  0x080215f0: 41f28303  movw     r3, #0x1083
  0x080215f4: 40f6c416  movw     r6, #0x9c4
  0x080215f8: e652      strh     r6, [r4, r3]
  0x080215fa: 41f28503  movw     r3, #0x1085
  0x080215fe: 4ff00836  mov.w    r6, #0x8080808
  0x08021602: e650      str      r6, [r4, r3]
  0x08021604: 41f28903  movw     r3, #0x1089
  0x08021608: 40f20815  movw     r5, #0x108
  0x0802160c: e650      str      r6, [r4, r3]
  0x0802160e: 41f28d03  movw     r3, #0x108d
  0x08021612: c0f20015  movt     r5, #0x100 ; =0x01000108
  0x08021616: e550      str      r5, [r4, r3]
  0x08021618: 41f29103  movw     r3, #0x1091
  0x0802161c: 4ff04065  mov.w    r5, #0xc000000
  0x08021620: e550      str      r5, [r4, r3]

; ===========================================================================
; Function: profile3_default_writer @ 0x08021622 (size=2606 bytes, subsystem=flash_crc)
; Note:     MISFILED: writes factory defaults (profile3 0x200050A5) [high]
; Callees:  __aeabi_memclr
profile3_default_writer:
  0x08021622: 40f20515  movw     r5, #0x105
  0x08021626: 41f29503  movw     r3, #0x1095
  0x0802162a: c6f26445  movt     r5, #0x6464 ; =0x64640105
  0x0802162e: e550      str      r5, [r4, r3]
  0x08021630: 41f29903  movw     r3, #0x1099
  0x08021634: e250      str      r2, [r4, r3]
  0x08021636: 41f29d03  movw     r3, #0x109d
  0x0802163a: e752      strh     r7, [r4, r3]
  0x0802163c: 41f29f03  movw     r3, #0x109f
  0x08021640: 6427      movs     r7, #0x64
  0x08021642: e754      strb     r7, [r4, r3]
  0x08021644: 4ff48557  mov.w    r7, #0x10a0
  0x08021648: 0023      movs     r3, #0
  0x0802164a: e351      str      r3, [r4, r7]
  0x0802164c: 41f2a407  movw     r7, #0x10a4
  0x08021650: e651      str      r6, [r4, r7]
  0x08021652: 41f2a807  movw     r7, #0x10a8
  0x08021656: e651      str      r6, [r4, r7]
  0x08021658: 0826      movs     r6, #8
  0x0802165a: 41f2ac07  movw     r7, #0x10ac
  0x0802165e: c3f20026  movt     r6, #0x3200
  0x08021662: e651      str      r6, [r4, r7]
  0x08021664: 40f20446  movw     r6, #0x404
  0x08021668: 41f2b007  movw     r7, #0x10b0
  0x0802166c: c0f20556  movt     r6, #0x505 ; =0x05050404
  0x08021670: e651      str      r6, [r4, r7]
  0x08021672: 40f20666  movw     r6, #0x606
  0x08021676: 41f2b407  movw     r7, #0x10b4
  0x0802167a: c0f60706  movt     r6, #0x807 ; =0x08070606
  0x0802167e: e651      str      r6, [r4, r7]
  0x08021680: 41f2b807  movw     r7, #0x10b8
  0x08021684: 0826      movs     r6, #8
  0x08021686: e655      strb     r6, [r4, r7]
  0x08021688: 41f2b907  movw     r7, #0x10b9
  0x0802168c: 6426      movs     r6, #0x64
  0x0802168e: e151      str      r1, [r4, r7]
  0x08021690: 41f2bd07  movw     r7, #0x10bd
  0x08021694: c0f28c06  movt     r6, #0x8c
  0x08021698: e651      str      r6, [r4, r7]
  0x0802169a: aa26      movs     r6, #0xaa
  0x0802169c: 41f2c107  movw     r7, #0x10c1
  0x080216a0: c0f2c806  movt     r6, #0xc8
  0x080216a4: e651      str      r6, [r4, r7]
  0x080216a6: f026      movs     r6, #0xf0
  0x080216a8: 41f2c507  movw     r7, #0x10c5
  0x080216ac: c0f25416  movt     r6, #0x154
  0x080216b0: e651      str      r6, [r4, r7]
  0x080216b2: 40f25416  movw     r6, #0x154
  0x080216b6: 41f2c907  movw     r7, #0x10c9
  0x080216ba: c0f2f416  movt     r6, #0x1f4 ; =0x01F40154
  0x080216be: e651      str      r6, [r4, r7]
  0x080216c0: 41f2cd07  movw     r7, #0x10cd
  0x080216c4: 41f23246  movw     r6, #0x1432
  0x080216c8: e651      str      r6, [r4, r7]
  0x080216ca: 41f2d107  movw     r7, #0x10d1
  0x080216ce: e351      str      r3, [r4, r7]
  0x080216d0: 41f2d507  movw     r7, #0x10d5
  0x080216d4: 4ff08066  mov.w    r6, #0x4000000
  0x080216d8: e651      str      r6, [r4, r7]
  0x080216da: 41f2d907  movw     r7, #0x10d9
  0x080216de: 4ff00f36  mov.w    r6, #0xf0f0f0f
  0x080216e2: e651      str      r6, [r4, r7]
  0x080216e4: 40f60f26  movw     r6, #0xa0f
  0x080216e8: 41f2dd07  movw     r7, #0x10dd
  0x080216ec: c0f60a06  movt     r6, #0x80a ; =0x080A0A0F
  0x080216f0: e651      str      r6, [r4, r7]
  0x080216f2: 41f2e107  movw     r7, #0x10e1
  0x080216f6: 0626      movs     r6, #6
  0x080216f8: e655      strb     r6, [r4, r7]
  0x080216fa: 0226      movs     r6, #2
  0x080216fc: 41f2e207  movw     r7, #0x10e2
  0x08021700: c0f20156  movt     r6, #0x501
  0x08021704: e651      str      r6, [r4, r7]
  0x08021706: 40f2f416  movw     r6, #0x1f4
  0x0802170a: 41f2e607  movw     r7, #0x10e6
  0x0802170e: c0f66016  movt     r6, #0x960 ; =0x096001F4
  0x08021712: e651      str      r6, [r4, r7]
  0x08021714: 40f66016  movw     r6, #0x960
  0x08021718: 41f2ea07  movw     r7, #0x10ea
  0x0802171c: c0f66016  movt     r6, #0x960 ; =0x09600960
  0x08021720: e651      str      r6, [r4, r7]
  0x08021722: 43f20006  movw     r6, #0x3000
  0x08021726: 41f2ee07  movw     r7, #0x10ee
  0x0802172a: c3f60e46  movt     r6, #0x3c0e ; =0x3C0E3000
  0x0802172e: e651      str      r6, [r4, r7]
  0x08021730: 4af22806  movw     r6, #0xa028
  0x08021734: 41f2f207  movw     r7, #0x10f2
  0x08021738: cbf2b036  movt     r6, #0xb3b0 ; =0xB3B0A028
  0x0802173c: e651      str      r6, [r4, r7]
  0x0802173e: 41f2f607  movw     r7, #0x10f6
  0x08021742: 43f69826  movw     r6, #0x3a98
  0x08021746: e653      strh     r6, [r4, r7]
  0x08021748: 41f60516  movw     r6, #0x1905
  0x0802174c: 41f2f807  movw     r7, #0x10f8
  0x08021750: c0f20506  movt     r6, #5 ; =0x00051905
  0x08021754: e651      str      r6, [r4, r7]
  0x08021756: 41f2fc07  movw     r7, #0x10fc
  0x0802175a: 4ff01276  mov.w    r6, #0x2480000
  0x0802175e: e651      str      r6, [r4, r7]
  0x08021760: 40f20016  movw     r6, #0x100
  0x08021764: 4ff48857  mov.w    r7, #0x1100
  0x08021768: c2f60526  movt     r6, #0x2a05 ; =0x2A050100
  0x0802176c: e651      str      r6, [r4, r7]
  0x0802176e: 41f20417  movw     r7, #0x1104
  0x08021772: 0226      movs     r6, #2
  0x08021774: e655      strb     r6, [r4, r7]
  0x08021776: 40f67466  movw     r6, #0xe74
  0x0802177a: 41f20517  movw     r7, #0x1105
  0x0802177e: c1f26456  movt     r6, #0x1564 ; =0x15640E74
  0x08021782: e651      str      r6, [r4, r7]
  0x08021784: a926      movs     r6, #0xa9
  0x08021786: 41f20917  movw     r7, #0x1109
  0x0802178a: c0f21316  movt     r6, #0x113
  0x0802178e: e651      str      r6, [r4, r7]
  0x08021790: 4726      movs     r6, #0x47
  0x08021792: 41f20d17  movw     r7, #0x110d
  0x08021796: c0f20606  movt     r6, #6
  0x0802179a: e651      str      r6, [r4, r7]
  0x0802179c: 42f20c46  movw     r6, #0x240c
  0x080217a0: 41f21117  movw     r7, #0x1111
  0x080217a4: c0f20106  movt     r6, #1 ; =0x0001240C
  0x080217a8: e651      str      r6, [r4, r7]
  0x080217aa: 0026      movs     r6, #0
  0x080217ac: 41f21517  movw     r7, #0x1115
  0x080217b0: c1f20f46  movt     r6, #0x140f
  0x080217b4: e651      str      r6, [r4, r7]
  0x080217b6: 42f61e06  movw     r6, #0x281e
  0x080217ba: 41f21917  movw     r7, #0x1119
  0x080217be: c3f63c46  movt     r6, #0x3c3c ; =0x3C3C281E
  0x080217c2: e651      str      r6, [r4, r7]
  0x080217c4: 45f24606  movw     r6, #0x5046
  0x080217c8: 41f21d17  movw     r7, #0x111d
  0x080217cc: c6f26446  movt     r6, #0x6464 ; =0x64645046
  0x080217d0: e651      str      r6, [r4, r7]
  0x080217d2: 41f22117  movw     r7, #0x1121
  0x080217d6: e251      str      r2, [r4, r7]
  0x080217d8: 41f22517  movw     r7, #0x1125
  0x080217dc: e251      str      r2, [r4, r7]
  0x080217de: 41f22912  movw     r2, #0x1129
  0x080217e2: a350      str      r3, [r4, r2]
  0x080217e4: 41f22d12  movw     r2, #0x112d
  0x080217e8: a354      strb     r3, [r4, r2]
  0x080217ea: 3022      movs     r2, #0x30
  0x080217ec: 41f2f007  movw     r7, #0x10f0
  0x080217f0: e618      adds     r6, r4, r3
  0x080217f2: f65d      ldrb     r6, [r6, r7]
  0x080217f4: 0133      adds     r3, #1
  0x080217f6: 3e2b      cmp      r3, #0x3e
  0x080217f8: 3244      add      r2, r6
  0x080217fa: f9d1      bne      #0x80217f0
  0x080217fc: 41f22e13  movw     r3, #0x112e
  0x08021800: e254      strb     r2, [r4, r3]
  0x08021802: 41f22f13  movw     r3, #0x112f
  0x08021806: 0022      movs     r2, #0
  0x08021808: e250      str      r2, [r4, r3]
  0x0802180a: 41f23313  movw     r3, #0x1133
  0x0802180e: e250      str      r2, [r4, r3]
  0x08021810: 41f23713  movw     r3, #0x1137
  0x08021814: e250      str      r2, [r4, r3]
  0x08021816: 41f23b13  movw     r3, #0x113b
  0x0802181a: e250      str      r2, [r4, r3]
  0x0802181c: 41f23f13  movw     r3, #0x113f
  0x08021820: e250      str      r2, [r4, r3]
  0x08021822: 41f24313  movw     r3, #0x1143
  0x08021826: e250      str      r2, [r4, r3]
  0x08021828: 41f24713  movw     r3, #0x1147
  0x0802182c: e250      str      r2, [r4, r3]
  0x0802182e: 41f24b13  movw     r3, #0x114b
  0x08021832: e250      str      r2, [r4, r3]
  0x08021834: 41f24f13  movw     r3, #0x114f
  0x08021838: e250      str      r2, [r4, r3]
  0x0802183a: 41f25313  movw     r3, #0x1153
  0x0802183e: 0427      movs     r7, #4
  0x08021840: e750      str      r7, [r4, r3]
  0x08021842: 41f25713  movw     r3, #0x1157
  0x08021846: e250      str      r2, [r4, r3]
  0x08021848: 41f25b13  movw     r3, #0x115b
  0x0802184c: e250      str      r2, [r4, r3]
  0x0802184e: 41f25f13  movw     r3, #0x115f
  0x08021852: 0027      movs     r7, #0
  0x08021854: e250      str      r2, [r4, r3]
  0x08021856: 41f26313  movw     r3, #0x1163
  0x0802185a: c8f20527  movt     r7, #0x8205
  0x0802185e: e750      str      r7, [r4, r3]
  0x08021860: 46f29647  movw     r7, #0x6496
  0x08021864: 41f26713  movw     r3, #0x1167
  0x08021868: c0f26e57  movt     r7, #0x56e ; =0x056E6496
  0x0802186c: e750      str      r7, [r4, r3]
  0x0802186e: 41f26b13  movw     r3, #0x116b
  0x08021872: e252      strh     r2, [r4, r3]
  0x08021874: 41f26d13  movw     r3, #0x116d
  0x08021878: e254      strb     r2, [r4, r3]
  0x0802187a: 41f23017  movw     r7, #0x1130
  0x0802187e: 0023      movs     r3, #0
  0x08021880: a618      adds     r6, r4, r2
  0x08021882: f65d      ldrb     r6, [r6, r7]
  0x08021884: 0132      adds     r2, #1
  0x08021886: 3e2a      cmp      r2, #0x3e
  0x08021888: 3344      add      r3, r6
  0x0802188a: f9d1      bne      #0x8021880
  0x0802188c: 41f26e12  movw     r2, #0x116e
  0x08021890: 0328      cmp      r0, #3
  0x08021892: a354      strb     r3, [r4, r2]
  0x08021894: 18bf      it       ne
  0x08021896: bde8f081  popne.w  {r4, r5, r6, r7, r8, pc}
  0x0802189a: 40f20012  movw     r2, #0x100
  0x0802189e: 41f22500  movw     r0, #0x1025
  0x080218a2: c0f20102  movt     r2, #1 ; =0x00010100
  0x080218a6: 2250      str      r2, [r4, r0]
  0x080218a8: 41f26f10  movw     r0, #0x116f
  0x080218ac: 4ff00a17  mov.w    r7, #0xa000a
  0x080218b0: 40f2f412  movw     r2, #0x1f4
  0x080218b4: 2750      str      r7, [r4, r0]
  0x080218b6: 41f27310  movw     r0, #0x1173
  0x080218ba: c0f60002  movt     r2, #0x800 ; =0x080001F4
  0x080218be: 2250      str      r2, [r4, r0]
  0x080218c0: c822      movs     r2, #0xc8
  0x080218c2: 41f27710  movw     r0, #0x1177
  0x080218c6: cff20002  movt     r2, #0xf000
  0x080218ca: 2250      str      r2, [r4, r0]
  0x080218cc: 41f27b10  movw     r0, #0x117b
  0x080218d0: 4ff48052  mov.w    r2, #0x1000
  0x080218d4: 2252      strh     r2, [r4, r0]
  0x080218d6: 41f27d10  movw     r0, #0x117d
  0x080218da: 0025      movs     r5, #0
  0x080218dc: 2550      str      r5, [r4, r0]
  0x080218de: 2044      add      r0, r4
  0x080218e0: 4560      str      r5, [r0, #4]
  0x080218e2: 41f28510  movw     r0, #0x1185
  0x080218e6: 4ff00212  mov.w    r2, #0x20002
  0x080218ea: 2250      str      r2, [r4, r0]
  0x080218ec: 41f28910  movw     r0, #0x1189
  0x080218f0: 2550      str      r5, [r4, r0]
  0x080218f2: 41f28d12  movw     r2, #0x118d
  0x080218f6: 6420      movs     r0, #0x64
  0x080218f8: a050      str      r0, [r4, r2]
  0x080218fa: 41f29112  movw     r2, #0x1191
  0x080218fe: a150      str      r1, [r4, r2]
  0x08021900: 41f29511  movw     r1, #0x1195
  0x08021904: 4ff47a02  mov.w    r2, #0xfa0000
  0x08021908: 6250      str      r2, [r4, r1]
  0x0802190a: 40f2f412  movw     r2, #0x1f4
  0x0802190e: 41f29911  movw     r1, #0x1199
  0x08021912: c0f23c02  movt     r2, #0x3c ; =0x003C01F4
  0x08021916: 6250      str      r2, [r4, r1]
  0x08021918: 41f29d11  movw     r1, #0x119d
  0x0802191c: 4ff46172  mov.w    r2, #0x384
  0x08021920: 6252      strh     r2, [r4, r1]
  0x08021922: 41f2ab11  movw     r1, #0x11ab
  0x08021926: 6550      str      r5, [r4, r1]
  0x08021928: 41f2a711  movw     r1, #0x11a7
  0x0802192c: 6550      str      r5, [r4, r1]
  0x0802192e: 41f2a311  movw     r1, #0x11a3
  0x08021932: 6550      str      r5, [r4, r1]
  0x08021934: 41f29f11  movw     r1, #0x119f
  0x08021938: 0122      movs     r2, #1
  0x0802193a: 6550      str      r5, [r4, r1]
  0x0802193c: 41f2af11  movw     r1, #0x11af
  0x08021940: c0f23c02  movt     r2, #0x3c
  0x08021944: 6250      str      r2, [r4, r1]
  0x08021946: 3222      movs     r2, #0x32
  0x08021948: 41f2b311  movw     r1, #0x11b3
  0x0802194c: c0f26402  movt     r2, #0x64
  0x08021950: 6250      str      r2, [r4, r1]
  0x08021952: 5522      movs     r2, #0x55
  0x08021954: 41f2b711  movw     r1, #0x11b7
  0x08021958: c0f26402  movt     r2, #0x64
  0x0802195c: 6250      str      r2, [r4, r1]
  0x0802195e: 6422      movs     r2, #0x64
  0x08021960: 41f2bb11  movw     r1, #0x11bb
  0x08021964: c0f28202  movt     r2, #0x82
  0x08021968: 6250      str      r2, [r4, r1]
  0x0802196a: 0022      movs     r2, #0
  0x0802196c: 41f2bf11  movw     r1, #0x11bf
  0x08021970: cff6ff72  movt     r2, #0xffff
  0x08021974: 6250      str      r2, [r4, r1]
  0x08021976: 41f2c311  movw     r1, #0x11c3
  0x0802197a: 6550      str      r5, [r4, r1]
  0x0802197c: 41f2c711  movw     r1, #0x11c7
  0x08021980: 4ff42012  mov.w    r2, #0x280000
  0x08021984: 6250      str      r2, [r4, r1]
  0x08021986: 41f2cb11  movw     r1, #0x11cb
  0x0802198a: 4ff4fa78  mov.w    r8, #0x1f4
  0x0802198e: 44f80180  str.w    r8, [r4, r1]
  0x08021992: 41f2cf11  movw     r1, #0x11cf
  0x08021996: 6550      str      r5, [r4, r1]
  0x08021998: 41f2d311  movw     r1, #0x11d3
  0x0802199c: 4ff49672  mov.w    r2, #0x12c
  0x080219a0: 0a23      movs     r3, #0xa
  0x080219a2: 6250      str      r2, [r4, r1]
  0x080219a4: 41f2d711  movw     r1, #0x11d7
  0x080219a8: c0f20503  movt     r3, #5
  0x080219ac: 6350      str      r3, [r4, r1]
  0x080219ae: 41f2db11  movw     r1, #0x11db
  0x080219b2: 4ff4c803  mov.w    r3, #0x640000
  0x080219b6: 6350      str      r3, [r4, r1]
  0x080219b8: 0a23      movs     r3, #0xa
  0x080219ba: 41f2df11  movw     r1, #0x11df
  0x080219be: c0f2ee23  movt     r3, #0x2ee
  0x080219c2: 6350      str      r3, [r4, r1]
  0x080219c4: 40f23433  movw     r3, #0x334
  0x080219c8: 41f2e311  movw     r1, #0x11e3
  0x080219cc: c0f68043  movt     r3, #0xc80 ; =0x0C800334
  0x080219d0: 6350      str      r3, [r4, r1]
  0x080219d2: 0a23      movs     r3, #0xa
  0x080219d4: 41f2e711  movw     r1, #0x11e7
  0x080219d8: c0f21903  movt     r3, #0x19
  0x080219dc: 6350      str      r3, [r4, r1]
  0x080219de: fa23      movs     r3, #0xfa
  0x080219e0: 41f2eb11  movw     r1, #0x11eb
  0x080219e4: c0f21403  movt     r3, #0x14
  0x080219e8: 6350      str      r3, [r4, r1]
  0x080219ea: 6423      movs     r3, #0x64
  0x080219ec: 41f2ef11  movw     r1, #0x11ef
  0x080219f0: c0f2c803  movt     r3, #0xc8
  0x080219f4: 6350      str      r3, [r4, r1]
  0x080219f6: 41f2f311  movw     r1, #0x11f3
  0x080219fa: 6250      str      r2, [r4, r1]
  0x080219fc: 4022      movs     r2, #0x40
  0x080219fe: 41f2f711  movw     r1, #0x11f7
  0x08021a02: c0f26002  movt     r2, #0x60
  0x08021a06: 6250      str      r2, [r4, r1]
  0x08021a08: 41f2fb11  movw     r1, #0x11fb
  0x08021a0c: 4ff47a72  mov.w    r2, #0x3e8
  0x08021a10: 6250      str      r2, [r4, r1]
  0x08021a12: 0122      movs     r2, #1
  0x08021a14: 41f2ff11  movw     r1, #0x11ff
  0x08021a18: c1f64c52  movt     r2, #0x1d4c
  0x08021a1c: 6250      str      r2, [r4, r1]
  0x08021a1e: 40f2b042  movw     r2, #0x4b0
  0x08021a22: 41f20321  movw     r1, #0x1203
  0x08021a26: c0f20202  movt     r2, #2 ; =0x000204B0
  0x08021a2a: 6250      str      r2, [r4, r1]
  0x08021a2c: 41f20721  movw     r1, #0x1207
  0x08021a30: 6050      str      r0, [r4, r1]
  0x08021a32: 40f65a21  movw     r1, #0xa5a
  0x08021a36: 41f20b20  movw     r0, #0x120b
  0x08021a3a: c0f65a21  movt     r1, #0xa5a ; =0x0A5A0A5A
  0x08021a3e: 2150      str      r1, [r4, r0]
  0x08021a40: 40f20041  movw     r1, #0x400
  0x08021a44: 41f20f20  movw     r0, #0x120f
  0x08021a48: c0f21001  movt     r1, #0x10 ; =0x00100400
  0x08021a4c: 2150      str      r1, [r4, r0]
  0x08021a4e: 40f20011  movw     r1, #0x100
  0x08021a52: 41f21320  movw     r0, #0x1213
  0x08021a56: c0f25001  movt     r1, #0x50 ; =0x00500100
  0x08021a5a: c822      movs     r2, #0xc8
  0x08021a5c: 2150      str      r1, [r4, r0]
  0x08021a5e: 41f21720  movw     r0, #0x1217
  0x08021a62: c0f29602  movt     r2, #0x96
  0x08021a66: 2250      str      r2, [r4, r0]
  0x08021a68: 41f21b20  movw     r0, #0x121b
  0x08021a6c: 4ff44802  mov.w    r2, #0xc80000
  0x08021a70: 2250      str      r2, [r4, r0]
  0x08021a72: 41f21f20  movw     r0, #0x121f
  0x08021a76: 4ff48036  mov.w    r6, #0x10000
  0x08021a7a: 2650      str      r6, [r4, r0]
  0x08021a7c: 41f22320  movw     r0, #0x1223
  0x08021a80: 3222      movs     r2, #0x32
  0x08021a82: 2550      str      r5, [r4, r0]
  0x08021a84: 41f22720  movw     r0, #0x1227
  0x08021a88: c0f20a02  movt     r2, #0xa
  0x08021a8c: 2250      str      r2, [r4, r0]
  0x08021a8e: 41f22b20  movw     r0, #0x122b
  0x08021a92: 2150      str      r1, [r4, r0]
  0x08021a94: 41f22f20  movw     r0, #0x122f
  0x08021a98: 2044      add      r0, r4
  0x08021a9a: 1a21      movs     r1, #0x1a
  0x08021a9c: e9f71bf8  bl       #0x800aad6 ; __aeabi_memclr
  0x08021aa0: 0a21      movs     r1, #0xa
  0x08021aa2: 41f24920  movw     r0, #0x1249
  0x08021aa6: c0f21e01  movt     r1, #0x1e
  0x08021aaa: 2150      str      r1, [r4, r0]
  0x08021aac: 1421      movs     r1, #0x14
  0x08021aae: 41f24d20  movw     r0, #0x124d
  0x08021ab2: c0f20601  movt     r1, #6
  0x08021ab6: 2150      str      r1, [r4, r0]
  0x08021ab8: 6421      movs     r1, #0x64
  0x08021aba: 41f25120  movw     r0, #0x1251
  0x08021abe: c0f20501  movt     r1, #5
  0x08021ac2: 2150      str      r1, [r4, r0]
  0x08021ac4: 41f25520  movw     r0, #0x1255
  0x08021ac8: 1921      movs     r1, #0x19
  0x08021aca: 2152      strh     r1, [r4, r0]
  0x08021acc: 41f25720  movw     r0, #0x1257
  0x08021ad0: 2550      str      r5, [r4, r0]
  0x08021ad2: 41f25b20  movw     r0, #0x125b
  0x08021ad6: 2550      str      r5, [r4, r0]
  0x08021ad8: 41f25f20  movw     r0, #0x125f
  0x08021adc: 4ff07a71  mov.w    r1, #0x3e80000
  0x08021ae0: 2150      str      r1, [r4, r0]
  0x08021ae2: 41f26320  movw     r0, #0x1263
  0x08021ae6: 2550      str      r5, [r4, r0]
  0x08021ae8: 2044      add      r0, r4
  0x08021aea: 40f25231  movw     r1, #0x352
  0x08021aee: 4560      str      r5, [r0, #4]
  0x08021af0: 41f26b20  movw     r0, #0x126b
  0x08021af4: c0f20101  movt     r1, #1 ; =0x00010352
  0x08021af8: 2150      str      r1, [r4, r0]
  0x08021afa: 0121      movs     r1, #1
  0x08021afc: 41f26f20  movw     r0, #0x126f
  0x08021b00: c0f29011  movt     r1, #0x190
  0x08021b04: 2150      str      r1, [r4, r0]
  0x08021b06: 41f27320  movw     r0, #0x1273
  0x08021b0a: 4ff41671  mov.w    r1, #0x258
  0x08021b0e: 2152      strh     r1, [r4, r0]
  0x08021b10: 41f27520  movw     r0, #0x1275
  0x08021b14: 2044      add      r0, r4
  0x08021b16: 2e21      movs     r1, #0x2e
  0x08021b18: e8f7ddff  bl       #0x800aad6 ; __aeabi_memclr
  0x08021b1c: 40f24061  movw     r1, #0x640
  0x08021b20: 41f2a320  movw     r0, #0x12a3
  0x08021b24: c1f63801  movt     r1, #0x1838 ; =0x18380640
  0x08021b28: 2150      str      r1, [r4, r0]
  0x08021b2a: 41f2a720  movw     r0, #0x12a7
  0x08021b2e: 2550      str      r5, [r4, r0]
  0x08021b30: 2044      add      r0, r4
  0x08021b32: 4560      str      r5, [r0, #4]
  0x08021b34: 41f2af20  movw     r0, #0x12af
  0x08021b38: 2750      str      r7, [r4, r0]
  0x08021b3a: 41f2b320  movw     r0, #0x12b3
  0x08021b3e: 0021      movs     r1, #0
  0x08021b40: 2750      str      r7, [r4, r0]
  0x08021b42: 41f2b720  movw     r0, #0x12b7
  0x08021b46: c1f62111  movt     r1, #0x1921
  0x08021b4a: 2150      str      r1, [r4, r0]
  0x08021b4c: 0c21      movs     r1, #0xc
  0x08021b4e: 41f2bb20  movw     r0, #0x12bb
  0x08021b52: c1f62111  movt     r1, #0x1921
  0x08021b56: 2150      str      r1, [r4, r0]
  0x08021b58: 41f2bf20  movw     r0, #0x12bf
  0x08021b5c: 0c21      movs     r1, #0xc
  0x08021b5e: 2150      str      r1, [r4, r0]
  0x08021b60: 41f2c321  movw     r1, #0x12c3
  0x08021b64: 4ff00110  mov.w    r0, #0x10001
  0x08021b68: 6050      str      r0, [r4, r1]
  0x08021b6a: 41f2c721  movw     r1, #0x12c7
  0x08021b6e: 0022      movs     r2, #0
  0x08021b70: 6050      str      r0, [r4, r1]
  0x08021b72: 41f2cb21  movw     r1, #0x12cb
  0x08021b76: c1f26342  movt     r2, #0x1463
  0x08021b7a: 6250      str      r2, [r4, r1]
  0x08021b7c: 41f2cf21  movw     r1, #0x12cf
  0x08021b80: 8922      movs     r2, #0x89
  0x08021b82: 6250      str      r2, [r4, r1]
  0x08021b84: 48f20002  movw     r2, #0x8000
  0x08021b88: 41f2d321  movw     r1, #0x12d3
  0x08021b8c: c2f22c12  movt     r2, #0x212c ; =0x212C8000
  0x08021b90: 6250      str      r2, [r4, r1]
  0x08021b92: 8922      movs     r2, #0x89
  0x08021b94: 41f2d721  movw     r1, #0x12d7
  0x08021b98: c0f2ed12  movt     r2, #0x1ed
  0x08021b9c: 6250      str      r2, [r4, r1]
  0x08021b9e: 41f2db21  movw     r1, #0x12db
  0x08021ba2: 47f6ff72  movw     r2, #0x7fff
  0x08021ba6: 6250      str      r2, [r4, r1]
  0x08021ba8: 41f2df21  movw     r1, #0x12df
  0x08021bac: 4ff00052  mov.w    r2, #0x20000000
  0x08021bb0: 6250      str      r2, [r4, r1]
  0x08021bb2: 41f2e321  movw     r1, #0x12e3
  0x08021bb6: 4ff40052  mov.w    r2, #0x2000
  0x08021bba: 6250      str      r2, [r4, r1]
  0x08021bbc: 0022      movs     r2, #0
  0x08021bbe: 41f2e721  movw     r1, #0x12e7
  0x08021bc2: c3f67052  movt     r2, #0x3d70 ; =0x3D707FFF
  0x08021bc6: 6250      str      r2, [r4, r1]
  0x08021bc8: 41f2eb21  movw     r1, #0x12eb
  0x08021bcc: 4ff00222  mov.w    r2, #0x2000200
  0x08021bd0: 6250      str      r2, [r4, r1]
  0x08021bd2: 41f2ef21  movw     r1, #0x12ef
  0x08021bd6: 6050      str      r0, [r4, r1]
  0x08021bd8: 41f2f320  movw     r0, #0x12f3
  0x08021bdc: 2550      str      r5, [r4, r0]
  0x08021bde: 41f2f720  movw     r0, #0x12f7
  0x08021be2: a321      movs     r1, #0xa3
  0x08021be4: 2150      str      r1, [r4, r0]
  0x08021be6: 41f2fb20  movw     r0, #0x12fb
  0x08021bea: 4ff45221  mov.w    r1, #0xd2000
  0x08021bee: 2150      str      r1, [r4, r0]
  0x08021bf0: 41f2ff20  movw     r0, #0x12ff
  0x08021bf4: 2550      str      r5, [r4, r0]
  0x08021bf6: 41f20330  movw     r0, #0x1303
  0x08021bfa: 4ff40011  mov.w    r1, #0x200000
  0x08021bfe: 2150      str      r1, [r4, r0]
  0x08021c00: 0521      movs     r1, #5
  0x08021c02: 41f20730  movw     r0, #0x1307
  0x08021c06: c0f2c801  movt     r1, #0xc8
  0x08021c0a: 2150      str      r1, [r4, r0]
  0x08021c0c: 9621      movs     r1, #0x96
  0x08021c0e: 41f20b30  movw     r0, #0x130b
  0x08021c12: c0f24b01  movt     r1, #0x4b
  0x08021c16: 2150      str      r1, [r4, r0]
  0x08021c18: 40f63121  movw     r1, #0xa31
  0x08021c1c: 41f20f30  movw     r0, #0x130f
  0x08021c20: c0f24401  movt     r1, #0x44 ; =0x00440A31
  0x08021c24: 2150      str      r1, [r4, r0]
  0x08021c26: 40f23331  movw     r1, #0x333
  0x08021c2a: 41f21330  movw     r0, #0x1313
  0x08021c2e: c1f29601  movt     r1, #0x1096 ; =0x10960333
  0x08021c32: 2150      str      r1, [r4, r0]
  0x08021c34: 4421      movs     r1, #0x44
  0x08021c36: 41f21730  movw     r0, #0x1317
  0x08021c3a: c0f23331  movt     r1, #0x333
  0x08021c3e: 2150      str      r1, [r4, r0]
  0x08021c40: 41f21b30  movw     r0, #0x131b
  0x08021c44: 0121      movs     r1, #1
  0x08021c46: 2550      str      r5, [r4, r0]
  0x08021c48: 41f21f30  movw     r0, #0x131f
  0x08021c4c: c2f6b861  movt     r1, #0x2eb8
  0x08021c50: 2150      str      r1, [r4, r0]
  0x08021c52: 42f61461  movw     r1, #0x2e14
  0x08021c56: 41f22330  movw     r0, #0x1323
  0x08021c5a: c0f20101  movt     r1, #1 ; =0x00012E14
  0x08021c5e: 2150      str      r1, [r4, r0]
  0x08021c60: 41f22d30  movw     r0, #0x132d
  0x08021c64: 4ff4f011  mov.w    r1, #0x1e0000
  0x08021c68: 2150      str      r1, [r4, r0]
  0x08021c6a: 1e21      movs     r1, #0x1e
  0x08021c6c: 41f23130  movw     r0, #0x1331
  0x08021c70: c0f2c801  movt     r1, #0xc8
  0x08021c74: 2150      str      r1, [r4, r0]
  0x08021c76: 41f23530  movw     r0, #0x1335
  0x08021c7a: 40f6b831  movw     r1, #0xbb8
  0x08021c7e: 2150      str      r1, [r4, r0]
  0x08021c80: 41f23930  movw     r0, #0x1339
  0x08021c84: 40f65c71  movw     r1, #0xf5c
  0x08021c88: 2650      str      r6, [r4, r0]
  0x08021c8a: 41f23d30  movw     r0, #0x133d
  0x08021c8e: c0f63121  movt     r1, #0xa31 ; =0x0A310F5C
  0x08021c92: 2150      str      r1, [r4, r0]
  0x08021c94: 4421      movs     r1, #0x44
  0x08021c96: 41f24130  movw     r0, #0x1341
  0x08021c9a: c0f21e01  movt     r1, #0x1e
  0x08021c9e: 2150      str      r1, [r4, r0]
  0x08021ca0: 40f21851  movw     r1, #0x518
  0x08021ca4: 41f24530  movw     r0, #0x1345
  0x08021ca8: c0f22201  movt     r1, #0x22 ; =0x00220518
  0x08021cac: 2150      str      r1, [r4, r0]
  0x08021cae: 41f24930  movw     r0, #0x1349
  0x08021cb2: 24f80080  strh.w   r8, [r4, r0]
  0x08021cb6: 41f25330  movw     r0, #0x1353
  0x08021cba: 2550      str      r5, [r4, r0]
  0x08021cbc: 41f24f30  movw     r0, #0x134f
  0x08021cc0: 2550      str      r5, [r4, r0]
  0x08021cc2: 41f24b30  movw     r0, #0x134b
  0x08021cc6: 41f21b41  movw     r1, #0x141b
  0x08021cca: 2550      str      r5, [r4, r0]
  0x08021ccc: 41f25730  movw     r0, #0x1357
  0x08021cd0: c0f20c01  movt     r1, #0xc ; =0x000C141B
  0x08021cd4: 2150      str      r1, [r4, r0]
  0x08021cd6: 41f25b30  movw     r0, #0x135b
  0x08021cda: 2150      str      r1, [r4, r0]
  0x08021cdc: 41f25f30  movw     r0, #0x135f
  0x08021ce0: 2150      str      r1, [r4, r0]
  0x08021ce2: 41f26330  movw     r0, #0x1363
  0x08021ce6: 2044      add      r0, r4
  0x08021ce8: 4c21      movs     r1, #0x4c
  0x08021cea: e8f7f4fe  bl       #0x800aad6 ; __aeabi_memclr
  0x08021cee: 0f21      movs     r1, #0xf
  0x08021cf0: 41f2af30  movw     r0, #0x13af
  0x08021cf4: c0f29011  movt     r1, #0x190
  0x08021cf8: 2150      str      r1, [r4, r0]
  0x08021cfa: a521      movs     r1, #0xa5
  0x08021cfc: 41f2b330  movw     r0, #0x13b3
  0x08021d00: c0f20a01  movt     r1, #0xa
  0x08021d04: 2150      str      r1, [r4, r0]
  0x08021d06: 0121      movs     r1, #1
  0x08021d08: 41f2b730  movw     r0, #0x13b7
  0x08021d0c: c0f20a01  movt     r1, #0xa
  0x08021d10: 2150      str      r1, [r4, r0]
  0x08021d12: 0e21      movs     r1, #0xe
  0x08021d14: 41f2bb30  movw     r0, #0x13bb
  0x08021d18: c0f21901  movt     r1, #0x19
  0x08021d1c: 2150      str      r1, [r4, r0]
  0x08021d1e: 6421      movs     r1, #0x64
  0x08021d20: 41f2bf30  movw     r0, #0x13bf
  0x08021d24: c0f20a01  movt     r1, #0xa
  0x08021d28: 2150      str      r1, [r4, r0]
  0x08021d2a: 1e21      movs     r1, #0x1e
  0x08021d2c: 41f2c330  movw     r0, #0x13c3
  0x08021d30: c0f27f31  movt     r1, #0x37f
  0x08021d34: 2150      str      r1, [r4, r0]
  0x08021d36: 6d21      movs     r1, #0x6d
  0x08021d38: 41f2c730  movw     r0, #0x13c7
  0x08021d3c: c0f21401  movt     r1, #0x14
  0x08021d40: 2150      str      r1, [r4, r0]
  0x08021d42: 0021      movs     r1, #0
  0x08021d44: 41f2cb30  movw     r0, #0x13cb
  0x08021d48: c1f61231  movt     r1, #0x1b12
  0x08021d4c: 2150      str      r1, [r4, r0]
  0x08021d4e: 40f28f21  movw     r1, #0x28f
  0x08021d52: 41f2cf30  movw     r0, #0x13cf
  0x08021d56: c0f20901  movt     r1, #9 ; =0x0009028F
  0x08021d5a: 2150      str      r1, [r4, r0]
  0x08021d5c: 41f61231  movw     r1, #0x1b12
  0x08021d60: 41f2d330  movw     r0, #0x13d3
  0x08021d64: c0f23931  movt     r1, #0x339 ; =0x03391B12
  0x08021d68: 2150      str      r1, [r4, r0]
  0x08021d6a: 40f24a11  movw     r1, #0x14a
  0x08021d6e: 41f2d730  movw     r0, #0x13d7
  0x08021d72: c0f29421  movt     r1, #0x294 ; =0x0294014A
  0x08021d76: 2150      str      r1, [r4, r0]
  0x08021d78: 40f2f211  movw     r1, #0x1f2
  0x08021d7c: 41f2db30  movw     r0, #0x13db
  0x08021d80: c0f6e441  movt     r1, #0xce4 ; =0x0CE401F2
  0x08021d84: 2150      str      r1, [r4, r0]
  0x08021d86: 40f2dd71  movw     r1, #0x7dd
  0x08021d8a: 41f2df30  movw     r0, #0x13df
  0x08021d8e: c0f26c71  movt     r1, #0x76c ; =0x076C07DD
  0x08021d92: 2150      str      r1, [r4, r0]
  0x08021d94: 40f2bc21  movw     r1, #0x2bc
  0x08021d98: 41f2e330  movw     r0, #0x13e3
  0x08021d9c: c0f20101  movt     r1, #1 ; =0x000102BC
  0x08021da0: 2150      str      r1, [r4, r0]
  0x08021da2: 41f2e730  movw     r0, #0x13e7
  0x08021da6: 7821      movs     r1, #0x78
  0x08021da8: 2650      str      r6, [r4, r0]
  0x08021daa: 41f2eb30  movw     r0, #0x13eb
  0x08021dae: c0f23c01  movt     r1, #0x3c
  0x08021db2: 2150      str      r1, [r4, r0]
  0x08021db4: 0421      movs     r1, #4
  0x08021db6: 41f2ef30  movw     r0, #0x13ef
  0x08021dba: c0f20601  movt     r1, #6
  0x08021dbe: 0222      movs     r2, #2
  0x08021dc0: 2150      str      r1, [r4, r0]
  0x08021dc2: 41f2f330  movw     r0, #0x13f3
  0x08021dc6: c0f20302  movt     r2, #3
  0x08021dca: 2250      str      r2, [r4, r0]
  0x08021dcc: 0122      movs     r2, #1
  0x08021dce: 41f2f730  movw     r0, #0x13f7
  0x08021dd2: c0f20502  movt     r2, #5
  0x08021dd6: 2250      str      r2, [r4, r0]
  0x08021dd8: 41f2fb32  movw     r2, #0x13fb
  0x08021ddc: 0120      movs     r0, #1
  0x08021dde: a050      str      r0, [r4, r2]
  0x08021de0: 41f2ff32  movw     r2, #0x13ff
  0x08021de4: 4ff43023  mov.w    r3, #0xb0000
  0x08021de8: a350      str      r3, [r4, r2]
  0x08021dea: 41f20342  movw     r2, #0x1403
  0x08021dee: 8723      movs     r3, #0x87
  0x08021df0: a550      str      r5, [r4, r2]
  0x08021df2: 41f20742  movw     r2, #0x1407
  0x08021df6: c0f2a903  movt     r3, #0xa9
  0x08021dfa: a350      str      r3, [r4, r2]
  0x08021dfc: aa23      movs     r3, #0xaa
  0x08021dfe: 41f20b42  movw     r2, #0x140b
  0x08021e02: c0f2dc03  movt     r3, #0xdc
  0x08021e06: a350      str      r3, [r4, r2]
  0x08021e08: e623      movs     r3, #0xe6
  0x08021e0a: 41f20f42  movw     r2, #0x140f
  0x08021e0e: c0f22213  movt     r3, #0x122
  0x08021e12: a350      str      r3, [r4, r2]
  0x08021e14: 40f23613  movw     r3, #0x136
  0x08021e18: 41f21342  movw     r2, #0x1413
  0x08021e1c: c0f2a503  movt     r3, #0xa5 ; =0x00A50136
  0x08021e20: a350      str      r3, [r4, r2]
  0x08021e22: 1923      movs     r3, #0x19
  0x08021e24: 41f21742  movw     r2, #0x1417
  0x08021e28: c0f21403  movt     r3, #0x14
  0x08021e2c: a350      str      r3, [r4, r2]
  0x08021e2e: 0123      movs     r3, #1
  0x08021e30: 41f21b42  movw     r2, #0x141b
  0x08021e34: c0f21203  movt     r3, #0x12
  0x08021e38: a350      str      r3, [r4, r2]
  0x08021e3a: 0f23      movs     r3, #0xf
  0x08021e3c: 41f21f42  movw     r2, #0x141f
  0x08021e40: c0f20903  movt     r3, #9
  0x08021e44: a350      str      r3, [r4, r2]
  0x08021e46: 3223      movs     r3, #0x32
  0x08021e48: 41f22342  movw     r2, #0x1423
  0x08021e4c: c0f20f03  movt     r3, #0xf
  0x08021e50: a350      str      r3, [r4, r2]
  0x08021e52: 41f22742  movw     r2, #0x1427
  0x08021e56: a550      str      r5, [r4, r2]
  0x08021e58: 41f22b42  movw     r2, #0x142b
  0x08021e5c: 4ff4a013  mov.w    r3, #0x140000
  0x08021e60: a350      str      r3, [r4, r2]
  0x08021e62: 0223      movs     r3, #2
  0x08021e64: 41f22f42  movw     r2, #0x142f
  0x08021e68: c0f20703  movt     r3, #7
  0x08021e6c: a350      str      r3, [r4, r2]
  0x08021e6e: 0223      movs     r3, #2
  0x08021e70: 41f23342  movw     r2, #0x1433
  0x08021e74: c0f20503  movt     r3, #5
  0x08021e78: a350      str      r3, [r4, r2]
  0x08021e7a: 41f23742  movw     r2, #0x1437
  0x08021e7e: 1023      movs     r3, #0x10
  0x08021e80: a350      str      r3, [r4, r2]
  0x08021e82: 41f23b42  movw     r2, #0x143b
  0x08021e86: a052      strh     r0, [r4, r2]
  0x08021e88: 41f24542  movw     r2, #0x1445
  0x08021e8c: a550      str      r5, [r4, r2]
  0x08021e8e: 41f24142  movw     r2, #0x1441
  0x08021e92: a550      str      r5, [r4, r2]
  0x08021e94: 41f23d42  movw     r2, #0x143d
  0x08021e98: 0123      movs     r3, #1
  0x08021e9a: a550      str      r5, [r4, r2]
  0x08021e9c: 41f24942  movw     r2, #0x1449
  0x08021ea0: c0f22c13  movt     r3, #0x12c
  0x08021ea4: a350      str      r3, [r4, r2]
  0x08021ea6: 41f24d42  movw     r2, #0x144d
  0x08021eaa: fa23      movs     r3, #0xfa
  0x08021eac: a352      strh     r3, [r4, r2]
  0x08021eae: 41f24f42  movw     r2, #0x144f
  0x08021eb2: a550      str      r5, [r4, r2]
  0x08021eb4: 41f25342  movw     r2, #0x1453
  0x08021eb8: a550      str      r5, [r4, r2]
  0x08021eba: 41f25742  movw     r2, #0x1457
  0x08021ebe: a550      str      r5, [r4, r2]
  0x08021ec0: 41f25b42  movw     r2, #0x145b
  0x08021ec4: 4223      movs     r3, #0x42
  0x08021ec6: a550      str      r5, [r4, r2]
  0x08021ec8: 41f25f42  movw     r2, #0x145f
  0x08021ecc: c0f26403  movt     r3, #0x64
  0x08021ed0: a350      str      r3, [r4, r2]
  0x08021ed2: 41f26342  movw     r2, #0x1463
  0x08021ed6: 4ff0c873  mov.w    r3, #0x1900000
  0x08021eda: a350      str      r3, [r4, r2]
  0x08021edc: 0323      movs     r3, #3
  0x08021ede: 41f26742  movw     r2, #0x1467
  0x08021ee2: c0f21e03  movt     r3, #0x1e
  0x08021ee6: a350      str      r3, [r4, r2]
  0x08021ee8: 41f26b42  movw     r2, #0x146b
  0x08021eec: 4023      movs     r3, #0x40
  0x08021eee: a550      str      r5, [r4, r2]
  0x08021ef0: 41f26f42  movw     r2, #0x146f
  0x08021ef4: c0f6dc73  movt     r3, #0xfdc
  0x08021ef8: a350      str      r3, [r4, r2]
  0x08021efa: 41f27342  movw     r2, #0x1473
  0x08021efe: 4ff40003  mov.w    r3, #0x800000
  0x08021f02: a350      str      r3, [r4, r2]
  0x08021f04: 41f27742  movw     r2, #0x1477
  0x08021f08: 40f6dc73  movw     r3, #0xfdc
  0x08021f0c: a350      str      r3, [r4, r2]
  0x08021f0e: 40f20543  movw     r3, #0x405
  0x08021f12: 41f27b42  movw     r2, #0x147b
  0x08021f16: c0f20a03  movt     r3, #0xa ; =0x000A0405
  0x08021f1a: a350      str      r3, [r4, r2]
  0x08021f1c: 41f27f42  movw     r2, #0x147f
  0x08021f20: 4ff48023  mov.w    r3, #0x40000
  0x08021f24: a350      str      r3, [r4, r2]
  0x08021f26: 41f28342  movw     r2, #0x1483
  0x08021f2a: a150      str      r1, [r4, r2]
  0x08021f2c: 2f22      movs     r2, #0x2f
  0x08021f2e: 41f28741  movw     r1, #0x1487
  0x08021f32: c0f6b832  movt     r2, #0xbb8 ; =0x0BB81483
  0x08021f36: 6250      str      r2, [r4, r1]
  0x08021f38: 2822      movs     r2, #0x28
  0x08021f3a: 41f28b41  movw     r1, #0x148b
  0x08021f3e: c0f26c12  movt     r2, #0x16c
  0x08021f42: 6250      str      r2, [r4, r1]
  0x08021f44: 41f29741  movw     r1, #0x1497
  0x08021f48: 6552      strh     r5, [r4, r1]
  0x08021f4a: 41f29341  movw     r1, #0x1493
  0x08021f4e: 6550      str      r5, [r4, r1]
  0x08021f50: 41f28f41  movw     r1, #0x148f
  0x08021f54: 6550      str      r5, [r4, r1]
  0x08021f56: 41f29941  movw     r1, #0x1499
  0x08021f5a: 0222      movs     r2, #2
  0x08021f5c: 6250      str      r2, [r4, r1]
  0x08021f5e: 41f29d41  movw     r1, #0x149d
  0x08021f62: 0322      movs     r2, #3
  0x08021f64: 6650      str      r6, [r4, r1]
  0x08021f66: 41f2a141  movw     r1, #0x14a1
  0x08021f6a: c0f20202  movt     r2, #2
  0x08021f6e: 6250      str      r2, [r4, r1]
  0x08021f70: 41f23332  movw     r2, #0x1333
  0x08021f74: 41f2a541  movw     r1, #0x14a5
  0x08021f78: c0f20c02  movt     r2, #0xc ; =0x000C1333
  0x08021f7c: 6250      str      r2, [r4, r1]
  0x08021f7e: 41f2a941  movw     r1, #0x14a9
  0x08021f82: c822      movs     r2, #0xc8
  0x08021f84: 6250      str      r2, [r4, r1]
  0x08021f86: 41f2ad41  movw     r1, #0x14ad
  0x08021f8a: 4ff0fa72  mov.w    r2, #0x1f40000
  0x08021f8e: 6250      str      r2, [r4, r1]
  0x08021f90: 40f2bc22  movw     r2, #0x2bc
  0x08021f94: 41f2b141  movw     r1, #0x14b1
  0x08021f98: c0f25232  movt     r2, #0x352 ; =0x035202BC
  0x08021f9c: 6250      str      r2, [r4, r1]
  0x08021f9e: 43f68062  movw     r2, #0x3e80
  0x08021fa2: 41f2b541  movw     r1, #0x14b5
  0x08021fa6: c2f6e062  movt     r2, #0x2ee0 ; =0x2EE03E80
  0x08021faa: 6250      str      r2, [r4, r1]
  0x08021fac: 41f2b941  movw     r1, #0x14b9
  0x08021fb0: 4ff4fa52  mov.w    r2, #0x1f40
  0x08021fb4: 6250      str      r2, [r4, r1]
  0x08021fb6: 41f2bd41  movw     r1, #0x14bd
  0x08021fba: 40f2f412  movw     r2, #0x1f4
  0x08021fbe: 6550      str      r5, [r4, r1]
  0x08021fc0: 41f2c141  movw     r1, #0x14c1
  0x08021fc4: c0f2c802  movt     r2, #0xc8 ; =0x00C801F4
  0x08021fc8: 6250      str      r2, [r4, r1]
  0x08021fca: 41f2c541  movw     r1, #0x14c5
  0x08021fce: 0122      movs     r2, #1
  0x08021fd0: 6550      str      r5, [r4, r1]
  0x08021fd2: 41f2c941  movw     r1, #0x14c9
  0x08021fd6: c0f20302  movt     r2, #3
  0x08021fda: 6250      str      r2, [r4, r1]
  0x08021fdc: 41f2cd41  movw     r1, #0x14cd
  0x08021fe0: 4ff00312  mov.w    r2, #0x30003
  0x08021fe4: 6250      str      r2, [r4, r1]
  0x08021fe6: 41f2dd41  movw     r1, #0x14dd
  0x08021fea: 6552      strh     r5, [r4, r1]
  0x08021fec: 41f2d941  movw     r1, #0x14d9
  0x08021ff0: 6550      str      r5, [r4, r1]
  0x08021ff2: 41f2d541  movw     r1, #0x14d5
  0x08021ff6: 6550      str      r5, [r4, r1]
  0x08021ff8: 41f2d141  movw     r1, #0x14d1
  0x08021ffc: 0322      movs     r2, #3
  0x08021ffe: 6550      str      r5, [r4, r1]
  0x08022000: 41f2df41  movw     r1, #0x14df
  0x08022004: c0f22712  movt     r2, #0x127
  0x08022008: 6250      str      r2, [r4, r1]
  0x0802200a: 41f2e341  movw     r1, #0x14e3
  0x0802200e: b422      movs     r2, #0xb4
  0x08022010: 6252      strh     r2, [r4, r1]
  0x08022012: 41f2ed41  movw     r1, #0x14ed
  0x08022016: 6552      strh     r5, [r4, r1]
  0x08022018: 41f2e941  movw     r1, #0x14e9
  0x0802201c: 6550      str      r5, [r4, r1]
  0x0802201e: 41f2e541  movw     r1, #0x14e5
  0x08022022: 6550      str      r5, [r4, r1]
  0x08022024: 41f2ef41  movw     r1, #0x14ef
  0x08022028: 4ff4a672  mov.w    r2, #0x14c
  0x0802202c: 6250      str      r2, [r4, r1]
  0x0802202e: 41f2f341  movw     r1, #0x14f3
  0x08022032: 6050      str      r0, [r4, r1]
  0x08022034: 0121      movs     r1, #1
  0x08022036: 41f2f740  movw     r0, #0x14f7
  0x0802203a: c0f21901  movt     r1, #0x19 ; =0x001914F3
  0x0802203e: 2150      str      r1, [r4, r0]
  0x08022040: 41f2fb40  movw     r0, #0x14fb
  0x08022044: 2044      add      r0, r4
  0x08022046: 3421      movs     r1, #0x34
  0x08022048: e8f745fd  bl       #0x800aad6 ; __aeabi_memclr
  0x0802204c: bde8f081  pop.w    {r4, r5, r6, r7, r8, pc}

; ===========================================================================
; Function: profile3_memset_zero @ 0x08022050 (size=28 bytes, subsystem=flash_crc)
; Note:     MISFILED: memsets profile3 block 0x200050A5 length 0x50E [high]
; Callers:  flash_param_boot_load_verify
; Callees:  __aeabi_memclr
profile3_memset_zero:
  0x08022050: 80b5      push     {r7, lr}
  0x08022052: 44f28400  movw     r0, #0x4084
  0x08022056: c2f20000  movt     r0, #0x2000 ; =0x20004084 (g_param_store)
  0x0802205a: 41f22101  movw     r1, #0x1021
  0x0802205e: 0844      add      r0, r1
  0x08022060: 40f20e51  movw     r1, #0x50e
  0x08022064: e8f737fd  bl       #0x800aad6 ; __aeabi_memclr
  0x08022068: 80bd      pop      {r7, pc}
  0x0802206a: 0000      movs     r0, r0

; ===========================================================================
; Function: can_config_apply_flash_cmd @ 0x08022322 (size=404 bytes, subsystem=flash_crc)
; Note:     Applies CAN mailbox config to flash, forwards flash-save cmd [med]
; Callers:  main_state_machine_tick
; Callees:  __aeabi_memclr
can_config_apply_flash_cmd:
  0x08022322: f0b5      push     {r4, r5, r6, r7, lr}
  0x08022324: 81b0      sub      sp, #4
  0x08022326: 43f66835  movw     r5, #0x3b68
  0x0802232a: c2f20005  movt     r5, #0x2000 ; =0x20003B68 (g_ctrl_ctx)
  0x0802232e: 40f6ec14  movw     r4, #0x9ec
  0x08022332: b5f8ae02  ldrh.w   r0, [r5, #0x2ae]
  0x08022336: c2f20004  movt     r4, #0x2000 ; =0x200009EC (g_hw_state)
  0x0802233a: b5f8b112  ldrh.w   r1, [r5, #0x2b1]
  0x0802233e: 2080      strh     r0, [r4]
  0x08022340: b5f89502  ldrh.w   r0, [r5, #0x295]
  0x08022344: 6180      strh     r1, [r4, #2]
  0x08022346: d5f8d412  ldr.w    r1, [r5, #0x2d4]
  0x0802234a: a080      strh     r0, [r4, #4]
  0x0802234c: 0878      ldrb     r0, [r1]
  0x0802234e: 95f8e012  ldrb.w   r1, [r5, #0x2e0]
  0x08022352: a071      strb     r0, [r4, #6]
  0x08022354: 95f89402  ldrb.w   r0, [r5, #0x294]
  0x08022358: 44f28406  movw     r6, #0x4084
  0x0802235c: e171      strb     r1, [r4, #7]
  0x0802235e: 95f89c12  ldrb.w   r1, [r5, #0x29c]
  0x08022362: c2f20006  movt     r6, #0x2000 ; =0x20004084 (g_param_store)
  0x08022366: 2077      strb     r0, [r4, #0x1c]
  0x08022368: 96f8dc00  ldrb.w   r0, [r6, #0xdc]
  0x0802236c: a173      strb     r1, [r4, #0xe]
  0x0802236e: 95f89b12  ldrb.w   r1, [r5, #0x29b]
  0x08022372: e173      strb     r1, [r4, #0xf]
  0x08022374: e0b1      cbz      r0, #0x80223b0
  0x08022376: 0228      cmp      r0, #2
  0x08022378: 05d1      bne      #0x8022386
  0x0802237a: 44f65030  movw     r0, #0x4b50
  0x0802237e: 3044      add      r0, r6
  0x08022380: 4ff40071  mov.w    r1, #0x200
  0x08022384: 0ae0      b        #0x802239c
  0x08022386: 44f66230  movw     r0, #0x4b62
  0x0802238a: 3044      add      r0, r6
  0x0802238c: 2e21      movs     r1, #0x2e
  0x0802238e: e8f7a2fb  bl       #0x800aad6 ; __aeabi_memclr
  0x08022392: 44f6d030  movw     r0, #0x4bd0
  0x08022396: 3044      add      r0, r6
  0x08022398: 4ff4c071  mov.w    r1, #0x180
  0x0802239c: e8f79bfb  bl       #0x800aad6 ; __aeabi_memclr
  0x080223a0: 44f6d030  movw     r0, #0x4bd0
  0x080223a4: 4ff0ff31  mov.w    r1, #-1
  0x080223a8: 3150      str      r1, [r6, r0]
  0x080223aa: ff20      movs     r0, #0xff
  0x080223ac: 86f8dc00  strb.w   r0, [r6, #0xdc]
  0x080223b0: 44f65830  movw     r0, #0x4b58
  0x080223b4: 325a      ldrh     r2, [r6, r0]
  0x080223b6: b5f82413  ldrh.w   r1, [r5, #0x324]
  0x080223ba: 8a42      cmp      r2, r1
  0x080223bc: 71d0      beq      #0x80224a2
  0x080223be: 3152      strh     r1, [r6, r0]
  0x080223c0: b5f82603  ldrh.w   r0, [r5, #0x326]
  0x080223c4: d5f82833  ldr.w    r3, [r5, #0x328]
  0x080223c8: 44f65a31  movw     r1, #0x4b5a
  0x080223cc: d5e9cdce  ldrd     ip, lr, [r5, #0x334]
  0x080223d0: 7052      strh     r0, [r6, r1]
  0x080223d2: 44f65c30  movw     r0, #0x4b5c
  0x080223d6: 3350      str      r3, [r6, r0]
  0x080223d8: 44f69030  movw     r0, #0x4b90
  0x080223dc: 46f800c0  str.w    ip, [r6, r0]
  0x080223e0: 44f69430  movw     r0, #0x4b94
  0x080223e4: 46f800e0  str.w    lr, [r6, r0]
  0x080223e8: d5f83c03  ldr.w    r0, [r5, #0x33c]
  0x080223ec: 44f69831  movw     r1, #0x4b98
  0x080223f0: 7050      str      r0, [r6, r1]
  0x080223f2: d5f84003  ldr.w    r0, [r5, #0x340]
  0x080223f6: 44f69c31  movw     r1, #0x4b9c
  0x080223fa: 7050      str      r0, [r6, r1]
  0x080223fc: b5f84403  ldrh.w   r0, [r5, #0x344]
  0x08022400: 44f6a031  movw     r1, #0x4ba0
  0x08022404: 7052      strh     r0, [r6, r1]
  0x08022406: b5f84603  ldrh.w   r0, [r5, #0x346]
  0x0802240a: 44f6a431  movw     r1, #0x4ba4
  0x0802240e: 7052      strh     r0, [r6, r1]
  0x08022410: d5f84803  ldr.w    r0, [r5, #0x348]
  0x08022414: 44f6a633  movw     r3, #0x4ba6
  0x08022418: f050      str      r0, [r6, r3]
  0x0802241a: b5f84c03  ldrh.w   r0, [r5, #0x34c]
  0x0802241e: 44f6ac33  movw     r3, #0x4bac
  0x08022422: f052      strh     r0, [r6, r3]
  0x08022424: b5f84e03  ldrh.w   r0, [r5, #0x34e]
  0x08022428: 44f6aa33  movw     r3, #0x4baa
  0x0802242c: f052      strh     r0, [r6, r3]
  0x0802242e: b5f85003  ldrh.w   r0, [r5, #0x350]
  0x08022432: d5f82023  ldr.w    r2, [r5, #0x320]
  0x08022436: 44f6c233  movw     r3, #0x4bc2
  0x0802243a: 44f65437  movw     r7, #0x4b54
  0x0802243e: f052      strh     r0, [r6, r3]
  0x08022440: b5f85203  ldrh.w   r0, [r5, #0x352]
  0x08022444: f251      str      r2, [r6, r7]
  0x08022446: d5e9d512  ldrd     r1, r2, [r5, #0x354]
  0x0802244a: 44f6a233  movw     r3, #0x4ba2
  0x0802244e: f052      strh     r0, [r6, r3]
  0x08022450: 44f6b030  movw     r0, #0x4bb0
  0x08022454: 3150      str      r1, [r6, r0]
  0x08022456: 44f6b430  movw     r0, #0x4bb4
  0x0802245a: 3250      str      r2, [r6, r0]
  0x0802245c: b5f85c03  ldrh.w   r0, [r5, #0x35c]
  0x08022460: 44f6b831  movw     r1, #0x4bb8
  0x08022464: 7052      strh     r0, [r6, r1]
  0x08022466: d5f85e03  ldr.w    r0, [r5, #0x35e]
  0x0802246a: d5f86213  ldr.w    r1, [r5, #0x362]
  0x0802246e: 44f6ba37  movw     r7, #0x4bba
  0x08022472: d5f86623  ldr.w    r2, [r5, #0x366]
  0x08022476: f051      str      r0, [r6, r7]
  0x08022478: 44f6be30  movw     r0, #0x4bbe
  0x0802247c: d5f86a33  ldr.w    r3, [r5, #0x36a]
  0x08022480: 3150      str      r1, [r6, r0]
  0x08022482: 44f6c630  movw     r0, #0x4bc6
  0x08022486: 3250      str      r2, [r6, r0]
  0x08022488: 44f6ca30  movw     r0, #0x4bca
  0x0802248c: 3350      str      r3, [r6, r0]
  0x0802248e: 96f87200  ldrb.w   r0, [r6, #0x72]
  0x08022492: 96f87310  ldrb.w   r1, [r6, #0x73]
  0x08022496: 44f6d232  movw     r2, #0x4bd2
  0x0802249a: b052      strh     r0, [r6, r2]
  0x0802249c: 44f6d030  movw     r0, #0x4bd0
  0x080224a0: 3152      strh     r1, [r6, r0]
  0x080224a2: d5f87003  ldr.w    r0, [r5, #0x370]
  0x080224a6: 0178      ldrb     r1, [r0]
  0x080224a8: 19b1      cbz      r1, #0x80224b2
  0x080224aa: 84f84210  strb.w   r1, [r4, #0x42]
  0x080224ae: 0021      movs     r1, #0
  0x080224b0: 0170      strb     r1, [r0]
  0x080224b2: 01b0      add      sp, #4
  0x080224b4: f0bd      pop      {r4, r5, r6, r7, pc}
