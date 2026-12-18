; Subsystem Disassembly: can_bus.asm
; Re-generate via: python tools/disassemble.py

; ===========================================================================
; Function: can_reset_pulse @ 0x0800F63A (size=42 bytes, subsystem=can)
; Note:     RCC reset pulse for CAN base [high]
; Callers:  can_init
; Callees:  rcc_apb1rstr_reset_cmd
; Periphs:  CAN1->MCR
can_reset_pulse:
  0x0800f63a: 10b5      push     {r4, lr}
  0x0800f63c: 46f20041  movw     r1, #0x6400
  0x0800f640: c4f20001  movt     r1, #0x4000 ; =0x40006400 (CAN1->MCR)
  0x0800f644: 4ff08064  mov.w    r4, #0x4000000
  0x0800f648: 8842      cmp      r0, r1
  0x0800f64a: 08bf      it       eq
  0x0800f64c: 4ff00074  moveq.w  r4, #0x2000000
  0x0800f650: 2046      mov      r0, r4
  0x0800f652: 0121      movs     r1, #1
  0x0800f654: 0bf014fa  bl       #0x801aa80 ; rcc_apb1rstr_reset_cmd
  0x0800f658: 2046      mov      r0, r4
  0x0800f65a: 0021      movs     r1, #0
  0x0800f65c: bde81040  pop.w    {r4, lr}
  0x0800f660: 0bf00eba  b.w      #0x801aa80 ; rcc_apb1rstr_reset_cmd

