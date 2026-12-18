; Subsystem Disassembly: system_rcc_gpio_dma.asm
; Re-generate via: python tools/disassemble.py

; ===========================================================================
; Function: dma_channel_deinit @ 0x080113CC (size=256 bytes, subsystem=system)
; Note:     DMA channel clear + IFCR reset [med]
; Callers:  dma_init_adc1_adc3, usart3_dma_tx_setup
; Periphs:  DMA2+0x1C, DMA2+0x2F, DMA2+0x30, DMA2+0x44, DMA2+0x58, DMA2+0x8
dma_channel_deinit:
  0x080113cc: 0268      ldr      r2, [r0]
  0x080113ce: 4ff6fe73  movw     r3, #0xfffe
  0x080113d2: 1a40      ands     r2, r3
  0x080113d4: 7f23      movs     r3, #0x7f
  0x080113d6: 0421      movs     r1, #4
  0x080113d8: c4f20203  movt     r3, #0x4002 ; =0x4002FFFE
  0x080113dc: c4f20201  movt     r1, #0x4002
  0x080113e0: 0260      str      r2, [r0]
  0x080113e2: 0022      movs     r2, #0
  0x080113e4: 9842      cmp      r0, r3
  0x080113e6: 0260      str      r2, [r0]
  0x080113e8: 4260      str      r2, [r0, #4]
  0x080113ea: 8260      str      r2, [r0, #8]
  0x080113ec: c260      str      r2, [r0, #0xc]
  0x080113ee: 14dc      bgt      #0x801141a
  0x080113f0: 4322      movs     r2, #0x43
  0x080113f2: c4f20202  movt     r2, #0x4002
  0x080113f6: 9042      cmp      r0, r2
  0x080113f8: 2adc      bgt      #0x8011450
  0x080113fa: 0822      movs     r2, #8
  0x080113fc: c4f20202  movt     r2, #0x4002
  0x08011400: 9042      cmp      r0, r2
  0x08011402: 54d0      beq      #0x80114ae
  0x08011404: 1c22      movs     r2, #0x1c
  0x08011406: c4f20202  movt     r2, #0x4002
  0x0801140a: 9042      cmp      r0, r2
  0x0801140c: 1ed0      beq      #0x801144c
  0x0801140e: 3022      movs     r2, #0x30
  0x08011410: c4f20202  movt     r2, #0x4002
  0x08011414: 9042      cmp      r0, r2
  0x08011416: 4ed0      beq      #0x80114b6
  0x08011418: 57e0      b        #0x80114ca
  0x0801141a: 40f22f42  movw     r2, #0x42f
  0x0801141e: c4f20202  movt     r2, #0x4002 ; =0x4002042F (DMA2+0x2F)
  0x08011422: 9042      cmp      r0, r2
  0x08011424: 26dc      bgt      #0x8011474
  0x08011426: 8022      movs     r2, #0x80
  0x08011428: c4f20202  movt     r2, #0x4002
  0x0801142c: 9042      cmp      r0, r2
  0x0801142e: 39d0      beq      #0x80114a4
  0x08011430: 40f20842  movw     r2, #0x408
  0x08011434: c4f20202  movt     r2, #0x4002 ; =0x40020408 (DMA2+0x8)
  0x08011438: 9042      cmp      r0, r2
  0x0801143a: 36d0      beq      #0x80114aa
  0x0801143c: 40f21c42  movw     r2, #0x41c
  0x08011440: c4f20202  movt     r2, #0x4002 ; =0x4002041C (DMA2+0x1C)
  0x08011444: 9042      cmp      r0, r2
  0x08011446: 40d1      bne      #0x80114ca
  0x08011448: 01f58061  add.w    r1, r1, #0x400
  0x0801144c: f020      movs     r0, #0xf0
  0x0801144e: 39e0      b        #0x80114c4
  0x08011450: 4422      movs     r2, #0x44
  0x08011452: c4f20202  movt     r2, #0x4002
  0x08011456: 9042      cmp      r0, r2
  0x08011458: 32d0      beq      #0x80114c0
  0x0801145a: 5822      movs     r2, #0x58
  0x0801145c: c4f20202  movt     r2, #0x4002
  0x08011460: 9042      cmp      r0, r2
  0x08011462: 1cd0      beq      #0x801149e
  0x08011464: 6c22      movs     r2, #0x6c
  0x08011466: c4f20202  movt     r2, #0x4002
  0x0801146a: 9042      cmp      r0, r2
  0x0801146c: 2dd1      bne      #0x80114ca
  0x0801146e: 4ff47000  mov.w    r0, #0xf00000
  0x08011472: 27e0      b        #0x80114c4
  0x08011474: 40f23042  movw     r2, #0x430
  0x08011478: c4f20202  movt     r2, #0x4002 ; =0x40020430 (DMA2+0x30)
  0x0801147c: 9042      cmp      r0, r2
  0x0801147e: 18d0      beq      #0x80114b2
  0x08011480: 40f24442  movw     r2, #0x444
  0x08011484: c4f20202  movt     r2, #0x4002 ; =0x40020444 (DMA2+0x44)
  0x08011488: 9042      cmp      r0, r2
  0x0801148a: 17d0      beq      #0x80114bc
  0x0801148c: 40f25842  movw     r2, #0x458
  0x08011490: c4f20202  movt     r2, #0x4002 ; =0x40020458 (DMA2+0x58)
  0x08011494: 9042      cmp      r0, r2
  0x08011496: 18bf      it       ne
  0x08011498: 7047      bxne     lr
  0x0801149a: 01f58061  add.w    r1, r1, #0x400
  0x0801149e: 4ff47020  mov.w    r0, #0xf0000
  0x080114a2: 0fe0      b        #0x80114c4
  0x080114a4: 4ff07060  mov.w    r0, #0xf000000
  0x080114a8: 0ce0      b        #0x80114c4
  0x080114aa: 01f58061  add.w    r1, r1, #0x400
  0x080114ae: 0f20      movs     r0, #0xf
  0x080114b0: 08e0      b        #0x80114c4
  0x080114b2: 01f58061  add.w    r1, r1, #0x400
  0x080114b6: 4ff47060  mov.w    r0, #0xf00
  0x080114ba: 03e0      b        #0x80114c4
  0x080114bc: 01f58061  add.w    r1, r1, #0x400
  0x080114c0: 4ff47040  mov.w    r0, #0xf000
  0x080114c4: 0a68      ldr      r2, [r1]
  0x080114c6: 1043      orrs     r0, r2
  0x080114c8: 0860      str      r0, [r1]
  0x080114ca: 7047      bx       lr

; ===========================================================================
; Function: iwdg_enable @ 0x08013468 (size=16 bytes, subsystem=system)
; Note:     Enable Independent Watchdog (IWDG->KR = 0xCCCC)
; Callers:  iwdg_init
; Periphs:  IWDG->KR
iwdg_enable:
  0x08013468: 43f20000  movw     r0, #0x3000
  0x0801346c: c4f20000  movt     r0, #0x4000 ; =0x40003000 (IWDG->KR)
  0x08013470: 4cf6cc41  movw     r1, #0xcccc
  0x08013474: 0160      str      r1, [r0]
  0x08013476: 7047      bx       lr

; ===========================================================================
; Function: iwdg_feed @ 0x08013478 (size=16 bytes, subsystem=system)
; Note:     Reload Independent Watchdog (IWDG->KR = 0xAAAA)
; Callers:  iwdg_feed_thunk, iwdg_init
; Periphs:  IWDG->KR
iwdg_feed:
  0x08013478: 43f20000  movw     r0, #0x3000
  0x0801347c: c4f20000  movt     r0, #0x4000 ; =0x40003000 (IWDG->KR)
  0x08013480: 4af6aa21  movw     r1, #0xaaaa
  0x08013484: 0160      str      r1, [r0]
  0x08013486: 7047      bx       lr

; ===========================================================================
; Function: iwdg_set_prescaler @ 0x08013488 (size=12 bytes, subsystem=system)
; Note:     Write IWDG->PR
; Callers:  iwdg_init
; Periphs:  IWDG->PR
iwdg_set_prescaler:
  0x08013488: 43f20401  movw     r1, #0x3004
  0x0801348c: c4f20001  movt     r1, #0x4000 ; =0x40003004 (IWDG->PR)
  0x08013490: 0860      str      r0, [r1]
  0x08013492: 7047      bx       lr

; ===========================================================================
; Function: iwdg_set_reload @ 0x08013494 (size=12 bytes, subsystem=system)
; Note:     Write IWDG->RLR
; Callers:  iwdg_init
; Periphs:  IWDG->RLR
iwdg_set_reload:
  0x08013494: 43f20801  movw     r1, #0x3008
  0x08013498: c4f20001  movt     r1, #0x4000 ; =0x40003008 (IWDG->RLR)
  0x0801349c: 0860      str      r0, [r1]
  0x0801349e: 7047      bx       lr

; ===========================================================================
; Function: iwdg_write_access_cmd @ 0x080134A0 (size=12 bytes, subsystem=system)
; Note:     Write IWDG->KR access key
; Callers:  iwdg_init
; Periphs:  IWDG->KR
iwdg_write_access_cmd:
  0x080134a0: 43f20001  movw     r1, #0x3000
  0x080134a4: c4f20001  movt     r1, #0x4000 ; =0x40003000 (IWDG->KR)
  0x080134a8: 0860      str      r0, [r1]
  0x080134aa: 7047      bx       lr

; ===========================================================================
; Function: gpio_input_monitor_tick_a @ 0x08015F14 (size=796 bytes, subsystem=system)
; Note:     GPIOA/GPIOB input state machine + averaging (fault 0x12) [low]
; Callers:  main_state_machine_tick
; Callees:  sub_080131be, sub_080131c2, 0x08016166, adc_diff_fault_check
; Periphs:  GPIOB->CRL
gpio_input_monitor_tick_a:
  0x08015f14: f0b5      push     {r4, r5, r6, r7, lr}
  0x08015f16: 81b0      sub      sp, #4
  0x08015f18: 40f20006  movw     r6, #0
  0x08015f1c: c2f20006  movt     r6, #0x2000 ; =0x20000000 (g_data_20000000)
  0x08015f20: 96f8c600  ldrb.w   r0, [r6, #0xc6]
  0x08015f24: 40f6ec17  movw     r7, #0x9ec
  0x08015f28: 1328      cmp      r0, #0x13
  0x08015f2a: c2f20007  movt     r7, #0x2000 ; =0x200009EC (g_hw_state)
  0x08015f2e: 00f27181  bhi.w    #0x8016214
  0x08015f32: dfe810f0  tbh      [pc, r0, lsl #1]
  0x08015f36: 0014      .hword   0x0014 ; switch_tbl
  0x08015f38: 016f      .hword   0x016F ; switch_tbl
  0x08015f3a: 016f      .hword   0x016F ; switch_tbl
  0x08015f3c: 016f      .hword   0x016F ; switch_tbl
  0x08015f3e: 016f      .hword   0x016F ; switch_tbl
  0x08015f40: 016f      .hword   0x016F ; switch_tbl
  0x08015f42: 016f      .hword   0x016F ; switch_tbl
  0x08015f44: 016f      .hword   0x016F ; switch_tbl
  0x08015f46: 016f      .hword   0x016F ; switch_tbl
  0x08015f48: 016f      .hword   0x016F ; switch_tbl
  0x08015f4a: 0045      .hword   0x0045 ; switch_tbl
  0x08015f4c: 0061      .hword   0x0061 ; switch_tbl
  0x08015f4e: 007b      .hword   0x007B ; switch_tbl
  0x08015f50: 0090      .hword   0x0090 ; switch_tbl
  0x08015f52: 00a4      .hword   0x00A4 ; switch_tbl
  0x08015f54: 00b9      .hword   0x00B9 ; switch_tbl
  0x08015f56: 00cd      .hword   0x00CD ; switch_tbl
  0x08015f58: 00e2      .hword   0x00E2 ; switch_tbl
  0x08015f5a: 016f      .hword   0x016F ; switch_tbl
  0x08015f5c: 00f5      .hword   0x00F5 ; switch_tbl
  0x08015f5e: 40f60044  movw     r4, #0xc00
  0x08015f62: 0320      movs     r0, #3
  0x08015f64: c4f20104  movt     r4, #0x4001 ; =0x40010C00 (GPIOB->CRL)
  0x08015f68: a6f8c700  strh.w   r0, [r6, #0xc7]
  0x08015f6c: 0020      movs     r0, #0
  0x08015f6e: a4f58065  sub.w    r5, r4, #0x400
  0x08015f72: a6f8c400  strh.w   r0, [r6, #0xc4]
  0x08015f76: c6f8e000  str.w    r0, [r6, #0xe0]
  0x08015f7a: c6e93300  strd     r0, r0, [r6, #0xcc]
  0x08015f7e: c6f8d400  str.w    r0, [r6, #0xd4]
  0x08015f82: 2846      mov      r0, r5
  0x08015f84: 4ff48071  mov.w    r1, #0x100
  0x08015f88: fdf719f9  bl       #0x80131be ; sub_080131be
  0x08015f8c: 2846      mov      r0, r5
  0x08015f8e: 4ff40071  mov.w    r1, #0x200
  0x08015f92: fdf714f9  bl       #0x80131be ; sub_080131be
  0x08015f96: 2846      mov      r0, r5
  0x08015f98: 4ff48061  mov.w    r1, #0x400
  0x08015f9c: fdf70ff9  bl       #0x80131be ; sub_080131be
  0x08015fa0: 2046      mov      r0, r4
  0x08015fa2: 4ff40051  mov.w    r1, #0x2000
  0x08015fa6: fdf70cf9  bl       #0x80131c2 ; sub_080131c2
  0x08015faa: 2046      mov      r0, r4
  0x08015fac: 4ff48041  mov.w    r1, #0x4000
  0x08015fb0: fdf707f9  bl       #0x80131c2 ; sub_080131c2
  0x08015fb4: 2046      mov      r0, r4
  0x08015fb6: 4ff40041  mov.w    r1, #0x8000
  0x08015fba: fdf702f9  bl       #0x80131c2 ; sub_080131c2
  0x08015fbe: ade0      b        #0x801611c
  0x08015fc0: 40f60044  movw     r4, #0xc00
  0x08015fc4: c4f20104  movt     r4, #0x4001 ; =0x40010C00 (GPIOB->CRL)
  0x08015fc8: 2046      mov      r0, r4
  0x08015fca: 4ff40051  mov.w    r1, #0x2000
  0x08015fce: fdf7f8f8  bl       #0x80131c2 ; sub_080131c2
  0x08015fd2: 2046      mov      r0, r4
  0x08015fd4: 4ff48041  mov.w    r1, #0x4000
  0x08015fd8: fdf7f3f8  bl       #0x80131c2 ; sub_080131c2
  0x08015fdc: 2046      mov      r0, r4
  0x08015fde: 4ff40041  mov.w    r1, #0x8000
  0x08015fe2: fdf7eef8  bl       #0x80131c2 ; sub_080131c2
  0x08015fe6: 96f8c800  ldrb.w   r0, [r6, #0xc8]
  0x08015fea: 1328      cmp      r0, #0x13
  0x08015fec: 00f2dc80  bhi.w    #0x80161a8
  0x08015ff0: 0130      adds     r0, #1
  0x08015ff2: 86f8c800  strb.w   r0, [r6, #0xc8]
  0x08015ff6: d4e0      b        #0x80161a2
  0x08015ff8: 306c      ldr      r0, [r6, #0x40]
  0x08015ffa: d6f8e010  ldr.w    r1, [r6, #0xe0]
  0x08015ffe: 0088      ldrh     r0, [r0]
  0x08016000: 0844      add      r0, r1
  0x08016002: b6f8c410  ldrh.w   r1, [r6, #0xc4]
  0x08016006: c6f8e000  str.w    r0, [r6, #0xe0]
  0x0801600a: 481c      adds     r0, r1, #1
  0x0801600c: 81b2      uxth     r1, r0
  0x0801600e: 1429      cmp      r1, #0x14
  0x08016010: a6f8c400  strh.w   r0, [r6, #0xc4]
  0x08016014: 40f0c580  bne.w    #0x80161a2
  0x08016018: 97f8f212  ldrb.w   r1, [r7, #0x2f2]
  0x0801601c: 0020      movs     r0, #0
  0x0801601e: 0129      cmp      r1, #1
  0x08016020: a6f8c400  strh.w   r0, [r6, #0xc4]
  0x08016024: 00f0c780  beq.w    #0x80161b6
  0x08016028: 0c20      movs     r0, #0xc
  0x0801602a: f1e0      b        #0x8016210
  0x0801602c: 40f60044  movw     r4, #0xc00
  0x08016030: c4f20104  movt     r4, #0x4001 ; =0x40010C00 (GPIOB->CRL)
  0x08016034: 2046      mov      r0, r4
  0x08016036: 4ff40051  mov.w    r1, #0x2000
  0x0801603a: fdf7c0f8  bl       #0x80131be ; sub_080131be
  0x0801603e: 2046      mov      r0, r4
  0x08016040: 4ff48041  mov.w    r1, #0x4000
  0x08016044: fdf7bdf8  bl       #0x80131c2 ; sub_080131c2
  0x08016048: 2046      mov      r0, r4
  0x0801604a: 4ff40041  mov.w    r1, #0x8000
  0x0801604e: fdf7b8f8  bl       #0x80131c2 ; sub_080131c2
  0x08016052: 0d20      movs     r0, #0xd
  0x08016054: dce0      b        #0x8016210
  0x08016056: 308b      ldrh     r0, [r6, #0x18]
  0x08016058: d6f8cc10  ldr.w    r1, [r6, #0xcc]
  0x0801605c: 0844      add      r0, r1
  0x0801605e: b6f8c410  ldrh.w   r1, [r6, #0xc4]
  0x08016062: c6f8cc00  str.w    r0, [r6, #0xcc]
  0x08016066: 481c      adds     r0, r1, #1
  0x08016068: 81b2      uxth     r1, r0
  0x0801606a: 1429      cmp      r1, #0x14
  0x0801606c: a6f8c400  strh.w   r0, [r6, #0xc4]
  0x08016070: 40f0d080  bne.w    #0x8016214
  0x08016074: 0020      movs     r0, #0
  0x08016076: a6f8c400  strh.w   r0, [r6, #0xc4]
  0x0801607a: 0e20      movs     r0, #0xe
  0x0801607c: c8e0      b        #0x8016210
  0x0801607e: 40f60044  movw     r4, #0xc00
  0x08016082: c4f20104  movt     r4, #0x4001 ; =0x40010C00 (GPIOB->CRL)
  0x08016086: 2046      mov      r0, r4
  0x08016088: 4ff40051  mov.w    r1, #0x2000
  0x0801608c: fdf799f8  bl       #0x80131c2 ; sub_080131c2
  0x08016090: 2046      mov      r0, r4
  0x08016092: 4ff48041  mov.w    r1, #0x4000
  0x08016096: fdf792f8  bl       #0x80131be ; sub_080131be
  0x0801609a: 2046      mov      r0, r4
  0x0801609c: 4ff40041  mov.w    r1, #0x8000
  0x080160a0: fdf78ff8  bl       #0x80131c2 ; sub_080131c2
  0x080160a4: 0f20      movs     r0, #0xf
  0x080160a6: b3e0      b        #0x8016210
  0x080160a8: b08b      ldrh     r0, [r6, #0x1c]
  0x080160aa: d6f8d010  ldr.w    r1, [r6, #0xd0]
  0x080160ae: 0844      add      r0, r1
  0x080160b0: b6f8c410  ldrh.w   r1, [r6, #0xc4]
  0x080160b4: c6f8d000  str.w    r0, [r6, #0xd0]
  0x080160b8: 481c      adds     r0, r1, #1
  0x080160ba: 81b2      uxth     r1, r0
  0x080160bc: 1429      cmp      r1, #0x14
  0x080160be: a6f8c400  strh.w   r0, [r6, #0xc4]
  0x080160c2: 40f0a780  bne.w    #0x8016214
  0x080160c6: 0020      movs     r0, #0
  0x080160c8: a6f8c400  strh.w   r0, [r6, #0xc4]
  0x080160cc: 1020      movs     r0, #0x10
  0x080160ce: 9fe0      b        #0x8016210
  0x080160d0: 40f60044  movw     r4, #0xc00
  0x080160d4: c4f20104  movt     r4, #0x4001 ; =0x40010C00 (GPIOB->CRL)
  0x080160d8: 2046      mov      r0, r4
  0x080160da: 4ff40051  mov.w    r1, #0x2000
  0x080160de: fdf770f8  bl       #0x80131c2 ; sub_080131c2
  0x080160e2: 2046      mov      r0, r4
  0x080160e4: 4ff48041  mov.w    r1, #0x4000
  0x080160e8: fdf76bf8  bl       #0x80131c2 ; sub_080131c2
  0x080160ec: 2046      mov      r0, r4
  0x080160ee: 4ff40041  mov.w    r1, #0x8000
  0x080160f2: fdf764f8  bl       #0x80131be ; sub_080131be
  0x080160f6: 1120      movs     r0, #0x11
  0x080160f8: 8ae0      b        #0x8016210
  0x080160fa: 308c      ldrh     r0, [r6, #0x20]
  0x080160fc: d6f8d410  ldr.w    r1, [r6, #0xd4]
  0x08016100: 0844      add      r0, r1
  0x08016102: b6f8c410  ldrh.w   r1, [r6, #0xc4]
  0x08016106: c6f8d400  str.w    r0, [r6, #0xd4]
  0x0801610a: 481c      adds     r0, r1, #1
  0x0801610c: 81b2      uxth     r1, r0
  0x0801610e: 1429      cmp      r1, #0x14
  0x08016110: a6f8c400  strh.w   r0, [r6, #0xc4]
  0x08016114: 7ed1      bne      #0x8016214
  0x08016116: 0020      movs     r0, #0
  0x08016118: a6f8c400  strh.w   r0, [r6, #0xc4]
  0x0801611c: 0a20      movs     r0, #0xa
  0x0801611e: 77e0      b        #0x8016210
  0x08016120: 06f1cc03  add.w    r3, r6, #0xcc
  0x08016124: 0ecb      ldm      r3, {r1, r2, r3}
  0x08016126: 48f68900  movw     r0, #0x8889
  0x0801612a: c8f68800  movt     r0, #0x8888 ; =0x88888889
  0x0801612e: a1fb0015  umull    r1, r5, r1, r0
  0x08016132: a2fb0012  umull    r1, r2, r2, r0
  0x08016136: a3fb0013  umull    r1, r3, r3, r0
  0x0801613a: 6c09      lsrs     r4, r5, #5
  0x0801613c: c5f34f11  ubfx     r1, r5, #5, #0x10
  0x08016140: a6f8d840  strh.w   r4, [r6, #0xd8]
  0x08016144: 5509      lsrs     r5, r2, #5
  0x08016146: c2f34f14  ubfx     r4, r2, #5, #0x10
  0x0801614a: b6f87e20  ldrh.w   r2, [r6, #0x7e]
  0x0801614e: a6f8da50  strh.w   r5, [r6, #0xda]
  0x08016152: 5d09      lsrs     r5, r3, #5
  0x08016154: 8a42      cmp      r2, r1
  0x08016156: a6f8dc50  strh.w   r5, [r6, #0xdc]
  0x0801615a: 03d8      bhi      #0x8016164
  0x0801615c: b6f87c30  ldrh.w   r3, [r6, #0x7c]
  0x08016160: 8b42      cmp      r3, r1
  0x08016162: 39d2      bhs      #0x80161d8
  0x08016164: 0121      movs     r1, #1
  0x08016166: d6f8e020  ldr.w    r2, [r6, #0xe0]
  0x0801616a: 86f8de10  strb.w   r1, [r6, #0xde]
  0x0801616e: a2fb0002  umull    r0, r2, r2, r0
  0x08016172: 5009      lsrs     r0, r2, #5
  0x08016174: a6f8e400  strh.w   r0, [r6, #0xe4]
  0x08016178: c2f34f10  ubfx     r0, r2, #5, #0x10
  0x0801617c: b6f88410  ldrh.w   r1, [r6, #0x84]
  0x08016180: b6f88230  ldrh.w   r3, [r6, #0x82]
  0x08016184: 0022      movs     r2, #0
  0x08016186: 8842      cmp      r0, r1
  0x08016188: 4ff00001  mov.w    r1, #0
  0x0801618c: 38bf      it       lo
  0x0801618e: 0121      movlo    r1, #1
  0x08016190: 9842      cmp      r0, r3
  0x08016192: 88bf      it       hi
  0x08016194: 0122      movhi    r2, #1
  0x08016196: 41ea0200  orr.w    r0, r1, r2
  0x0801619a: 86f8e600  strb.w   r0, [r6, #0xe6]
  0x0801619e: 1420      movs     r0, #0x14
  0x080161a0: 36e0      b        #0x8016210
  0x080161a2: 00f063f9  bl       #0x801646c ; adc_diff_fault_check
  0x080161a6: 35e0      b        #0x8016214
  0x080161a8: 97f8f212  ldrb.w   r1, [r7, #0x2f2]
  0x080161ac: 0020      movs     r0, #0
  0x080161ae: 0129      cmp      r1, #1
  0x080161b0: 86f8c800  strb.w   r0, [r6, #0xc8]
  0x080161b4: 23d1      bne      #0x80161fe
  0x080161b6: b6f84a10  ldrh.w   r1, [r6, #0x4a]
  0x080161ba: b6f86620  ldrh.w   r2, [r6, #0x66]
  0x080161be: a6f8d810  strh.w   r1, [r6, #0xd8]
  0x080161c2: f16c      ldr      r1, [r6, #0x4c]
  0x080161c4: a6f8e420  strh.w   r2, [r6, #0xe4]
  0x080161c8: c6f8da10  str.w    r1, [r6, #0xda]
  0x080161cc: 86f8e600  strb.w   r0, [r6, #0xe6]
  0x080161d0: 86f8de00  strb.w   r0, [r6, #0xde]
  0x080161d4: ff20      movs     r0, #0xff
  0x080161d6: 1be0      b        #0x8016210
  0x080161d8: a242      cmp      r2, r4
  0x080161da: 4ff00101  mov.w    r1, #1
  0x080161de: c2d8      bhi      #0x8016166
  0x080161e0: a342      cmp      r3, r4
  0x080161e2: c0d3      blo      #0x8016166
  0x080161e4: a9b2      uxth     r1, r5
  0x080161e6: 0025      movs     r5, #0
  0x080161e8: 9142      cmp      r1, r2
  0x080161ea: 4ff00002  mov.w    r2, #0
  0x080161ee: 38bf      it       lo
  0x080161f0: 0122      movlo    r2, #1
  0x080161f2: 9942      cmp      r1, r3
  0x080161f4: 88bf      it       hi
  0x080161f6: 0125      movhi    r5, #1
  0x080161f8: 42ea0501  orr.w    r1, r2, r5
  0x080161fc: b3e7      b        #0x8016166
  0x080161fe: 96f8c700  ldrb.w   r0, [r6, #0xc7]
  0x08016202: 20b1      cbz      r0, #0x801620e
  0x08016204: 0138      subs     r0, #1
  0x08016206: 86f8c700  strb.w   r0, [r6, #0xc7]
  0x0801620a: 0b20      movs     r0, #0xb
  0x0801620c: 00e0      b        #0x8016210
  0x0801620e: 1320      movs     r0, #0x13
  0x08016210: 86f8c600  strb.w   r0, [r6, #0xc6]
  0x08016214: 96f8c600  ldrb.w   r0, [r6, #0xc6]
  0x08016218: 96f8e610  ldrb.w   r1, [r6, #0xe6]
  0x0801621c: 96f8de20  ldrb.w   r2, [r6, #0xde]
  0x08016220: 87f8f412  strb.w   r1, [r7, #0x2f4]
  0x08016224: 87f8f522  strb.w   r2, [r7, #0x2f5]
  0x08016228: 87f8f302  strb.w   r0, [r7, #0x2f3]
  0x0801622c: 01b0      add      sp, #4
  0x0801622e: f0bd      pop      {r4, r5, r6, r7, pc}

; ===========================================================================
; Function: gpio_config_table_init_a @ 0x08016864 (size=400 bytes, subsystem=system)
; Note:     SRAM GPIO descriptor table init (variant A) [low]
; Callers:  foc_adc_channel_map_select
; Periphs:  GPIOA->CRL
gpio_config_table_init_a:
  0x08016864: 2de9f043  push.w   {r4, r5, r6, r7, r8, sb, lr}
  0x08016868: 40f6ec10  movw     r0, #0x9ec
  0x0801686c: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_hw_state)
  0x08016870: 4ff40075  mov.w    r5, #0x200
  0x08016874: a0f8c451  strh.w   r5, [r0, #0x1c4]
  0x08016878: 4ff40065  mov.w    r5, #0x800
  0x0801687c: 40f60003  movw     r3, #0x800
  0x08016880: 4ff40052  mov.w    r2, #0x2000
  0x08016884: 4824      movs     r4, #0x48
  0x08016886: a0f8b451  strh.w   r5, [r0, #0x1b4]
  0x0801688a: 4ff48065  mov.w    r5, #0x400
  0x0801688e: c4f20103  movt     r3, #0x4001 ; =0x40010800 (GPIOA->CRL)
  0x08016892: a0f89c21  strh.w   r2, [r0, #0x19c]
  0x08016896: 4ff40042  mov.w    r2, #0x8000
  0x0801689a: 80f8ae41  strb.w   r4, [r0, #0x1ae]
  0x0801689e: 80f8a641  strb.w   r4, [r0, #0x1a6]
  0x080168a2: 80f8b641  strb.w   r4, [r0, #0x1b6]
  0x080168a6: a0f8bc51  strh.w   r5, [r0, #0x1bc]
  0x080168aa: 80f8be41  strb.w   r4, [r0, #0x1be]
  0x080168ae: 2024      movs     r4, #0x20
  0x080168b0: 4025      movs     r5, #0x40
  0x080168b2: 40f20026  movw     r6, #0x200
  0x080168b6: 03f50061  add.w    r1, r3, #0x800
  0x080168ba: 4ff0040c  mov.w    ip, #4
  0x080168be: a0f8ac21  strh.w   r2, [r0, #0x1ac]
  0x080168c2: 03f58062  add.w    r2, r3, #0x400
  0x080168c6: 4ff0800e  mov.w    lr, #0x80
  0x080168ca: c0f21014  movt     r4, #0x110
  0x080168ce: c0f21015  movt     r5, #0x110
  0x080168d2: c0f21016  movt     r6, #0x110 ; =0x01100200
  0x080168d6: c0f89811  str.w    r1, [r0, #0x198]
  0x080168da: 80f89ec1  strb.w   ip, [r0, #0x19e]
  0x080168de: c0f8a831  str.w    r3, [r0, #0x1a8]
  0x080168e2: c0f8a021  str.w    r2, [r0, #0x1a0]
  0x080168e6: a0f8a4e1  strh.w   lr, [r0, #0x1a4]
  0x080168ea: c0f8c021  str.w    r2, [r0, #0x1c0]
  0x080168ee: 80f8c6c1  strb.w   ip, [r0, #0x1c6]
  0x080168f2: c0f8c821  str.w    r2, [r0, #0x1c8]
  0x080168f6: a0f8ccc1  strh.w   ip, [r0, #0x1cc]
  0x080168fa: 80f8cec1  strb.w   ip, [r0, #0x1ce]
  0x080168fe: c0f8b011  str.w    r1, [r0, #0x1b0]
  0x08016902: c0f8b811  str.w    r1, [r0, #0x1b8]
  0x08016906: c0e99424  strd     r2, r4, [r0, #0x250]
  0x0801690a: c0e99625  strd     r2, r5, [r0, #0x258]
  0x0801690e: c0e99816  strd     r1, r6, [r0, #0x260]
  0x08016912: 0824      movs     r4, #8
  0x08016914: 0426      movs     r6, #4
  0x08016916: 40f20047  movw     r7, #0x400
  0x0801691a: c0f21014  movt     r4, #0x110
  0x0801691e: 03f54065  add.w    r5, r3, #0xc00
  0x08016922: c0f21016  movt     r6, #0x110
  0x08016926: c0f21017  movt     r7, #0x110 ; =0x01100400
  0x0801692a: 00f51c78  add.w    r8, r0, #0x270
  0x0801692e: 88e87400  stm.w    r8, {r2, r4, r5, r6}
  0x08016932: c0e9a027  strd     r2, r7, [r0, #0x280]
  0x08016936: 0125      movs     r5, #1
  0x08016938: 0024      movs     r4, #0
  0x0801693a: 4ff00808  mov.w    r8, #8
  0x0801693e: 4ff01009  mov.w    sb, #0x10
  0x08016942: 2026      movs     r6, #0x20
  0x08016944: 4027      movs     r7, #0x40
  0x08016946: c0f82822  str.w    r2, [r0, #0x228]
  0x0801694a: c0f83022  str.w    r2, [r0, #0x230]
  0x0801694e: 0222      movs     r2, #2
  0x08016950: c0f8e031  str.w    r3, [r0, #0x1e0]
  0x08016954: a0f8e451  strh.w   r5, [r0, #0x1e4]
  0x08016958: 80f8e641  strb.w   r4, [r0, #0x1e6]
  0x0801695c: c0f8e831  str.w    r3, [r0, #0x1e8]
  0x08016960: a0f8ecc1  strh.w   ip, [r0, #0x1ec]
  0x08016964: 80f8ee41  strb.w   r4, [r0, #0x1ee]
  0x08016968: c0f8f031  str.w    r3, [r0, #0x1f0]
  0x0801696c: a0f8f481  strh.w   r8, [r0, #0x1f4]
  0x08016970: 80f8f641  strb.w   r4, [r0, #0x1f6]
  0x08016974: c0f80032  str.w    r3, [r0, #0x200]
  0x08016978: a0f80492  strh.w   sb, [r0, #0x204]
  0x0801697c: 80f80642  strb.w   r4, [r0, #0x206]
  0x08016980: c0f8f831  str.w    r3, [r0, #0x1f8]
  0x08016984: a0f8fc61  strh.w   r6, [r0, #0x1fc]
  0x08016988: 80f8fe41  strb.w   r4, [r0, #0x1fe]
  0x0801698c: c0f80832  str.w    r3, [r0, #0x208]
  0x08016990: a0f80c72  strh.w   r7, [r0, #0x20c]
  0x08016994: 80f80e42  strb.w   r4, [r0, #0x20e]
  0x08016998: c0f81032  str.w    r3, [r0, #0x210]
  0x0801699c: a0f814e2  strh.w   lr, [r0, #0x214]
  0x080169a0: 80f81642  strb.w   r4, [r0, #0x216]
  0x080169a4: a0f82c52  strh.w   r5, [r0, #0x22c]
  0x080169a8: 80f82e42  strb.w   r4, [r0, #0x22e]
  0x080169ac: a0f83422  strh.w   r2, [r0, #0x234]
  0x080169b0: 80f83642  strb.w   r4, [r0, #0x236]
  0x080169b4: c0f84812  str.w    r1, [r0, #0x248]
  0x080169b8: a0f84c52  strh.w   r5, [r0, #0x24c]
  0x080169bc: 80f84e42  strb.w   r4, [r0, #0x24e]
  0x080169c0: c0f84012  str.w    r1, [r0, #0x240]
  0x080169c4: a0f844c2  strh.w   ip, [r0, #0x244]
  0x080169c8: 80f84642  strb.w   r4, [r0, #0x246]
  0x080169cc: c0f83812  str.w    r1, [r0, #0x238]
  0x080169d0: a0f83c82  strh.w   r8, [r0, #0x23c]
  0x080169d4: 80f83e42  strb.w   r4, [r0, #0x23e]
  0x080169d8: c0f81812  str.w    r1, [r0, #0x218]
  0x080169dc: a0f81c92  strh.w   sb, [r0, #0x21c]
  0x080169e0: 80f81e42  strb.w   r4, [r0, #0x21e]
  0x080169e4: c0f82012  str.w    r1, [r0, #0x220]
  0x080169e8: a0f82462  strh.w   r6, [r0, #0x224]
  0x080169ec: 80f82642  strb.w   r4, [r0, #0x226]
  0x080169f0: bde8f083  pop.w    {r4, r5, r6, r7, r8, sb, pc}

; ===========================================================================
; Function: gpio_config_table_init_b @ 0x080169F4 (size=414 bytes, subsystem=system)
; Note:     SRAM GPIO descriptor table init (variant B) [low]
; Callers:  foc_adc_channel_map_select
; Periphs:  GPIOA->CRL
gpio_config_table_init_b:
  0x080169f4: 2de9f043  push.w   {r4, r5, r6, r7, r8, sb, lr}
  0x080169f8: 40f6ec10  movw     r0, #0x9ec
  0x080169fc: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_hw_state)
  0x08016a00: 4ff40065  mov.w    r5, #0x800
  0x08016a04: 40f60002  movw     r2, #0x800
  0x08016a08: 4ff40053  mov.w    r3, #0x2000
  0x08016a0c: 4824      movs     r4, #0x48
  0x08016a0e: 4ff40076  mov.w    r6, #0x200
  0x08016a12: a0f8b451  strh.w   r5, [r0, #0x1b4]
  0x08016a16: 4ff48065  mov.w    r5, #0x400
  0x08016a1a: c4f20102  movt     r2, #0x4001 ; =0x40010800 (GPIOA->CRL)
  0x08016a1e: a0f89c31  strh.w   r3, [r0, #0x19c]
  0x08016a22: 4ff40043  mov.w    r3, #0x8000
  0x08016a26: 80f8ae41  strb.w   r4, [r0, #0x1ae]
  0x08016a2a: a0f8c461  strh.w   r6, [r0, #0x1c4]
  0x08016a2e: 80f8a641  strb.w   r4, [r0, #0x1a6]
  0x08016a32: 80f8b641  strb.w   r4, [r0, #0x1b6]
  0x08016a36: a0f8bc51  strh.w   r5, [r0, #0x1bc]
  0x08016a3a: 80f8be41  strb.w   r4, [r0, #0x1be]
  0x08016a3e: 2025      movs     r5, #0x20
  0x08016a40: 4026      movs     r6, #0x40
  0x08016a42: 40f20017  movw     r7, #0x100
  0x08016a46: 40f20024  movw     r4, #0x200
  0x08016a4a: 02f50061  add.w    r1, r2, #0x800
  0x08016a4e: 4ff0040e  mov.w    lr, #4
  0x08016a52: a0f8ac31  strh.w   r3, [r0, #0x1ac]
  0x08016a56: 02f58063  add.w    r3, r2, #0x400
  0x08016a5a: 4ff0800c  mov.w    ip, #0x80
  0x08016a5e: 4ff00208  mov.w    r8, #2
  0x08016a62: c0f21015  movt     r5, #0x110
  0x08016a66: c0f21016  movt     r6, #0x110
  0x08016a6a: c0f21007  movt     r7, #0x10
  0x08016a6e: c0f21014  movt     r4, #0x110
  0x08016a72: c0f89811  str.w    r1, [r0, #0x198]
  0x08016a76: 80f89ee1  strb.w   lr, [r0, #0x19e]
  0x08016a7a: c0f8a821  str.w    r2, [r0, #0x1a8]
  0x08016a7e: c0f8c031  str.w    r3, [r0, #0x1c0]
  0x08016a82: 80f8c6e1  strb.w   lr, [r0, #0x1c6]
  0x08016a86: c0f8c831  str.w    r3, [r0, #0x1c8]
  0x08016a8a: a0f8cce1  strh.w   lr, [r0, #0x1cc]
  0x08016a8e: 80f8cee1  strb.w   lr, [r0, #0x1ce]
  0x08016a92: c0f8a031  str.w    r3, [r0, #0x1a0]
  0x08016a96: a0f8a4c1  strh.w   ip, [r0, #0x1a4]
  0x08016a9a: c0f8b011  str.w    r1, [r0, #0x1b0]
  0x08016a9e: c0f8b811  str.w    r1, [r0, #0x1b8]
  0x08016aa2: c0f8d011  str.w    r1, [r0, #0x1d0]
  0x08016aa6: a0f8d481  strh.w   r8, [r0, #0x1d4]
  0x08016aaa: 80f8d6e1  strb.w   lr, [r0, #0x1d6]
  0x08016aae: c0e99435  strd     r3, r5, [r0, #0x250]
  0x08016ab2: c0e99636  strd     r3, r6, [r0, #0x258]
  0x08016ab6: c0e99814  strd     r1, r4, [r0, #0x260]
  0x08016aba: c0e99a17  strd     r1, r7, [r0, #0x268]
  0x08016abe: 0824      movs     r4, #8
  0x08016ac0: 0426      movs     r6, #4
  0x08016ac2: 40f20047  movw     r7, #0x400
  0x08016ac6: c0f21014  movt     r4, #0x110
  0x08016aca: 02f54065  add.w    r5, r2, #0xc00
  0x08016ace: c0f21016  movt     r6, #0x110
  0x08016ad2: c0f21017  movt     r7, #0x110 ; =0x01100400
  0x08016ad6: 00f51c79  add.w    sb, r0, #0x270
  0x08016ada: 89e87800  stm.w    sb, {r3, r4, r5, r6}
  0x08016ade: c0e9a037  strd     r3, r7, [r0, #0x280]
  0x08016ae2: 0126      movs     r6, #1
  0x08016ae4: 0025      movs     r5, #0
  0x08016ae6: a0f8ece1  strh.w   lr, [r0, #0x1ec]
  0x08016aea: 4ff0080e  mov.w    lr, #8
  0x08016aee: 4ff01009  mov.w    sb, #0x10
  0x08016af2: 2027      movs     r7, #0x20
  0x08016af4: 4024      movs     r4, #0x40
  0x08016af6: c0f8e021  str.w    r2, [r0, #0x1e0]
  0x08016afa: a0f8e461  strh.w   r6, [r0, #0x1e4]
  0x08016afe: 80f8e651  strb.w   r5, [r0, #0x1e6]
  0x08016b02: c0f8e821  str.w    r2, [r0, #0x1e8]
  0x08016b06: 80f8ee51  strb.w   r5, [r0, #0x1ee]
  0x08016b0a: c0f8f021  str.w    r2, [r0, #0x1f0]
  0x08016b0e: a0f8f4e1  strh.w   lr, [r0, #0x1f4]
  0x08016b12: 80f8f651  strb.w   r5, [r0, #0x1f6]
  0x08016b16: c0f80022  str.w    r2, [r0, #0x200]
  0x08016b1a: a0f80492  strh.w   sb, [r0, #0x204]
  0x08016b1e: 80f80652  strb.w   r5, [r0, #0x206]
  0x08016b22: c0f8f821  str.w    r2, [r0, #0x1f8]
  0x08016b26: a0f8fc71  strh.w   r7, [r0, #0x1fc]
  0x08016b2a: 80f8fe51  strb.w   r5, [r0, #0x1fe]
  0x08016b2e: c0f80822  str.w    r2, [r0, #0x208]
  0x08016b32: a0f80c42  strh.w   r4, [r0, #0x20c]
  0x08016b36: 80f80e52  strb.w   r5, [r0, #0x20e]
  0x08016b3a: c0f81022  str.w    r2, [r0, #0x210]
  0x08016b3e: a0f814c2  strh.w   ip, [r0, #0x214]
  0x08016b42: 80f81652  strb.w   r5, [r0, #0x216]
  0x08016b46: c0f82832  str.w    r3, [r0, #0x228]
  0x08016b4a: a0f82c62  strh.w   r6, [r0, #0x22c]
  0x08016b4e: 80f82e52  strb.w   r5, [r0, #0x22e]
  0x08016b52: c0f83032  str.w    r3, [r0, #0x230]
  0x08016b56: a0f83482  strh.w   r8, [r0, #0x234]
  0x08016b5a: 80f83652  strb.w   r5, [r0, #0x236]
  0x08016b5e: c0f84812  str.w    r1, [r0, #0x248]
  0x08016b62: a0f84c62  strh.w   r6, [r0, #0x24c]
  0x08016b66: 80f84e52  strb.w   r5, [r0, #0x24e]
  0x08016b6a: c0f83812  str.w    r1, [r0, #0x238]
  0x08016b6e: a0f83ce2  strh.w   lr, [r0, #0x23c]
  0x08016b72: 80f83e52  strb.w   r5, [r0, #0x23e]
  0x08016b76: c0f81812  str.w    r1, [r0, #0x218]
  0x08016b7a: a0f81c92  strh.w   sb, [r0, #0x21c]
  0x08016b7e: 80f81e52  strb.w   r5, [r0, #0x21e]
  0x08016b82: c0f82012  str.w    r1, [r0, #0x220]
  0x08016b86: a0f82472  strh.w   r7, [r0, #0x224]
  0x08016b8a: 80f82652  strb.w   r5, [r0, #0x226]
  0x08016b8e: bde8f083  pop.w    {r4, r5, r6, r7, r8, sb, pc}

; ===========================================================================
; Function: gpio_afio_alt_init @ 0x08016B92 (size=200 bytes, subsystem=system)
; Note:     GPIO/AFIO alternate-function pin init [med]
; Callers:  system_app_init
; Callees:  hal_gpio_config_apply, afio_pin_remap_config, sub_080131be, sub_080131c2, rcc_apb2enr_clock_cmd
; Periphs:  GPIOB->CRL
gpio_afio_alt_init:
  0x08016b92: 70b5      push     {r4, r5, r6, lr}
  0x08016b94: 82b0      sub      sp, #8
  0x08016b96: 3d20      movs     r0, #0x3d
  0x08016b98: 0121      movs     r1, #1
  0x08016b9a: 03f07dff  bl       #0x801aa98 ; rcc_apb2enr_clock_cmd
  0x08016b9e: 40f20020  movw     r0, #0x200
  0x08016ba2: c0f23000  movt     r0, #0x30 ; =0x00300200
  0x08016ba6: 0121      movs     r1, #1
  0x08016ba8: fcf7c8fa  bl       #0x801313c ; afio_pin_remap_config
  0x08016bac: 1020      movs     r0, #0x10
  0x08016bae: 40f60044  movw     r4, #0xc00
  0x08016bb2: c1f20300  movt     r0, #0x1003
  0x08016bb6: c4f20104  movt     r4, #0x4001 ; =0x40010C00 (GPIOB->CRL)
  0x08016bba: 0190      str      r0, [sp, #4]
  0x08016bbc: 2046      mov      r0, r4
  0x08016bbe: 1021      movs     r1, #0x10
  0x08016bc0: fcf7fffa  bl       #0x80131c2 ; sub_080131c2
  0x08016bc4: 01ad      add      r5, sp, #4
  0x08016bc6: 2046      mov      r0, r4
  0x08016bc8: 2946      mov      r1, r5
  0x08016bca: fcf759fa  bl       #0x8013080 ; hal_gpio_config_apply
  0x08016bce: 40f20070  movw     r0, #0x700
  0x08016bd2: c1f20300  movt     r0, #0x1003 ; =0x10030700
  0x08016bd6: a4f58066  sub.w    r6, r4, #0x400
  0x08016bda: 0190      str      r0, [sp, #4]
  0x08016bdc: 3046      mov      r0, r6
  0x08016bde: 4ff48071  mov.w    r1, #0x100
  0x08016be2: fcf7ecfa  bl       #0x80131be ; sub_080131be
  0x08016be6: 3046      mov      r0, r6
  0x08016be8: 4ff40071  mov.w    r1, #0x200
  0x08016bec: fcf7e7fa  bl       #0x80131be ; sub_080131be
  0x08016bf0: 3046      mov      r0, r6
  0x08016bf2: 4ff48061  mov.w    r1, #0x400
  0x08016bf6: fcf7e2fa  bl       #0x80131be ; sub_080131be
  0x08016bfa: 3046      mov      r0, r6
  0x08016bfc: 2946      mov      r1, r5
  0x08016bfe: fcf73ffa  bl       #0x8013080 ; hal_gpio_config_apply
  0x08016c02: 4ef20000  movw     r0, #0xe000
  0x08016c06: c1f20300  movt     r0, #0x1003 ; =0x1003E000
  0x08016c0a: 0190      str      r0, [sp, #4]
  0x08016c0c: 2046      mov      r0, r4
  0x08016c0e: 4ff40051  mov.w    r1, #0x2000
  0x08016c12: fcf7d6fa  bl       #0x80131c2 ; sub_080131c2
  0x08016c16: 2046      mov      r0, r4
  0x08016c18: 4ff48041  mov.w    r1, #0x4000
  0x08016c1c: fcf7d1fa  bl       #0x80131c2 ; sub_080131c2
  0x08016c20: 2046      mov      r0, r4
  0x08016c22: 4ff40041  mov.w    r1, #0x8000
  0x08016c26: fcf7ccfa  bl       #0x80131c2 ; sub_080131c2
  0x08016c2a: 2046      mov      r0, r4
  0x08016c2c: 2946      mov      r1, r5
  0x08016c2e: fcf727fa  bl       #0x8013080 ; hal_gpio_config_apply
  0x08016c32: 02b0      add      sp, #8
  0x08016c34: 70bd      pop      {r4, r5, r6, pc}
  0x08016c36: 40f6ec10  movw     r0, #0x9ec
  0x08016c3a: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_hw_state)
  0x08016c3e: 43f20c51  movw     r1, #0x350c
  0x08016c42: 90f89321  ldrb.w   r2, [r0, #0x193]
  0x08016c46: 90f89631  ldrb.w   r3, [r0, #0x196]
  0x08016c4a: b0f89401  ldrh.w   r0, [r0, #0x194]
  0x08016c4e: c2f20001  movt     r1, #0x2000 ; =0x2000350C (g_bss_2000350c)
  0x08016c52: 8a70      strb     r2, [r1, #2]
  0x08016c54: 8880      strh     r0, [r1, #4]
  0x08016c56: cb70      strb     r3, [r1, #3]
  0x08016c58: 7047      bx       lr

; ===========================================================================
; Function: gpio_input_state_machine_a @ 0x08016F48 (size=1578 bytes, subsystem=system)
; Note:     Analog/digital input monitor state machine (10ms slot 8) [low]
; Callers:  main_state_machine_tick, hw_sensor_comms_scheduler_1ms
; Callees:  sub_080131c2, hal_gpio_output_write, 0x080172AC, 0x080172C8, 0x080172D0, 0x0801730A, 0x08017324, 0x0801732C, 0x08017334, 0x08017350, 0x08017372, 0x08017388 ...
; Periphs:  GPIOB->CRL
gpio_input_state_machine_a:
  0x08016f48: 2de9f04f  push.w   {r4, r5, r6, r7, r8, sb, sl, fp, lr}
  0x08016f4c: 85b0      sub      sp, #0x14
  0x08016f4e: 40f6ec17  movw     r7, #0x9ec
  0x08016f52: c2f20007  movt     r7, #0x2000 ; =0x200009EC (g_hw_state)
  0x08016f56: b7f810b3  ldrh.w   fp, [r7, #0x310]
  0x08016f5a: 43f21859  movw     sb, #0x3518
  0x08016f5e: c2f20009  movt     sb, #0x2000 ; =0x20003518 (g_bss_20003518)
  0x08016f62: d7f89002  ldr.w    r0, [r7, #0x290]
  0x08016f66: a9f800b0  strh.w   fp, [sb]
  0x08016f6a: 97f83680  ldrb.w   r8, [r7, #0x36]
  0x08016f6e: b0f800c0  ldrh.w   ip, [r0]
  0x08016f72: 3869      ldr      r0, [r7, #0x10]
  0x08016f74: 44f28402  movw     r2, #0x4084
  0x08016f78: 89f80480  strb.w   r8, [sb, #4]
  0x08016f7c: a9f802c0  strh.w   ip, [sb, #2]
  0x08016f80: c2f20002  movt     r2, #0x2000 ; =0x20004084 (g_param_store)
  0x08016f84: 0478      ldrb     r4, [r0]
  0x08016f86: b7f84050  ldrh.w   r5, [r7, #0x40]
  0x08016f8a: 97f807a0  ldrb.w   sl, [r7, #7]
  0x08016f8e: 387a      ldrb     r0, [r7, #8]
  0x08016f90: 92f84f30  ldrb.w   r3, [r2, #0x4f]
  0x08016f94: 7a7a      ldrb     r2, [r7, #9]
  0x08016f96: be7a      ldrb     r6, [r7, #0xa]
  0x08016f98: 97f80ce0  ldrb.w   lr, [r7, #0xc]
  0x08016f9c: b969      ldr      r1, [r7, #0x18]
  0x08016f9e: 89f80840  strb.w   r4, [sb, #8]
  0x08016fa2: a9f81450  strh.w   r5, [sb, #0x14]
  0x08016fa6: 89f805a0  strb.w   sl, [sb, #5]
  0x08016faa: 89f80d30  strb.w   r3, [sb, #0xd]
  0x08016fae: 89f80900  strb.w   r0, [sb, #9]
  0x08016fb2: 89f80b20  strb.w   r2, [sb, #0xb]
  0x08016fb6: 89f80a60  strb.w   r6, [sb, #0xa]
  0x08016fba: 89f80ce0  strb.w   lr, [sb, #0xc]
  0x08016fbe: 0978      ldrb     r1, [r1]
  0x08016fc0: 1043      orrs     r0, r2
  0x08016fc2: 3043      orrs     r0, r6
  0x08016fc4: 0843      orrs     r0, r1
  0x08016fc6: c0b2      uxtb     r0, r0
  0x08016fc8: 0246      mov      r2, r0
  0x08016fca: 0028      cmp      r0, #0
  0x08016fcc: 18bf      it       ne
  0x08016fce: 0122      movne    r2, #1
  0x08016fd0: 99f84660  ldrb.w   r6, [sb, #0x46]
  0x08016fd4: f96b      ldr      r1, [r7, #0x3c]
  0x08016fd6: 89f80f20  strb.w   r2, [sb, #0xf]
  0x08016fda: 97f8fa22  ldrb.w   r2, [r7, #0x2fa]
  0x08016fde: 272e      cmp      r6, #0x27
  0x08016fe0: c9f81010  str.w    r1, [sb, #0x10]
  0x08016fe4: 89f80e20  strb.w   r2, [sb, #0xe]
  0x08016fe8: 45dc      bgt      #0x8017076
  0x08016fea: cde903c4  strd     ip, r4, [sp, #0xc]
  0x08016fee: a6f10a0c  sub.w    ip, r6, #0xa
  0x08016ff2: bcf1140f  cmp.w    ip, #0x14
  0x08016ff6: cde90153  strd     r5, r3, [sp, #4]
  0x08016ffa: 44d8      bhi      #0x8017086
  0x08016ffc: dfe81cf0  tbh      [pc, ip, lsl #1]
  0x08017000: 1500      movs     r5, r2
  0x08017002: 7e00      lsls     r6, r7, #1
  0x08017004: 9a00      lsls     r2, r3, #2
  0x08017006: f201      lsls     r2, r6, #7
  0x08017008: b700      lsls     r7, r6, #2
  0x0801700a: cc00      lsls     r4, r1, #3
  0x0801700c: ea00      lsls     r2, r5, #3
  0x0801700e: 0901      lsls     r1, r1, #4
  0x08017010: f201      lsls     r2, r6, #7
  0x08017012: f201      lsls     r2, r6, #7
  0x08017014: 3601      lsls     r6, r6, #4
  0x08017016: f201      lsls     r2, r6, #7
  0x08017018: f201      lsls     r2, r6, #7
  0x0801701a: f201      lsls     r2, r6, #7
  0x0801701c: f201      lsls     r2, r6, #7
  0x0801701e: f201      lsls     r2, r6, #7
  0x08017020: f201      lsls     r2, r6, #7
  0x08017022: f201      lsls     r2, r6, #7
  0x08017024: f201      lsls     r2, r6, #7
  0x08017026: f201      lsls     r2, r6, #7
  0x08017028: 3e01      lsls     r6, r7, #4
  0x0801702a: 40f60040  movw     r0, #0xc00
  0x0801702e: c4f20100  movt     r0, #0x4001 ; =0x40010C00 (GPIOB->CRL)
  0x08017032: 1021      movs     r1, #0x10
  0x08017034: fcf7c5f8  bl       #0x80131c2 ; sub_080131c2
  0x08017038: b9f80000  ldrh.w   r0, [sb]
  0x0801703c: b9f81a20  ldrh.w   r2, [sb, #0x1a]
  0x08017040: 0121      movs     r1, #1
  0x08017042: 9042      cmp      r0, r2
  0x08017044: 89f87210  strb.w   r1, [sb, #0x72]
  0x08017048: 89f87710  strb.w   r1, [sb, #0x77]
  0x0801704c: c0f02e81  blo.w    #0x80172ac
  0x08017050: b9f81810  ldrh.w   r1, [sb, #0x18]
  0x08017054: 8842      cmp      r0, r1
  0x08017056: 00f22981  bhi.w    #0x80172ac
  0x0801705a: b9f84800  ldrh.w   r0, [sb, #0x48]
  0x0801705e: b9f82e10  ldrh.w   r1, [sb, #0x2e]
  0x08017062: 0130      adds     r0, #1
  0x08017064: 82b2      uxth     r2, r0
  0x08017066: 8a42      cmp      r2, r1
  0x08017068: a9f84800  strh.w   r0, [sb, #0x48]
  0x0801706c: 84bf      itt      hi
  0x0801706e: 0120      movhi    r0, #1
  0x08017070: 89f87800  strbhi.w r0, [sb, #0x78]
  0x08017074: b6e1      b        #0x80173e4
  0x08017076: 282e      cmp      r6, #0x28
  0x08017078: 00f01381  beq.w    #0x80172a2
  0x0801707c: 322e      cmp      r6, #0x32
  0x0801707e: 40f0b181  bne.w    #0x80173e4
  0x08017082: 0520      movs     r0, #5
  0x08017084: c2e0      b        #0x801720c
  0x08017086: 002e      cmp      r6, #0
  0x08017088: 40f0ac81  bne.w    #0x80173e4
  0x0801708c: b9f82a00  ldrh.w   r0, [sb, #0x2a]
  0x08017090: b9f86a10  ldrh.w   r1, [sb, #0x6a]
  0x08017094: b9f86c20  ldrh.w   r2, [sb, #0x6c]
  0x08017098: 401a      subs     r0, r0, r1
  0x0801709a: 801a      subs     r0, r0, r2
  0x0801709c: 01b2      sxth     r1, r0
  0x0801709e: 0022      movs     r2, #0
  0x080170a0: 0029      cmp      r1, #0
  0x080170a2: d8bf      it       le
  0x080170a4: 1046      movle    r0, r2
  0x080170a6: a9f80600  strh.w   r0, [sb, #6]
  0x080170aa: a9f84820  strh.w   r2, [sb, #0x48]
  0x080170ae: c9e91322  strd     r2, r2, [sb, #0x4c]
  0x080170b2: c9f87220  str.w    r2, [sb, #0x72]
  0x080170b6: 89f87620  strb.w   r2, [sb, #0x76]
  0x080170ba: 97f85f22  ldrb.w   r2, [r7, #0x25f]
  0x080170be: 0120      movs     r0, #1
  0x080170c0: a9f87700  strh.w   r0, [sb, #0x77]
  0x080170c4: d7f85802  ldr.w    r0, [r7, #0x258]
  0x080170c8: b7f85c12  ldrh.w   r1, [r7, #0x25c]
  0x080170cc: b2fa82f2  clz      r2, r2
  0x080170d0: 5209      lsrs     r2, r2, #5
  0x080170d2: fcf77ef8  bl       #0x80131d2 ; hal_gpio_output_write
  0x080170d6: 40f60040  movw     r0, #0xc00
  0x080170da: c4f20100  movt     r0, #0x4001 ; =0x40010C00 (GPIOB->CRL)
  0x080170de: 1021      movs     r1, #0x10
  0x080170e0: fcf76ff8  bl       #0x80131c2 ; sub_080131c2
  0x080170e4: d7f87003  ldr.w    r0, [r7, #0x370]
  0x080170e8: 0188      ldrh     r1, [r0]
  0x080170ea: 4088      ldrh     r0, [r0, #2]
  0x080170ec: 0844      add      r0, r1
  0x080170ee: 4bf6bb31  movw     r1, #0xbbbb
  0x080170f2: 8842      cmp      r0, r1
  0x080170f4: 00f05181  beq.w    #0x801739a
  0x080170f8: 0c20      movs     r0, #0xc
  0x080170fa: 71e1      b        #0x80173e0
  0x080170fc: 40f60040  movw     r0, #0xc00
  0x08017100: c4f20100  movt     r0, #0x4001 ; =0x40010C00 (GPIOB->CRL)
  0x08017104: 1021      movs     r1, #0x10
  0x08017106: fcf75cf8  bl       #0x80131c2 ; sub_080131c2
  0x0801710a: b9f80000  ldrh.w   r0, [sb]
  0x0801710e: b9f82410  ldrh.w   r1, [sb, #0x24]
  0x08017112: 0122      movs     r2, #1
  0x08017114: 8842      cmp      r0, r1
  0x08017116: 89f87220  strb.w   r2, [sb, #0x72]
  0x0801711a: 40f2d580  bls.w    #0x80172c8
  0x0801711e: b9f85200  ldrh.w   r0, [sb, #0x52]
  0x08017122: b9f83210  ldrh.w   r1, [sb, #0x32]
  0x08017126: 0130      adds     r0, #1
  0x08017128: 82b2      uxth     r2, r0
  0x0801712a: 8a42      cmp      r2, r1
  0x0801712c: a9f85200  strh.w   r0, [sb, #0x52]
  0x08017130: 68d8      bhi      #0x8017204
  0x08017132: 57e1      b        #0x80173e4
  0x08017134: b9f81a00  ldrh.w   r0, [sb, #0x1a]
  0x08017138: 8345      cmp      fp, r0
  0x0801713a: c0f0c980  blo.w    #0x80172d0
  0x0801713e: b9f81810  ldrh.w   r1, [sb, #0x18]
  0x08017142: 8b45      cmp      fp, r1
  0x08017144: 00f2c480  bhi.w    #0x80172d0
  0x08017148: b9f84800  ldrh.w   r0, [sb, #0x48]
  0x0801714c: 411c      adds     r1, r0, #1
  0x0801714e: b9f80600  ldrh.w   r0, [sb, #6]
  0x08017152: 8ab2      uxth     r2, r1
  0x08017154: 8242      cmp      r2, r0
  0x08017156: 4ff00000  mov.w    r0, #0
  0x0801715a: a9f85200  strh.w   r0, [sb, #0x52]
  0x0801715e: a9f84810  strh.w   r1, [sb, #0x48]
  0x08017162: 40f21181  bls.w    #0x8017388
  0x08017166: a9f84800  strh.w   r0, [sb, #0x48]
  0x0801716a: 0a20      movs     r0, #0xa
  0x0801716c: 0ae1      b        #0x8017384
  0x0801716e: 3d46      mov      r5, r7
  0x08017170: b9f85470  ldrh.w   r7, [sb, #0x54]
  0x08017174: b9f82260  ldrh.w   r6, [sb, #0x22]
  0x08017178: 0137      adds     r7, #1
  0x0801717a: b345      cmp      fp, r6
  0x0801717c: a9f85470  strh.w   r7, [sb, #0x54]
  0x08017180: c0f0c380  blo.w    #0x801730a
  0x08017184: b9f82060  ldrh.w   r6, [sb, #0x20]
  0x08017188: b345      cmp      fp, r6
  0x0801718a: 00f2be80  bhi.w    #0x801730a
  0x0801718e: 0020      movs     r0, #0
  0x08017190: 89f84f00  strb.w   r0, [sb, #0x4f]
  0x08017194: 0f20      movs     r0, #0xf
  0x08017196: 10e1      b        #0x80173ba
  0x08017198: b9f82200  ldrh.w   r0, [sb, #0x22]
  0x0801719c: 8345      cmp      fp, r0
  0x0801719e: c0f0c180  blo.w    #0x8017324
  0x080171a2: b9f82000  ldrh.w   r0, [sb, #0x20]
  0x080171a6: 8345      cmp      fp, r0
  0x080171a8: 00f2bc80  bhi.w    #0x8017324
  0x080171ac: 99f84f10  ldrb.w   r1, [sb, #0x4f]
  0x080171b0: 0020      movs     r0, #0
  0x080171b2: c9f85800  str.w    r0, [sb, #0x58]
  0x080171b6: 0131      adds     r1, #1
  0x080171b8: b9f83800  ldrh.w   r0, [sb, #0x38]
  0x080171bc: cab2      uxtb     r2, r1
  0x080171be: 9042      cmp      r0, r2
  0x080171c0: 89f84f10  strb.w   r1, [sb, #0x4f]
  0x080171c4: 80f00e81  bhs.w    #0x80173e4
  0x080171c8: 89f84f00  strb.w   r0, [sb, #0x4f]
  0x080171cc: 0120      movs     r0, #1
  0x080171ce: 89f87500  strb.w   r0, [sb, #0x75]
  0x080171d2: 07e1      b        #0x80173e4
  0x080171d4: b9f81a00  ldrh.w   r0, [sb, #0x1a]
  0x080171d8: 8345      cmp      fp, r0
  0x080171da: c0f0a780  blo.w    #0x801732c
  0x080171de: b9f81800  ldrh.w   r0, [sb, #0x18]
  0x080171e2: 8345      cmp      fp, r0
  0x080171e4: 00f2a280  bhi.w    #0x801732c
  0x080171e8: b9f84810  ldrh.w   r1, [sb, #0x48]
  0x080171ec: 0020      movs     r0, #0
  0x080171ee: 0131      adds     r1, #1
  0x080171f0: b9f83220  ldrh.w   r2, [sb, #0x32]
  0x080171f4: c9f85800  str.w    r0, [sb, #0x58]
  0x080171f8: 88b2      uxth     r0, r1
  0x080171fa: 9042      cmp      r0, r2
  0x080171fc: a9f84810  strh.w   r1, [sb, #0x48]
  0x08017200: 40f2a680  bls.w    #0x8017350
  0x08017204: 1e20      movs     r0, #0x1e
  0x08017206: 89f84600  strb.w   r0, [sb, #0x46]
  0x0801720a: 0220      movs     r0, #2
  0x0801720c: 89f87200  strb.w   r0, [sb, #0x72]
  0x08017210: e8e0      b        #0x80173e4
  0x08017212: b9f81e00  ldrh.w   r0, [sb, #0x1e]
  0x08017216: 8345      cmp      fp, r0
  0x08017218: c0f08c80  blo.w    #0x8017334
  0x0801721c: b9f81c00  ldrh.w   r0, [sb, #0x1c]
  0x08017220: 8345      cmp      fp, r0
  0x08017222: 00f28780  bhi.w    #0x8017334
  0x08017226: 99f84e10  ldrb.w   r1, [sb, #0x4e]
  0x0801722a: 0020      movs     r0, #0
  0x0801722c: c9f85800  str.w    r0, [sb, #0x58]
  0x08017230: 0131      adds     r1, #1
  0x08017232: b9f83800  ldrh.w   r0, [sb, #0x38]
  0x08017236: cab2      uxtb     r2, r1
  0x08017238: 9042      cmp      r0, r2
  0x0801723a: 89f84e10  strb.w   r1, [sb, #0x4e]
  0x0801723e: 3ebf      ittt     lo
  0x08017240: 89f84e00  strblo.w r0, [sb, #0x4e]
  0x08017244: 0120      movlo    r0, #1
  0x08017246: 89f87400  strblo.w r0, [sb, #0x74]
  0x0801724a: b9f84c00  ldrh.w   r0, [sb, #0x4c]
  0x0801724e: 411c      adds     r1, r0, #1
  0x08017250: b9f83a00  ldrh.w   r0, [sb, #0x3a]
  0x08017254: 8ab2      uxth     r2, r1
  0x08017256: 8242      cmp      r2, r0
  0x08017258: a9f84c10  strh.w   r1, [sb, #0x4c]
  0x0801725c: 40f2c280  bls.w    #0x80173e4
  0x08017260: a9f84c00  strh.w   r0, [sb, #0x4c]
  0x08017264: 0120      movs     r0, #1
  0x08017266: 89f87600  strb.w   r0, [sb, #0x76]
  0x0801726a: bbe0      b        #0x80173e4
  0x0801726c: b9f82600  ldrh.w   r0, [sb, #0x26]
  0x08017270: 8345      cmp      fp, r0
  0x08017272: 65d2      bhs      #0x8017340
  0x08017274: 0020      movs     r0, #0
  0x08017276: 89f87100  strb.w   r0, [sb, #0x71]
  0x0801727a: a3e0      b        #0x80173c4
  0x0801727c: b9f85000  ldrh.w   r0, [sb, #0x50]
  0x08017280: 411c      adds     r1, r0, #1
  0x08017282: b9f83000  ldrh.w   r0, [sb, #0x30]
  0x08017286: 8ab2      uxth     r2, r1
  0x08017288: 8242      cmp      r2, r0
  0x0801728a: 4ff00000  mov.w    r0, #0
  0x0801728e: 89f87700  strb.w   r0, [sb, #0x77]
  0x08017292: a9f85010  strh.w   r1, [sb, #0x50]
  0x08017296: 40f2a580  bls.w    #0x80173e4
  0x0801729a: a9f85000  strh.w   r0, [sb, #0x50]
  0x0801729e: 2820      movs     r0, #0x28
  0x080172a0: 9ee0      b        #0x80173e0
  0x080172a2: 0420      movs     r0, #4
  0x080172a4: 89f87200  strb.w   r0, [sb, #0x72]
  0x080172a8: 3220      movs     r0, #0x32
  0x080172aa: 99e0      b        #0x80173e0
  0x080172ac: b9f82410  ldrh.w   r1, [sb, #0x24]
  0x080172b0: 8842      cmp      r0, r1
  0x080172b2: 09d9      bls      #0x80172c8
  0x080172b4: b9f85200  ldrh.w   r0, [sb, #0x52]
  0x080172b8: 0130      adds     r0, #1
  0x080172ba: 81b2      uxth     r1, r0
  0x080172bc: 0b29      cmp      r1, #0xb
  0x080172be: a9f85200  strh.w   r0, [sb, #0x52]
  0x080172c2: 80f08c80  bhs.w    #0x80173de
  0x080172c6: 8de0      b        #0x80173e4
  0x080172c8: 0020      movs     r0, #0
  0x080172ca: a9f85200  strh.w   r0, [sb, #0x52]
  0x080172ce: 89e0      b        #0x80173e4
  0x080172d0: 99f84310  ldrb.w   r1, [sb, #0x43]
  0x080172d4: 0129      cmp      r1, #1
  0x080172d6: 43d1      bne      #0x8017360
  0x080172d8: 8345      cmp      fp, r0
  0x080172da: 41d2      bhs      #0x8017360
  0x080172dc: b9f84a00  ldrh.w   r0, [sb, #0x4a]
  0x080172e0: 411c      adds     r1, r0, #1
  0x080172e2: b9f80600  ldrh.w   r0, [sb, #6]
  0x080172e6: 8ab2      uxth     r2, r1
  0x080172e8: 8242      cmp      r2, r0
  0x080172ea: 4ff00000  mov.w    r0, #0
  0x080172ee: a9f84800  strh.w   r0, [sb, #0x48]
  0x080172f2: a9f85200  strh.w   r0, [sb, #0x52]
  0x080172f6: a9f84a10  strh.w   r1, [sb, #0x4a]
  0x080172fa: 45d9      bls      #0x8017388
  0x080172fc: a9f84a00  strh.w   r0, [sb, #0x4a]
  0x08017300: 0120      movs     r0, #1
  0x08017302: 89f87700  strb.w   r0, [sb, #0x77]
  0x08017306: 0b20      movs     r0, #0xb
  0x08017308: 3ce0      b        #0x8017384
  0x0801730a: b9f81a60  ldrh.w   r6, [sb, #0x1a]
  0x0801730e: b345      cmp      fp, r6
  0x08017310: 45d3      blo      #0x801739e
  0x08017312: b9f81860  ldrh.w   r6, [sb, #0x18]
  0x08017316: b345      cmp      fp, r6
  0x08017318: 41d8      bhi      #0x801739e
  0x0801731a: 0020      movs     r0, #0
  0x0801731c: a9f84800  strh.w   r0, [sb, #0x48]
  0x08017320: 1020      movs     r0, #0x10
  0x08017322: 4ae0      b        #0x80173ba
  0x08017324: 0020      movs     r0, #0
  0x08017326: 89f87500  strb.w   r0, [sb, #0x75]
  0x0801732a: 58e0      b        #0x80173de
  0x0801732c: 0020      movs     r0, #0
  0x0801732e: 89f87300  strb.w   r0, [sb, #0x73]
  0x08017332: 54e0      b        #0x80173de
  0x08017334: 0020      movs     r0, #0
  0x08017336: 89f87400  strb.w   r0, [sb, #0x74]
  0x0801733a: 89f87600  strb.w   r0, [sb, #0x76]
  0x0801733e: 4ee0      b        #0x80173de
  0x08017340: 99f87100  ldrb.w   r0, [sb, #0x71]
  0x08017344: 2728      cmp      r0, #0x27
  0x08017346: 3cd8      bhi      #0x80173c2
  0x08017348: 0130      adds     r0, #1
  0x0801734a: 89f87100  strb.w   r0, [sb, #0x71]
  0x0801734e: 3be0      b        #0x80173c8
  0x08017350: b9f83810  ldrh.w   r1, [sb, #0x38]
  0x08017354: 8842      cmp      r0, r1
  0x08017356: 84bf      itt      hi
  0x08017358: 0120      movhi    r0, #1
  0x0801735a: 89f87300  strbhi.w r0, [sb, #0x73]
  0x0801735e: 41e0      b        #0x80173e4
  0x08017360: b9f81c10  ldrh.w   r1, [sb, #0x1c]
  0x08017364: 0022      movs     r2, #0
  0x08017366: 8345      cmp      fp, r0
  0x08017368: a9f84820  strh.w   r2, [sb, #0x48]
  0x0801736c: 01d3      blo      #0x8017372
  0x0801736e: 8b45      cmp      fp, r1
  0x08017370: 0ad9      bls      #0x8017388
  0x08017372: b9f85200  ldrh.w   r0, [sb, #0x52]
  0x08017376: 0130      adds     r0, #1
  0x08017378: 81b2      uxth     r1, r0
  0x0801737a: 1f29      cmp      r1, #0x1f
  0x0801737c: a9f85200  strh.w   r0, [sb, #0x52]
  0x08017380: 02d3      blo      #0x8017388
  0x08017382: 3220      movs     r0, #0x32
  0x08017384: 89f84600  strb.w   r0, [sb, #0x46]
  0x08017388: 99f84400  ldrb.w   r0, [sb, #0x44]
  0x0801738c: 50b3      cbz      r0, #0x80173e4
  0x0801738e: b9f80600  ldrh.w   r0, [sb, #6]
  0x08017392: 38bb      cbnz     r0, #0x80173e4
  0x08017394: 0020      movs     r0, #0
  0x08017396: a9f84800  strh.w   r0, [sb, #0x48]
  0x0801739a: 0a20      movs     r0, #0xa
  0x0801739c: 20e0      b        #0x80173e0
  0x0801739e: b9f81e60  ldrh.w   r6, [sb, #0x1e]
  0x080173a2: b345      cmp      fp, r6
  0x080173a4: 41d3      blo      #0x801742a
  0x080173a6: b9f81c60  ldrh.w   r6, [sb, #0x1c]
  0x080173aa: b345      cmp      fp, r6
  0x080173ac: 3dd8      bhi      #0x801742a
  0x080173ae: 0020      movs     r0, #0
  0x080173b0: 89f84e00  strb.w   r0, [sb, #0x4e]
  0x080173b4: a9f84c00  strh.w   r0, [sb, #0x4c]
  0x080173b8: 1120      movs     r0, #0x11
  0x080173ba: 89f84600  strb.w   r0, [sb, #0x46]
  0x080173be: 2f46      mov      r7, r5
  0x080173c0: 10e0      b        #0x80173e4
  0x080173c2: 0120      movs     r0, #1
  0x080173c4: 89f87800  strb.w   r0, [sb, #0x78]
  0x080173c8: 97f85f22  ldrb.w   r2, [r7, #0x25f]
  0x080173cc: d7f85802  ldr.w    r0, [r7, #0x258]
  0x080173d0: b7f85c12  ldrh.w   r1, [r7, #0x25c]
  0x080173d4: b2fa82f2  clz      r2, r2
  0x080173d8: 5209      lsrs     r2, r2, #5
  0x080173da: fbf7fafe  bl       #0x80131d2 ; hal_gpio_output_write
  0x080173de: 0e20      movs     r0, #0xe
  0x080173e0: 89f84600  strb.w   r0, [sb, #0x46]
  0x080173e4: 99f87200  ldrb.w   r0, [sb, #0x72]
  0x080173e8: 99f87710  ldrb.w   r1, [sb, #0x77]
  0x080173ec: d7f8a422  ldr.w    r2, [r7, #0x2a4]
  0x080173f0: 87f8ec02  strb.w   r0, [r7, #0x2ec]
  0x080173f4: 1170      strb     r1, [r2]
  0x080173f6: 99f87800  ldrb.w   r0, [sb, #0x78]
  0x080173fa: 99f87410  ldrb.w   r1, [sb, #0x74]
  0x080173fe: 87f8ed02  strb.w   r0, [r7, #0x2ed]
  0x08017402: 99f87300  ldrb.w   r0, [sb, #0x73]
  0x08017406: 99f87520  ldrb.w   r2, [sb, #0x75]
  0x0801740a: 99f87630  ldrb.w   r3, [sb, #0x76]
  0x0801740e: 87f8e302  strb.w   r0, [r7, #0x2e3]
  0x08017412: d7f8a802  ldr.w    r0, [r7, #0x2a8]
  0x08017416: 87f8e222  strb.w   r2, [r7, #0x2e2]
  0x0801741a: 87f8e412  strb.w   r1, [r7, #0x2e4]
  0x0801741e: 87f8e532  strb.w   r3, [r7, #0x2e5]
  0x08017422: 0170      strb     r1, [r0]
  0x08017424: 05b0      add      sp, #0x14
  0x08017426: bde8f08f  pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
  0x0801742a: b9f82830  ldrh.w   r3, [sb, #0x28]
  0x0801742e: bfb2      uxth     r7, r7
  0x08017430: 9f42      cmp      r7, r3
  0x08017432: 13d9      bls      #0x801745c
  0x08017434: 0020      movs     r0, #0
  0x08017436: b8f1000f  cmp.w    r8, #0
  0x0801743a: 2f46      mov      r7, r5
  0x0801743c: a9f85400  strh.w   r0, [sb, #0x54]
  0x08017440: d0d1      bne      #0x80173e4
  0x08017442: baf1ff0f  cmp.w    sl, #0xff
  0x08017446: cdd0      beq      #0x80173e4
  0x08017448: d7f85802  ldr.w    r0, [r7, #0x258]
  0x0801744c: b7f85c12  ldrh.w   r1, [r7, #0x25c]
  0x08017450: 97f85f22  ldrb.w   r2, [r7, #0x25f]
  0x08017454: fbf7bdfe  bl       #0x80131d2 ; hal_gpio_output_write
  0x08017458: 1420      movs     r0, #0x14
  0x0801745a: c1e7      b        #0x80173e0
  0x0801745c: 8a46      mov      sl, r1
  0x0801745e: b9f83410  ldrh.w   r1, [sb, #0x34]
  0x08017462: 41b1      cbz      r1, #0x8017476
  0x08017464: b9f83610  ldrh.w   r1, [sb, #0x36]
  0x08017468: 0df1040c  add.w    ip, sp, #4
  0x0801746c: 4b1e      subs     r3, r1, #1
  0x0801746e: 049e      ldr      r6, [sp, #0x10]
  0x08017470: 9ce89010  ldm.w    ip, {r4, r7, ip}
  0x08017474: 37e0      b        #0x80174e6
  0x08017476: b9f85e10  ldrh.w   r1, [sb, #0x5e]
  0x0801747a: 049e      ldr      r6, [sp, #0x10]
  0x0801747c: 0df1040c  add.w    ip, sp, #4
  0x08017480: 9ce89010  ldm.w    ip, {r4, r7, ip}
  0x08017484: b142      cmp      r1, r6
  0x08017486: 2cd0      beq      #0x80174e2
  0x08017488: b9f85c30  ldrh.w   r3, [sb, #0x5c]
  0x0801748c: b342      cmp      r3, r6
  0x0801748e: 18d1      bne      #0x80174c2
  0x08017490: b9f86030  ldrh.w   r3, [sb, #0x60]
  0x08017494: 41f28936  movw     r6, #0x1389
  0x08017498: 0133      adds     r3, #1
  0x0801749a: 1ffa83fc  uxth.w   ip, r3
  0x0801749e: b445      cmp      ip, r6
  0x080174a0: a9f86030  strh.w   r3, [sb, #0x60]
  0x080174a4: 13d3      blo      #0x80174ce
  0x080174a6: 049e      ldr      r6, [sp, #0x10]
  0x080174a8: 0df1040c  add.w    ip, sp, #4
  0x080174ac: 0021      movs     r1, #0
  0x080174ae: 9ce89010  ldm.w    ip, {r4, r7, ip}
  0x080174b2: a9f86010  strh.w   r1, [sb, #0x60]
  0x080174b6: a9f85c60  strh.w   r6, [sb, #0x5c]
  0x080174ba: a9f85e60  strh.w   r6, [sb, #0x5e]
  0x080174be: 3146      mov      r1, r6
  0x080174c0: 0fe0      b        #0x80174e2
  0x080174c2: 0023      movs     r3, #0
  0x080174c4: a9f86030  strh.w   r3, [sb, #0x60]
  0x080174c8: a9f85c60  strh.w   r6, [sb, #0x5c]
  0x080174cc: 09e0      b        #0x80174e2
  0x080174ce: 0df1040c  add.w    ip, sp, #4
  0x080174d2: 049e      ldr      r6, [sp, #0x10]
  0x080174d4: 9ce89010  ldm.w    ip, {r4, r7, ip}
  0x080174d8: b142      cmp      r1, r6
  0x080174da: 3cbf      itt      lo
  0x080174dc: a9f85e60  strhlo.w r6, [sb, #0x5e]
  0x080174e0: 3146      movlo    r1, r6
  0x080174e2: 4b1e      subs     r3, r1, #1
  0x080174e4: 9bb2      uxth     r3, r3
  0x080174e6: fd2b      cmp      r3, #0xfd
  0x080174e8: 03d8      bhi      #0x80174f2
  0x080174ea: 41f2a253  movw     r3, #0x15a2
  0x080174ee: 5943      muls     r1, r3, r1
  0x080174f0: 01e0      b        #0x80174f6
  0x080174f2: 4ff0ff31  mov.w    r1, #-1
  0x080174f6: bef1000f  cmp.w    lr, #0
  0x080174fa: c9f86410  str.w    r1, [sb, #0x64]
  0x080174fe: 18bf      it       ne
  0x08017500: 012a      cmpne    r2, #1
  0x08017502: 05d1      bne      #0x8017510
  0x08017504: 2822      movs     r2, #0x28
  0x08017506: 89f84620  strb.w   r2, [sb, #0x46]
  0x0801750a: 0422      movs     r2, #4
  0x0801750c: 89f87220  strb.w   r2, [sb, #0x72]
  0x08017510: 6207      lsls     r2, r4, #0x1d
  0x08017512: 04d4      bmi      #0x801751e
  0x08017514: 9af80020  ldrb.w   r2, [sl]
  0x08017518: 0ab1      cbz      r2, #0x801751e
  0x0801751a: 0022      movs     r2, #0
  0x0801751c: 06e0      b        #0x801752c
  0x0801751e: b9f86820  ldrh.w   r2, [sb, #0x68]
  0x08017522: b9f83e30  ldrh.w   r3, [sb, #0x3e]
  0x08017526: 9a42      cmp      r2, r3
  0x08017528: 03d2      bhs      #0x8017532
  0x0801752a: 0132      adds     r2, #1
  0x0801752c: a9f86820  strh.w   r2, [sb, #0x68]
  0x08017530: 05e0      b        #0x801753e
  0x08017532: 1e22      movs     r2, #0x1e
  0x08017534: 89f84620  strb.w   r2, [sb, #0x46]
  0x08017538: 0222      movs     r2, #2
  0x0801753a: 89f87220  strb.w   r2, [sb, #0x72]
  0x0801753e: 012f      cmp      r7, #1
  0x08017540: 08bf      it       eq
  0x08017542: 0028      cmpeq    r0, #0
  0x08017544: 03d0      beq      #0x801754e
  0x08017546: 0020      movs     r0, #0
  0x08017548: c9f85800  str.w    r0, [sb, #0x58]
  0x0801754c: 37e7      b        #0x80173be
  0x0801754e: bcf1000f  cmp.w    ip, #0
  0x08017552: f8d1      bne      #0x8017546
  0x08017554: b8f1000f  cmp.w    r8, #0
  0x08017558: f5d1      bne      #0x8017546
  0x0801755a: ff2e      cmp      r6, #0xff
  0x0801755c: f3d0      beq      #0x8017546
  0x0801755e: d9f85800  ldr.w    r0, [sb, #0x58]
  0x08017562: 2f46      mov      r7, r5
  0x08017564: 8842      cmp      r0, r1
  0x08017566: bff44dae  bhs.w    #0x8017204
  0x0801756a: 0130      adds     r0, #1
  0x0801756c: c9f85800  str.w    r0, [sb, #0x58]
  0x08017570: 38e7      b        #0x80173e4

; ===========================================================================
; Function: gpio_input_state_machine_b @ 0x08017990 (size=1138 bytes, subsystem=system)
; Note:     GPIOA analog-input monitor, 8-bit fault mask (fault 0x13) [low]
; Callers:  main_state_machine_tick
; Callees:  sub_080131be, sub_080131c2, adc_diff_fault_check
; Periphs:  GPIOA->CRL
gpio_input_state_machine_b:
  0x08017990: 2de9f041  push.w   {r4, r5, r6, r7, r8, lr}
  0x08017994: 43f2b455  movw     r5, #0x35b4
  0x08017998: c2f20005  movt     r5, #0x2000 ; =0x200035B4 (g_bss_200035b4)
  0x0801799c: a979      ldrb     r1, [r5, #6]
  0x0801799e: 40f6ec18  movw     r8, #0x9ec
  0x080179a2: 0029      cmp      r1, #0
  0x080179a4: c2f20008  movt     r8, #0x2000 ; =0x200009EC (g_hw_state)
  0x080179a8: 35d0      beq      #0x8017a16
  0x080179aa: 40f20002  movw     r2, #0
  0x080179ae: a87b      ldrb     r0, [r5, #0xe]
  0x080179b0: c2f20002  movt     r2, #0x2000 ; =0x20000000 (g_data_20000000)
  0x080179b4: b2f91830  ldrsh.w  r3, [r2, #0x18]
  0x080179b8: b2f91c40  ldrsh.w  r4, [r2, #0x1c]
  0x080179bc: b2f92020  ldrsh.w  r2, [r2, #0x20]
  0x080179c0: 1f28      cmp      r0, #0x1f
  0x080179c2: 2b80      strh     r3, [r5]
  0x080179c4: 6c80      strh     r4, [r5, #2]
  0x080179c6: aa80      strh     r2, [r5, #4]
  0x080179c8: 00f20482  bhi.w    #0x8017dd4
  0x080179cc: dfe810f0  tbh      [pc, r0, lsl #1]
  0x080179d0: 0020      .hword   0x0020 ; switch_tbl
  0x080179d2: 0202      .hword   0x0202 ; switch_tbl
  0x080179d4: 0202      .hword   0x0202 ; switch_tbl
  0x080179d6: 0202      .hword   0x0202 ; switch_tbl
  0x080179d8: 0202      .hword   0x0202 ; switch_tbl
  0x080179da: 0202      .hword   0x0202 ; switch_tbl
  0x080179dc: 0202      .hword   0x0202 ; switch_tbl
  0x080179de: 0202      .hword   0x0202 ; switch_tbl
  0x080179e0: 0202      .hword   0x0202 ; switch_tbl
  0x080179e2: 0202      .hword   0x0202 ; switch_tbl
  0x080179e4: 006c      .hword   0x006C ; switch_tbl
  0x080179e6: 0095      .hword   0x0095 ; switch_tbl
  0x080179e8: 0202      .hword   0x0202 ; switch_tbl
  0x080179ea: 0202      .hword   0x0202 ; switch_tbl
  0x080179ec: 0202      .hword   0x0202 ; switch_tbl
  0x080179ee: 0202      .hword   0x0202 ; switch_tbl
  0x080179f0: 0202      .hword   0x0202 ; switch_tbl
  0x080179f2: 0202      .hword   0x0202 ; switch_tbl
  0x080179f4: 0202      .hword   0x0202 ; switch_tbl
  0x080179f6: 0202      .hword   0x0202 ; switch_tbl
  0x080179f8: 00c1      .hword   0x00C1 ; switch_tbl
  0x080179fa: 00e7      .hword   0x00E7 ; switch_tbl
  0x080179fc: 00fb      .hword   0x00FB ; switch_tbl
  0x080179fe: 0121      .hword   0x0121 ; switch_tbl
  0x08017a00: 0135      .hword   0x0135 ; switch_tbl
  0x08017a02: 015b      .hword   0x015B ; switch_tbl
  0x08017a04: 016f      .hword   0x016F ; switch_tbl
  0x08017a06: 0032      .hword   0x0032 ; switch_tbl
  0x08017a08: 0195      .hword   0x0195 ; switch_tbl
  0x08017a0a: 01bb      .hword   0x01BB ; switch_tbl
  0x08017a0c: 0046      .hword   0x0046 ; switch_tbl
  0x08017a0e: 01ce      .hword   0x01CE ; switch_tbl
  0x08017a10: 0320      movs     r0, #3
  0x08017a12: a883      strh     r0, [r5, #0x1c]
  0x08017a14: dce1      b        #0x8017dd0
  0x08017a16: 40f20001  movw     r1, #0
  0x08017a1a: c2f20001  movt     r1, #0x2000 ; =0x20000000 (g_data_20000000)
  0x08017a1e: 0a8b      ldrh     r2, [r1, #0x18]
  0x08017a20: 0020      movs     r0, #0
  0x08017a22: 2a80      strh     r2, [r5]
  0x08017a24: 8a8b      ldrh     r2, [r1, #0x1c]
  0x08017a26: 098c      ldrh     r1, [r1, #0x20]
  0x08017a28: a877      strb     r0, [r5, #0x1e]
  0x08017a2a: ff20      movs     r0, #0xff
  0x08017a2c: a873      strb     r0, [r5, #0xe]
  0x08017a2e: 6a80      strh     r2, [r5, #2]
  0x08017a30: a980      strh     r1, [r5, #4]
  0x08017a32: cfe1      b        #0x8017dd4
  0x08017a34: b5f90a00  ldrsh.w  r0, [r5, #0xa]
  0x08017a38: a97f      ldrb     r1, [r5, #0x1e]
  0x08017a3a: 8442      cmp      r4, r0
  0x08017a3c: 687f      ldrb     r0, [r5, #0x1d]
  0x08017a3e: eb79      ldrb     r3, [r5, #7]
  0x08017a40: 01f0bf02  and      r2, r1, #0xbf
  0x08017a44: ac82      strh     r4, [r5, #0x14]
  0x08017a46: c8bf      it       gt
  0x08017a48: 41f04002  orrgt    r2, r1, #0x40
  0x08017a4c: 9842      cmp      r0, r3
  0x08017a4e: aa77      strb     r2, [r5, #0x1e]
  0x08017a50: 80f09f81  bhs.w    #0x8017d92
  0x08017a54: 0130      adds     r0, #1
  0x08017a56: 6877      strb     r0, [r5, #0x1d]
  0x08017a58: 1b20      movs     r0, #0x1b
  0x08017a5a: bbe1      b        #0x8017dd4
  0x08017a5c: 40f60004  movw     r4, #0x800
  0x08017a60: c4f20104  movt     r4, #0x4001 ; =0x40010800 (GPIOA->CRL)
  0x08017a64: 2046      mov      r0, r4
  0x08017a66: 4ff48071  mov.w    r1, #0x100
  0x08017a6a: fbf7a8fb  bl       #0x80131be ; sub_080131be
  0x08017a6e: 2046      mov      r0, r4
  0x08017a70: 4ff40071  mov.w    r1, #0x200
  0x08017a74: fbf7a3fb  bl       #0x80131be ; sub_080131be
  0x08017a78: 2046      mov      r0, r4
  0x08017a7a: 4ff48061  mov.w    r1, #0x400
  0x08017a7e: fbf79efb  bl       #0x80131be ; sub_080131be
  0x08017a82: 04f58064  add.w    r4, r4, #0x400
  0x08017a86: 2046      mov      r0, r4
  0x08017a88: 4ff40051  mov.w    r1, #0x2000
  0x08017a8c: fbf799fb  bl       #0x80131c2 ; sub_080131c2
  0x08017a90: 2046      mov      r0, r4
  0x08017a92: 4ff48041  mov.w    r1, #0x4000
  0x08017a96: fbf794fb  bl       #0x80131c2 ; sub_080131c2
  0x08017a9a: 2046      mov      r0, r4
  0x08017a9c: 4ff40041  mov.w    r1, #0x8000
  0x08017aa0: fbf78dfb  bl       #0x80131be ; sub_080131be
  0x08017aa4: 1f20      movs     r0, #0x1f
  0x08017aa6: 94e1      b        #0x8017dd2
  0x08017aa8: 40f60004  movw     r4, #0x800
  0x08017aac: c4f20104  movt     r4, #0x4001 ; =0x40010800 (GPIOA->CRL)
  0x08017ab0: 2046      mov      r0, r4
  0x08017ab2: 4ff48071  mov.w    r1, #0x100
  0x08017ab6: fbf782fb  bl       #0x80131be ; sub_080131be
  0x08017aba: 2046      mov      r0, r4
  0x08017abc: 4ff40071  mov.w    r1, #0x200
  0x08017ac0: fbf77dfb  bl       #0x80131be ; sub_080131be
  0x08017ac4: 2046      mov      r0, r4
  0x08017ac6: 4ff48061  mov.w    r1, #0x400
  0x08017aca: fbf778fb  bl       #0x80131be ; sub_080131be
  0x08017ace: 04f58064  add.w    r4, r4, #0x400
  0x08017ad2: 2046      mov      r0, r4
  0x08017ad4: 4ff40051  mov.w    r1, #0x2000
  0x08017ad8: fbf773fb  bl       #0x80131c2 ; sub_080131c2
  0x08017adc: 2046      mov      r0, r4
  0x08017ade: 4ff48041  mov.w    r1, #0x4000
  0x08017ae2: fbf76efb  bl       #0x80131c2 ; sub_080131c2
  0x08017ae6: 2046      mov      r0, r4
  0x08017ae8: 4ff40041  mov.w    r1, #0x8000
  0x08017aec: fbf769fb  bl       #0x80131c2 ; sub_080131c2
  0x08017af0: 287f      ldrb     r0, [r5, #0x1c]
  0x08017af2: 0138      subs     r0, #1
  0x08017af4: 2877      strb     r0, [r5, #0x1c]
  0x08017af6: 0b20      movs     r0, #0xb
  0x08017af8: 6be1      b        #0x8017dd2
  0x08017afa: 95f81ec0  ldrb.w   ip, [r5, #0x1e]
  0x08017afe: b5f90860  ldrsh.w  r6, [r5, #8]
  0x08017b02: 4cf00100  orr      r0, ip, #1
  0x08017b06: 0746      mov      r7, r0
  0x08017b08: b442      cmp      r4, r6
  0x08017b0a: d8bf      it       le
  0x08017b0c: 2cf00107  bicle    r7, ip, #1
  0x08017b10: b342      cmp      r3, r6
  0x08017b12: c8bf      it       gt
  0x08017b14: 0746      movgt    r7, r0
  0x08017b16: b242      cmp      r2, r6
  0x08017b18: c8bf      it       gt
  0x08017b1a: 0746      movgt    r7, r0
  0x08017b1c: b5f90a60  ldrsh.w  r6, [r5, #0xa]
  0x08017b20: 47f0020c  orr      ip, r7, #2
  0x08017b24: b442      cmp      r4, r6
  0x08017b26: 6046      mov      r0, ip
  0x08017b28: a8bf      it       ge
  0x08017b2a: 27f00200  bicge    r0, r7, #2
  0x08017b2e: b342      cmp      r3, r6
  0x08017b30: b8bf      it       lt
  0x08017b32: 6046      movlt    r0, ip
  0x08017b34: b242      cmp      r2, r6
  0x08017b36: 6a7f      ldrb     r2, [r5, #0x1d]
  0x08017b38: eb79      ldrb     r3, [r5, #7]
  0x08017b3a: b8bf      it       lt
  0x08017b3c: 6046      movlt    r0, ip
  0x08017b3e: 9a42      cmp      r2, r3
  0x08017b40: a877      strb     r0, [r5, #0x1e]
  0x08017b42: 80f02a81  bhs.w    #0x8017d9a
  0x08017b46: 501c      adds     r0, r2, #1
  0x08017b48: 6877      strb     r0, [r5, #0x1d]
  0x08017b4a: fef78ffc  bl       #0x801646c ; adc_diff_fault_check
  0x08017b4e: a87b      ldrb     r0, [r5, #0xe]
  0x08017b50: 40e1      b        #0x8017dd4
  0x08017b52: 40f60004  movw     r4, #0x800
  0x08017b56: c4f20104  movt     r4, #0x4001 ; =0x40010800 (GPIOA->CRL)
  0x08017b5a: 2046      mov      r0, r4
  0x08017b5c: 4ff48071  mov.w    r1, #0x100
  0x08017b60: fbf72ffb  bl       #0x80131c2 ; sub_080131c2
  0x08017b64: 2046      mov      r0, r4
  0x08017b66: 4ff40071  mov.w    r1, #0x200
  0x08017b6a: fbf728fb  bl       #0x80131be ; sub_080131be
  0x08017b6e: 2046      mov      r0, r4
  0x08017b70: 4ff48061  mov.w    r1, #0x400
  0x08017b74: fbf723fb  bl       #0x80131be ; sub_080131be
  0x08017b78: 04f58064  add.w    r4, r4, #0x400
  0x08017b7c: 2046      mov      r0, r4
  0x08017b7e: 4ff40051  mov.w    r1, #0x2000
  0x08017b82: fbf71efb  bl       #0x80131c2 ; sub_080131c2
  0x08017b86: 2046      mov      r0, r4
  0x08017b88: 4ff48041  mov.w    r1, #0x4000
  0x08017b8c: fbf719fb  bl       #0x80131c2 ; sub_080131c2
  0x08017b90: 2046      mov      r0, r4
  0x08017b92: 4ff40041  mov.w    r1, #0x8000
  0x08017b96: fbf714fb  bl       #0x80131c2 ; sub_080131c2
  0x08017b9a: 1520      movs     r0, #0x15
  0x08017b9c: 19e1      b        #0x8017dd2
  0x08017b9e: b5f90800  ldrsh.w  r0, [r5, #8]
  0x08017ba2: a97f      ldrb     r1, [r5, #0x1e]
  0x08017ba4: 6b82      strh     r3, [r5, #0x12]
  0x08017ba6: 8342      cmp      r3, r0
  0x08017ba8: 687f      ldrb     r0, [r5, #0x1d]
  0x08017baa: eb79      ldrb     r3, [r5, #7]
  0x08017bac: 01f0fb02  and      r2, r1, #0xfb
  0x08017bb0: b8bf      it       lt
  0x08017bb2: 41f00402  orrlt    r2, r1, #4
  0x08017bb6: 9842      cmp      r0, r3
  0x08017bb8: aa77      strb     r2, [r5, #0x1e]
  0x08017bba: 80f0f780  bhs.w    #0x8017dac
  0x08017bbe: 0130      adds     r0, #1
  0x08017bc0: 6877      strb     r0, [r5, #0x1d]
  0x08017bc2: 1520      movs     r0, #0x15
  0x08017bc4: 06e1      b        #0x8017dd4
  0x08017bc6: 40f60004  movw     r4, #0x800
  0x08017bca: c4f20104  movt     r4, #0x4001 ; =0x40010800 (GPIOA->CRL)
  0x08017bce: 2046      mov      r0, r4
  0x08017bd0: 4ff48071  mov.w    r1, #0x100
  0x08017bd4: fbf7f3fa  bl       #0x80131be ; sub_080131be
  0x08017bd8: 2046      mov      r0, r4
  0x08017bda: 4ff40071  mov.w    r1, #0x200
  0x08017bde: fbf7eefa  bl       #0x80131be ; sub_080131be
  0x08017be2: 2046      mov      r0, r4
  0x08017be4: 4ff48061  mov.w    r1, #0x400
  0x08017be8: fbf7e9fa  bl       #0x80131be ; sub_080131be
  0x08017bec: 04f58064  add.w    r4, r4, #0x400
  0x08017bf0: 2046      mov      r0, r4
  0x08017bf2: 4ff40051  mov.w    r1, #0x2000
  0x08017bf6: fbf7e2fa  bl       #0x80131be ; sub_080131be
  0x08017bfa: 2046      mov      r0, r4
  0x08017bfc: 4ff48041  mov.w    r1, #0x4000
  0x08017c00: fbf7dffa  bl       #0x80131c2 ; sub_080131c2
  0x08017c04: 2046      mov      r0, r4
  0x08017c06: 4ff40041  mov.w    r1, #0x8000
  0x08017c0a: fbf7dafa  bl       #0x80131c2 ; sub_080131c2
  0x08017c0e: 1720      movs     r0, #0x17
  0x08017c10: dfe0      b        #0x8017dd2
  0x08017c12: b5f90a00  ldrsh.w  r0, [r5, #0xa]
  0x08017c16: a97f      ldrb     r1, [r5, #0x1e]
  0x08017c18: 2b82      strh     r3, [r5, #0x10]
  0x08017c1a: 8342      cmp      r3, r0
  0x08017c1c: 687f      ldrb     r0, [r5, #0x1d]
  0x08017c1e: eb79      ldrb     r3, [r5, #7]
  0x08017c20: 01f0df02  and      r2, r1, #0xdf
  0x08017c24: c8bf      it       gt
  0x08017c26: 41f02002  orrgt    r2, r1, #0x20
  0x08017c2a: 9842      cmp      r0, r3
  0x08017c2c: aa77      strb     r2, [r5, #0x1e]
  0x08017c2e: 80f0c180  bhs.w    #0x8017db4
  0x08017c32: 0130      adds     r0, #1
  0x08017c34: 6877      strb     r0, [r5, #0x1d]
  0x08017c36: 1720      movs     r0, #0x17
  0x08017c38: cce0      b        #0x8017dd4
  0x08017c3a: 40f60004  movw     r4, #0x800
  0x08017c3e: c4f20104  movt     r4, #0x4001 ; =0x40010800 (GPIOA->CRL)
  0x08017c42: 2046      mov      r0, r4
  0x08017c44: 4ff48071  mov.w    r1, #0x100
  0x08017c48: fbf7b9fa  bl       #0x80131be ; sub_080131be
  0x08017c4c: 2046      mov      r0, r4
  0x08017c4e: 4ff40071  mov.w    r1, #0x200
  0x08017c52: fbf7b6fa  bl       #0x80131c2 ; sub_080131c2
  0x08017c56: 2046      mov      r0, r4
  0x08017c58: 4ff48061  mov.w    r1, #0x400
  0x08017c5c: fbf7affa  bl       #0x80131be ; sub_080131be
  0x08017c60: 04f58064  add.w    r4, r4, #0x400
  0x08017c64: 2046      mov      r0, r4
  0x08017c66: 4ff40051  mov.w    r1, #0x2000
  0x08017c6a: fbf7aafa  bl       #0x80131c2 ; sub_080131c2
  0x08017c6e: 2046      mov      r0, r4
  0x08017c70: 4ff48041  mov.w    r1, #0x4000
  0x08017c74: fbf7a5fa  bl       #0x80131c2 ; sub_080131c2
  0x08017c78: 2046      mov      r0, r4
  0x08017c7a: 4ff40041  mov.w    r1, #0x8000
  0x08017c7e: fbf7a0fa  bl       #0x80131c2 ; sub_080131c2
  0x08017c82: 1920      movs     r0, #0x19
  0x08017c84: a5e0      b        #0x8017dd2
  0x08017c86: b5f90800  ldrsh.w  r0, [r5, #8]
  0x08017c8a: a97f      ldrb     r1, [r5, #0x1e]
  0x08017c8c: 8442      cmp      r4, r0
  0x08017c8e: 687f      ldrb     r0, [r5, #0x1d]
  0x08017c90: eb79      ldrb     r3, [r5, #7]
  0x08017c92: 01f0f702  and      r2, r1, #0xf7
  0x08017c96: ec82      strh     r4, [r5, #0x16]
  0x08017c98: b8bf      it       lt
  0x08017c9a: 41f00802  orrlt    r2, r1, #8
  0x08017c9e: 9842      cmp      r0, r3
  0x08017ca0: aa77      strb     r2, [r5, #0x1e]
  0x08017ca2: 80f08b80  bhs.w    #0x8017dbc
  0x08017ca6: 0130      adds     r0, #1
  0x08017ca8: 6877      strb     r0, [r5, #0x1d]
  0x08017caa: 1920      movs     r0, #0x19
  0x08017cac: 92e0      b        #0x8017dd4
  0x08017cae: 40f60004  movw     r4, #0x800
  0x08017cb2: c4f20104  movt     r4, #0x4001 ; =0x40010800 (GPIOA->CRL)
  0x08017cb6: 2046      mov      r0, r4
  0x08017cb8: 4ff48071  mov.w    r1, #0x100
  0x08017cbc: fbf77ffa  bl       #0x80131be ; sub_080131be
  0x08017cc0: 2046      mov      r0, r4
  0x08017cc2: 4ff40071  mov.w    r1, #0x200
  0x08017cc6: fbf77afa  bl       #0x80131be ; sub_080131be
  0x08017cca: 2046      mov      r0, r4
  0x08017ccc: 4ff48061  mov.w    r1, #0x400
  0x08017cd0: fbf775fa  bl       #0x80131be ; sub_080131be
  0x08017cd4: 04f58064  add.w    r4, r4, #0x400
  0x08017cd8: 2046      mov      r0, r4
  0x08017cda: 4ff40051  mov.w    r1, #0x2000
  0x08017cde: fbf770fa  bl       #0x80131c2 ; sub_080131c2
  0x08017ce2: 2046      mov      r0, r4
  0x08017ce4: 4ff48041  mov.w    r1, #0x4000
  0x08017ce8: fbf769fa  bl       #0x80131be ; sub_080131be
  0x08017cec: 2046      mov      r0, r4
  0x08017cee: 4ff40041  mov.w    r1, #0x8000
  0x08017cf2: fbf766fa  bl       #0x80131c2 ; sub_080131c2
  0x08017cf6: 1b20      movs     r0, #0x1b
  0x08017cf8: 6be0      b        #0x8017dd2
  0x08017cfa: 40f60004  movw     r4, #0x800
  0x08017cfe: c4f20104  movt     r4, #0x4001 ; =0x40010800 (GPIOA->CRL)
  0x08017d02: 2046      mov      r0, r4
  0x08017d04: 4ff48071  mov.w    r1, #0x100
  0x08017d08: fbf759fa  bl       #0x80131be ; sub_080131be
  0x08017d0c: 2046      mov      r0, r4
  0x08017d0e: 4ff40071  mov.w    r1, #0x200
  0x08017d12: fbf754fa  bl       #0x80131be ; sub_080131be
  0x08017d16: 2046      mov      r0, r4
  0x08017d18: 4ff48061  mov.w    r1, #0x400
  0x08017d1c: fbf751fa  bl       #0x80131c2 ; sub_080131c2
  0x08017d20: 04f58064  add.w    r4, r4, #0x400
  0x08017d24: 2046      mov      r0, r4
  0x08017d26: 4ff40051  mov.w    r1, #0x2000
  0x08017d2a: fbf74afa  bl       #0x80131c2 ; sub_080131c2
  0x08017d2e: 2046      mov      r0, r4
  0x08017d30: 4ff48041  mov.w    r1, #0x4000
  0x08017d34: fbf745fa  bl       #0x80131c2 ; sub_080131c2
  0x08017d38: 2046      mov      r0, r4
  0x08017d3a: 4ff40041  mov.w    r1, #0x8000
  0x08017d3e: fbf740fa  bl       #0x80131c2 ; sub_080131c2
  0x08017d42: 1d20      movs     r0, #0x1d
  0x08017d44: 45e0      b        #0x8017dd2
  0x08017d46: b5f90800  ldrsh.w  r0, [r5, #8]
  0x08017d4a: a97f      ldrb     r1, [r5, #0x1e]
  0x08017d4c: 6a83      strh     r2, [r5, #0x1a]
  0x08017d4e: 8242      cmp      r2, r0
  0x08017d50: 687f      ldrb     r0, [r5, #0x1d]
  0x08017d52: ea79      ldrb     r2, [r5, #7]
  0x08017d54: 01f0ef03  and      r3, r1, #0xef
  0x08017d58: b8bf      it       lt
  0x08017d5a: 41f01003  orrlt    r3, r1, #0x10
  0x08017d5e: 9042      cmp      r0, r2
  0x08017d60: ab77      strb     r3, [r5, #0x1e]
  0x08017d62: 2fd2      bhs      #0x8017dc4
  0x08017d64: 0130      adds     r0, #1
  0x08017d66: 6877      strb     r0, [r5, #0x1d]
  0x08017d68: 1d20      movs     r0, #0x1d
  0x08017d6a: 33e0      b        #0x8017dd4
  0x08017d6c: b5f90a00  ldrsh.w  r0, [r5, #0xa]
  0x08017d70: a97f      ldrb     r1, [r5, #0x1e]
  0x08017d72: 2a83      strh     r2, [r5, #0x18]
  0x08017d74: 8242      cmp      r2, r0
  0x08017d76: 687f      ldrb     r0, [r5, #0x1d]
  0x08017d78: ea79      ldrb     r2, [r5, #7]
  0x08017d7a: 01f07f03  and      r3, r1, #0x7f
  0x08017d7e: c8bf      it       gt
  0x08017d80: 41f08003  orrgt    r3, r1, #0x80
  0x08017d84: 9042      cmp      r0, r2
  0x08017d86: ab77      strb     r3, [r5, #0x1e]
  0x08017d88: 20d2      bhs      #0x8017dcc
  0x08017d8a: 0130      adds     r0, #1
  0x08017d8c: 6877      strb     r0, [r5, #0x1d]
  0x08017d8e: 1f20      movs     r0, #0x1f
  0x08017d90: 20e0      b        #0x8017dd4
  0x08017d92: 0020      movs     r0, #0
  0x08017d94: 6877      strb     r0, [r5, #0x1d]
  0x08017d96: 1c20      movs     r0, #0x1c
  0x08017d98: 1be0      b        #0x8017dd2
  0x08017d9a: 98f8f232  ldrb.w   r3, [r8, #0x2f2]
  0x08017d9e: 0022      movs     r2, #0
  0x08017da0: 012b      cmp      r3, #1
  0x08017da2: 6a77      strb     r2, [r5, #0x1d]
  0x08017da4: 1dd1      bne      #0x8017de2
  0x08017da6: aa77      strb     r2, [r5, #0x1e]
  0x08017da8: ff20      movs     r0, #0xff
  0x08017daa: 12e0      b        #0x8017dd2
  0x08017dac: 0020      movs     r0, #0
  0x08017dae: 6877      strb     r0, [r5, #0x1d]
  0x08017db0: 1620      movs     r0, #0x16
  0x08017db2: 0ee0      b        #0x8017dd2
  0x08017db4: 0020      movs     r0, #0
  0x08017db6: 6877      strb     r0, [r5, #0x1d]
  0x08017db8: 1820      movs     r0, #0x18
  0x08017dba: 0ae0      b        #0x8017dd2
  0x08017dbc: 0020      movs     r0, #0
  0x08017dbe: 6877      strb     r0, [r5, #0x1d]
  0x08017dc0: 1a20      movs     r0, #0x1a
  0x08017dc2: 06e0      b        #0x8017dd2
  0x08017dc4: 0020      movs     r0, #0
  0x08017dc6: 6877      strb     r0, [r5, #0x1d]
  0x08017dc8: 1e20      movs     r0, #0x1e
  0x08017dca: 02e0      b        #0x8017dd2
  0x08017dcc: 0020      movs     r0, #0
  0x08017dce: 6877      strb     r0, [r5, #0x1d]
  0x08017dd0: 0a20      movs     r0, #0xa
  0x08017dd2: a873      strb     r0, [r5, #0xe]
  0x08017dd4: a97f      ldrb     r1, [r5, #0x1e]
  0x08017dd6: 88f8f102  strb.w   r0, [r8, #0x2f1]
  0x08017dda: 88f8f012  strb.w   r1, [r8, #0x2f0]
  0x08017dde: bde8f081  pop.w    {r4, r5, r6, r7, r8, pc}
  0x08017de2: 2a7f      ldrb     r2, [r5, #0x1c]
  0x08017de4: 012a      cmp      r2, #1
  0x08017de6: 08d0      beq      #0x8017dfa
  0x08017de8: 022a      cmp      r2, #2
  0x08017dea: 08d1      bne      #0x8017dfe
  0x08017dec: 0129      cmp      r1, #1
  0x08017dee: 04d0      beq      #0x8017dfa
  0x08017df0: 10f00300  ands     r0, r0, #3
  0x08017df4: 01d1      bne      #0x8017dfa
  0x08017df6: 1420      movs     r0, #0x14
  0x08017df8: ebe7      b        #0x8017dd2
  0x08017dfa: 2820      movs     r0, #0x28
  0x08017dfc: e9e7      b        #0x8017dd2
  0x08017dfe: 0b20      movs     r0, #0xb
  0x08017e00: e8e7      b        #0x8017dd4

; ===========================================================================
; Function: tim5_capture_tick @ 0x080182C4 (size=178 bytes, subsystem=system)
; Note:     TIM5 input-capture speed/fault tick [med]
; Callers:  foc_isr_task_angle_speed
; Callees:  0x08018342, 0x0801836E, tim_clear_it_pending_bit, sub_0801b9e0, sub_0801b9e4, tim_get_it_status
; Periphs:  TIM5+0x0
tim5_capture_tick:
  0x080182c4: 70b5      push     {r4, r5, r6, lr}
  0x080182c6: 40f60044  movw     r4, #0xc00
  0x080182ca: c4f20004  movt     r4, #0x4000 ; =0x40000C00 (TIM5+0x0)
  0x080182ce: 43f2b425  movw     r5, #0x32b4
  0x080182d2: c2f20005  movt     r5, #0x2000 ; =0x200032B4 (g_bss_200032b4)
  0x080182d6: 0026      movs     r6, #0
  0x080182d8: 2046      mov      r0, r4
  0x080182da: 4021      movs     r1, #0x40
  0x080182dc: ee77      strb     r6, [r5, #0x1f]
  0x080182de: 03f089fb  bl       #0x801b9f4 ; tim_get_it_status
  0x080182e2: 0128      cmp      r0, #1
  0x080182e4: 1dd1      bne      #0x8018322
  0x080182e6: 2046      mov      r0, r4
  0x080182e8: 4021      movs     r1, #0x40
  0x080182ea: 03f02cfa  bl       #0x801b746 ; tim_clear_it_pending_bit
  0x080182ee: 2046      mov      r0, r4
  0x080182f0: 6e84      strh     r6, [r5, #0x22]
  0x080182f2: 03f075fb  bl       #0x801b9e0 ; sub_0801b9e0
  0x080182f6: e880      strh     r0, [r5, #6]
  0x080182f8: 2046      mov      r0, r4
  0x080182fa: 03f073fb  bl       #0x801b9e4 ; sub_0801b9e4
  0x080182fe: a0f6ce61  subw     r1, r0, #0xece
  0x08018302: 40f29322  movw     r2, #0x293
  0x08018306: 9142      cmp      r1, r2
  0x08018308: 2881      strh     r0, [r5, #8]
  0x0801830a: 1ad3      blo      #0x8018342
  0x0801830c: 95f84c00  ldrb.w   r0, [r5, #0x4c]
  0x08018310: 0021      movs     r1, #0
  0x08018312: 0628      cmp      r0, #6
  0x08018314: a984      strh     r1, [r5, #0x24]
  0x08018316: 2ad3      blo      #0x801836e
  0x08018318: 0520      movs     r0, #5
  0x0801831a: 85f84c00  strb.w   r0, [r5, #0x4c]
  0x0801831e: 0420      movs     r0, #4
  0x08018320: 0ce0      b        #0x801833c
  0x08018322: 688c      ldrh     r0, [r5, #0x22]
  0x08018324: 0130      adds     r0, #1
  0x08018326: 81b2      uxth     r1, r0
  0x08018328: 5129      cmp      r1, #0x51
  0x0801832a: 6884      strh     r0, [r5, #0x22]
  0x0801832c: 38bf      it       lo
  0x0801832e: 70bd      poplo    {r4, r5, r6, pc}
  0x08018330: 0020      movs     r0, #0
  0x08018332: 85f84c00  strb.w   r0, [r5, #0x4c]
  0x08018336: 5020      movs     r0, #0x50
  0x08018338: 6884      strh     r0, [r5, #0x22]
  0x0801833a: 0220      movs     r0, #2
  0x0801833c: 85f85800  strb.w   r0, [r5, #0x58]
  0x08018340: 70bd      pop      {r4, r5, r6, pc}
  0x08018342: e988      ldrh     r1, [r5, #6]
  0x08018344: 41f21702  movw     r2, #0x1017
  0x08018348: 5143      muls     r1, r2, r1
  0x0801834a: b1fbf0f0  udiv     r0, r1, r0
  0x0801834e: 411c      adds     r1, r0, #1
  0x08018350: 8ab2      uxth     r2, r1
  0x08018352: 0f38      subs     r0, #0xf
  0x08018354: 2985      strh     r1, [r5, #0x28]
  0x08018356: 102a      cmp      r2, #0x10
  0x08018358: 38bf      it       lo
  0x0801835a: 0020      movlo    r0, #0
  0x0801835c: 6885      strh     r0, [r5, #0x2a]
  0x0801835e: 0020      movs     r0, #0
  0x08018360: 85f84c00  strb.w   r0, [r5, #0x4c]
  0x08018364: 85f85800  strb.w   r0, [r5, #0x58]
  0x08018368: 0120      movs     r0, #1
  0x0801836a: e877      strb     r0, [r5, #0x1f]
  0x0801836c: 70bd      pop      {r4, r5, r6, pc}
  0x0801836e: 0130      adds     r0, #1
  0x08018370: 85f84c00  strb.w   r0, [r5, #0x4c]
  0x08018374: 70bd      pop      {r4, r5, r6, pc}

; ===========================================================================
; Function: gpioa_timer_pin_init @ 0x08018376 (size=180 bytes, subsystem=system)
; Note:     GPIOA pin + timer-base init [med]
; Callers:  main_state_machine_tick
; Callees:  hal_gpio_config_apply, sub_0801312c, sub_080131c6, 0x08018408, rcc_apb2enr_clock_cmd
; Periphs:  GPIOA->CRL
gpioa_timer_pin_init:
  0x08018376: b0b5      push     {r4, r5, r7, lr}
  0x08018378: 82b0      sub      sp, #8
  0x0801837a: 0d20      movs     r0, #0xd
  0x0801837c: 0121      movs     r1, #1
  0x0801837e: 02f08bfb  bl       #0x801aa98 ; rcc_apb2enr_clock_cmd
  0x08018382: 01ac      add      r4, sp, #4
  0x08018384: 2046      mov      r0, r4
  0x08018386: faf71eff  bl       #0x80131c6 ; sub_080131c6
  0x0801838a: 40f20070  movw     r0, #0x700
  0x0801838e: 40f60005  movw     r5, #0x800
  0x08018392: c1f60300  movt     r0, #0x1803 ; =0x18030700
  0x08018396: c4f20105  movt     r5, #0x4001 ; =0x40010800 (GPIOA->CRL)
  0x0801839a: 0190      str      r0, [sp, #4]
  0x0801839c: 2846      mov      r0, r5
  0x0801839e: 2146      mov      r1, r4
  0x080183a0: faf76efe  bl       #0x8013080 ; hal_gpio_config_apply
  0x080183a4: 2046      mov      r0, r4
  0x080183a6: faf70eff  bl       #0x80131c6 ; sub_080131c6
  0x080183aa: 4ef20000  movw     r0, #0xe000
  0x080183ae: c1f60300  movt     r0, #0x1803 ; =0x1803E000
  0x080183b2: 0190      str      r0, [sp, #4]
  0x080183b4: 05f58060  add.w    r0, r5, #0x400
  0x080183b8: 2146      mov      r1, r4
  0x080183ba: faf761fe  bl       #0x8013080 ; hal_gpio_config_apply
  0x080183be: 2846      mov      r0, r5
  0x080183c0: 4ff4e061  mov.w    r1, #0x700
  0x080183c4: faf7b2fe  bl       #0x801312c ; sub_0801312c
  0x080183c8: 02b0      add      sp, #8
  0x080183ca: b0bd      pop      {r4, r5, r7, pc}
  0x080183cc: 43f2907c  movw     ip, #0x3790
  0x080183d0: c2f2000c  movt     ip, #0x2000 ; =0x20003790 (g_bss_20003790)
  0x080183d4: bcf8ce12  ldrh.w   r1, [ip, #0x2ce]
  0x080183d8: 31b3      cbz      r1, #0x8018428
  0x080183da: dcf8ec32  ldr.w    r3, [ip, #0x2ec]
  0x080183de: 9cf80610  ldrb.w   r1, [ip, #6]
  0x080183e2: 1a68      ldr      r2, [r3]
  0x080183e4: 501c      adds     r0, r2, #1
  0x080183e6: 4ab2      sxtb     r2, r1
  0x080183e8: 012a      cmp      r2, #1
  0x080183ea: 1860      str      r0, [r3]
  0x080183ec: 0cdb      blt      #0x8018408
  0x080183ee: dcf82003  ldr.w    r0, [ip, #0x320]
  0x080183f2: 6ff00302  mvn      r2, #3
  0x080183f6: 02eb8101  add.w    r1, r2, r1, lsl #2
  0x080183fa: 4258      ldr      r2, [r0, r1]
  0x080183fc: dcf80833  ldr.w    r3, [ip, #0x308]
  0x08018400: 0132      adds     r2, #1
  0x08018402: 4250      str      r2, [r0, r1]
  0x08018404: 5818      adds     r0, r3, r1
  0x08018406: 0ce0      b        #0x8018422
  0x08018408: 22b1      cbz      r2, #0x8018414
  0x0801840a: dcf82813  ldr.w    r1, [ip, #0x328]
  0x0801840e: dcf81003  ldr.w    r0, [ip, #0x310]
  0x08018412: 03e0      b        #0x801841c
  0x08018414: dcf82413  ldr.w    r1, [ip, #0x324]
  0x08018418: dcf80c03  ldr.w    r0, [ip, #0x30c]
  0x0801841c: 0a68      ldr      r2, [r1]
  0x0801841e: 0132      adds     r2, #1
  0x08018420: 0a60      str      r2, [r1]
  0x08018422: 0168      ldr      r1, [r0]
  0x08018424: 0131      adds     r1, #1
  0x08018426: 0160      str      r1, [r0]
  0x08018428: 7047      bx       lr

; ===========================================================================
; Function: systick_check_countflag @ 0x08018F6C (size=24 bytes, subsystem=system)
; Note:     Poll SysTick->CTRL bit 16 (COUNTFLAG) for 1ms/loop pacing
; Callers:  main
; Callees:  0x0801BE84
; Periphs:  SysTick->CTRL
systick_check_countflag:
  0x08018f6c: 4ef21000  movw     r0, #0xe010
  0x08018f70: cef20000  movt     r0, #0xe000 ; =0xE000E010 (SysTick->CTRL)
  0x08018f74: 0068      ldr      r0, [r0]
  0x08018f76: c0f30040  ubfx     r0, r0, #0x10, #1
  0x08018f7a: 7047      bx       lr
  0x08018f7c: 02f082bf  b.w      #0x801be84
  0x08018f80: 02f080bf  b.w      #0x801be84

; ===========================================================================
; Function: tim2_ch4_pwm_init @ 0x080194DC (size=180 bytes, subsystem=system)
; Note:     TIM2 CH4 PWM output on PB11 with pin remap (not SPI1) [high]
; Callers:  foc_adc_channel_map_select, system_app_init
; Callees:  hal_gpio_config_apply, afio_pin_remap_config, sub_080131be, rcc_apb1enr_clock_cmd, sub_0801b700, sub_0801b752, rcc_reset_by_periph_base, sub_0801b9dc, tim_oc4_init, sub_0801bd8e, tim_timebase_init
; Periphs:  GPIOB->CRL
tim2_ch4_pwm_init:
  0x080194dc: 10b5      push     {r4, lr}
  0x080194de: 88b0      sub      sp, #0x20
  0x080194e0: 0120      movs     r0, #1
  0x080194e2: 0121      movs     r1, #1
  0x080194e4: 01f0c0fa  bl       #0x801aa68 ; rcc_apb1enr_clock_cmd
  0x080194e8: 40f60000  movw     r0, #0x800
  0x080194ec: 40f60044  movw     r4, #0xc00
  0x080194f0: c1f60300  movt     r0, #0x1803 ; =0x18030800
  0x080194f4: c4f20104  movt     r4, #0x4001 ; =0x40010C00 (GPIOB->CRL)
  0x080194f8: 0790      str      r0, [sp, #0x1c]
  0x080194fa: 2046      mov      r0, r4
  0x080194fc: 4ff40061  mov.w    r1, #0x800
  0x08019500: f9f75dfe  bl       #0x80131be ; sub_080131be
  0x08019504: 07a9      add      r1, sp, #0x1c
  0x08019506: 2046      mov      r0, r4
  0x08019508: f9f7bafd  bl       #0x8013080 ; hal_gpio_config_apply
  0x0801950c: 40f20030  movw     r0, #0x300
  0x08019510: c0f21800  movt     r0, #0x18 ; =0x00180300
  0x08019514: 0121      movs     r1, #1
  0x08019516: f9f711fe  bl       #0x801313c ; afio_pin_remap_config
  0x0801951a: 4ff08040  mov.w    r0, #0x40000000
  0x0801951e: 02f02df9  bl       #0x801b77c ; rcc_reset_by_periph_base
  0x08019522: 6b20      movs     r0, #0x6b
  0x08019524: adf80000  strh.w   r0, [sp]
  0x08019528: 4ff0d950  mov.w    r0, #0x1b200000
  0x0801952c: 0024      movs     r4, #0
  0x0801952e: cdf80200  str.w    r0, [sp, #2]
  0x08019532: 6946      mov      r1, sp
  0x08019534: 4ff08040  mov.w    r0, #0x40000000
  0x08019538: adf80640  strh.w   r4, [sp, #6]
  0x0801953c: 02f0a7fc  bl       #0x801be8e ; tim_timebase_init
  0x08019540: 7020      movs     r0, #0x70
  0x08019542: c0f20100  movt     r0, #1
  0x08019546: 0390      str      r0, [sp, #0xc]
  0x08019548: 43f29450  movw     r0, #0x3594
  0x0801954c: c2f20000  movt     r0, #0x2000 ; =0x20003594 (g_bss_20003594)
  0x08019550: 8088      ldrh     r0, [r0, #4]
  0x08019552: 03a9      add      r1, sp, #0xc
  0x08019554: adf81400  strh.w   r0, [sp, #0x14]
  0x08019558: 4ff08040  mov.w    r0, #0x40000000
  0x0801955c: adf81240  strh.w   r4, [sp, #0x12]
  0x08019560: 02f0e6fb  bl       #0x801bd30 ; tim_oc4_init
  0x08019564: 4ff08040  mov.w    r0, #0x40000000
  0x08019568: 0121      movs     r1, #1
  0x0801956a: 02f037fa  bl       #0x801b9dc ; sub_0801b9dc
  0x0801956e: 4ff08040  mov.w    r0, #0x40000000
  0x08019572: 0821      movs     r1, #8
  0x08019574: 02f00bfc  bl       #0x801bd8e ; sub_0801bd8e
  0x08019578: 4ff08040  mov.w    r0, #0x40000000
  0x0801957c: 0121      movs     r1, #1
  0x0801957e: 02f0bff8  bl       #0x801b700 ; sub_0801b700
  0x08019582: 4ff08040  mov.w    r0, #0x40000000
  0x08019586: 0121      movs     r1, #1
  0x08019588: 02f0e3f8  bl       #0x801b752 ; sub_0801b752
  0x0801958c: 08b0      add      sp, #0x20
  0x0801958e: 10bd      pop      {r4, pc}

; ===========================================================================
; Function: tim3_pwm_input_init @ 0x08019590 (size=190 bytes, subsystem=system)
; Note:     TIM3 PWM-input capture on PA7 (not SPI2) [high]
; Callers:  sub_0801979e
; Callees:  hal_gpio_config_apply, rcc_apb1enr_clock_cmd, tim_clear_it_pending_bit, sub_0801b752, rcc_reset_by_periph_base, sub_0801bb84, tim_pwm_input_config, sub_0801be38, sub_0801be44, sub_0801be54, sub_0801be64, sub_0801be8a ...
; Periphs:  TIM3+0x0
tim3_pwm_input_init:
  0x08019590: f0b5      push     {r4, r5, r6, r7, lr}
  0x08019592: 87b0      sub      sp, #0x1c
  0x08019594: 0220      movs     r0, #2
  0x08019596: 0121      movs     r1, #1
  0x08019598: 0126      movs     r6, #1
  0x0801959a: 01f065fa  bl       #0x801aa68 ; rcc_apb1enr_clock_cmd
  0x0801959e: 40f20044  movw     r4, #0x400
  0x080195a2: 8020      movs     r0, #0x80
  0x080195a4: c4f20004  movt     r4, #0x4000 ; =0x40000400 (TIM3+0x0)
  0x080195a8: adf80000  strh.w   r0, [sp]
  0x080195ac: 0427      movs     r7, #4
  0x080195ae: 04f58230  add.w    r0, r4, #0x10400
  0x080195b2: 6946      mov      r1, sp
  0x080195b4: 8df80370  strb.w   r7, [sp, #3]
  0x080195b8: f9f762fd  bl       #0x8013080 ; hal_gpio_config_apply
  0x080195bc: 2046      mov      r0, r4
  0x080195be: 02f0ddf8  bl       #0x801b77c ; rcc_reset_by_periph_base
  0x080195c2: 208c      ldrh     r0, [r4, #0x20]
  0x080195c4: 04ad      add      r5, sp, #0x10
  0x080195c6: 20f00100  bic      r0, r0, #1
  0x080195ca: 2084      strh     r0, [r4, #0x20]
  0x080195cc: 2846      mov      r0, r5
  0x080195ce: 02f0b1fc  bl       #0x801bf34 ; sub_0801bf34
  0x080195d2: 4ff6ff70  movw     r0, #0xffff
  0x080195d6: 0590      str      r0, [sp, #0x14]
  0x080195d8: 0820      movs     r0, #8
  0x080195da: 0490      str      r0, [sp, #0x10]
  0x080195dc: 2046      mov      r0, r4
  0x080195de: 2946      mov      r1, r5
  0x080195e0: 02f055fc  bl       #0x801be8e ; tim_timebase_init
  0x080195e4: 01ad      add      r5, sp, #4
  0x080195e6: 2846      mov      r0, r5
  0x080195e8: 02f0ccfa  bl       #0x801bb84 ; sub_0801bb84
  0x080195ec: 0020      movs     r0, #0
  0x080195ee: adf80c00  strh.w   r0, [sp, #0xc]
  0x080195f2: 2046      mov      r0, r4
  0x080195f4: 2946      mov      r1, r5
  0x080195f6: 0197      str      r7, [sp, #4]
  0x080195f8: adf80860  strh.w   r6, [sp, #8]
  0x080195fc: 02f0d4fb  bl       #0x801bda8 ; tim_pwm_input_config
  0x08019600: 2046      mov      r0, r4
  0x08019602: 6021      movs     r1, #0x60
  0x08019604: 02f018fc  bl       #0x801be38 ; sub_0801be38
  0x08019608: 2046      mov      r0, r4
  0x0801960a: 0421      movs     r1, #4
  0x0801960c: 02f02afc  bl       #0x801be64 ; sub_0801be64
  0x08019610: 2046      mov      r0, r4
  0x08019612: 0021      movs     r1, #0
  0x08019614: 02f01efc  bl       #0x801be54 ; sub_0801be54
  0x08019618: 2046      mov      r0, r4
  0x0801961a: 8021      movs     r1, #0x80
  0x0801961c: 02f012fc  bl       #0x801be44 ; sub_0801be44
  0x08019620: 2046      mov      r0, r4
  0x08019622: 0121      movs     r1, #1
  0x08019624: 02f090fc  bl       #0x801bf48 ; sub_0801bf48
  0x08019628: 2046      mov      r0, r4
  0x0801962a: 41f6ff61  movw     r1, #0x1eff
  0x0801962e: 02f08af8  bl       #0x801b746 ; tim_clear_it_pending_bit
  0x08019632: 2046      mov      r0, r4
  0x08019634: 0021      movs     r1, #0
  0x08019636: 02f028fc  bl       #0x801be8a ; sub_0801be8a
  0x0801963a: 208c      ldrh     r0, [r4, #0x20]
  0x0801963c: 0121      movs     r1, #1
  0x0801963e: 40f00100  orr      r0, r0, #1
  0x08019642: 2084      strh     r0, [r4, #0x20]
  0x08019644: 2046      mov      r0, r4
  0x08019646: 02f084f8  bl       #0x801b752 ; sub_0801b752
  0x0801964a: 07b0      add      sp, #0x1c
  0x0801964c: f0bd      pop      {r4, r5, r6, r7, pc}

; ===========================================================================
; Function: tim5_pwm_input_init @ 0x0801964E (size=190 bytes, subsystem=system)
; Note:     TIM5 PWM-input capture on PA1 [high]
; Callers:  system_app_init
; Callees:  hal_gpio_config_apply, rcc_apb1enr_clock_cmd, tim_clear_it_pending_bit, sub_0801b752, rcc_reset_by_periph_base, sub_0801bb84, tim_pwm_input_config, sub_0801be38, sub_0801be44, sub_0801be54, sub_0801be64, sub_0801be8a ...
; Periphs:  TIM5+0x0
tim5_pwm_input_init:
  0x0801964e: f0b5      push     {r4, r5, r6, r7, lr}
  0x08019650: 87b0      sub      sp, #0x1c
  0x08019652: 0820      movs     r0, #8
  0x08019654: 0121      movs     r1, #1
  0x08019656: 0126      movs     r6, #1
  0x08019658: 01f006fa  bl       #0x801aa68 ; rcc_apb1enr_clock_cmd
  0x0801965c: 40f60044  movw     r4, #0xc00
  0x08019660: 0220      movs     r0, #2
  0x08019662: c4f20004  movt     r4, #0x4000 ; =0x40000C00 (TIM5+0x0)
  0x08019666: adf80000  strh.w   r0, [sp]
  0x0801966a: 0427      movs     r7, #4
  0x0801966c: 04f57c40  add.w    r0, r4, #0xfc00
  0x08019670: 6946      mov      r1, sp
  0x08019672: 8df80370  strb.w   r7, [sp, #3]
  0x08019676: f9f703fd  bl       #0x8013080 ; hal_gpio_config_apply
  0x0801967a: 2046      mov      r0, r4
  0x0801967c: 02f07ef8  bl       #0x801b77c ; rcc_reset_by_periph_base
  0x08019680: 208c      ldrh     r0, [r4, #0x20]
  0x08019682: 04ad      add      r5, sp, #0x10
  0x08019684: 20f00100  bic      r0, r0, #1
  0x08019688: 2084      strh     r0, [r4, #0x20]
  0x0801968a: 2846      mov      r0, r5
  0x0801968c: 02f052fc  bl       #0x801bf34 ; sub_0801bf34
  0x08019690: 4ff6ff70  movw     r0, #0xffff
  0x08019694: 0590      str      r0, [sp, #0x14]
  0x08019696: 1a20      movs     r0, #0x1a
  0x08019698: 0490      str      r0, [sp, #0x10]
  0x0801969a: 2046      mov      r0, r4
  0x0801969c: 2946      mov      r1, r5
  0x0801969e: 02f0f6fb  bl       #0x801be8e ; tim_timebase_init
  0x080196a2: 01ad      add      r5, sp, #4
  0x080196a4: 2846      mov      r0, r5
  0x080196a6: 02f06dfa  bl       #0x801bb84 ; sub_0801bb84
  0x080196aa: 0020      movs     r0, #0
  0x080196ac: adf80c00  strh.w   r0, [sp, #0xc]
  0x080196b0: 2046      mov      r0, r4
  0x080196b2: 2946      mov      r1, r5
  0x080196b4: 0197      str      r7, [sp, #4]
  0x080196b6: adf80860  strh.w   r6, [sp, #8]
  0x080196ba: 02f075fb  bl       #0x801bda8 ; tim_pwm_input_config
  0x080196be: 2046      mov      r0, r4
  0x080196c0: 6021      movs     r1, #0x60
  0x080196c2: 02f0b9fb  bl       #0x801be38 ; sub_0801be38
  0x080196c6: 2046      mov      r0, r4
  0x080196c8: 0421      movs     r1, #4
  0x080196ca: 02f0cbfb  bl       #0x801be64 ; sub_0801be64
  0x080196ce: 2046      mov      r0, r4
  0x080196d0: 0021      movs     r1, #0
  0x080196d2: 02f0bffb  bl       #0x801be54 ; sub_0801be54
  0x080196d6: 2046      mov      r0, r4
  0x080196d8: 8021      movs     r1, #0x80
  0x080196da: 02f0b3fb  bl       #0x801be44 ; sub_0801be44
  0x080196de: 2046      mov      r0, r4
  0x080196e0: 0121      movs     r1, #1
  0x080196e2: 02f031fc  bl       #0x801bf48 ; sub_0801bf48
  0x080196e6: 2046      mov      r0, r4
  0x080196e8: 41f6ff61  movw     r1, #0x1eff
  0x080196ec: 02f02bf8  bl       #0x801b746 ; tim_clear_it_pending_bit
  0x080196f0: 2046      mov      r0, r4
  0x080196f2: 0021      movs     r1, #0
  0x080196f4: 02f0c9fb  bl       #0x801be8a ; sub_0801be8a
  0x080196f8: 208c      ldrh     r0, [r4, #0x20]
  0x080196fa: 0121      movs     r1, #1
  0x080196fc: 40f00100  orr      r0, r0, #1
  0x08019700: 2084      strh     r0, [r4, #0x20]
  0x08019702: 2046      mov      r0, r4
  0x08019704: 02f025f8  bl       #0x801b752 ; sub_0801b752
  0x08019708: 07b0      add      sp, #0x1c
  0x0801970a: f0bd      pop      {r4, r5, r6, r7, pc}

; ===========================================================================
; Function: torque_sensor_hw_read @ 0x080197F0 (size=162 bytes, subsystem=system)
; Note:     Read torque sensor (ADC channel or TIM3 PWM capture), scale to 0..3300 mV, write g_hw_state+0x31a
; Callers:  main_state_machine_tick, hw_sensor_comms_scheduler_1ms
; Callees:  0x0801986E, 0x0801987C, tim_clear_it_pending_bit, sub_0801b9e0, sub_0801b9e4, tim_get_it_status
; Periphs:  TIM3+0x0
torque_sensor_hw_read:
  0x080197f0: 70b5      push     {r4, r5, r6, lr}
  0x080197f2: 43f22475  movw     r5, #0x3724
  0x080197f6: c2f20005  movt     r5, #0x2000 ; =0x20003724 (g_torque_hw_ctx)
  0x080197fa: 2879      ldrb     r0, [r5, #4]
  0x080197fc: 28b3      cbz      r0, #0x801984a
  0x080197fe: 40f20044  movw     r4, #0x400
  0x08019802: c4f20004  movt     r4, #0x4000 ; =0x40000400 (TIM3+0x0)
  0x08019806: 2046      mov      r0, r4
  0x08019808: 4021      movs     r1, #0x40
  0x0801980a: 02f0f3f8  bl       #0x801b9f4 ; tim_get_it_status
  0x0801980e: 0128      cmp      r0, #1
  0x08019810: 22d1      bne      #0x8019858
  0x08019812: 2046      mov      r0, r4
  0x08019814: 4021      movs     r1, #0x40
  0x08019816: 01f096ff  bl       #0x801b746 ; tim_clear_it_pending_bit
  0x0801981a: 0026      movs     r6, #0
  0x0801981c: 2046      mov      r0, r4
  0x0801981e: ae72      strb     r6, [r5, #0xa]
  0x08019820: 02f0def8  bl       #0x801b9e0 ; sub_0801b9e0
  0x08019824: 2880      strh     r0, [r5]
  0x08019826: 2046      mov      r0, r4
  0x08019828: 02f0dcf8  bl       #0x801b9e4 ; sub_0801b9e4
  0x0801982c: 47f2b221  movw     r1, #0x72b2
  0x08019830: 411a      subs     r1, r0, r1
  0x08019832: 41f2f032  movw     r2, #0x13f0
  0x08019836: 9142      cmp      r1, r2
  0x08019838: 6880      strh     r0, [r5, #2]
  0x0801983a: 1ed8      bhi      #0x801987a
  0x0801983c: 2988      ldrh     r1, [r5]
  0x0801983e: 0903      lsls     r1, r1, #0xc
  0x08019840: b1fbf0f0  udiv     r0, r1, r0
  0x08019844: 86b2      uxth     r6, r0
  0x08019846: a881      strh     r0, [r5, #0xc]
  0x08019848: 12e0      b        #0x8019870
  0x0801984a: 40f20000  movw     r0, #0
  0x0801984e: c2f20000  movt     r0, #0x2000 ; =0x20000000 (g_data_20000000)
  0x08019852: c06a      ldr      r0, [r0, #0x2c]
  0x08019854: 0688      ldrh     r6, [r0]
  0x08019856: 11e0      b        #0x801987c
  0x08019858: a87a      ldrb     r0, [r5, #0xa]
  0x0801985a: 0130      adds     r0, #1
  0x0801985c: c1b2      uxtb     r1, r0
  0x0801985e: 2129      cmp      r1, #0x21
  0x08019860: a872      strb     r0, [r5, #0xa]
  0x08019862: 04d3      blo      #0x801986e
  0x08019864: 2020      movs     r0, #0x20
  0x08019866: 0026      movs     r6, #0
  0x08019868: a872      strb     r0, [r5, #0xa]
  0x0801986a: 2e60      str      r6, [r5]
  0x0801986c: 05e0      b        #0x801987a
  0x0801986e: ae89      ldrh     r6, [r5, #0xc]
  0x08019870: b6f5805f  cmp.w    r6, #0x1000
  0x08019874: 02d3      blo      #0x801987c
  0x08019876: 4ff48056  mov.w    r6, #0x1000
  0x0801987a: ae81      strh     r6, [r5, #0xc]
  0x0801987c: e888      ldrh     r0, [r5, #6]
  0x0801987e: 40f6ec11  movw     r1, #0x9ec
  0x08019882: 7043      muls     r0, r6, r0
  0x08019884: 000b      lsrs     r0, r0, #0xc
  0x08019886: c2f20001  movt     r1, #0x2000 ; =0x200009EC (g_hw_state)
  0x0801988a: e881      strh     r0, [r5, #0xe]
  0x0801988c: a1f81a03  strh.w   r0, [r1, #0x31a]
  0x08019890: 70bd      pop      {r4, r5, r6, pc}

; ===========================================================================
; Function: usart3_deinit_pins @ 0x08019920 (size=84 bytes, subsystem=system)
; Note:     Disables USART3, reconfigures PC10/PC11, removes pin remap [high]
; Callers:  usart3_tx_frame
; Callees:  hal_gpio_config_apply, afio_pin_remap_config, sub_0801bff4
; Periphs:  GPIOC->CRL
usart3_deinit_pins:
  0x08019920: 70b5      push     {r4, r5, r6, lr}
  0x08019922: 82b0      sub      sp, #8
  0x08019924: 41f20004  movw     r4, #0x1000
  0x08019928: c4f20104  movt     r4, #0x4001 ; =0x40011000 (GPIOC->CRL)
  0x0801992c: a4f54840  sub.w    r0, r4, #0xc800
  0x08019930: 0021      movs     r1, #0
  0x08019932: 02f05ffb  bl       #0x801bff4 ; sub_0801bff4
  0x08019936: 4ff48060  mov.w    r0, #0x400
  0x0801993a: 01ad      add      r5, sp, #4
  0x0801993c: adf80400  strh.w   r0, [sp, #4]
  0x08019940: 4826      movs     r6, #0x48
  0x08019942: 2046      mov      r0, r4
  0x08019944: 2946      mov      r1, r5
  0x08019946: 8df80760  strb.w   r6, [sp, #7]
  0x0801994a: f9f799fb  bl       #0x8013080 ; hal_gpio_config_apply
  0x0801994e: 4ff40060  mov.w    r0, #0x800
  0x08019952: adf80400  strh.w   r0, [sp, #4]
  0x08019956: 2046      mov      r0, r4
  0x08019958: 2946      mov      r1, r5
  0x0801995a: 8df80760  strb.w   r6, [sp, #7]
  0x0801995e: f9f78ffb  bl       #0x8013080 ; hal_gpio_config_apply
  0x08019962: 1020      movs     r0, #0x10
  0x08019964: c0f21400  movt     r0, #0x14
  0x08019968: 0021      movs     r1, #0
  0x0801996a: f9f7e7fb  bl       #0x801313c ; afio_pin_remap_config
  0x0801996e: 02b0      add      sp, #8
  0x08019970: 70bd      pop      {r4, r5, r6, pc}
  0x08019972: 0000      movs     r0, r0

; ===========================================================================
; Function: nvic_irq_enable @ 0x0801A576 (size=94 bytes, subsystem=system)
; Note:     NVIC IRQ enable + priority-byte config [high]
; Callers:  tim1_pwm_init
; Periphs:  NVIC+0x0, SCB->AIRCR
nvic_irq_enable:
  0x0801a576: 10b5      push     {r4, lr}
  0x0801a578: c178      ldrb     r1, [r0, #3]
  0x0801a57a: 0029      cmp      r1, #0
  0x0801a57c: 4ef20011  movw     r1, #0xe100
  0x0801a580: cef20001  movt     r1, #0xe000 ; =0xE000E100 (NVIC+0x0)
  0x0801a584: 1ad0      beq      #0x801a5bc
  0x0801a586: 4ef60c52  movw     r2, #0xed0c
  0x0801a58a: cef20002  movt     r2, #0xe000 ; =0xE000ED0C (SCB->AIRCR)
  0x0801a58e: 1268      ldr      r2, [r2]
  0x0801a590: 0723      movs     r3, #7
  0x0801a592: 23ea1222  bic.w    r2, r3, r2, lsr #8
  0x0801a596: 0f23      movs     r3, #0xf
  0x0801a598: c2f1040c  rsb.w    ip, r2, #4
  0x0801a59c: 23fa02f2  lsr.w    r2, r3, r2
  0x0801a5a0: 4378      ldrb     r3, [r0, #1]
  0x0801a5a2: 8478      ldrb     r4, [r0, #2]
  0x0801a5a4: 90f800e0  ldrb.w   lr, [r0]
  0x0801a5a8: 03fa0cf3  lsl.w    r3, r3, ip
  0x0801a5ac: 2240      ands     r2, r4
  0x0801a5ae: 1a43      orrs     r2, r3
  0x0801a5b0: 1201      lsls     r2, r2, #4
  0x0801a5b2: 01eb0e03  add.w    r3, r1, lr
  0x0801a5b6: 83f80023  strb.w   r2, [r3, #0x300]
  0x0801a5ba: 00e0      b        #0x801a5be
  0x0801a5bc: 8031      adds     r1, #0x80
  0x0801a5be: 0078      ldrb     r0, [r0]
  0x0801a5c0: 0123      movs     r3, #1
  0x0801a5c2: 00f01f02  and      r2, r0, #0x1f
  0x0801a5c6: 03fa02f2  lsl.w    r2, r3, r2
  0x0801a5ca: c0f34210  ubfx     r0, r0, #5, #3
  0x0801a5ce: 41f82020  str.w    r2, [r1, r0, lsl #2]
  0x0801a5d2: 10bd      pop      {r4, pc}

; ===========================================================================
; Function: scb_aircr_write @ 0x0801A5D4 (size=20 bytes, subsystem=system)
; Note:     SCB AIRCR priority-group write (VECTKEY) [high]
; Callers:  system_app_init
; Periphs:  SCB->AIRCR
scb_aircr_write:
  0x0801a5d4: 40f08060  orr      r0, r0, #0x4000000
  0x0801a5d8: 4ef60c51  movw     r1, #0xed0c
  0x0801a5dc: 40f0fd70  orr      r0, r0, #0x1fa0000
  0x0801a5e0: cef20001  movt     r1, #0xe000 ; =0xE000ED0C (SCB->AIRCR)
  0x0801a5e4: 0860      str      r0, [r1]
  0x0801a5e6: 7047      bx       lr

; ===========================================================================
; Function: scb_vtor_write @ 0x0801A5E8 (size=24 bytes, subsystem=system)
; Note:     SCB VTOR table-address write [high]
; Callers:  system_app_init
; Periphs:  SCB->VTOR
scb_vtor_write:
  0x0801a5e8: 4ff68072  movw     r2, #0xff80
  0x0801a5ec: c1f6ff72  movt     r2, #0x1fff ; =0x1FFFFF80
  0x0801a5f0: 1140      ands     r1, r2
  0x0801a5f2: 0843      orrs     r0, r1
  0x0801a5f4: 4ef60851  movw     r1, #0xed08
  0x0801a5f8: cef20001  movt     r1, #0xe000 ; =0xE000ED08 (SCB->VTOR)
  0x0801a5fc: 0860      str      r0, [r1]
  0x0801a5fe: 7047      bx       lr

; ===========================================================================
; Function: rcc_adc_prescaler_config @ 0x0801AA3C (size=20 bytes, subsystem=system)
; Note:     Writes RCC CFGR ADCPRE (bits 14-15) [high]
; Callers:  adc_init_all
; Periphs:  RCC->CFGR
rcc_adc_prescaler_config:
  0x0801aa3c: 41f20401  movw     r1, #0x1004
  0x0801aa40: c4f20201  movt     r1, #0x4002 ; =0x40021004 (RCC->CFGR)
  0x0801aa44: 0a68      ldr      r2, [r1]
  0x0801aa46: 22f44042  bic      r2, r2, #0xc000
  0x0801aa4a: 1043      orrs     r0, r2
  0x0801aa4c: 0860      str      r0, [r1]
  0x0801aa4e: 7047      bx       lr

; ===========================================================================
; Function: rcc_ahb_clock_cmd @ 0x0801AA50 (size=24 bytes, subsystem=system)
; Note:     Enable/disable AHB peripheral clocks (RCC->AHBENR)
; Callers:  crc_hw_init_reset, dma_init_adc1_adc3, usart3_dma_tx_setup
; Periphs:  RCC->AHBENR
rcc_ahb_clock_cmd:
  0x0801aa50: 0029      cmp      r1, #0
  0x0801aa52: 41f21401  movw     r1, #0x1014
  0x0801aa56: c4f20201  movt     r1, #0x4002 ; =0x40021014 (RCC->AHBENR)
  0x0801aa5a: 0a68      ldr      r2, [r1]
  0x0801aa5c: 0cbf      ite      eq
  0x0801aa5e: 22ea0000  biceq.w  r0, r2, r0
  0x0801aa62: 1043      orrne    r0, r2
  0x0801aa64: 0860      str      r0, [r1]
  0x0801aa66: 7047      bx       lr

; ===========================================================================
; Function: rcc_apb1enr_clock_cmd @ 0x0801AA68 (size=24 bytes, subsystem=system)
; Note:     RCC APB1ENR clock gate [high]
; Callers:  can_init, tim2_ch4_pwm_init, tim3_pwm_input_init, tim5_pwm_input_init, usart3_init_9600
; Periphs:  RCC->APB1ENR
rcc_apb1enr_clock_cmd:
  0x0801aa68: 0029      cmp      r1, #0
  0x0801aa6a: 41f21c01  movw     r1, #0x101c
  0x0801aa6e: c4f20201  movt     r1, #0x4002 ; =0x4002101C (RCC->APB1ENR)
  0x0801aa72: 0a68      ldr      r2, [r1]
  0x0801aa74: 0cbf      ite      eq
  0x0801aa76: 22ea0000  biceq.w  r0, r2, r0
  0x0801aa7a: 1043      orrne    r0, r2
  0x0801aa7c: 0860      str      r0, [r1]
  0x0801aa7e: 7047      bx       lr

; ===========================================================================
; Function: rcc_apb1rstr_reset_cmd @ 0x0801AA80 (size=24 bytes, subsystem=system)
; Note:     RCC APB1RSTR peripheral reset [high]
; Callers:  can_reset_pulse, rcc_reset_by_periph_base
; Periphs:  RCC->APB1RSTR
rcc_apb1rstr_reset_cmd:
  0x0801aa80: 0029      cmp      r1, #0
  0x0801aa82: 41f21001  movw     r1, #0x1010
  0x0801aa86: c4f20201  movt     r1, #0x4002 ; =0x40021010 (RCC->APB1RSTR)
  0x0801aa8a: 0a68      ldr      r2, [r1]
  0x0801aa8c: 0cbf      ite      eq
  0x0801aa8e: 22ea0000  biceq.w  r0, r2, r0
  0x0801aa92: 1043      orrne    r0, r2
  0x0801aa94: 0860      str      r0, [r1]
  0x0801aa96: 7047      bx       lr

; ===========================================================================
; Function: rcc_apb2enr_clock_cmd @ 0x0801AA98 (size=24 bytes, subsystem=system)
; Note:     RCC APB2ENR clock gate [high]
; Callers:  adc_init_all, can_init, gpio_afio_alt_init, tim1_pwm_init, gpioa_timer_pin_init, tim8_encoder_init
; Periphs:  RCC->APB2ENR
rcc_apb2enr_clock_cmd:
  0x0801aa98: 0029      cmp      r1, #0
  0x0801aa9a: 41f21801  movw     r1, #0x1018
  0x0801aa9e: c4f20201  movt     r1, #0x4002 ; =0x40021018 (RCC->APB2ENR)
  0x0801aaa2: 0a68      ldr      r2, [r1]
  0x0801aaa4: 0cbf      ite      eq
  0x0801aaa6: 22ea0000  biceq.w  r0, r2, r0
  0x0801aaaa: 1043      orrne    r0, r2
  0x0801aaac: 0860      str      r0, [r1]
  0x0801aaae: 7047      bx       lr

; ===========================================================================
; Function: rcc_apb2rstr_reset_cmd @ 0x0801AAB0 (size=24 bytes, subsystem=system)
; Note:     RCC APB2RSTR peripheral reset [high]
; Callers:  adc_reset_pulse, rcc_reset_by_periph_base
; Periphs:  RCC->APB2RSTR
rcc_apb2rstr_reset_cmd:
  0x0801aab0: 0029      cmp      r1, #0
  0x0801aab2: 41f20c01  movw     r1, #0x100c
  0x0801aab6: c4f20201  movt     r1, #0x4002 ; =0x4002100C (RCC->APB2RSTR)
  0x0801aaba: 0a68      ldr      r2, [r1]
  0x0801aabc: 0cbf      ite      eq
  0x0801aabe: 22ea0000  biceq.w  r0, r2, r0
  0x0801aac2: 1043      orrne    r0, r2
  0x0801aac4: 0860      str      r0, [r1]
  0x0801aac6: 7047      bx       lr

; ===========================================================================
; Function: rcc_cir_byte_write @ 0x0801AAC8 (size=12 bytes, subsystem=system)
; Note:     RCC byte-register write [low]
; Callers:  NMI_Handler
; Periphs:  RCC+0xA
rcc_cir_byte_write:
  0x0801aac8: 41f20a01  movw     r1, #0x100a
  0x0801aacc: c4f20201  movt     r1, #0x4002 ; =0x4002100A (RCC+0xA)
  0x0801aad0: 0870      strb     r0, [r1]
  0x0801aad2: 7047      bx       lr

; ===========================================================================
; Function: system_core_clock_update @ 0x0801AAD4 (size=182 bytes, subsystem=system)
; Note:     SystemCoreClock/APB tree calculator [high]
; Callers:  usart_init_generic
; Periphs:  RCC->CFGR
system_core_clock_update:
  0x0801aad4: 41f2040c  movw     ip, #0x1004
  0x0801aad8: c4f2020c  movt     ip, #0x4002 ; =0x40021004 (RCC->CFGR)
  0x0801aadc: dcf80020  ldr.w    r2, [ip]
  0x0801aae0: 02f00c02  and      r2, r2, #0xc
  0x0801aae4: 082a      cmp      r2, #8
  0x0801aae6: 06d0      beq      #0x801aaf6
  0x0801aae8: 042a      cmp      r2, #4
  0x0801aaea: 13d1      bne      #0x801ab14
  0x0801aaec: 41f60032  movw     r2, #0x1b00
  0x0801aaf0: c0f2b702  movt     r2, #0xb7 ; =0x00B71B00
  0x0801aaf4: 20e0      b        #0x801ab38
  0x0801aaf6: dcf80020  ldr.w    r2, [ip]
  0x0801aafa: dcf80030  ldr.w    r3, [ip]
  0x0801aafe: c2f38342  ubfx     r2, r2, #0x12, #4
  0x0801ab02: db03      lsls     r3, r3, #0xf
  0x0801ab04: 02f10202  add.w    r2, r2, #2
  0x0801ab08: 09d4      bmi      #0x801ab1e
  0x0801ab0a: 40f60013  movw     r3, #0x900
  0x0801ab0e: c0f23d03  movt     r3, #0x3d ; =0x003D0900
  0x0801ab12: 10e0      b        #0x801ab36
  0x0801ab14: 41f20022  movw     r2, #0x1200
  0x0801ab18: c0f27a02  movt     r2, #0x7a ; =0x007A1200
  0x0801ab1c: 0ce0      b        #0x801ab38
  0x0801ab1e: dcf80030  ldr.w    r3, [ip]
  0x0801ab22: 9b03      lsls     r3, r3, #0xe
  0x0801ab24: 59bf      ittee    pl
  0x0801ab26: 41f60033  movwpl   r3, #0x1b00
  0x0801ab2a: c0f2b703  movtpl   r3, #0xb7 ; =0x00B71B00
  0x0801ab2e: 48f68053  movwmi   r3, #0x8d80
  0x0801ab32: c0f25b03  movtmi   r3, #0x5b ; =0x005B8D80
  0x0801ab36: 5a43      muls     r2, r3, r2
  0x0801ab38: 0260      str      r2, [r0]
  0x0801ab3a: dcf80030  ldr.w    r3, [ip]
  0x0801ab3e: 43f2d411  movw     r1, #0x31d4
  0x0801ab42: c3f30313  ubfx     r3, r3, #4, #4
  0x0801ab46: c0f60201  movt     r1, #0x802 ; =0x080231D4 (rodata_080231d4)
  0x0801ab4a: cb5c      ldrb     r3, [r1, r3]
  0x0801ab4c: da40      lsrs     r2, r3
  0x0801ab4e: 4260      str      r2, [r0, #4]
  0x0801ab50: dcf80030  ldr.w    r3, [ip]
  0x0801ab54: c3f30223  ubfx     r3, r3, #8, #3
  0x0801ab58: cb5c      ldrb     r3, [r1, r3]
  0x0801ab5a: 22fa03f3  lsr.w    r3, r2, r3
  0x0801ab5e: 8360      str      r3, [r0, #8]
  0x0801ab60: dcf80030  ldr.w    r3, [ip]
  0x0801ab64: c3f3c223  ubfx     r3, r3, #0xb, #3
  0x0801ab68: c95c      ldrb     r1, [r1, r3]
  0x0801ab6a: 43f2d013  movw     r3, #0x31d0
  0x0801ab6e: 22fa01f1  lsr.w    r1, r2, r1
  0x0801ab72: c160      str      r1, [r0, #0xc]
  0x0801ab74: dcf80020  ldr.w    r2, [ip]
  0x0801ab78: c0f60203  movt     r3, #0x802 ; =0x080231D0 (rodata_080231d0)
  0x0801ab7c: c2f38132  ubfx     r2, r2, #0xe, #2
  0x0801ab80: 9a5c      ldrb     r2, [r3, r2]
  0x0801ab82: b1fbf2f1  udiv     r1, r1, r2
  0x0801ab86: 0161      str      r1, [r0, #0x10]
  0x0801ab88: 7047      bx       lr

; ===========================================================================
; Function: rcc_get_flag_status @ 0x0801AB8A (size=42 bytes, subsystem=system)
; Note:     RCC flag-status bit read [high]
; Callers:  system_app_init
; Periphs:  RCC->CR
rcc_get_flag_status:
  0x0801ab8a: 0121      movs     r1, #1
  0x0801ab8c: b1eb501f  cmp.w    r1, r0, lsr #5
  0x0801ab90: 41f20001  movw     r1, #0x1000
  0x0801ab94: c4f20201  movt     r1, #0x4002 ; =0x40021000 (RCC->CR)
  0x0801ab98: 04d0      beq      #0x801aba4
  0x0801ab9a: 4209      lsrs     r2, r0, #5
  0x0801ab9c: 022a      cmp      r2, #2
  0x0801ab9e: 14bf      ite      ne
  0x0801aba0: 2431      addne    r1, #0x24
  0x0801aba2: 2031      addeq    r1, #0x20
  0x0801aba4: 0968      ldr      r1, [r1]
  0x0801aba6: 00f01f00  and      r0, r0, #0x1f
  0x0801abaa: 21fa00f0  lsr.w    r0, r1, r0
  0x0801abae: 00f00100  and      r0, r0, #1
  0x0801abb2: 7047      bx       lr

; ===========================================================================
; Function: rcc_get_int_status @ 0x0801ABB4 (size=18 bytes, subsystem=system)
; Note:     RCC interrupt-status read [med]
; Callers:  NMI_Handler
; Periphs:  RCC->CIR
rcc_get_int_status:
  0x0801abb4: 41f20801  movw     r1, #0x1008
  0x0801abb8: c4f20201  movt     r1, #0x4002 ; =0x40021008 (RCC->CIR)
  0x0801abbc: 0968      ldr      r1, [r1]
  0x0801abbe: 0840      ands     r0, r1
  0x0801abc0: 18bf      it       ne
  0x0801abc2: 0120      movne    r0, #1
  0x0801abc4: 7047      bx       lr

; ===========================================================================
; Function: system_clock_init @ 0x0801B4E4 (size=148 bytes, subsystem=system)
; Note:     FLASH latency + PLL/clock-tree init [high]
; Callers:  NMI_Handler, SystemInit
; Periphs:  FLASH->ACR, RCC->CFGR
system_clock_init:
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

; ===========================================================================
; Function: bootloader_jump @ 0x0801F0B2 (size=42 bytes, subsystem=system)
; Note:     Jump to bootloader at 0x08000000 (VTOR/MSP/PSP + reset vec) [high]
; Callers:  uart_can_bridge_boot_handshake
; Periphs:  SCB->VTOR
bootloader_jump:
  0x0801f0b2: 81b0      sub      sp, #4
  0x0801f0b4: 4ff00060  mov.w    r0, #0x8000000
  0x0801f0b8: 0090      str      r0, [sp]
  0x0801f0ba: 0098      ldr      r0, [sp]
  0x0801f0bc: 4ef60853  movw     r3, #0xed08
  0x0801f0c0: 4068      ldr      r0, [r0, #4]
  0x0801f0c2: 0099      ldr      r1, [sp]
  0x0801f0c4: cef20003  movt     r3, #0xe000 ; =0xE000ED08 (SCB->VTOR)
  0x0801f0c8: 0968      ldr      r1, [r1]
  0x0801f0ca: 009a      ldr      r2, [sp]
  0x0801f0cc: 1a60      str      r2, [r3]
  0x0801f0ce: 81f30888  msr      msp, r1
  0x0801f0d2: 81f30988  msr      psp, r1
  0x0801f0d6: 01b0      add      sp, #4
  0x0801f0d8: 0047      bx       r0
  0x0801f0da: 0000      movs     r0, r0

; ===========================================================================
; Function: uart_can_bridge_boot_handshake @ 0x0802266E (size=418 bytes, subsystem=system)
; Note:     UART<->CAN bridge + bootloader handshake check [med]
; Callers:  main_state_machine_tick
; Callees:  memcpy, sub_080131c2, hal_gpio_output_write, bootloader_jump, bootloader_flash_program, param_profile_select_by_code
; Periphs:  GPIOB->CRL
uart_can_bridge_boot_handshake:
  0x0802266e: 70b5      push     {r4, r5, r6, lr}
  0x08022670: 44f28405  movw     r5, #0x4084
  0x08022674: c2f20005  movt     r5, #0x2000 ; =0x20004084 (g_param_store)
  0x08022678: 95f84f00  ldrb.w   r0, [r5, #0x4f]
  0x0802267c: 43f60276  movw     r6, #0x3f02
  0x08022680: 40f6ec14  movw     r4, #0x9ec
  0x08022684: c2f20006  movt     r6, #0x2000 ; =0x20003F02 (g_bss_20003f02)
  0x08022688: c2f20004  movt     r4, #0x2000 ; =0x200009EC (g_hw_state)
  0x0802268c: a0b1      cbz      r0, #0x80226b8
  0x0802268e: b4f83403  ldrh.w   r0, [r4, #0x334]
  0x08022692: 0028      cmp      r0, #0
  0x08022694: 4fd1      bne      #0x8022736
  0x08022696: a06b      ldr      r0, [r4, #0x38]
  0x08022698: b6f84820  ldrh.w   r2, [r6, #0x48]
  0x0802269c: 0188      ldrh     r1, [r0]
  0x0802269e: 9142      cmp      r1, r2
  0x080226a0: 59d0      beq      #0x8022756
  0x080226a2: 0230      adds     r0, #2
  0x080226a4: 06f15801  add.w    r1, r6, #0x58
  0x080226a8: 0d22      movs     r2, #0xd
  0x080226aa: e8f7cff9  bl       #0x800aa4c ; memcpy
  0x080226ae: a06b      ldr      r0, [r4, #0x38]
  0x080226b0: 0188      ldrh     r1, [r0]
  0x080226b2: 0131      adds     r1, #1
  0x080226b4: 0180      strh     r1, [r0]
  0x080226b6: 4ee0      b        #0x8022756
  0x080226b8: b5f8c905  ldrh.w   r0, [r5, #0x5c9]
  0x080226bc: 0128      cmp      r0, #1
  0x080226be: 36d1      bne      #0x802272e
  0x080226c0: 96f83d00  ldrb.w   r0, [r6, #0x3d]
  0x080226c4: 0128      cmp      r0, #1
  0x080226c6: 32d1      bne      #0x802272e
  0x080226c8: a88b      ldrh     r0, [r5, #0x1c]
  0x080226ca: 80bb      cbnz     r0, #0x802272e
  0x080226cc: 94f83500  ldrb.w   r0, [r4, #0x35]
  0x080226d0: 68bb      cbnz     r0, #0x802272e
  0x080226d2: 95f87400  ldrb.w   r0, [r5, #0x74]
  0x080226d6: 7228      cmp      r0, #0x72
  0x080226d8: 29d1      bne      #0x802272e
  0x080226da: d4f87003  ldr.w    r0, [r4, #0x370]
  0x080226de: 0188      ldrh     r1, [r0]
  0x080226e0: 4088      ldrh     r0, [r0, #2]
  0x080226e2: 0844      add      r0, r1
  0x080226e4: 4bf6bb31  movw     r1, #0xbbbb
  0x080226e8: 8842      cmp      r0, r1
  0x080226ea: 07d0      beq      #0x80226fc
  0x080226ec: 4df6dd51  movw     r1, #0xdddd
  0x080226f0: 8842      cmp      r0, r1
  0x080226f2: 03d0      beq      #0x80226fc
  0x080226f4: 4cf6cc41  movw     r1, #0xcccc
  0x080226f8: 8842      cmp      r0, r1
  0x080226fa: 18d1      bne      #0x802272e
  0x080226fc: 94f85f22  ldrb.w   r2, [r4, #0x25f]
  0x08022700: d4f85802  ldr.w    r0, [r4, #0x258]
  0x08022704: b4f85c12  ldrh.w   r1, [r4, #0x25c]
  0x08022708: b2fa82f2  clz      r2, r2
  0x0802270c: 5209      lsrs     r2, r2, #5
  0x0802270e: f0f760fd  bl       #0x80131d2 ; hal_gpio_output_write
  0x08022712: 40f60040  movw     r0, #0xc00
  0x08022716: c4f20100  movt     r0, #0x4001 ; =0x40010C00 (GPIOB->CRL)
  0x0802271a: 1021      movs     r1, #0x10
  0x0802271c: f0f751fd  bl       #0x80131c2 ; sub_080131c2
  0x08022720: fcf78efd  bl       #0x801f240 ; bootloader_flash_program
  0x08022724: eff31080  mrs      r0, primask
  0x08022728: 72b6      cpsid    i
  0x0802272a: fcf7c2fc  bl       #0x801f0b2 ; bootloader_jump
  0x0802272e: b4f83403  ldrh.w   r0, [r4, #0x334]
  0x08022732: 0028      cmp      r0, #0
  0x08022734: 63d0      beq      #0x80227fe
  0x08022736: a16b      ldr      r1, [r4, #0x38]
  0x08022738: 0138      subs     r0, #1
  0x0802273a: a4f83403  strh.w   r0, [r4, #0x334]
  0x0802273e: 881c      adds     r0, r1, #2
  0x08022740: 04f23631  addw     r1, r4, #0x336
  0x08022744: 0d22      movs     r2, #0xd
  0x08022746: e8f781f9  bl       #0x800aa4c ; memcpy
  0x0802274a: a06b      ldr      r0, [r4, #0x38]
  0x0802274c: 0188      ldrh     r1, [r0]
  0x0802274e: 0131      adds     r1, #1
  0x08022750: 0180      strh     r1, [r0]
  0x08022752: a6f84810  strh.w   r1, [r6, #0x48]
  0x08022756: 96f84100  ldrb.w   r0, [r6, #0x41]
  0x0802275a: 96f84210  ldrb.w   r1, [r6, #0x42]
  0x0802275e: 96f84320  ldrb.w   r2, [r6, #0x43]
  0x08022762: 0128      cmp      r0, #1
  0x08022764: 41ea0201  orr.w    r1, r1, r2
  0x08022768: 08bf      it       eq
  0x0802276a: 0029      cmpeq    r1, #0
  0x0802276c: 0fd0      beq      #0x802278e
  0x0802276e: f9b9      cbnz     r1, #0x80227b0
  0x08022770: 0328      cmp      r0, #3
  0x08022772: 1dd1      bne      #0x80227b0
  0x08022774: d4f85813  ldr.w    r1, [r4, #0x358]
  0x08022778: a520      movs     r0, #0xa5
  0x0802277a: 0870      strb     r0, [r1]
  0x0802277c: 44f6e431  movw     r1, #0x4be4
  0x08022780: 6958      ldr      r1, [r5, r1]
  0x08022782: 01b9      cbnz     r1, #0x8022786
  0x08022784: 6073      strb     r0, [r4, #0xd]
  0x08022786: ff20      movs     r0, #0xff
  0x08022788: 86f84100  strb.w   r0, [r6, #0x41]
  0x0802278c: 10e0      b        #0x80227b0
  0x0802278e: ff20      movs     r0, #0xff
  0x08022790: 86f84100  strb.w   r0, [r6, #0x41]
  0x08022794: 95f83900  ldrb.w   r0, [r5, #0x39]
  0x08022798: b6f85a10  ldrh.w   r1, [r6, #0x5a]
  0x0802279c: c007      lsls     r0, r0, #0x1f
  0x0802279e: 21f00700  bic      r0, r1, #7
  0x080227a2: 14bf      ite      ne
  0x080227a4: 40f00200  orrne    r0, r0, #2
  0x080227a8: 40f00300  orreq    r0, r0, #3
  0x080227ac: a6f85a00  strh.w   r0, [r6, #0x5a]
  0x080227b0: 43f6ec60  movw     r0, #0x3eec
  0x080227b4: c2f20000  movt     r0, #0x2000 ; =0x20003EEC (g_bss_20003eec)
  0x080227b8: 817c      ldrb     r1, [r0, #0x12]
  0x080227ba: 31b1      cbz      r1, #0x80227ca
  0x080227bc: 44f27c02  movw     r2, #0x407c
  0x080227c0: c2f20002  movt     r2, #0x2000 ; =0x2000407C (g_bss_2000407c)
  0x080227c4: 1170      strb     r1, [r2]
  0x080227c6: 0021      movs     r1, #0
  0x080227c8: 8174      strb     r1, [r0, #0x12]
  0x080227ca: 00f0f0f9  bl       #0x8022bae ; param_profile_select_by_code
  0x080227ce: b6f85400  ldrh.w   r0, [r6, #0x54]
  0x080227d2: 95f89b10  ldrb.w   r1, [r5, #0x9b]
  0x080227d6: a4f84000  strh.w   r0, [r4, #0x40]
  0x080227da: 95f86c00  ldrb.w   r0, [r5, #0x6c]
  0x080227de: 95f8b120  ldrb.w   r2, [r5, #0xb1]
  0x080227e2: c1f34003  ubfx     r3, r1, #1, #1
  0x080227e6: 2372      strb     r3, [r4, #8]
  0x080227e8: c1f38003  ubfx     r3, r1, #2, #1
  0x080227ec: 6372      strb     r3, [r4, #9]
  0x080227ee: c1f34011  ubfx     r1, r1, #5, #1
  0x080227f2: 00f00100  and      r0, r0, #1
  0x080227f6: a172      strb     r1, [r4, #0xa]
  0x080227f8: e272      strb     r2, [r4, #0xb]
  0x080227fa: 2073      strb     r0, [r4, #0xc]
  0x080227fc: 70bd      pop      {r4, r5, r6, pc}
  0x080227fe: a06b      ldr      r0, [r4, #0x38]
  0x08022800: b6f84810  ldrh.w   r1, [r6, #0x48]
  0x08022804: 0088      ldrh     r0, [r0]
  0x08022806: 8842      cmp      r0, r1
  0x08022808: 18bf      it       ne
  0x0802280a: a6f84800  strhne.w r0, [r6, #0x48]
  0x0802280e: a2e7      b        #0x8022756
