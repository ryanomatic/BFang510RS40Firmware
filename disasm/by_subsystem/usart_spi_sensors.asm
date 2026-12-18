; Subsystem Disassembly: usart_spi_sensors.asm
; Re-generate via: python tools/disassemble.py

; ===========================================================================
; Function: usart3_init_9600 @ 0x08019892 (size=142 bytes, subsystem=usart_spi)
; Note:     USART3 9600 8N1 init [high]
; Callers:  usart3_tx_frame
; Callees:  hal_gpio_config_apply, afio_pin_remap_config, rcc_apb1enr_clock_cmd, sub_0801bff4, sub_0801c006, usart_it_config, usart_init_generic
; Periphs:  USART3->SR
usart3_init_9600:
  0x08019892: 70b5      push     {r4, r5, r6, lr}
  0x08019894: 86b0      sub      sp, #0x18
  0x08019896: 4ff48020  mov.w    r0, #0x40000
  0x0801989a: 0121      movs     r1, #1
  0x0801989c: 01f0e4f8  bl       #0x801aa68 ; rcc_apb1enr_clock_cmd
  0x080198a0: 44f60004  movw     r4, #0x4800
  0x080198a4: 40f20040  movw     r0, #0x400
  0x080198a8: c4f20004  movt     r4, #0x4000 ; =0x40004800 (USART3->SR)
  0x080198ac: c1f60300  movt     r0, #0x1803 ; =0x18030400
  0x080198b0: 04f54845  add.w    r5, r4, #0xc800
  0x080198b4: 05ae      add      r6, sp, #0x14
  0x080198b6: 0590      str      r0, [sp, #0x14]
  0x080198b8: 2846      mov      r0, r5
  0x080198ba: 3146      mov      r1, r6
  0x080198bc: f9f7e0fb  bl       #0x8013080 ; hal_gpio_config_apply
  0x080198c0: 4ff40060  mov.w    r0, #0x800
  0x080198c4: adf81400  strh.w   r0, [sp, #0x14]
  0x080198c8: 0420      movs     r0, #4
  0x080198ca: 8df81700  strb.w   r0, [sp, #0x17]
  0x080198ce: 2846      mov      r0, r5
  0x080198d0: 3146      mov      r1, r6
  0x080198d2: f9f7d5fb  bl       #0x8013080 ; hal_gpio_config_apply
  0x080198d6: 1020      movs     r0, #0x10
  0x080198d8: c0f21400  movt     r0, #0x14
  0x080198dc: 0121      movs     r1, #1
  0x080198de: f9f72dfc  bl       #0x801313c ; afio_pin_remap_config
  0x080198e2: 4ff41650  mov.w    r0, #0x2580
  0x080198e6: 0190      str      r0, [sp, #4]
  0x080198e8: 0020      movs     r0, #0
  0x080198ea: 4ff44021  mov.w    r1, #0xc0000
  0x080198ee: 0290      str      r0, [sp, #8]
  0x080198f0: 0391      str      r1, [sp, #0xc]
  0x080198f2: adf81000  strh.w   r0, [sp, #0x10]
  0x080198f6: 01a9      add      r1, sp, #4
  0x080198f8: 2046      mov      r0, r4
  0x080198fa: 02f0a8fb  bl       #0x801c04e ; usart_init_generic
  0x080198fe: 2046      mov      r0, r4
  0x08019900: 40f22551  movw     r1, #0x525
  0x08019904: 0022      movs     r2, #0
  0x08019906: 02f08bfb  bl       #0x801c020 ; usart_it_config
  0x0801990a: 2046      mov      r0, r4
  0x0801990c: 8021      movs     r1, #0x80
  0x0801990e: 0022      movs     r2, #0
  0x08019910: 02f079fb  bl       #0x801c006 ; sub_0801c006
  0x08019914: 2046      mov      r0, r4
  0x08019916: 0121      movs     r1, #1
  0x08019918: 02f06cfb  bl       #0x801bff4 ; sub_0801bff4
  0x0801991c: 06b0      add      sp, #0x18
  0x0801991e: 70bd      pop      {r4, r5, r6, pc}

; ===========================================================================
; Function: usart3_tx_frame @ 0x08019974 (size=554 bytes, subsystem=usart_spi)
; Note:     Wrap CAN frame in 55AA..0D + CRC16, DMA TX [high]
; Callers:  main_state_machine_tick, hw_sensor_comms_scheduler_1ms
; Callees:  memcpy, sub_080113a6, sub_080113b6, sub_080114cc, sub_0801152a, usart3_init_9600, usart3_deinit_pins, 0x080199D6, 0x08019AD6, 0x08019B16, 0x08019B20, crc16_calc ...
; Periphs:  DMA1+0x1C, USART3->SR
usart3_tx_frame:
  0x08019974: 2de9f041  push.w   {r4, r5, r6, r7, r8, lr}
  0x08019978: 43f23476  movw     r6, #0x3734
  0x0801997c: 40f6ec17  movw     r7, #0x9ec
  0x08019980: c2f20006  movt     r6, #0x2000 ; =0x20003734 (g_bss_20003734)
  0x08019984: c2f20007  movt     r7, #0x2000 ; =0x200009EC (g_hw_state)
  0x08019988: b6f83300  ldrh.w   r0, [r6, #0x33]
  0x0801998c: b7f84413  ldrh.w   r1, [r7, #0x344]
  0x08019990: 0130      adds     r0, #1
  0x08019992: a6f83300  strh.w   r0, [r6, #0x33]
  0x08019996: b182      strh     r1, [r6, #0x14]
  0x08019998: 59b1      cbz      r1, #0x80199b2
  0x0801999a: 96f82800  ldrb.w   r0, [r6, #0x28]
  0x0801999e: 0021      movs     r1, #0
  0x080199a0: a6f83b10  strh.w   r1, [r6, #0x3b]
  0x080199a4: d0b9      cbnz     r0, #0x80199dc
  0x080199a6: 0120      movs     r0, #1
  0x080199a8: 86f82800  strb.w   r0, [r6, #0x28]
  0x080199ac: fff771ff  bl       #0x8019892 ; usart3_init_9600
  0x080199b0: 14e0      b        #0x80199dc
  0x080199b2: b6f83b00  ldrh.w   r0, [r6, #0x3b]
  0x080199b6: 41f28931  movw     r1, #0x1389
  0x080199ba: 8842      cmp      r0, r1
  0x080199bc: 0bd3      blo      #0x80199d6
  0x080199be: 96f82800  ldrb.w   r0, [r6, #0x28]
  0x080199c2: 0024      movs     r4, #0
  0x080199c4: 0128      cmp      r0, #1
  0x080199c6: a6f83b40  strh.w   r4, [r6, #0x3b]
  0x080199ca: 07d1      bne      #0x80199dc
  0x080199cc: fff7a8ff  bl       #0x8019920 ; usart3_deinit_pins
  0x080199d0: 86f82840  strb.w   r4, [r6, #0x28]
  0x080199d4: 02e0      b        #0x80199dc
  0x080199d6: 0130      adds     r0, #1
  0x080199d8: a6f83b00  strh.w   r0, [r6, #0x3b]
  0x080199dc: 96f84600  ldrb.w   r0, [r6, #0x46]
  0x080199e0: 0128      cmp      r0, #1
  0x080199e2: 3bd0      beq      #0x8019a5c
  0x080199e4: 0028      cmp      r0, #0
  0x080199e6: 76d1      bne      #0x8019ad6
  0x080199e8: 40f21c08  movw     r8, #0x1c
  0x080199ec: c4f20208  movt     r8, #0x4002 ; =0x4002001C (DMA1+0x1C)
  0x080199f0: 4046      mov      r0, r8
  0x080199f2: 0021      movs     r1, #0
  0x080199f4: f7f7dffc  bl       #0x80113b6 ; sub_080113b6
  0x080199f8: b08a      ldrh     r0, [r6, #0x14]
  0x080199fa: 0028      cmp      r0, #0
  0x080199fc: 6bd0      beq      #0x8019ad6
  0x080199fe: 97f84a53  ldrb.w   r5, [r7, #0x34a]
  0x08019a02: 4ff6ff70  movw     r0, #0xffff
  0x08019a06: d7f84643  ldr.w    r4, [r7, #0x346]
  0x08019a0a: c6f82f00  str.w    r0, [r6, #0x2f]
  0x08019a0e: 4af65520  movw     r0, #0xaa55
  0x08019a12: f082      strh     r0, [r6, #0x16]
  0x08019a14: b461      str      r4, [r6, #0x18]
  0x08019a16: 3577      strb     r5, [r6, #0x1c]
  0x08019a18: 35b1      cbz      r5, #0x8019a28
  0x08019a1a: 06f11d00  add.w    r0, r6, #0x1d
  0x08019a1e: 07f24b31  addw     r1, r7, #0x34b
  0x08019a22: 2a46      mov      r2, r5
  0x08019a24: f1f712f8  bl       #0x800aa4c ; memcpy
  0x08019a28: a0b2      uxth     r0, r4
  0x08019a2a: 44f20101  movw     r1, #0x4001
  0x08019a2e: 8842      cmp      r0, r1
  0x08019a30: 53d1      bne      #0x8019ada
  0x08019a32: 0020      movs     r0, #0
  0x08019a34: 002d      cmp      r5, #0
  0x08019a36: c6f83d00  str.w    r0, [r6, #0x3d]
  0x08019a3a: 6ad0      beq      #0x8019b12
  0x08019a3c: 0021      movs     r1, #0
  0x08019a3e: 0020      movs     r0, #0
  0x08019a40: 7a18      adds     r2, r7, r1
  0x08019a42: cb43      mvns     r3, r1
  0x08019a44: 92f84b23  ldrb.w   r2, [r2, #0x34b]
  0x08019a48: 2b44      add      r3, r5
  0x08019a4a: db00      lsls     r3, r3, #3
  0x08019a4c: 9a40      lsls     r2, r3
  0x08019a4e: 0131      adds     r1, #1
  0x08019a50: 8d42      cmp      r5, r1
  0x08019a52: 1044      add      r0, r2
  0x08019a54: f4d1      bne      #0x8019a40
  0x08019a56: c6f83d00  str.w    r0, [r6, #0x3d]
  0x08019a5a: 40e0      b        #0x8019ade
  0x08019a5c: 2020      movs     r0, #0x20
  0x08019a5e: f7f735fd  bl       #0x80114cc ; sub_080114cc
  0x08019a62: 0128      cmp      r0, #1
  0x08019a64: 17d1      bne      #0x8019a96
  0x08019a66: 0024      movs     r4, #0
  0x08019a68: 2020      movs     r0, #0x20
  0x08019a6a: a6f83140  strh.w   r4, [r6, #0x31]
  0x08019a6e: f7f79afc  bl       #0x80113a6 ; sub_080113a6
  0x08019a72: 1c20      movs     r0, #0x1c
  0x08019a74: c4f20200  movt     r0, #0x4002
  0x08019a78: 0021      movs     r1, #0
  0x08019a7a: f7f79cfc  bl       #0x80113b6 ; sub_080113b6
  0x08019a7e: 44f60000  movw     r0, #0x4800
  0x08019a82: c4f20000  movt     r0, #0x4000 ; =0x40004800 (USART3->SR)
  0x08019a86: 8021      movs     r1, #0x80
  0x08019a88: 0022      movs     r2, #0
  0x08019a8a: 02f0bcfa  bl       #0x801c006 ; sub_0801c006
  0x08019a8e: 86f84640  strb.w   r4, [r6, #0x46]
  0x08019a92: c7f84643  str.w    r4, [r7, #0x346]
  0x08019a96: b6f83100  ldrh.w   r0, [r6, #0x31]
  0x08019a9a: 0130      adds     r0, #1
  0x08019a9c: 81b2      uxth     r1, r0
  0x08019a9e: 6529      cmp      r1, #0x65
  0x08019aa0: a6f83100  strh.w   r0, [r6, #0x31]
  0x08019aa4: 17d3      blo      #0x8019ad6
  0x08019aa6: 0024      movs     r4, #0
  0x08019aa8: 1020      movs     r0, #0x10
  0x08019aaa: a6f83140  strh.w   r4, [r6, #0x31]
  0x08019aae: f7f77afc  bl       #0x80113a6 ; sub_080113a6
  0x08019ab2: 1c20      movs     r0, #0x1c
  0x08019ab4: c4f20200  movt     r0, #0x4002
  0x08019ab8: 0021      movs     r1, #0
  0x08019aba: f7f77cfc  bl       #0x80113b6 ; sub_080113b6
  0x08019abe: 44f60000  movw     r0, #0x4800
  0x08019ac2: c4f20000  movt     r0, #0x4000 ; =0x40004800 (USART3->SR)
  0x08019ac6: 8021      movs     r1, #0x80
  0x08019ac8: 0022      movs     r2, #0
  0x08019aca: 02f09cfa  bl       #0x801c006 ; sub_0801c006
  0x08019ace: 86f84640  strb.w   r4, [r6, #0x46]
  0x08019ad2: c7f84643  str.w    r4, [r7, #0x346]
  0x08019ad6: bde8f081  pop.w    {r4, r5, r6, r7, r8, pc}
  0x08019ada: d6f83d00  ldr.w    r0, [r6, #0x3d]
  0x08019ade: c0b1      cbz      r0, #0x8019b12
  0x08019ae0: b7f84803  ldrh.w   r0, [r7, #0x348]
  0x08019ae4: 00f00700  and      r0, r0, #7
  0x08019ae8: 0628      cmp      r0, #6
  0x08019aea: 44d0      beq      #0x8019b76
  0x08019aec: 0528      cmp      r0, #5
  0x08019aee: 10d1      bne      #0x8019b12
  0x08019af0: 291d      adds     r1, r5, #4
  0x08019af2: cab2      uxtb     r2, r1
  0x08019af4: 052a      cmp      r2, #5
  0x08019af6: 3483      strh     r4, [r6, #0x18]
  0x08019af8: f174      strb     r1, [r6, #0x13]
  0x08019afa: 0cd3      blo      #0x8019b16
  0x08019afc: 06f11a00  add.w    r0, r6, #0x1a
  0x08019b00: 043a      subs     r2, #4
  0x08019b02: 00bf      nop      
  0x08019b04: c378      ldrb     r3, [r0, #3]
  0x08019b06: 013a      subs     r2, #1
  0x08019b08: 0370      strb     r3, [r0]
  0x08019b0a: 00f10100  add.w    r0, r0, #1
  0x08019b0e: f9d1      bne      #0x8019b04
  0x08019b10: 01e0      b        #0x8019b16
  0x08019b12: e91d      adds     r1, r5, #7
  0x08019b14: f174      strb     r1, [r6, #0x13]
  0x08019b16: b6f82f00  ldrh.w   r0, [r6, #0x2f]
  0x08019b1a: 0906      lsls     r1, r1, #0x18
  0x08019b1c: 0cd0      beq      #0x8019b38
  0x08019b1e: 0024      movs     r4, #0
  0x08019b20: 3119      adds     r1, r6, r4
  0x08019b22: 897d      ldrb     r1, [r1, #0x16]
  0x08019b24: 80b2      uxth     r0, r0
  0x08019b26: 00f0f9fd  bl       #0x801a71c ; crc16_calc
  0x08019b2a: f17c      ldrb     r1, [r6, #0x13]
  0x08019b2c: 0134      adds     r4, #1
  0x08019b2e: 8c42      cmp      r4, r1
  0x08019b30: a6f82f00  strh.w   r0, [r6, #0x2f]
  0x08019b34: f4d3      blo      #0x8019b20
  0x08019b36: 00e0      b        #0x8019b3a
  0x08019b38: 0021      movs     r1, #0
  0x08019b3a: 7218      adds     r2, r6, r1
  0x08019b3c: b7f84433  ldrh.w   r3, [r7, #0x344]
  0x08019b40: d082      strh     r0, [r2, #0x16]
  0x08019b42: 0d20      movs     r0, #0xd
  0x08019b44: 1076      strb     r0, [r2, #0x18]
  0x08019b46: 581e      subs     r0, r3, #1
  0x08019b48: a7f84403  strh.w   r0, [r7, #0x344]
  0x08019b4c: 0331      adds     r1, #3
  0x08019b4e: 4046      mov      r0, r8
  0x08019b50: f7f7ebfc  bl       #0x801152a ; sub_0801152a
  0x08019b54: 4046      mov      r0, r8
  0x08019b56: 0121      movs     r1, #1
  0x08019b58: 0124      movs     r4, #1
  0x08019b5a: f7f72cfc  bl       #0x80113b6 ; sub_080113b6
  0x08019b5e: 44f60000  movw     r0, #0x4800
  0x08019b62: c4f20000  movt     r0, #0x4000 ; =0x40004800 (USART3->SR)
  0x08019b66: 8021      movs     r1, #0x80
  0x08019b68: 0122      movs     r2, #1
  0x08019b6a: 02f04cfa  bl       #0x801c006 ; sub_0801c006
  0x08019b6e: 86f84640  strb.w   r4, [r6, #0x46]
  0x08019b72: bde8f081  pop.w    {r4, r5, r6, r7, r8, pc}
  0x08019b76: a91d      adds     r1, r5, #6
  0x08019b78: c8b2      uxtb     r0, r1
  0x08019b7a: 4ff0ff32  mov.w    r2, #-1
  0x08019b7e: 0728      cmp      r0, #7
  0x08019b80: f174      strb     r1, [r6, #0x13]
  0x08019b82: b261      str      r2, [r6, #0x18]
  0x08019b84: c7d3      blo      #0x8019b16
  0x08019b86: 06f11c02  add.w    r2, r6, #0x1c
  0x08019b8a: 0638      subs     r0, #6
  0x08019b8c: 1346      mov      r3, r2
  0x08019b8e: 00bf      nop      
  0x08019b90: 13f8015f  ldrb     r5, [r3, #1]!
  0x08019b94: 0138      subs     r0, #1
  0x08019b96: 1570      strb     r5, [r2]
  0x08019b98: 1a46      mov      r2, r3
  0x08019b9a: f9d1      bne      #0x8019b90
  0x08019b9c: bbe7      b        #0x8019b16

; ===========================================================================
; Function: usart3_dma_tx_setup @ 0x08019B9E (size=102 bytes, subsystem=usart_spi)
; Note:     DMA1 channel 2 TX setup for USART3 DR [high]
; Callers:  system_app_init
; Callees:  sub_080113b6, dma_channel_deinit, sub_080114e2, memset_wrapper_0x2c, rcc_ahb_clock_cmd
; Periphs:  USART3->DR
usart3_dma_tx_setup:
  0x08019b9e: b0b5      push     {r4, r5, r7, lr}
  0x08019ba0: 8cb0      sub      sp, #0x30
  0x08019ba2: 0120      movs     r0, #1
  0x08019ba4: 0121      movs     r1, #1
  0x08019ba6: 00f053ff  bl       #0x801aa50 ; rcc_ahb_clock_cmd
  0x08019baa: 1c24      movs     r4, #0x1c
  0x08019bac: c4f20204  movt     r4, #0x4002
  0x08019bb0: 2046      mov      r0, r4
  0x08019bb2: f7f70bfc  bl       #0x80113cc ; dma_channel_deinit
  0x08019bb6: 01ad      add      r5, sp, #4
  0x08019bb8: 2846      mov      r0, r5
  0x08019bba: f7f7b8fc  bl       #0x801152e ; memset_wrapper_0x2c
  0x08019bbe: 44f60400  movw     r0, #0x4804
  0x08019bc2: c4f20000  movt     r0, #0x4000 ; =0x40004804 (USART3->DR)
  0x08019bc6: 0190      str      r0, [sp, #4]
  0x08019bc8: 43f23470  movw     r0, #0x3734
  0x08019bcc: c2f20000  movt     r0, #0x2000 ; =0x20003734 (g_bss_20003734)
  0x08019bd0: 1630      adds     r0, #0x16
  0x08019bd2: 0290      str      r0, [sp, #8]
  0x08019bd4: 1020      movs     r0, #0x10
  0x08019bd6: 0390      str      r0, [sp, #0xc]
  0x08019bd8: 0020      movs     r0, #0
  0x08019bda: 8021      movs     r1, #0x80
  0x08019bdc: cde90400  strd     r0, r0, [sp, #0x10]
  0x08019be0: cde90610  strd     r1, r0, [sp, #0x18]
  0x08019be4: 4ff48051  mov.w    r1, #0x1000
  0x08019be8: cde90800  strd     r0, r0, [sp, #0x20]
  0x08019bec: cde90a10  strd     r1, r0, [sp, #0x28]
  0x08019bf0: 2046      mov      r0, r4
  0x08019bf2: 2946      mov      r1, r5
  0x08019bf4: f7f775fc  bl       #0x80114e2 ; sub_080114e2
  0x08019bf8: 2046      mov      r0, r4
  0x08019bfa: 0021      movs     r1, #0
  0x08019bfc: f7f7dbfb  bl       #0x80113b6 ; sub_080113b6
  0x08019c00: 0cb0      add      sp, #0x30
  0x08019c02: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: rcc_reset_by_periph_base @ 0x0801B77C (size=560 bytes, subsystem=usart_spi)
; Note:     APB1/APB2 reset pulse by peripheral base (not SPI-specific) [high]
; Callers:  tim1_pwm_init, tim2_ch4_pwm_init, tim3_pwm_input_init, tim5_pwm_input_init, tim8_encoder_init
; Callees:  rcc_apb1rstr_reset_cmd, rcc_apb2rstr_reset_cmd, 0x0801B7DC, 0x0801B816, 0x0801B880
; Periphs:  SPI1+0x3FF, TIM1->CR1, TIM10+0x0, TIM11+0x0, TIM12+0x0, TIM13+0x0, TIM13+0x3FF, TIM14+0x0, TIM3+0x0, TIM3+0x3FF, TIM4+0x0, TIM5+0x0 ...
rcc_reset_by_periph_base:
  0x0801b77c: 80b5      push     {r7, lr}
  0x0801b77e: 41f6ff71  movw     r1, #0x1fff
  0x0801b782: c4f20001  movt     r1, #0x4000 ; =0x40001FFF (TIM13+0x3FF)
  0x0801b786: 8842      cmp      r0, r1
  0x0801b788: 28dd      ble      #0x801b7dc
  0x0801b78a: 44f2ff31  movw     r1, #0x43ff
  0x0801b78e: c4f20101  movt     r1, #0x4001 ; =0x400143FF
  0x0801b792: 8842      cmp      r0, r1
  0x0801b794: 3fdd      ble      #0x801b816
  0x0801b796: 44f6ff31  movw     r1, #0x4bff
  0x0801b79a: c4f20101  movt     r1, #0x4001 ; =0x40014BFF
  0x0801b79e: 8842      cmp      r0, r1
  0x0801b7a0: 6edd      ble      #0x801b880
  0x0801b7a2: 44f60041  movw     r1, #0x4c00
  0x0801b7a6: c4f20101  movt     r1, #0x4001 ; =0x40014C00 (TIM9+0x0)
  0x0801b7aa: 8842      cmp      r0, r1
  0x0801b7ac: 00f0b580  beq.w    #0x801b91a
  0x0801b7b0: 45f20001  movw     r1, #0x5000
  0x0801b7b4: c4f20101  movt     r1, #0x4001 ; =0x40015000 (TIM10+0x0)
  0x0801b7b8: 8842      cmp      r0, r1
  0x0801b7ba: 00f0b680  beq.w    #0x801b92a
  0x0801b7be: 45f20041  movw     r1, #0x5400
  0x0801b7c2: c4f20101  movt     r1, #0x4001 ; =0x40015400 (TIM11+0x0)
  0x0801b7c6: 8842      cmp      r0, r1
  0x0801b7c8: 18bf      it       ne
  0x0801b7ca: 80bd      popne    {r7, pc}
  0x0801b7cc: 4ff40010  mov.w    r0, #0x200000
  0x0801b7d0: 0121      movs     r1, #1
  0x0801b7d2: fff76df9  bl       #0x801aab0 ; rcc_apb2rstr_reset_cmd
  0x0801b7d6: 4ff40010  mov.w    r0, #0x200000
  0x0801b7da: d7e0      b        #0x801b98c
  0x0801b7dc: 40f6ff71  movw     r1, #0xfff
  0x0801b7e0: c4f20001  movt     r1, #0x4000 ; =0x40000FFF (TIM5+0x3FF)
  0x0801b7e4: 8842      cmp      r0, r1
  0x0801b7e6: 32dc      bgt      #0x801b84e
  0x0801b7e8: 40f2ff71  movw     r1, #0x7ff
  0x0801b7ec: c4f20001  movt     r1, #0x4000 ; =0x400007FF (TIM3+0x3FF)
  0x0801b7f0: 8842      cmp      r0, r1
  0x0801b7f2: 5adc      bgt      #0x801b8aa
  0x0801b7f4: b0f1804f  cmp.w    r0, #0x40000000
  0x0801b7f8: 00f09f80  beq.w    #0x801b93a
  0x0801b7fc: 40f20041  movw     r1, #0x400
  0x0801b800: c4f20001  movt     r1, #0x4000 ; =0x40000400 (TIM3+0x0)
  0x0801b804: 8842      cmp      r0, r1
  0x0801b806: 40f0d080  bne.w    #0x801b9aa
  0x0801b80a: 0220      movs     r0, #2
  0x0801b80c: 0121      movs     r1, #1
  0x0801b80e: fff737f9  bl       #0x801aa80 ; rcc_apb1rstr_reset_cmd
  0x0801b812: 0220      movs     r0, #2
  0x0801b814: c4e0      b        #0x801b9a0
  0x0801b816: 43f2ff31  movw     r1, #0x33ff
  0x0801b81a: c4f20101  movt     r1, #0x4001 ; =0x400133FF (SPI1+0x3FF)
  0x0801b81e: 8842      cmp      r0, r1
  0x0801b820: 55dc      bgt      #0x801b8ce
  0x0801b822: 42f20001  movw     r1, #0x2000
  0x0801b826: c4f20001  movt     r1, #0x4000 ; =0x40002000 (TIM14+0x0)
  0x0801b82a: 8842      cmp      r0, r1
  0x0801b82c: 00f08b80  beq.w    #0x801b946
  0x0801b830: 42f60041  movw     r1, #0x2c00
  0x0801b834: c4f20101  movt     r1, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x0801b838: 8842      cmp      r0, r1
  0x0801b83a: 40f0b680  bne.w    #0x801b9aa
  0x0801b83e: 4ff40060  mov.w    r0, #0x800
  0x0801b842: 0121      movs     r1, #1
  0x0801b844: fff734f9  bl       #0x801aab0 ; rcc_apb2rstr_reset_cmd
  0x0801b848: 4ff40060  mov.w    r0, #0x800
  0x0801b84c: 9ee0      b        #0x801b98c
  0x0801b84e: 41f2ff71  movw     r1, #0x17ff
  0x0801b852: c4f20001  movt     r1, #0x4000 ; =0x400017FF (TIM7+0x3FF)
  0x0801b856: 8842      cmp      r0, r1
  0x0801b858: 4ddc      bgt      #0x801b8f6
  0x0801b85a: 41f20001  movw     r1, #0x1000
  0x0801b85e: c4f20001  movt     r1, #0x4000 ; =0x40001000 (TIM6+0x0)
  0x0801b862: 8842      cmp      r0, r1
  0x0801b864: 77d0      beq      #0x801b956
  0x0801b866: 41f20041  movw     r1, #0x1400
  0x0801b86a: c4f20001  movt     r1, #0x4000 ; =0x40001400 (TIM7+0x0)
  0x0801b86e: 8842      cmp      r0, r1
  0x0801b870: 40f09b80  bne.w    #0x801b9aa
  0x0801b874: 2020      movs     r0, #0x20
  0x0801b876: 0121      movs     r1, #1
  0x0801b878: fff702f9  bl       #0x801aa80 ; rcc_apb1rstr_reset_cmd
  0x0801b87c: 2020      movs     r0, #0x20
  0x0801b87e: 8fe0      b        #0x801b9a0
  0x0801b880: 44f20041  movw     r1, #0x4400
  0x0801b884: c4f20101  movt     r1, #0x4001 ; =0x40014400
  0x0801b888: 8842      cmp      r0, r1
  0x0801b88a: 6ad0      beq      #0x801b962
  0x0801b88c: 44f60001  movw     r1, #0x4800
  0x0801b890: c4f20101  movt     r1, #0x4001 ; =0x40014800
  0x0801b894: 8842      cmp      r0, r1
  0x0801b896: 40f08880  bne.w    #0x801b9aa
  0x0801b89a: 4ff48020  mov.w    r0, #0x40000
  0x0801b89e: 0121      movs     r1, #1
  0x0801b8a0: fff706f9  bl       #0x801aab0 ; rcc_apb2rstr_reset_cmd
  0x0801b8a4: 4ff48020  mov.w    r0, #0x40000
  0x0801b8a8: 70e0      b        #0x801b98c
  0x0801b8aa: 40f60001  movw     r1, #0x800
  0x0801b8ae: c4f20001  movt     r1, #0x4000 ; =0x40000800 (TIM4+0x0)
  0x0801b8b2: 8842      cmp      r0, r1
  0x0801b8b4: 5dd0      beq      #0x801b972
  0x0801b8b6: 40f60041  movw     r1, #0xc00
  0x0801b8ba: c4f20001  movt     r1, #0x4000 ; =0x40000C00 (TIM5+0x0)
  0x0801b8be: 8842      cmp      r0, r1
  0x0801b8c0: 73d1      bne      #0x801b9aa
  0x0801b8c2: 0820      movs     r0, #8
  0x0801b8c4: 0121      movs     r1, #1
  0x0801b8c6: fff7dbf8  bl       #0x801aa80 ; rcc_apb1rstr_reset_cmd
  0x0801b8ca: 0820      movs     r0, #8
  0x0801b8cc: 68e0      b        #0x801b9a0
  0x0801b8ce: 43f20041  movw     r1, #0x3400
  0x0801b8d2: c4f20101  movt     r1, #0x4001 ; =0x40013400 (TIM8->CR1)
  0x0801b8d6: 8842      cmp      r0, r1
  0x0801b8d8: 51d0      beq      #0x801b97e
  0x0801b8da: 44f20001  movw     r1, #0x4000
  0x0801b8de: c4f20101  movt     r1, #0x4001 ; =0x40014000
  0x0801b8e2: 8842      cmp      r0, r1
  0x0801b8e4: 61d1      bne      #0x801b9aa
  0x0801b8e6: 4ff48030  mov.w    r0, #0x10000
  0x0801b8ea: 0121      movs     r1, #1
  0x0801b8ec: fff7e0f8  bl       #0x801aab0 ; rcc_apb2rstr_reset_cmd
  0x0801b8f0: 4ff48030  mov.w    r0, #0x10000
  0x0801b8f4: 4ae0      b        #0x801b98c
  0x0801b8f6: 41f60001  movw     r1, #0x1800
  0x0801b8fa: c4f20001  movt     r1, #0x4000 ; =0x40001800 (TIM12+0x0)
  0x0801b8fe: 8842      cmp      r0, r1
  0x0801b900: 49d0      beq      #0x801b996
  0x0801b902: 41f60041  movw     r1, #0x1c00
  0x0801b906: c4f20001  movt     r1, #0x4000 ; =0x40001C00 (TIM13+0x0)
  0x0801b90a: 8842      cmp      r0, r1
  0x0801b90c: 4dd1      bne      #0x801b9aa
  0x0801b90e: 8020      movs     r0, #0x80
  0x0801b910: 0121      movs     r1, #1
  0x0801b912: fff7b5f8  bl       #0x801aa80 ; rcc_apb1rstr_reset_cmd
  0x0801b916: 8020      movs     r0, #0x80
  0x0801b918: 42e0      b        #0x801b9a0
  0x0801b91a: 4ff40020  mov.w    r0, #0x80000
  0x0801b91e: 0121      movs     r1, #1
  0x0801b920: fff7c6f8  bl       #0x801aab0 ; rcc_apb2rstr_reset_cmd
  0x0801b924: 4ff40020  mov.w    r0, #0x80000
  0x0801b928: 30e0      b        #0x801b98c
  0x0801b92a: 4ff48010  mov.w    r0, #0x100000
  0x0801b92e: 0121      movs     r1, #1
  0x0801b930: fff7bef8  bl       #0x801aab0 ; rcc_apb2rstr_reset_cmd
  0x0801b934: 4ff48010  mov.w    r0, #0x100000
  0x0801b938: 28e0      b        #0x801b98c
  0x0801b93a: 0120      movs     r0, #1
  0x0801b93c: 0121      movs     r1, #1
  0x0801b93e: fff79ff8  bl       #0x801aa80 ; rcc_apb1rstr_reset_cmd
  0x0801b942: 0120      movs     r0, #1
  0x0801b944: 2ce0      b        #0x801b9a0
  0x0801b946: 4ff48070  mov.w    r0, #0x100
  0x0801b94a: 0121      movs     r1, #1
  0x0801b94c: fff798f8  bl       #0x801aa80 ; rcc_apb1rstr_reset_cmd
  0x0801b950: 4ff48070  mov.w    r0, #0x100
  0x0801b954: 24e0      b        #0x801b9a0
  0x0801b956: 1020      movs     r0, #0x10
  0x0801b958: 0121      movs     r1, #1
  0x0801b95a: fff791f8  bl       #0x801aa80 ; rcc_apb1rstr_reset_cmd
  0x0801b95e: 1020      movs     r0, #0x10
  0x0801b960: 1ee0      b        #0x801b9a0
  0x0801b962: 4ff40030  mov.w    r0, #0x20000
  0x0801b966: 0121      movs     r1, #1
  0x0801b968: fff7a2f8  bl       #0x801aab0 ; rcc_apb2rstr_reset_cmd
  0x0801b96c: 4ff40030  mov.w    r0, #0x20000
  0x0801b970: 0ce0      b        #0x801b98c
  0x0801b972: 0420      movs     r0, #4
  0x0801b974: 0121      movs     r1, #1
  0x0801b976: fff783f8  bl       #0x801aa80 ; rcc_apb1rstr_reset_cmd
  0x0801b97a: 0420      movs     r0, #4
  0x0801b97c: 10e0      b        #0x801b9a0
  0x0801b97e: 4ff40050  mov.w    r0, #0x2000
  0x0801b982: 0121      movs     r1, #1
  0x0801b984: fff794f8  bl       #0x801aab0 ; rcc_apb2rstr_reset_cmd
  0x0801b988: 4ff40050  mov.w    r0, #0x2000
  0x0801b98c: 0021      movs     r1, #0
  0x0801b98e: bde88040  pop.w    {r7, lr}
  0x0801b992: fff78db8  b.w      #0x801aab0 ; rcc_apb2rstr_reset_cmd
  0x0801b996: 4020      movs     r0, #0x40
  0x0801b998: 0121      movs     r1, #1
  0x0801b99a: fff771f8  bl       #0x801aa80 ; rcc_apb1rstr_reset_cmd
  0x0801b99e: 4020      movs     r0, #0x40
  0x0801b9a0: 0021      movs     r1, #0
  0x0801b9a2: bde88040  pop.w    {r7, lr}
  0x0801b9a6: fff76bb8  b.w      #0x801aa80 ; rcc_apb1rstr_reset_cmd
  0x0801b9aa: 80bd      pop      {r7, pc}

; ===========================================================================
; Function: usart_init_generic @ 0x0801C04E (size=178 bytes, subsystem=usart_spi)
; Note:     Generic USART CR/BRR init (called with 0x40004800) [high]
; Callers:  usart3_init_9600
; Callees:  system_core_clock_update
; Periphs:  USART1->SR
usart_init_generic:
  0x0801c04e: 70b5      push     {r4, r5, r6, lr}
  0x0801c050: 86b0      sub      sp, #0x18
  0x0801c052: 0446      mov      r4, r0
  0x0801c054: 008a      ldrh     r0, [r0, #0x10]
  0x0801c056: 0d46      mov      r5, r1
  0x0801c058: c988      ldrh     r1, [r1, #6]
  0x0801c05a: 20f44050  bic      r0, r0, #0x3000
  0x0801c05e: 0843      orrs     r0, r1
  0x0801c060: 2082      strh     r0, [r4, #0x10]
  0x0801c062: a089      ldrh     r0, [r4, #0xc]
  0x0801c064: 4ef6f311  movw     r1, #0xe9f3
  0x0801c068: 0840      ands     r0, r1
  0x0801c06a: a988      ldrh     r1, [r5, #4]
  0x0801c06c: 2a89      ldrh     r2, [r5, #8]
  0x0801c06e: 6b89      ldrh     r3, [r5, #0xa]
  0x0801c070: 0843      orrs     r0, r1
  0x0801c072: 1043      orrs     r0, r2
  0x0801c074: 1843      orrs     r0, r3
  0x0801c076: a081      strh     r0, [r4, #0xc]
  0x0801c078: a08a      ldrh     r0, [r4, #0x14]
  0x0801c07a: a989      ldrh     r1, [r5, #0xc]
  0x0801c07c: 20f44070  bic      r0, r0, #0x300
  0x0801c080: 0843      orrs     r0, r1
  0x0801c082: 01ae      add      r6, sp, #4
  0x0801c084: a082      strh     r0, [r4, #0x14]
  0x0801c086: 3046      mov      r0, r6
  0x0801c088: fef724fd  bl       #0x801aad4 ; system_core_clock_update
  0x0801c08c: 43f60001  movw     r1, #0x3800
  0x0801c090: 06f10800  add.w    r0, r6, #8
  0x0801c094: c4f20101  movt     r1, #0x4001 ; =0x40013800 (USART1->SR)
  0x0801c098: 8c42      cmp      r4, r1
  0x0801c09a: 08bf      it       eq
  0x0801c09c: 06f10c00  addeq.w  r0, r6, #0xc
  0x0801c0a0: 0068      ldr      r0, [r0]
  0x0801c0a2: 1922      movs     r2, #0x19
  0x0801c0a4: b4f90c10  ldrsh.w  r1, [r4, #0xc]
  0x0801c0a8: 5043      muls     r0, r2, r0
  0x0801c0aa: 2a68      ldr      r2, [r5]
  0x0801c0ac: 0223      movs     r3, #2
  0x0801c0ae: 0029      cmp      r1, #0
  0x0801c0b0: 48bf      it       mi
  0x0801c0b2: 0123      movmi    r3, #1
  0x0801c0b4: 02fa03f1  lsl.w    r1, r2, r3
  0x0801c0b8: b0fbf1f0  udiv     r0, r0, r1
  0x0801c0bc: 48f21f51  movw     r1, #0x851f
  0x0801c0c0: c5f2eb11  movt     r1, #0x51eb ; =0x51EB851F
  0x0801c0c4: a0fb0123  umull    r2, r3, r0, r1
  0x0801c0c8: 5a09      lsrs     r2, r3, #5
  0x0801c0ca: 6ff06303  mvn      r3, #0x63
  0x0801c0ce: 02fb0300  mla      r0, r2, r3, r0
  0x0801c0d2: b4f90c30  ldrsh.w  r3, [r4, #0xc]
  0x0801c0d6: 0426      movs     r6, #4
  0x0801c0d8: 002b      cmp      r3, #0
  0x0801c0da: 48bf      it       mi
  0x0801c0dc: 0326      movmi    r6, #3
  0x0801c0de: 00fa06f0  lsl.w    r0, r0, r6
  0x0801c0e2: 00f13200  add.w    r0, r0, #0x32
  0x0801c0e6: a0fb0101  umull    r0, r1, r0, r1
  0x0801c0ea: 4ff00f00  mov.w    r0, #0xf
  0x0801c0ee: 48bf      it       mi
  0x0801c0f0: 0720      movmi    r0, #7
  0x0801c0f2: 00ea5110  and.w    r0, r0, r1, lsr #5
  0x0801c0f6: 40ea0210  orr.w    r0, r0, r2, lsl #4
  0x0801c0fa: 2081      strh     r0, [r4, #8]
  0x0801c0fc: 06b0      add      sp, #0x18
  0x0801c0fe: 70bd      pop      {r4, r5, r6, pc}

; ===========================================================================
; Function: usart3_rx_poll_1ms @ 0x0801F8DC (size=384 bytes, subsystem=usart_spi)
; Note:     55AA frame RX state machine + CRC [high]
; Callers:  comms_poll_tick
; Callees:  memcpy, __aeabi_memclr4, crc16_calc, sub_0801c016, sub_0801c100, 0x0801F968, 0x0801FB1A, 0x0801FB28, 0x0801FB58
; Periphs:  USART3->SR
usart3_rx_poll_1ms:
  0x0801f8dc: b0b5      push     {r4, r5, r7, lr}
  0x0801f8de: 44f60005  movw     r5, #0x4800
  0x0801f8e2: c4f20005  movt     r5, #0x4000 ; =0x40004800 (USART3->SR)
  0x0801f8e6: 2846      mov      r0, r5
  0x0801f8e8: 2021      movs     r1, #0x20
  0x0801f8ea: fcf794fb  bl       #0x801c016 ; sub_0801c016
  0x0801f8ee: 0128      cmp      r0, #1
  0x0801f8f0: 1ed1      bne      #0x801f930
  0x0801f8f2: 43f23474  movw     r4, #0x3734
  0x0801f8f6: c2f20004  movt     r4, #0x2000 ; =0x20003734 (g_bss_20003734)
  0x0801f8fa: b4f83300  ldrh.w   r0, [r4, #0x33]
  0x0801f8fe: a4f83700  strh.w   r0, [r4, #0x37]
  0x0801f902: 2846      mov      r0, r5
  0x0801f904: fcf7fcfb  bl       #0x801c100 ; sub_0801c100
  0x0801f908: 94f84510  ldrb.w   r1, [r4, #0x45]
  0x0801f90c: 84f82900  strb.w   r0, [r4, #0x29]
  0x0801f910: 0429      cmp      r1, #4
  0x0801f912: 29d8      bhi      #0x801f968
  0x0801f914: c0b2      uxtb     r0, r0
  0x0801f916: dfe801f0  tbb      [pc, r1]
  0x0801f91a: ab03      .hword   0xAB03 ; switch_tbl
  0x0801f91c: b328      .hword   0xB328 ; switch_tbl
  0x0801f91e: 0086      .hword   0x0086 ; switch_tbl
  0x0801f920: 5528      cmp      r0, #0x55
  0x0801f922: 21d1      bne      #0x801f968
  0x0801f924: 0121      movs     r1, #1
  0x0801f926: 2070      strb     r0, [r4]
  0x0801f928: 0020      movs     r0, #0
  0x0801f92a: 84f84510  strb.w   r1, [r4, #0x45]
  0x0801f92e: 13e1      b        #0x801fb58
  0x0801f930: 43f23470  movw     r0, #0x3734
  0x0801f934: c2f20000  movt     r0, #0x2000 ; =0x20003734 (g_bss_20003734)
  0x0801f938: 90f84520  ldrb.w   r2, [r0, #0x45]
  0x0801f93c: b0f83310  ldrh.w   r1, [r0, #0x33]
  0x0801f940: 82b1      cbz      r2, #0x801f964
  0x0801f942: b0f83720  ldrh.w   r2, [r0, #0x37]
  0x0801f946: 8a1a      subs     r2, r1, r2
  0x0801f948: 13b2      sxth     r3, r2
  0x0801f94a: 02ebe332  add.w    r2, r2, r3, asr #15
  0x0801f94e: 82eae332  eor.w    r2, r2, r3, asr #15
  0x0801f952: 13b2      sxth     r3, r2
  0x0801f954: 652b      cmp      r3, #0x65
  0x0801f956: a0f83520  strh.w   r2, [r0, #0x35]
  0x0801f95a: b8bf      it       lt
  0x0801f95c: b0bd      poplt    {r4, r5, r7, pc}
  0x0801f95e: 0022      movs     r2, #0
  0x0801f960: 80f84520  strb.w   r2, [r0, #0x45]
  0x0801f964: a0f83710  strh.w   r1, [r0, #0x37]
  0x0801f968: b0bd      pop      {r4, r5, r7, pc}
  0x0801f96a: a17c      ldrb     r1, [r4, #0x12]
  0x0801f96c: 6054      strb     r0, [r4, r1]
  0x0801f96e: a07c      ldrb     r0, [r4, #0x12]
  0x0801f970: 0130      adds     r0, #1
  0x0801f972: c1b2      uxtb     r1, r0
  0x0801f974: 0729      cmp      r1, #7
  0x0801f976: a074      strb     r0, [r4, #0x12]
  0x0801f978: f6d3      blo      #0x801f968
  0x0801f97a: a079      ldrb     r0, [r4, #6]
  0x0801f97c: 00f10a02  add.w    r2, r0, #0xa
  0x0801f980: 8a42      cmp      r2, r1
  0x0801f982: 40f0e280  bne.w    #0x801fb4a
  0x0801f986: 94f82910  ldrb.w   r1, [r4, #0x29]
  0x0801f98a: 0d29      cmp      r1, #0xd
  0x0801f98c: 40f0d180  bne.w    #0x801fb32
  0x0801f990: 4ff0ff31  mov.w    r1, #-1
  0x0801f994: 4ff6ff70  movw     r0, #0xffff
  0x0801f998: a4f82f10  strh.w   r1, [r4, #0x2f]
  0x0801f99c: 0021      movs     r1, #0
  0x0801f99e: 0025      movs     r5, #0
  0x0801f9a0: 615c      ldrb     r1, [r4, r1]
  0x0801f9a2: 80b2      uxth     r0, r0
  0x0801f9a4: faf7bafe  bl       #0x801a71c ; crc16_calc
  0x0801f9a8: a27c      ldrb     r2, [r4, #0x12]
  0x0801f9aa: 0135      adds     r5, #1
  0x0801f9ac: e9b2      uxtb     r1, r5
  0x0801f9ae: 033a      subs     r2, #3
  0x0801f9b0: 8a42      cmp      r2, r1
  0x0801f9b2: a4f82f00  strh.w   r0, [r4, #0x2f]
  0x0801f9b6: f3dc      bgt      #0x801f9a0
  0x0801f9b8: a15a      ldrh     r1, [r4, r2]
  0x0801f9ba: 8842      cmp      r0, r1
  0x0801f9bc: 40f0be80  bne.w    #0x801fb3c
  0x0801f9c0: a079      ldrb     r0, [r4, #6]
  0x0801f9c2: d4f80210  ldr.w    r1, [r4, #2]
  0x0801f9c6: e164      str      r1, [r4, #0x4c]
  0x0801f9c8: 84f85000  strb.w   r0, [r4, #0x50]
  0x0801f9cc: 40b1      cbz      r0, #0x801f9e0
  0x0801f9ce: 04f15101  add.w    r1, r4, #0x51
  0x0801f9d2: 11f84a2c  ldrb     r2, [r1, #-0x4a]
  0x0801f9d6: 0138      subs     r0, #1
  0x0801f9d8: 0a70      strb     r2, [r1]
  0x0801f9da: 01f10101  add.w    r1, r1, #1
  0x0801f9de: f8d1      bne      #0x801f9d2
  0x0801f9e0: a06c      ldr      r0, [r4, #0x48]
  0x0801f9e2: 40f6ec15  movw     r5, #0x9ec
  0x0801f9e6: 0188      ldrh     r1, [r0]
  0x0801f9e8: c2f20005  movt     r5, #0x2000 ; =0x200009EC (g_hw_state)
  0x0801f9ec: 0131      adds     r1, #1
  0x0801f9ee: 0180      strh     r1, [r0]
  0x0801f9f0: 05f23630  addw     r0, r5, #0x336
  0x0801f9f4: 04f14c01  add.w    r1, r4, #0x4c
  0x0801f9f8: 0d22      movs     r2, #0xd
  0x0801f9fa: ebf727f8  bl       #0x800aa4c ; memcpy
  0x0801f9fe: 0020      movs     r0, #0
  0x0801fa00: 84f84500  strb.w   r0, [r4, #0x45]
  0x0801fa04: 2046      mov      r0, r4
  0x0801fa06: 1221      movs     r1, #0x12
  0x0801fa08: ebf787f8  bl       #0x800ab1a ; __aeabi_memclr4
  0x0801fa0c: b5f83603  ldrh.w   r0, [r5, #0x336]
  0x0801fa10: 0128      cmp      r0, #1
  0x0801fa12: a9d1      bne      #0x801f968
  0x0801fa14: d4f83d00  ldr.w    r0, [r4, #0x3d]
  0x0801fa18: 0028      cmp      r0, #0
  0x0801fa1a: a5d0      beq      #0x801f968
  0x0801fa1c: 0320      movs     r0, #3
  0x0801fa1e: 84f84500  strb.w   r0, [r4, #0x45]
  0x0801fa22: 0020      movs     r0, #0
  0x0801fa24: 80e0      b        #0x801fb28
  0x0801fa26: 94f82a10  ldrb.w   r1, [r4, #0x2a]
  0x0801fa2a: 6054      strb     r0, [r4, r1]
  0x0801fa2c: 94f82a00  ldrb.w   r0, [r4, #0x2a]
  0x0801fa30: 0328      cmp      r0, #3
  0x0801fa32: 72d3      blo      #0x801fb1a
  0x0801fa34: 40f6ec11  movw     r1, #0x9ec
  0x0801fa38: c2f20001  movt     r1, #0x2000 ; =0x200009EC (g_hw_state)
  0x0801fa3c: b1f83623  ldrh.w   r2, [r1, #0x336]
  0x0801fa40: 0020      movs     r0, #0
  0x0801fa42: 0132      adds     r2, #1
  0x0801fa44: a1f83623  strh.w   r2, [r1, #0x336]
  0x0801fa48: 0422      movs     r2, #4
  0x0801fa4a: 81f83a23  strb.w   r2, [r1, #0x33a]
  0x0801fa4e: 2268      ldr      r2, [r4]
  0x0801fa50: a36c      ldr      r3, [r4, #0x48]
  0x0801fa52: b2f1ff32  subs.w   r2, r2, #-1
  0x0801fa56: 84f82a00  strb.w   r0, [r4, #0x2a]
  0x0801fa5a: 18bf      it       ne