; ===========================================================================
; Function: can_filter_config @ 0x0800F664 (size=172 bytes, subsystem=can)
; Note:     Write CAN filter FR1/FR2, FMR/FMIR [high]
; Callers:  can_init
; Periphs:  CAN1->FMR
can_filter_config:
  0x0800f664: b0b5      push     {r4, r5, r7, lr}
  0x0800f666: 46f20061  movw     r1, #0x6600
  0x0800f66a: c4f20001  movt     r1, #0x4000 ; =0x40006600 (CAN1->FMR)
  0x0800f66e: 90f80ae0  ldrb.w   lr, [r0, #0xa]
  0x0800f672: 037b      ldrb     r3, [r0, #0xc]
  0x0800f674: 0a68      ldr      r2, [r1]
  0x0800f676: 0124      movs     r4, #1
  0x0800f678: 42f00102  orr      r2, r2, #1
  0x0800f67c: 0a60      str      r2, [r1]
  0x0800f67e: ca69      ldr      r2, [r1, #0x1c]
  0x0800f680: 04fa0ef5  lsl.w    r5, r4, lr
  0x0800f684: 6fea050c  mvn.w    ip, r5
  0x0800f688: aa43      bics     r2, r5
  0x0800f68a: 012b      cmp      r3, #1
  0x0800f68c: ca61      str      r2, [r1, #0x1c]
  0x0800f68e: 0dd0      beq      #0x800f6ac
  0x0800f690: f3b9      cbnz     r3, #0x800f6d0
  0x0800f692: ca68      ldr      r2, [r1, #0xc]
  0x0800f694: 02ea0c02  and.w    r2, r2, ip
  0x0800f698: ca60      str      r2, [r1, #0xc]
  0x0800f69a: c288      ldrh     r2, [r0, #6]
  0x0800f69c: 4388      ldrh     r3, [r0, #2]
  0x0800f69e: 43ea0242  orr.w    r2, r3, r2, lsl #16
  0x0800f6a2: 01ebce03  add.w    r3, r1, lr, lsl #3
  0x0800f6a6: 1a64      str      r2, [r3, #0x40]
  0x0800f6a8: 0346      mov      r3, r0
  0x0800f6aa: 0ae0      b        #0x800f6c2
  0x0800f6ac: ca68      ldr      r2, [r1, #0xc]
  0x0800f6ae: 2a43      orrs     r2, r5
  0x0800f6b0: ca60      str      r2, [r1, #0xc]
  0x0800f6b2: 0288      ldrh     r2, [r0]
  0x0800f6b4: 4388      ldrh     r3, [r0, #2]
  0x0800f6b6: 43ea0242  orr.w    r2, r3, r2, lsl #16
  0x0800f6ba: 01ebce03  add.w    r3, r1, lr, lsl #3
  0x0800f6be: 1a64      str      r2, [r3, #0x40]
  0x0800f6c0: 831d      adds     r3, r0, #6
  0x0800f6c2: 8288      ldrh     r2, [r0, #4]
  0x0800f6c4: 1b88      ldrh     r3, [r3]
  0x0800f6c6: 43ea0242  orr.w    r2, r3, r2, lsl #16
  0x0800f6ca: 01ebce03  add.w    r3, r1, lr, lsl #3
  0x0800f6ce: 5a64      str      r2, [r3, #0x44]
  0x0800f6d0: c27a      ldrb     r2, [r0, #0xb]
  0x0800f6d2: 4b68      ldr      r3, [r1, #4]
  0x0800f6d4: 002a      cmp      r2, #0
  0x0800f6d6: 43ea0504  orr.w    r4, r3, r5
  0x0800f6da: 08bf      it       eq
  0x0800f6dc: 03ea0c04  andeq.w  r4, r3, ip
  0x0800f6e0: 4c60      str      r4, [r1, #4]
  0x0800f6e2: 0389      ldrh     r3, [r0, #8]
  0x0800f6e4: 012b      cmp      r3, #1
  0x0800f6e6: 04d0      beq      #0x800f6f2
  0x0800f6e8: 3bb9      cbnz     r3, #0x800f6fa
  0x0800f6ea: 4a69      ldr      r2, [r1, #0x14]
  0x0800f6ec: 02ea0c03  and.w    r3, r2, ip
  0x0800f6f0: 02e0      b        #0x800f6f8
  0x0800f6f2: 4a69      ldr      r2, [r1, #0x14]
  0x0800f6f4: 42ea0503  orr.w    r3, r2, r5
  0x0800f6f8: 4b61      str      r3, [r1, #0x14]
  0x0800f6fa: 407b      ldrb     r0, [r0, #0xd]
  0x0800f6fc: 0128      cmp      r0, #1
  0x0800f6fe: 02d1      bne      #0x800f706
  0x0800f700: c869      ldr      r0, [r1, #0x1c]
  0x0800f702: 2843      orrs     r0, r5
  0x0800f704: c861      str      r0, [r1, #0x1c]
  0x0800f706: 0868      ldr      r0, [r1]
  0x0800f708: 20f00100  bic      r0, r0, #1
  0x0800f70c: 0860      str      r0, [r1]
  0x0800f70e: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: can_init @ 0x0801416E (size=224 bytes, subsystem=can)
; Note:     GPIO + BTR + 3 mask-mode filters CAN1 init [high]
; Callers:  can_init_and_enable, system_app_init
; Callees:  can_reset_pulse, can_filter_config, can_timing_init, can_timing_struct_init, hal_gpio_config_apply, rcc_apb1enr_clock_cmd, rcc_apb2enr_clock_cmd
; Periphs:  CAN1->MCR
can_init:
  0x0801416e: f0b5      push     {r4, r5, r6, r7, lr}
  0x08014170: 89b0      sub      sp, #0x24
  0x08014172: 0520      movs     r0, #5
  0x08014174: 0121      movs     r1, #1
  0x08014176: 0127      movs     r7, #1
  0x08014178: 06f08efc  bl       #0x801aa98 ; rcc_apb2enr_clock_cmd
  0x0801417c: 4ff00070  mov.w    r0, #0x2000000
  0x08014180: 0121      movs     r1, #1
  0x08014182: 06f071fc  bl       #0x801aa68 ; rcc_apb1enr_clock_cmd
  0x08014186: 46f20044  movw     r4, #0x6400
  0x0801418a: 40f60000  movw     r0, #0x800
  0x0801418e: c4f20004  movt     r4, #0x4000 ; =0x40006400 (CAN1->MCR)
  0x08014192: c4f60300  movt     r0, #0x4803 ; =0x48030800
  0x08014196: 04f52445  add.w    r5, r4, #0xa400
  0x0801419a: 08ae      add      r6, sp, #0x20
  0x0801419c: 0890      str      r0, [sp, #0x20]
  0x0801419e: 2846      mov      r0, r5
  0x080141a0: 3146      mov      r1, r6
  0x080141a2: fef76dff  bl       #0x8013080 ; hal_gpio_config_apply
  0x080141a6: 41f20000  movw     r0, #0x1000
  0x080141aa: c1f60300  movt     r0, #0x1803 ; =0x18031000
  0x080141ae: 0890      str      r0, [sp, #0x20]
  0x080141b0: 2846      mov      r0, r5
  0x080141b2: 3146      mov      r1, r6
  0x080141b4: fef764ff  bl       #0x8013080 ; hal_gpio_config_apply
  0x080141b8: 2046      mov      r0, r4
  0x080141ba: fbf73efa  bl       #0x800f63a ; can_reset_pulse
  0x080141be: 05ad      add      r5, sp, #0x14
  0x080141c0: 2846      mov      r0, r5
  0x080141c2: fbf786fb  bl       #0x800f8d2 ; can_timing_struct_init
  0x080141c6: 40f20d20  movw     r0, #0x20d
  0x080141ca: adf81800  strh.w   r0, [sp, #0x18]
  0x080141ce: 0c20      movs     r0, #0xc
  0x080141d0: 0026      movs     r6, #0
  0x080141d2: 0590      str      r0, [sp, #0x14]
  0x080141d4: 2046      mov      r0, r4
  0x080141d6: 2946      mov      r1, r5
  0x080141d8: cdf81a60  str.w    r6, [sp, #0x1a]
  0x080141dc: adf81e60  strh.w   r6, [sp, #0x1e]
  0x080141e0: fbf79afa  bl       #0x800f718 ; can_timing_init
  0x080141e4: 0020      movs     r0, #0
  0x080141e6: c0f20110  movt     r0, #0x101 ; =0x0101020D
  0x080141ea: cdf80e00  str.w    r0, [sp, #0xe]
  0x080141ee: 8020      movs     r0, #0x80
  0x080141f0: c0f20400  movt     r0, #4
  0x080141f4: 40f2c075  movw     r5, #0x7c0
  0x080141f8: 01ac      add      r4, sp, #4
  0x080141fa: 0190      str      r0, [sp, #4]
  0x080141fc: c0f20705  movt     r5, #7 ; =0x000707C0
  0x08014200: 2046      mov      r0, r4
  0x08014202: 0295      str      r5, [sp, #8]
  0x08014204: adf80c60  strh.w   r6, [sp, #0xc]
  0x08014208: fbf72cfa  bl       #0x800f664 ; can_filter_config
  0x0801420c: 0120      movs     r0, #1
  0x0801420e: c0f20110  movt     r0, #0x101
  0x08014212: cdf80e00  str.w    r0, [sp, #0xe]
  0x08014216: 4020      movs     r0, #0x40
  0x08014218: c0f20400  movt     r0, #4
  0x0801421c: cde90105  strd     r0, r5, [sp, #4]
  0x08014220: 2046      mov      r0, r4
  0x08014222: adf80c70  strh.w   r7, [sp, #0xc]
  0x08014226: fbf71dfa  bl       #0x800f664 ; can_filter_config
  0x0801422a: 0220      movs     r0, #2
  0x0801422c: c0f20110  movt     r0, #0x101
  0x08014230: cdf80e00  str.w    r0, [sp, #0xe]
  0x08014234: 40f2c070  movw     r0, #0x7c0
  0x08014238: c0f20400  movt     r0, #4 ; =0x000407C0
  0x0801423c: cde90105  strd     r0, r5, [sp, #4]
  0x08014240: 2046      mov      r0, r4
  0x08014242: adf80c70  strh.w   r7, [sp, #0xc]
  0x08014246: fbf70dfa  bl       #0x800f664 ; can_filter_config
  0x0801424a: 09b0      add      sp, #0x24
  0x0801424c: f0bd      pop      {r4, r5, r6, r7, pc}

; ===========================================================================
; Function: can_init_and_enable @ 0x080143D0 (size=20 bytes, subsystem=can)
; Note:     Sets MCR.INRQ (request init mode), then re-runs can_init [high]
; Callers:  hw_sensor_comms_scheduler_1ms
; Callees:  can_init
; Periphs:  CAN1->MCR
can_init_and_enable:
  0x080143d0: 46f20040  movw     r0, #0x6400
  0x080143d4: c4f20000  movt     r0, #0x4000 ; =0x40006400 (CAN1->MCR)
  0x080143d8: 0168      ldr      r1, [r0]
  0x080143da: 41f00101  orr      r1, r1, #1
  0x080143de: 0160      str      r1, [r0]
  0x080143e0: fff7c5be  b.w      #0x801416e ; can_init

; ===========================================================================
; Function: can_read_esr_status @ 0x080143E4 (size=42 bytes, subsystem=can)
; Note:     Snapshots CAN1 ESR flags: bus-off, error-passive, error-warning [high]
; Callers:  hw_sensor_comms_scheduler_1ms
; Periphs:  CAN1->ESR
can_read_esr_status:
  0x080143e4: 46f21840  movw     r0, #0x6418
  0x080143e8: c4f20000  movt     r0, #0x4000 ; =0x40006418 (CAN1->ESR)
  0x080143ec: 0168      ldr      r1, [r0]
  0x080143ee: 44f27c02  movw     r2, #0x407c
  0x080143f2: c1f38001  ubfx     r1, r1, #2, #1
  0x080143f6: c2f20002  movt     r2, #0x2000 ; =0x2000407C (g_bss_2000407c)
  0x080143fa: d170      strb     r1, [r2, #3]
  0x080143fc: 0168      ldr      r1, [r0]
  0x080143fe: c1f34001  ubfx     r1, r1, #1, #1
  0x08014402: 1171      strb     r1, [r2, #4]
  0x08014404: 0068      ldr      r0, [r0]
  0x08014406: 00f00100  and      r0, r0, #1
  0x0801440a: 5071      strb     r0, [r2, #5]
  0x0801440c: 7047      bx       lr

; ===========================================================================
; Function: can_tx_error_count_snapshot @ 0x0801440E (size=26 bytes, subsystem=can)
; Note:     Stores CAN1 transmit error counter to 0x2000407E [high]
; Callers:  hw_sensor_comms_scheduler_1ms
; Callees:  can_tx_error_count_get
; Periphs:  CAN1->MCR
can_tx_error_count_snapshot:
  0x0801440e: 80b5      push     {r7, lr}
  0x08014410: 46f20040  movw     r0, #0x6400
  0x08014414: c4f20000  movt     r0, #0x4000 ; =0x40006400 (CAN1->MCR)
  0x08014418: fbf77af9  bl       #0x800f710 ; can_tx_error_count_get
  0x0801441c: 44f27c01  movw     r1, #0x407c
  0x08014420: c2f20001  movt     r1, #0x2000 ; =0x2000407C (g_bss_2000407c)
  0x08014424: 8870      strb     r0, [r1, #2]
  0x08014426: 80bd      pop      {r7, pc}

; ===========================================================================
; Function: can_tx_poll_1ms @ 0x08014428 (size=80 bytes, subsystem=can)
; Note:     UART3 queue -> CAN TX mailbox [high]
; Callers:  main_state_machine_tick, hw_sensor_comms_scheduler_1ms
; Callees:  can_tx_transmit
; Periphs:  CAN1->MCR
can_tx_poll_1ms:
  0x08014428: 10b5      push     {r4, lr}
  0x0801442a: 43f21c34  movw     r4, #0x331c
  0x0801442e: c2f20004  movt     r4, #0x2000 ; =0x2000331C (g_bss_2000331c)
  0x08014432: e18a      ldrh     r1, [r4, #0x16]
  0x08014434: 2088      ldrh     r0, [r4]
  0x08014436: 8142      cmp      r1, r0
  0x08014438: 08bf      it       eq
  0x0801443a: 10bd      popeq    {r4, pc}
  0x0801443c: a079      ldrb     r0, [r4, #6]
  0x0801443e: d4f80220  ldr.w    r2, [r4, #2]
  0x08014442: 0131      adds     r1, #1
  0x08014444: e182      strh     r1, [r4, #0x16]
  0x08014446: 0021      movs     r1, #0
  0x08014448: e261      str      r2, [r4, #0x1c]
  0x0801444a: 84f82200  strb.w   r0, [r4, #0x22]
  0x0801444e: 2182      strh     r1, [r4, #0x10]
  0x08014450: 40b1      cbz      r0, #0x8014464
  0x08014452: 0021      movs     r1, #0
  0x08014454: 6218      adds     r2, r4, r1
  0x08014456: d379      ldrb     r3, [r2, #7]
  0x08014458: 0131      adds     r1, #1
  0x0801445a: 8842      cmp      r0, r1
  0x0801445c: 82f82330  strb.w   r3, [r2, #0x23]
  0x08014460: 2182      strh     r1, [r4, #0x10]
  0x08014462: f7d1      bne      #0x8014454
  0x08014464: 46f20040  movw     r0, #0x6400
  0x08014468: 04f11801  add.w    r1, r4, #0x18
  0x0801446c: c4f20000  movt     r0, #0x4000 ; =0x40006400 (CAN1->MCR)
  0x08014470: fbf739fa  bl       #0x800f8e6 ; can_tx_transmit
  0x08014474: 2064      str      r0, [r4, #0x40]
  0x08014476: 10bd      pop      {r4, pc}

; ===========================================================================
; Function: can_rx_poll_1ms @ 0x0801F0DC (size=224 bytes, subsystem=can)
; Note:     Poll FIFO0/1, push 13B ring [high]
; Callers:  comms_poll_tick
; Callees:  can_fifo_pending_get, can_receive_fifo, 0x0801F180
; Periphs:  CAN1->MCR
can_rx_poll_1ms:
  0x0801f0dc: 70b5      push     {r4, r5, r6, lr}
  0x0801f0de: 46f20044  movw     r4, #0x6400
  0x0801f0e2: c4f20004  movt     r4, #0x4000 ; =0x40006400 (CAN1->MCR)
  0x0801f0e6: 2046      mov      r0, r4
  0x0801f0e8: 0021      movs     r1, #0
  0x0801f0ea: 0025      movs     r5, #0
  0x0801f0ec: f0f795fb  bl       #0x800f81a ; can_fifo_pending_get
  0x0801f0f0: 43f21c36  movw     r6, #0x331c
  0x0801f0f4: c2f20006  movt     r6, #0x2000 ; =0x2000331C (g_bss_2000331c)
  0x0801f0f8: 7082      strh     r0, [r6, #0x12]
  0x0801f0fa: 2046      mov      r0, r4
  0x0801f0fc: 0121      movs     r1, #1
  0x0801f0fe: f0f78cfb  bl       #0x800f81a ; can_fifo_pending_get
  0x0801f102: 718a      ldrh     r1, [r6, #0x12]
  0x0801f104: b082      strh     r0, [r6, #0x14]
  0x0801f106: 09b9      cbnz     r1, #0x801f10c
  0x0801f108: 30b1      cbz      r0, #0x801f118
  0x0801f10a: 0125      movs     r5, #1
  0x0801f10c: 06f12c02  add.w    r2, r6, #0x2c
  0x0801f110: 2046      mov      r0, r4
  0x0801f112: 2946      mov      r1, r5
  0x0801f114: f0f78dfb  bl       #0x800f832 ; can_receive_fifo
  0x0801f118: 708a      ldrh     r0, [r6, #0x12]
  0x0801f11a: b18a      ldrh     r1, [r6, #0x14]
  0x0801f11c: 0843      orrs     r0, r1
  0x0801f11e: 4cd0      beq      #0x801f1ba
  0x0801f120: 716c      ldr      r1, [r6, #0x44]
  0x0801f122: 4cf6cd40  movw     r0, #0xcccd
  0x0801f126: 4a78      ldrb     r2, [r1, #1]
  0x0801f128: ccf6cc40  movt     r0, #0xcccc ; =0xCCCCCCCD
  0x0801f12c: 531c      adds     r3, r2, #1
  0x0801f12e: a3fb0054  umull    r5, r4, r3, r0
  0x0801f132: e408      lsrs     r4, r4, #3
  0x0801f134: 0d78      ldrb     r5, [r1]
  0x0801f136: 04eb8404  add.w    r4, r4, r4, lsl #2
  0x0801f13a: a3eb4403  sub.w    r3, r3, r4, lsl #1
  0x0801f13e: ab42      cmp      r3, r5
  0x0801f140: 08bf      it       eq
  0x0801f142: 70bd      popeq    {r4, r5, r6, pc}
  0x0801f144: 0d25      movs     r5, #0xd
  0x0801f146: 336b      ldr      r3, [r6, #0x30]
  0x0801f148: 02fb0511  mla      r1, r2, r5, r1
  0x0801f14c: c1f80330  str.w    r3, [r1, #3]
  0x0801f150: 716c      ldr      r1, [r6, #0x44]
  0x0801f152: 96f83640  ldrb.w   r4, [r6, #0x36]
  0x0801f156: 4a78      ldrb     r2, [r1, #1]
  0x0801f158: 02fb0513  mla      r3, r2, r5, r1
  0x0801f15c: 4ff00005  mov.w    r5, #0
  0x0801f160: dc71      strb     r4, [r3, #7]
  0x0801f162: 3582      strh     r5, [r6, #0x10]
  0x0801f164: 04b3      cbz      r4, #0x801f1a8
  0x0801f166: 96f83710  ldrb.w   r1, [r6, #0x37]
  0x0801f16a: 1972      strb     r1, [r3, #8]
  0x0801f16c: 318a      ldrh     r1, [r6, #0x10]
  0x0801f16e: 96f83620  ldrb.w   r2, [r6, #0x36]
  0x0801f172: 0131      adds     r1, #1
  0x0801f174: 8bb2      uxth     r3, r1
  0x0801f176: 9342      cmp      r3, r2
  0x0801f178: 3182      strh     r1, [r6, #0x10]
  0x0801f17a: 13d2      bhs      #0x801f1a4
  0x0801f17c: 0d22      movs     r2, #0xd
  0x0801f17e: 00bf      nop      
  0x0801f180: 736c      ldr      r3, [r6, #0x44]
  0x0801f182: 89b2      uxth     r1, r1
  0x0801f184: 5d78      ldrb     r5, [r3, #1]
  0x0801f186: 7418      adds     r4, r6, r1
  0x0801f188: 05fb0233  mla      r3, r5, r2, r3
  0x0801f18c: 94f83750  ldrb.w   r5, [r4, #0x37]
  0x0801f190: 1944      add      r1, r3
  0x0801f192: 0d72      strb     r5, [r1, #8]
  0x0801f194: 318a      ldrh     r1, [r6, #0x10]
  0x0801f196: 96f83630  ldrb.w   r3, [r6, #0x36]
  0x0801f19a: 0131      adds     r1, #1
  0x0801f19c: 8db2      uxth     r5, r1
  0x0801f19e: 9d42      cmp      r5, r3
  0x0801f1a0: 3182      strh     r1, [r6, #0x10]
  0x0801f1a2: edd3      blo      #0x801f180
  0x0801f1a4: 716c      ldr      r1, [r6, #0x44]
  0x0801f1a6: 4a78      ldrb     r2, [r1, #1]
  0x0801f1a8: 0132      adds     r2, #1
  0x0801f1aa: a2fb0003  umull    r0, r3, r2, r0
  0x0801f1ae: d808      lsrs     r0, r3, #3
  0x0801f1b0: 00eb8000  add.w    r0, r0, r0, lsl #2
  0x0801f1b4: a2eb4000  sub.w    r0, r2, r0, lsl #1
  0x0801f1b8: 4870      strb     r0, [r1, #1]
  0x0801f1ba: 70bd      pop      {r4, r5, r6, pc}
