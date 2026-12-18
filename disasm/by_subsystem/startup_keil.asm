; Subsystem Disassembly: startup_keil.asm
; Re-generate via: python tools/disassemble.py

; ===========================================================================
; Function: __main @ 0x0800A930 (size=8 bytes, subsystem=startup)
; Note:     Keil C runtime entry: calls __scatterload then __rt_entry
; Callees:  __scatterload, __rt_entry
__main:
  0x0800a930: 00f002f8  bl       #0x800a938 ; __scatterload
  0x0800a934: 00f05af8  bl       #0x800a9ec ; __rt_entry

; ===========================================================================
; Function: __scatterload @ 0x0800A938 (size=52 bytes, subsystem=startup)
; Note:     Keil scatter loader iterating Region$$Table
; Callers:  __main
; Callees:  __rt_entry
__scatterload:
  0x0800a938: 0aa0      adr      r0, #0x28
  0x0800a93a: 90e8000c  ldm.w    r0, {sl, fp}
  0x0800a93e: 8244      add      sl, r0
  0x0800a940: 8344      add      fp, r0
  0x0800a942: aaf10107  sub.w    r7, sl, #1
  0x0800a946: da45      cmp      sl, fp
  0x0800a948: 01d1      bne      #0x800a94e
  0x0800a94a: 00f04ff8  bl       #0x800a9ec ; __rt_entry
  0x0800a94e: aff2090e  subw     lr, pc, #9
  0x0800a952: bae80f00  ldm.w    sl!, {r0, r1, r2, r3}
  0x0800a956: 13f0010f  tst.w    r3, #1
  0x0800a95a: 18bf      it       ne
  0x0800a95c: fb1a      subne    r3, r7, r3
  0x0800a95e: 43f00103  orr      r3, r3, #1
  0x0800a962: 1847      bx       r3
  0x0800a964: 0c5a      ldrh     r4, [r1, r0]
  0x0800a966: 0200      movs     r2, r0
  0x0800a968: 2c5a      ldrh     r4, [r5, r0]
  0x0800a96a: 0200      movs     r2, r0

; ===========================================================================
; Function: __decompress1 @ 0x0800A96C (size=92 bytes, subsystem=startup)
; Note:     Keil LZ77/RLE decompressor for .data section
; Callees:  0x0800A972
__decompress1:
  0x0800a96c: 0a44      add      r2, r1
  0x0800a96e: 4ff0000c  mov.w    ip, #0
  0x0800a972: 10f8013b  ldrb     r3, [r0], #1
  0x0800a976: 13f00704  ands     r4, r3, #7
  0x0800a97a: 08bf      it       eq
  0x0800a97c: 10f8014b  ldrbeq   r4, [r0], #1
  0x0800a980: 1d11      asrs     r5, r3, #4
  0x0800a982: 08bf      it       eq
  0x0800a984: 10f8015b  ldrbeq   r5, [r0], #1
  0x0800a988: 641e      subs     r4, r4, #1
  0x0800a98a: 05d0      beq      #0x800a998
  0x0800a98c: 10f8016b  ldrb     r6, [r0], #1
  0x0800a990: 641e      subs     r4, r4, #1
  0x0800a992: 01f8016b  strb     r6, [r1], #1
  0x0800a996: f9d1      bne      #0x800a98c
  0x0800a998: 13f0080f  tst.w    r3, #8
  0x0800a99c: 1ebf      ittt     ne
  0x0800a99e: 10f8014b  ldrbne   r4, [r0], #1
  0x0800a9a2: ad1c      addne    r5, r5, #2
  0x0800a9a4: 0c1b      subne    r4, r1, r4
  0x0800a9a6: 09d1      bne      #0x800a9bc
  0x0800a9a8: 6d1e      subs     r5, r5, #1
  0x0800a9aa: 58bf      it       pl
  0x0800a9ac: 01f801cb  strbpl   ip, [r1], #1
  0x0800a9b0: fad5      bpl      #0x800a9a8
  0x0800a9b2: 05e0      b        #0x800a9c0
  0x0800a9b4: 14f8016b  ldrb     r6, [r4], #1
  0x0800a9b8: 01f8016b  strb     r6, [r1], #1
  0x0800a9bc: 6d1e      subs     r5, r5, #1
  0x0800a9be: f9d5      bpl      #0x800a9b4
  0x0800a9c0: 9142      cmp      r1, r2
  0x0800a9c2: d6d3      blo      #0x800a972
  0x0800a9c4: 7047      bx       lr
  0x0800a9c6: 0000      movs     r0, r0

; ===========================================================================
; Function: __scatterload_zeroinit @ 0x0800A9C8 (size=28 bytes, subsystem=startup)
; Note:     Keil .bss zero-initializer
__scatterload_zeroinit:
  0x0800a9c8: 0023      movs     r3, #0
  0x0800a9ca: 0024      movs     r4, #0
  0x0800a9cc: 0025      movs     r5, #0
  0x0800a9ce: 0026      movs     r6, #0
  0x0800a9d0: 103a      subs     r2, #0x10
  0x0800a9d2: 28bf      it       hs
  0x0800a9d4: 78c1      stmhs    r1!, {r3, r4, r5, r6}
  0x0800a9d6: fbd8      bhi      #0x800a9d0
  0x0800a9d8: 5207      lsls     r2, r2, #0x1d
  0x0800a9da: 28bf      it       hs
  0x0800a9dc: 30c1      stmhs    r1!, {r4, r5}
  0x0800a9de: 48bf      it       mi
  0x0800a9e0: 0b60      strmi    r3, [r1]
  0x0800a9e2: 7047      bx       lr

; ===========================================================================
; Function: _sys_exit_stub @ 0x0800A9E4 (size=4 bytes, subsystem=startup)
; Note:     Keil runtime stub
; Callers:  __rt_entry
_sys_exit_stub:
  0x0800a9e4: 1fb5      push     {r0, r1, r2, r3, r4, lr}
  0x0800a9e6: 1fbd      pop      {r0, r1, r2, r3, r4, pc}

; ===========================================================================
; Function: __rt_lib_init_stub @ 0x0800A9E8 (size=4 bytes, subsystem=startup)
; Note:     Keil runtime library init stub
; Callers:  __rt_entry
__rt_lib_init_stub:
  0x0800a9e8: 10b5      push     {r4, lr}
  0x0800a9ea: 10bd      pop      {r4, pc}

; ===========================================================================
; Function: __rt_entry @ 0x0800A9EC (size=32 bytes, subsystem=startup)
; Note:     Keil runtime setup calling main() at 0x08022C4C
; Callers:  __main, __scatterload
; Callees:  _sys_exit_stub, __rt_lib_init_stub, rt_stackheap_init_heapzero, rt_exit_after_main, sub_0800ac38, main
__rt_entry:
  0x0800a9ec: 00f0f1f8  bl       #0x800abd2 ; rt_stackheap_init_heapzero
  0x0800a9f0: 1146      mov      r1, r2
  0x0800a9f2: fff7f7ff  bl       #0x800a9e4 ; _sys_exit_stub
  0x0800a9f6: 18f029f9  bl       #0x8022c4c ; main
  0x0800a9fa: 00f00ff9  bl       #0x800ac1c ; rt_exit_after_main
  0x0800a9fe: 03b4      push     {r0, r1}
  0x0800aa00: fff7f2ff  bl       #0x800a9e8 ; __rt_lib_init_stub
  0x0800aa04: 03bc      pop      {r0, r1}
  0x0800aa06: 00f017f9  bl       #0x800ac38 ; sub_0800ac38
  0x0800aa0a: 0000      movs     r0, r0

; ===========================================================================
; Function: Reset_Handler @ 0x0800AA0C (size=8 bytes, subsystem=startup)
; Note:     ARM reset vector: calls SystemInit then __main
Reset_Handler:
  0x0800aa0c: 0948      ldr      r0, [pc, #0x24] ; =0x0801B3D1 (SystemInit)
  0x0800aa0e: 8047      blx      r0
  0x0800aa10: 0948      ldr      r0, [pc, #0x24] ; =0x0800A931 (__main)
  0x0800aa12: 0047      bx       r0

; ===========================================================================
; Function: HardFault_Handler @ 0x0800AA14 (size=2 bytes, subsystem=startup)
; Note:     Default infinite loop handler
HardFault_Handler:
  0x0800aa14: fee7      b        #0x800aa14 ; HardFault_Handler

; ===========================================================================
; Function: MemManage_Handler @ 0x0800AA16 (size=2 bytes, subsystem=startup)
; Note:     Default infinite loop handler
MemManage_Handler:
  0x0800aa16: fee7      b        #0x800aa16 ; MemManage_Handler

; ===========================================================================
; Function: BusFault_Handler @ 0x0800AA18 (size=2 bytes, subsystem=startup)
; Note:     Default infinite loop handler
BusFault_Handler:
  0x0800aa18: fee7      b        #0x800aa18 ; BusFault_Handler

; ===========================================================================
; Function: UsageFault_Handler @ 0x0800AA1A (size=2 bytes, subsystem=startup)
; Note:     Default infinite loop handler
UsageFault_Handler:
  0x0800aa1a: fee7      b        #0x800aa1a ; UsageFault_Handler

; ===========================================================================
; Function: SVC_Handler @ 0x0800AA1C (size=2 bytes, subsystem=startup)
; Note:     Default infinite loop handler
SVC_Handler:
  0x0800aa1c: fee7      b        #0x800aa1c ; SVC_Handler

; ===========================================================================
; Function: DebugMon_Handler @ 0x0800AA1E (size=2 bytes, subsystem=startup)
; Note:     Default infinite loop handler
DebugMon_Handler:
  0x0800aa1e: fee7      b        #0x800aa1e ; DebugMon_Handler

; ===========================================================================
; Function: PendSV_Handler @ 0x0800AA20 (size=2 bytes, subsystem=startup)
; Note:     Default infinite loop handler
PendSV_Handler:
  0x0800aa20: fee7      b        #0x800aa20 ; PendSV_Handler

; ===========================================================================
; Function: SysTick_Handler @ 0x0800AA22 (size=2 bytes, subsystem=startup)
; Note:     Default infinite loop handler (SysTick polled via COUNTFLAG)
SysTick_Handler:
  0x0800aa22: fee7      b        #0x800aa22 ; SysTick_Handler

; ===========================================================================
; Function: Default_IRQHandler @ 0x0800AA24 (size=2 bytes, subsystem=startup)
; Note:     Default infinite loop handler for unused IRQs
Default_IRQHandler:
  0x0800aa24: fee7      b        #0x800aa24 ; Default_IRQHandler

; ===========================================================================
; Function: __rt_stackheap_init @ 0x0800AA28 (size=36 bytes, subsystem=startup)
; Note:     Initializes stack/heap bounds from literal pool
; Callers:  rt_stackheap_init_heapzero
__rt_stackheap_init:
  0x0800aa28: 0448      ldr      r0, [pc, #0x10] ; =0x20008DD8 (g_bss_20008dd8)
  0x0800aa2a: 0549      ldr      r1, [pc, #0x14] ; =0x200093D8
  0x0800aa2c: 054a      ldr      r2, [pc, #0x14] ; =0x20008FD8 (g_bss_20008fd8)
  0x0800aa2e: 064b      ldr      r3, [pc, #0x18] ; =0x20008FD8 (g_bss_20008fd8)
  0x0800aa30: 7047      bx       lr
  0x0800aa32: 0000      movs     r0, r0
  0x0800aa34: d1b3      cbz      r1, #0x800aaac
  0x0800aa36: 0108      lsrs     r1, r0, #0x20
  0x0800aa38: 31a9      add      r1, sp, #0xc4
  0x0800aa3a: 0008      lsrs     r0, r0, #0x20
  0x0800aa3c: 20008dd8  .word    0x20008DD8 ; g_bss_20008dd8
  0x0800aa40: 200093d8  .word    0x200093D8
  0x0800aa44: 20008fd8  .word    0x20008FD8 ; g_bss_20008fd8
  0x0800aa48: 20008fd8  .word    0x20008FD8 ; g_bss_20008fd8

; ===========================================================================
; Function: memcpy @ 0x0800AA4C (size=36 bytes, subsystem=stdlib)
; Note:     ARMCC memcpy entry; copies src->dst for n bytes, returns dst [high]
; Callers:  model_dispatch_tick_1ms, sub_0800dd7a, can_parser_decode, can_handler_a_process, can_handler_ack_update, can_handler_retry_400, flash_param_boot_load_verify, flash_param_service_state_machine, usart3_tx_frame, usart3_rx_poll_1ms, uart_can_bridge_boot_handshake, can_to_usart3_router ...
; Callees:  0x0800AAB2
memcpy:
  0x0800aa4c: 032a      cmp      r2, #3
  0x0800aa4e: 40f23080  bls.w    #0x800aab2
  0x0800aa52: 10f0030c  ands     ip, r0, #3
  0x0800aa56: 00f01580  beq.w    #0x800aa84
  0x0800aa5a: 11f8013b  ldrb     r3, [r1], #1
  0x0800aa5e: bcf1020f  cmp.w    ip, #2
  0x0800aa62: 6244      add      r2, ip
  0x0800aa64: 98bf      it       ls
  0x0800aa66: 11f801cb  ldrbls   ip, [r1], #1
  0x0800aa6a: 00f8013b  strb     r3, [r0], #1
  0x0800aa6e: 38bf      it       lo

; ===========================================================================
; Function: memcpy_dst_align_loop @ 0x0800AA70 (size=36 bytes, subsystem=stdlib)
; Note:     INTERIOR of memcpy; dst-aligned fast loop for n>=4 [high]
; Callees:  0x0800AAA2
memcpy_dst_align_loop:
  0x0800aa70: 11f8013b  ldrb     r3, [r1], #1
  0x0800aa74: a2f10402  sub.w    r2, r2, #4
  0x0800aa78: 98bf      it       ls
  0x0800aa7a: 00f801cb  strbls   ip, [r0], #1
  0x0800aa7e: 38bf      it       lo
  0x0800aa80: 00f8013b  strblo   r3, [r0], #1
  0x0800aa84: 11f00303  ands     r3, r1, #3
  0x0800aa88: 00f07180  beq.w    #0x800ab6e ; memcpy_both_aligned_loop
  0x0800aa8c: 083a      subs     r2, #8
  0x0800aa8e: c0f00880  blo.w    #0x800aaa2
  0x0800aa92: f851      .hword   0xF851 ; raw

; ===========================================================================
; Function: memcpy_src_align_loop @ 0x0800AA94 (size=36 bytes, subsystem=stdlib)
; Note:     INTERIOR of memcpy; src-aligned word-copy loop [high]
; Callees:  0x0800AA8E
memcpy_src_align_loop:
  0x0800aa94: 043b      subs     r3, #4
  0x0800aa96: 083a      subs     r2, #8
  0x0800aa98: 51f804cb  ldr      ip, [r1], #4
  0x0800aa9c: a0e80810  stm.w    r0!, {r3, ip}
  0x0800aaa0: f5e7      b        #0x800aa8e
  0x0800aaa2: 121d      adds     r2, r2, #4
  0x0800aaa4: 5cbf      itt      pl
  0x0800aaa6: 51f8043b  ldrpl    r3, [r1], #4
  0x0800aaaa: 40f8043b  strpl    r3, [r0], #4
  0x0800aaae: aff30080  nop.w    
  0x0800aab2: d207      lsls     r2, r2, #0x1f
  0x0800aab4: 24bf      itt      hs
  0x0800aab6: f811      .hword   0xF811 ; raw

; ===========================================================================
; Function: memcpy_tail_bytes @ 0x0800AAB8 (size=30 bytes, subsystem=stdlib)
; Note:     INTERIOR of memcpy; tail copy of remaining 1-3 bytes [high]
memcpy_tail_bytes:
  0x0800aab8: 013b      subs     r3, #1
  0x0800aaba: 11f801cb  ldrb     ip, [r1], #1
  0x0800aabe: 48bf      it       mi
  0x0800aac0: 11f8012b  ldrbmi   r2, [r1], #1
  0x0800aac4: 24bf      itt      hs
  0x0800aac6: 00f8013b  strbhs   r3, [r0], #1
  0x0800aaca: 00f801cb  strbhs   ip, [r0], #1
  0x0800aace: 48bf      it       mi
  0x0800aad0: 00f8012b  strbmi   r2, [r0], #1
  0x0800aad4: 7047      bx       lr

; ===========================================================================
; Function: __aeabi_memclr @ 0x0800AAD6 (size=68 bytes, subsystem=stdlib)
; Note:     ARMCC memclr(dst, n): TWO args, always zeroes; not C memset(dst, v, n) [high]
; Callers:  profile2_default_writer, profile1_default_writer, profile0_default_writer, profile0_memset_zero, profile3_default_writer, profile3_memset_zero, can_config_apply_flash_cmd
; Callees:  0x0800AB04, memset_aligned_loop
__aeabi_memclr:
  0x0800aad6: 4ff00002  mov.w    r2, #0
  0x0800aada: 0429      cmp      r1, #4
  0x0800aadc: c0f01280  blo.w    #0x800ab04
  0x0800aae0: 10f0030c  ands     ip, r0, #3
  0x0800aae4: 00f01b80  beq.w    #0x800ab1e ; memset_aligned_loop
  0x0800aae8: ccf1040c  rsb.w    ip, ip, #4
  0x0800aaec: bcf1020f  cmp.w    ip, #2
  0x0800aaf0: 18bf      it       ne
  0x0800aaf2: 00f8012b  strbne   r2, [r0], #1
  0x0800aaf6: a8bf      it       ge
  0x0800aaf8: 20f8022b  strhge   r2, [r0], #2
  0x0800aafc: a1eb0c01  sub.w    r1, r1, ip
  0x0800ab00: 00f00db8  b.w      #0x800ab1e ; memset_aligned_loop
  0x0800ab04: 5feac17c  lsls.w   ip, r1, #0x1f
  0x0800ab08: 24bf      itt      hs
  0x0800ab0a: 00f8012b  strbhs   r2, [r0], #1
  0x0800ab0e: 00f8012b  strbhs   r2, [r0], #1
  0x0800ab12: 48bf      it       mi
  0x0800ab14: 00f8012b  strbmi   r2, [r0], #1
  0x0800ab18: 7047      bx       lr

; ===========================================================================
; Function: __aeabi_memclr4 @ 0x0800AB1A (size=4 bytes, subsystem=stdlib)
; Note:     ARMCC memclr4(dst, n): TWO args, word-aligned dst; also a branch target of memclr [high]
; Callers:  memset_wrapper_0x2c, global_ptr_table_init, usart3_rx_poll_1ms, adc_sub_0801fa5c
__aeabi_memclr4:
  0x0800ab1a: 4ff00002  mov.w    r2, #0

; ===========================================================================
; Function: memset_aligned_loop @ 0x0800AB1E (size=80 bytes, subsystem=stdlib)
; Note:     INTERIOR of memset; aligned store loop for n>=4 [high]
; Callers:  __aeabi_memclr
memset_aligned_loop:
  0x0800ab1e: 00b5      push     {lr}
  0x0800ab20: 1346      mov      r3, r2
  0x0800ab22: 9446      mov      ip, r2
  0x0800ab24: 9646      mov      lr, r2
  0x0800ab26: 2039      subs     r1, #0x20
  0x0800ab28: 22bf      ittt     hs
  0x0800ab2a: a0e80c50  stmhs.w  r0!, {r2, r3, ip, lr}
  0x0800ab2e: a0e80c50  stmhs.w  r0!, {r2, r3, ip, lr}
  0x0800ab32: b1f12001  subshs.w r1, r1, #0x20
  0x0800ab36: bff4f7af  bhs.w    #0x800ab28
  0x0800ab3a: 0907      lsls     r1, r1, #0x1c
  0x0800ab3c: 28bf      it       hs
  0x0800ab3e: a0e80c50  stmhs.w  r0!, {r2, r3, ip, lr}
  0x0800ab42: 48bf      it       mi
  0x0800ab44: 0cc0      stmmi    r0!, {r2, r3}
  0x0800ab46: 5df804eb  ldr      lr, [sp], #4
  0x0800ab4a: 8900      lsls     r1, r1, #2
  0x0800ab4c: 28bf      it       hs
  0x0800ab4e: 40f8042b  strhs    r2, [r0], #4
  0x0800ab52: 08bf      it       eq
  0x0800ab54: 7047      bxeq     lr
  0x0800ab56: 48bf      it       mi
  0x0800ab58: 20f8022b  strhmi   r2, [r0], #2
  0x0800ab5c: 11f0804f  tst.w    r1, #0x40000000
  0x0800ab60: 18bf      it       ne
  0x0800ab62: 00f8012b  strbne   r2, [r0], #1
  0x0800ab66: 7047      bx       lr
  0x0800ab68: 7047      bx       lr
  0x0800ab6a: 7047      bx       lr
  0x0800ab6c: 7047      bx       lr

; ===========================================================================
; Function: memcpy_both_aligned_loop @ 0x0800AB6E (size=100 bytes, subsystem=stdlib)
; Note:     INTERIOR of memcpy; both-aligned 8-byte copy loop [high]
; Callees:  0x0800AB8C
memcpy_both_aligned_loop:
  0x0800ab6e: 10b5      push     {r4, lr}
  0x0800ab70: 203a      subs     r2, #0x20
  0x0800ab72: c0f00b80  blo.w    #0x800ab8c
  0x0800ab76: b1e81850  ldm.w    r1!, {r3, r4, ip, lr}
  0x0800ab7a: a0e81850  stm.w    r0!, {r3, r4, ip, lr}
  0x0800ab7e: b1e81850  ldm.w    r1!, {r3, r4, ip, lr}
  0x0800ab82: a0e81850  stm.w    r0!, {r3, r4, ip, lr}
  0x0800ab86: 203a      subs     r2, #0x20
  0x0800ab88: bff4f5af  bhs.w    #0x800ab76
  0x0800ab8c: 5fea027c  lsls.w   ip, r2, #0x1c
  0x0800ab90: 24bf      itt      hs
  0x0800ab92: b1e81850  ldmhs.w  r1!, {r3, r4, ip, lr}
  0x0800ab96: a0e81850  stmhs.w  r0!, {r3, r4, ip, lr}
  0x0800ab9a: 44bf      itt      mi
  0x0800ab9c: 18c9      ldmmi    r1!, {r3, r4}
  0x0800ab9e: 18c0      stmmi    r0!, {r3, r4}
  0x0800aba0: bde81040  pop.w    {r4, lr}
  0x0800aba4: 5fea827c  lsls.w   ip, r2, #0x1e
  0x0800aba8: 24bf      itt      hs
  0x0800abaa: 51f8043b  ldrhs    r3, [r1], #4
  0x0800abae: 40f8043b  strhs    r3, [r0], #4
  0x0800abb2: 08bf      it       eq
  0x0800abb4: 7047      bxeq     lr
  0x0800abb6: d207      lsls     r2, r2, #0x1f
  0x0800abb8: 28bf      it       hs
  0x0800abba: 31f8023b  ldrhhs   r3, [r1], #2
  0x0800abbe: 48bf      it       mi
  0x0800abc0: 11f8012b  ldrbmi   r2, [r1], #1
  0x0800abc4: 28bf      it       hs
  0x0800abc6: 20f8023b  strhhs   r3, [r0], #2
  0x0800abca: 48bf      it       mi
  0x0800abcc: 00f8012b  strbmi   r2, [r0], #1
  0x0800abd0: 7047      bx       lr

; ===========================================================================
; Function: rt_stackheap_init_heapzero @ 0x0800ABD2 (size=74 bytes, subsystem=startup)
; Note:     Keil heap init: aligns SP, zeroes 64B heap at 0x200010A8 [high]
; Callers:  __rt_entry
; Callees:  __rt_stackheap_init, sub_0800ac30
rt_stackheap_init_heapzero:
  0x0800abd2: 7546      mov      r5, lr
  0x0800abd4: 00f02cf8  bl       #0x800ac30 ; sub_0800ac30
  0x0800abd8: ae46      mov      lr, r5
  0x0800abda: 0500      movs     r5, r0
  0x0800abdc: 6946      mov      r1, sp
  0x0800abde: 5346      mov      r3, sl
  0x0800abe0: 20f00700  bic      r0, r0, #7
  0x0800abe4: 8546      mov      sp, r0
  0x0800abe6: 18b0      add      sp, #0x60
  0x0800abe8: 20b5      push     {r5, lr}
  0x0800abea: fff71dff  bl       #0x800aa28 ; __rt_stackheap_init
  0x0800abee: bde82040  pop.w    {r5, lr}
  0x0800abf2: 4ff00006  mov.w    r6, #0
  0x0800abf6: 4ff00007  mov.w    r7, #0
  0x0800abfa: 4ff00008  mov.w    r8, #0
  0x0800abfe: 4ff0000b  mov.w    fp, #0
  0x0800ac02: ac46      mov      ip, r5
  0x0800ac04: ace8c009  stm.w    ip!, {r6, r7, r8, fp}
  0x0800ac08: ace8c009  stm.w    ip!, {r6, r7, r8, fp}
  0x0800ac0c: ace8c009  stm.w    ip!, {r6, r7, r8, fp}
  0x0800ac10: ace8c009  stm.w    ip!, {r6, r7, r8, fp}
  0x0800ac14: 21f00701  bic      r1, r1, #7
  0x0800ac18: 8d46      mov      sp, r1
  0x0800ac1a: 7047      bx       lr

; ===========================================================================
; Function: NMI_Handler @ 0x0801A542 (size=52 bytes, subsystem=startup)
; Note:     NMI interrupt handler: checks RCC clock security / clears flags
; Callees:  rcc_cir_byte_write, rcc_get_int_status, system_clock_init
; Periphs:  RCC->CR
NMI_Handler:
  0x0801a542: 80b5      push     {r7, lr}
  0x0801a544: 8020      movs     r0, #0x80
  0x0801a546: 00f035fb  bl       #0x801abb4 ; rcc_get_int_status
  0x0801a54a: 98b1      cbz      r0, #0x801a574
  0x0801a54c: 8020      movs     r0, #0x80
  0x0801a54e: 00f0bbfa  bl       #0x801aac8 ; rcc_cir_byte_write
  0x0801a552: 41f20000  movw     r0, #0x1000
  0x0801a556: c4f20200  movt     r0, #0x4002 ; =0x40021000 (RCC->CR)
  0x0801a55a: 0168      ldr      r1, [r0]
  0x0801a55c: 21f48031  bic      r1, r1, #0x10000
  0x0801a560: 0160      str      r1, [r0]
  0x0801a562: 00f0bfff  bl       #0x801b4e4 ; system_clock_init
  0x0801a566: 40f6ec10  movw     r0, #0x9ec
  0x0801a56a: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_hw_state)
  0x0801a56e: 0021      movs     r1, #0
  0x0801a570: 80f82c13  strb.w   r1, [r0, #0x32c]
  0x0801a574: 80bd      pop      {r7, pc}

; ===========================================================================
; Function: SystemInit @ 0x0801B3D0 (size=276 bytes, subsystem=startup)
; Note:     Configure Flash prefetch/wait states, RCC PLL/clocks, and VTOR
; Callees:  system_clock_init
; Periphs:  FLASH->ACR, RCC->CR, SCB->VTOR
SystemInit:
  0x0801b3d0: 10b5      push     {r4, lr}
  0x0801b3d2: 82b0      sub      sp, #8
  0x0801b3d4: 41f20004  movw     r4, #0x1000
  0x0801b3d8: c4f20204  movt     r4, #0x4002 ; =0x40021000 (RCC->CR)
  0x0801b3dc: 2068      ldr      r0, [r4]
  0x0801b3de: 0021      movs     r1, #0
  0x0801b3e0: 40f00100  orr      r0, r0, #1
  0x0801b3e4: 2060      str      r0, [r4]
  0x0801b3e6: 6068      ldr      r0, [r4, #4]
  0x0801b3e8: cff6ff01  movt     r1, #0xf8ff
  0x0801b3ec: 0840      ands     r0, r1
  0x0801b3ee: 6060      str      r0, [r4, #4]
  0x0801b3f0: 2068      ldr      r0, [r4]
  0x0801b3f2: 4ff6ff71  movw     r1, #0xffff
  0x0801b3f6: cff6f661  movt     r1, #0xfef6 ; =0xFEF6FFFF
  0x0801b3fa: 0840      ands     r0, r1
  0x0801b3fc: 2060      str      r0, [r4]
  0x0801b3fe: 2068      ldr      r0, [r4]
  0x0801b400: 20f48020  bic      r0, r0, #0x40000
  0x0801b404: 2060      str      r0, [r4]
  0x0801b406: 6068      ldr      r0, [r4, #4]
  0x0801b408: 20f4fe00  bic      r0, r0, #0x7f0000
  0x0801b40c: 6060      str      r0, [r4, #4]
  0x0801b40e: 4ff41f00  mov.w    r0, #0x9f0000
  0x0801b412: a060      str      r0, [r4, #8]
  0x0801b414: 0020      movs     r0, #0
  0x0801b416: 0190      str      r0, [sp, #4]
  0x0801b418: 0090      str      r0, [sp]
  0x0801b41a: 2068      ldr      r0, [r4]
  0x0801b41c: 40f48030  orr      r0, r0, #0x10000
  0x0801b420: 2060      str      r0, [r4]
  0x0801b422: 00bf      nop      
  0x0801b424: 2068      ldr      r0, [r4]
  0x0801b426: 00f40030  and      r0, r0, #0x20000
  0x0801b42a: 0090      str      r0, [sp]
  0x0801b42c: 0198      ldr      r0, [sp, #4]
  0x0801b42e: 0130      adds     r0, #1
  0x0801b430: 0190      str      r0, [sp, #4]
  0x0801b432: 0098      ldr      r0, [sp]
  0x0801b434: 18b9      cbnz     r0, #0x801b43e
  0x0801b436: 0198      ldr      r0, [sp, #4]
  0x0801b438: b0f5a06f  cmp.w    r0, #0x500
  0x0801b43c: f2d1      bne      #0x801b424
  0x0801b43e: 2068      ldr      r0, [r4]
  0x0801b440: 8003      lsls     r0, r0, #0xe
  0x0801b442: 54bf      ite      pl
  0x0801b444: 0020      movpl    r0, #0
  0x0801b446: 0120      movmi    r0, #1
  0x0801b448: 0090      str      r0, [sp]
  0x0801b44a: 0098      ldr      r0, [sp]
  0x0801b44c: 0128      cmp      r0, #1
  0x0801b44e: 35d1      bne      #0x801b4bc
  0x0801b450: 42f20000  movw     r0, #0x2000
  0x0801b454: c4f20200  movt     r0, #0x4002 ; =0x40022000 (FLASH->ACR)
  0x0801b458: 0168      ldr      r1, [r0]
  0x0801b45a: 41f01001  orr      r1, r1, #0x10
  0x0801b45e: 0160      str      r1, [r0]
  0x0801b460: 0168      ldr      r1, [r0]
  0x0801b462: 21f00301  bic      r1, r1, #3
  0x0801b466: 0160      str      r1, [r0]
  0x0801b468: 0168      ldr      r1, [r0]
  0x0801b46a: 41f00201  orr      r1, r1, #2
  0x0801b46e: 0160      str      r1, [r0]
  0x0801b470: 6068      ldr      r0, [r4, #4]
  0x0801b472: 6060      str      r0, [r4, #4]
  0x0801b474: 6068      ldr      r0, [r4, #4]
  0x0801b476: 6060      str      r0, [r4, #4]
  0x0801b478: 6068      ldr      r0, [r4, #4]
  0x0801b47a: 40f48060  orr      r0, r0, #0x400
  0x0801b47e: 6060      str      r0, [r4, #4]
  0x0801b480: 6068      ldr      r0, [r4, #4]
  0x0801b482: 20f47c10  bic      r0, r0, #0x3f0000
  0x0801b486: 6060      str      r0, [r4, #4]
  0x0801b488: 6068      ldr      r0, [r4, #4]
  0x0801b48a: 40f4e810  orr      r0, r0, #0x1d0000
  0x0801b48e: 6060      str      r0, [r4, #4]
  0x0801b490: 2068      ldr      r0, [r4]
  0x0801b492: 40f08070  orr      r0, r0, #0x1000000
  0x0801b496: 2060      str      r0, [r4]
  0x0801b498: 2068      ldr      r0, [r4]
  0x0801b49a: 8001      lsls     r0, r0, #6
  0x0801b49c: fcd5      bpl      #0x801b498
  0x0801b49e: 6068      ldr      r0, [r4, #4]
  0x0801b4a0: 20f00300  bic      r0, r0, #3
  0x0801b4a4: 6060      str      r0, [r4, #4]
  0x0801b4a6: 6068      ldr      r0, [r4, #4]
  0x0801b4a8: 40f00200  orr      r0, r0, #2
  0x0801b4ac: 6060      str      r0, [r4, #4]
  0x0801b4ae: 00bf      nop      
  0x0801b4b0: 6068      ldr      r0, [r4, #4]
  0x0801b4b2: 00f00c00  and      r0, r0, #0xc
  0x0801b4b6: 0828      cmp      r0, #8
  0x0801b4b8: fad1      bne      #0x801b4b0
  0x0801b4ba: 01e0      b        #0x801b4c0
  0x0801b4bc: 00f012f8  bl       #0x801b4e4 ; system_clock_init
  0x0801b4c0: 2068      ldr      r0, [r4]
  0x0801b4c2: 4ff00061  mov.w    r1, #0x8000000
  0x0801b4c6: 40f40020  orr      r0, r0, #0x80000
  0x0801b4ca: 2060      str      r0, [r4]
  0x0801b4cc: 606a      ldr      r0, [r4, #0x24]
  0x0801b4ce: 40f00100  orr      r0, r0, #1
  0x0801b4d2: 6062      str      r0, [r4, #0x24]
  0x0801b4d4: 4ef60850  movw     r0, #0xed08
  0x0801b4d8: cef20000  movt     r0, #0xe000 ; =0xE000ED08 (SCB->VTOR)
  0x0801b4dc: 0160      str      r1, [r0]
  0x0801b4de: 02b0      add      sp, #8
  0x0801b4e0: 10bd      pop      {r4, pc}
  0x0801b4e2: 0000      movs     r0, r0

; ===========================================================================
; Function: __aeabi_ddiv @ 0x08022C70 (size=502 bytes, subsystem=stdlib)
; Note:     ARM EABI software double-precision floating-point division
; Callers:  foc_isr_task_angle_speed, foc_startup_calc, sub_0801eac8
; Callees:  0x08022DB6, 0x080231C4
__aeabi_ddiv:
  0x08022c70: 2de9c041  push.w   {r6, r7, r8, lr}
  0x08022c74: 30b4      push     {r4, r5}
  0x08022c76: dff8a0c2  ldr.w    ip, [pc, #0x2a0] ; =0x07FF0000
  0x08022c7a: 3cea1114  bics.w   r4, ip, r1, lsr #4
  0x08022c7e: 18bf      it       ne
  0x08022c80: 3cea1314  bicsne.w r4, ip, r3, lsr #4
  0x08022c84: 00f0ec80  beq.w    #0x8022e60
  0x08022c88: 1cea1114  ands.w   r4, ip, r1, lsr #4
  0x08022c8c: 81ea0305  eor.w    r5, r1, r3
  0x08022c90: 44ead574  orr.w    r4, r4, r5, lsr #31
  0x08022c94: 18bf      it       ne
  0x08022c96: 1cea1315  andsne.w r5, ip, r3, lsr #4
  0x08022c9a: 00f0c780  beq.w    #0x8022e2c
  0x08022c9e: a4eb0504  sub.w    r4, r4, r5
  0x08022ca2: 04f17f74  add.w    r4, r4, #0x3fc0000
  0x08022ca6: 04f50034  add.w    r4, r4, #0x20000
  0x08022caa: 4ff00045  mov.w    r5, #-0x80000000
  0x08022cae: 45eac121  orr.w    r1, r5, r1, lsl #11
  0x08022cb2: 45eac323  orr.w    r3, r5, r3, lsl #11
  0x08022cb6: 41ea5051  orr.w    r1, r1, r0, lsr #21
  0x08022cba: 43ea5253  orr.w    r3, r3, r2, lsr #21
  0x08022cbe: 4feac020  lsl.w    r0, r0, #0xb
  0x08022cc2: 4feac222  lsl.w    r2, r2, #0xb
  0x08022cc6: 9942      cmp      r1, r3
  0x08022cc8: 08bf      it       eq
  0x08022cca: 9042      cmpeq    r0, r2
  0x08022ccc: 00f09c80  beq.w    #0x8022e08
  0x08022cd0: 4fea1365  lsr.w    r5, r3, #0x18
  0x08022cd4: 0ff24016  addw     r6, pc, #0x140
  0x08022cd8: 765d      ldrb     r6, [r6, r5]
  0x08022cda: 4fea1345  lsr.w    r5, r3, #0x10
  0x08022cde: 06fb05f7  mul      r7, r6, r5
  0x08022ce2: c7f18077  rsb.w    r7, r7, #0x1000000
  0x08022ce6: 06fb07f7  mul      r7, r6, r7
  0x08022cea: 4fead737  lsr.w    r7, r7, #0xf
  0x08022cee: a7fb0368  umull    r6, r8, r7, r3
  0x08022cf2: 7642      rsbs     r6, r6, #0
  0x08022cf4: a7fb06ce  umull    ip, lr, r7, r6
  0x08022cf8: c8f58038  rsb.w    r8, r8, #0x10000
  0x08022cfc: 38bf      it       lo
  0x08022cfe: a8f10108  sublo.w  r8, r8, #1
  0x08022d02: 07fb08e6  mla      r6, r7, r8, lr
  0x08022d06: a6fb028c  umull    r8, ip, r6, r2
  0x08022d0a: 4ff0000e  mov.w    lr, #0
  0x08022d0e: e6fb03ce  umlal    ip, lr, r6, r3
  0x08022d12: dcf1000c  rsbs.w   ip, ip, #0
  0x08022d16: cef1004e  rsb.w    lr, lr, #-0x80000000
  0x08022d1a: 38bf      it       lo
  0x08022d1c: aef1010e  sublo.w  lr, lr, #1
  0x08022d20: a6fb0c58  umull    r5, r8, r6, ip
  0x08022d24: 4ff00007  mov.w    r7, #0
  0x08022d28: e6fb0e87  umlal    r8, r7, r6, lr
  0x08022d2c: a1fb08c6  umull    ip, r6, r1, r8
  0x08022d30: a0fb07ce  umull    ip, lr, r0, r7
  0x08022d34: 16eb0e06  adds.w   r6, r6, lr
  0x08022d38: 4ff00005  mov.w    r5, #0
  0x08022d3c: 45f10005  adc      r5, r5, #0
  0x08022d40: e1fb0765  umlal    r6, r5, r1, r7
  0x08022d44: 15f1e04e  adds.w   lr, r5, #0x70000000
  0x08022d48: 7ebf      ittt     vc
  0x08022d4a: a4f58034  subvc.w  r4, r4, #0x10000
  0x08022d4e: 5fea4606  lslsvc.w r6, r6, #1
  0x08022d52: 6d41      adcvc    r5, r5
  0x08022d54: 16f18007  adds.w   r7, r6, #0x80
  0x08022d58: 45f10005  adc      r5, r5, #0
  0x08022d5c: 4fea1727  lsr.w    r7, r7, #8
  0x08022d60: 47ea0567  orr.w    r7, r7, r5, lsl #24
  0x08022d64: 4fea1525  lsr.w    r5, r5, #8
  0x08022d68: 4fea0666  lsl.w    r6, r6, #0x18
  0x08022d6c: a6f1de46  sub.w    r6, r6, #0x6f000000
  0x08022d70: b6f1805f  cmp.w    r6, #0x10000000
  0x08022d74: 1fd9      bls      #0x8022db6
  0x08022d76: 3846      mov      r0, r7
  0x08022d78: 05ebc471  add.w    r1, r5, r4, lsl #31
  0x08022d7c: 24f0010c  bic      ip, r4, #1
  0x08022d80: 01eb0c11  add.w    r1, r1, ip, lsl #4
  0x08022d84: bcf1fe6f  cmp.w    ip, #0x7f00000
  0x08022d88: 02d8      bhi      #0x8022d90
  0x08022d8a: f0bc      pop      {r4, r5, r6, r7}
  0x08022d8c: bde80081  pop.w    {r8, pc}
  0x08022d90: 2442      tst      r4, r4
  0x08022d92: 5cbf      itt      pl
  0x08022d94: 01f5801e  addpl.w  lr, r1, #0x100000
  0x08022d98: 9eeac47f  teqpl.w  lr, r4, lsl #31
  0x08022d9c: 02d4      bmi      #0x8022da4
  0x08022d9e: f0bc      pop      {r4, r5, r6, r7}
  0x08022da0: bde80081  pop.w    {r8, pc}
  0x08022da4: 2442      tst      r4, r4
  0x08022da6: 38d4      bmi      #0x8022e1a
  0x08022da8: a1f1c041  sub.w    r1, r1, #0x60000000
  0x08022dac: f0bc      pop      {r4, r5, r6, r7}
  0x08022dae: bde80041  pop.w    {r8, lr}
  0x08022db2: 00f007ba  b.w      #0x80231c4
  0x08022db6: 4fead020  lsr.w    r0, r0, #0xb
  0x08022dba: 40ea4150  orr.w    r0, r0, r1, lsl #21
  0x08022dbe: 4fead121  lsr.w    r1, r1, #0xb
  0x08022dc2: 4fead222  lsr.w    r2, r2, #0xb
  0x08022dc6: 42ea4352  orr.w    r2, r2, r3, lsl #21
  0x08022dca: 4fead323  lsr.w    r3, r3, #0xb
  0x08022dce: a7fb0286  umull    r8, r6, r7, r2
  0x08022dd2: 07fb0366  mla      r6, r7, r3, r6
  0x08022dd6: 05fb0266  mla      r6, r5, r2, r6
  0x08022dda: 1eea0e0f  tst.w    lr, lr
  0x08022dde: 58bf      it       pl
  0x08022de0: a6eb0056  subpl.w  r6, r6, r0, lsl #20
  0x08022de4: b6eb0056  subs.w   r6, r6, r0, lsl #20
  0x08022de8: 4fea520e  lsr.w    lr, r2, #1
  0x08022dec: 4eeac37e  orr.w    lr, lr, r3, lsl #31
  0x08022df0: 18eb0e0e  adds.w   lr, r8, lr
  0x08022df4: 56eb530e  adcs.w   lr, r6, r3, lsr #1
  0x08022df8: bdd5      bpl      #0x8022d76
  0x08022dfa: 18eb0208  adds.w   r8, r8, r2
  0x08022dfe: 5e41      adcs     r6, r3
  0x08022e00: 7f1c      adds     r7, r7, #1
  0x08022e02: 55f10005  adcs     r5, r5, #0
  0x08022e06: b6e7      b        #0x8022d76
  0x08022e08: 4ff48015  mov.w    r5, #0x100000
  0x08022e0c: 4ff00007  mov.w    r7, #0
  0x08022e10: 4ff00006  mov.w    r6, #0
  0x08022e14: 4ff00008  mov.w    r8, #0
  0x08022e18: ade7      b        #0x8022d76
  0x08022e1a: 01f1c041  add.w    r1, r1, #0x60000000
  0x08022e1e: 01f00041  and      r1, r1, #0x80000000
  0x08022e22: 4ff00000  mov.w    r0, #0
  0x08022e26: f0bc      pop      {r4, r5, r6, r7}
  0x08022e28: bde80081  pop.w    {r8, pc}
  0x08022e2c: 0cea1315  and.w    r5, ip, r3, lsr #4
  0x08022e30: 11ea0c1f  tst.w    r1, ip, lsl #4
  0x08022e34: 00d0      beq      #0x8022e38
  0x08022e36: 0ce0      b        #0x8022e52
  0x08022e38: 13ea0c1f  tst.w    r3, ip, lsl #4
  0x08022e3c: 00f02580  beq.w    #0x8022e8a
  0x08022e40: 4ff00000  mov.w    r0, #0
  0x08022e44: 81ea0301  eor.w    r1, r1, r3
  0x08022e48: 01f00041  and      r1, r1, #0x80000000
  0x08022e4c: f0bc      pop      {r4, r5, r6, r7}
  0x08022e4e: bde80081  pop.w    {r8, pc}
  0x08022e52: f0bc      pop      {r4, r5, r6, r7}
  0x08022e54: bde80041  pop.w    {r8, lr}
  0x08022e58: 81ea0301  eor.w    r1, r1, r3
  0x08022e5c: 00f0b2b9  b.w      #0x80231c4
  0x08022e60: f0bc      pop      {r4, r5, r6, r7}
  0x08022e62: bde80041  pop.w    {r8, lr}

; ===========================================================================
; Function: __aeabi_dadd @ 0x08022E66 (size=326 bytes, subsystem=stdlib)
; Note:     Software double add; delegates to dadd_core, fixes NaN/Inf [high]
; Callees:  0x08022E5E, 0x08022E6A, __aeabi_dadd_core, 0x080231C4
__aeabi_dadd:
  0x08022e66: 70b5      push     {r4, r5, r6, lr}
  0x08022e68: 00f05ef9  bl       #0x8023128 ; __aeabi_dadd_core
  0x08022e6c: 097e      ldrb     r1, [r1, #0x18]
  0x08022e6e: fc3e      subs     r6, #0xfc
  0x08022e70: 00f007b8  b.w      #0x8022e82
  0x08022e74: 4ff00000  mov.w    r0, #0
  0x08022e78: 81ea0301  eor.w    r1, r1, r3
  0x08022e7c: 01f00041  and      r1, r1, #0x80000000
  0x08022e80: 7047      bx       lr
  0x08022e82: 81ea0301  eor.w    r1, r1, r3
  0x08022e86: 00f09db9  b.w      #0x80231c4
  0x08022e8a: f0bc      pop      {r4, r5, r6, r7}
  0x08022e8c: bde80041  pop.w    {r8, lr}
  0x08022e90: 2249      ldr      r1, [pc, #0x88] ; =0x7FF80000
  0x08022e92: 4ff00000  mov.w    r0, #0
  0x08022e96: 7047      bx       lr
  0x08022e98: fffdfbf9  ldc2l    p9, c15, [pc, #0x3ec]!
  0x08022e9c: f7f5f4f2  bl       #0x7a1a488
  0x08022ea0: f0eeedeb  vabs.f64 d30, d29
  0x08022ea4: e9e8e6e4  strd     lr, r4, [sb], #0x398
  0x08022ea8: e3e1      b        #0x8023272
  0x08022eaa: e0de      udf      #0xe0
  0x08022eac: dddb      blt      #0x8022e6a
  0x08022eae: dad8      bhi      #0x8022e66 ; __aeabi_dadd
  0x08022eb0: d7d5      bpl      #0x8022e62
  0x08022eb2: d4d3      blo      #0x8022e5e
  0x08022eb4: d1d0      beq      #0x8022e5a
  0x08022eb6: cfcd      ldm      r5!, {r0, r1, r2, r3, r6, r7}
  0x08022eb8: cccb      ldm      r3, {r2, r3, r6, r7}
  0x08022eba: cac8      ldm      r0!, {r1, r3, r6, r7}
  0x08022ebc: c7c6      stm      r6!, {r0, r1, r2, r6, r7}
  0x08022ebe: c5c4      stm      r4!, {r0, r2, r6, r7}
  0x08022ec0: c2c1      stm      r1!, {r1, r6, r7}
  0x08022ec2: c0bf      hint     #0xc
  0x08022ec4: bebd      pop      {r1, r2, r3, r4, r5, r7, pc}
  0x08022ec6: bcbb      cbnz     r4, #0x8022f38
  0x08022ec8: bab9      cbnz     r2, #0x8022efa
  0x08022eca: b7b8      .hword   0xB7B8 ; raw
  0x08022ecc: b6b5      push     {r1, r2, r4, r5, r7, lr}
  0x08022ece: b4b3      cbz      r4, #0x8022f3e
  0x08022ed0: b2b1      cbz      r2, #0x8022f00
  0x08022ed2: b0af      add      r7, sp, #0x2c0
  0x08022ed4: aead      add      r5, sp, #0x2b8
  0x08022ed6: acab      add      r3, sp, #0x2b0
  0x08022ed8: aaa9      add      r1, sp, #0x2a8
  0x08022eda: a8a8      add      r0, sp, #0x2a0
  0x08022edc: a7a6      adr      r6, #0x29c
  0x08022ede: a5a4      adr      r4, #0x294
  0x08022ee0: a3a3      adr      r3, #0x28c
  0x08022ee2: a2a1      adr      r1, #0x288
  0x08022ee4: a09f      ldr      r7, [sp, #0x280]
  0x08022ee6: 9f9e      ldr      r6, [sp, #0x27c]
  0x08022ee8: 9d9c      ldr      r4, [sp, #0x274]
  0x08022eea: 9c9b      ldr      r3, [sp, #0x270]
  0x08022eec: 9a99      ldr      r1, [sp, #0x268]
  0x08022eee: 9998      ldr      r0, [sp, #0x264]
  0x08022ef0: 9797      str      r7, [sp, #0x25c]
  0x08022ef2: 9695      str      r5, [sp, #0x258]
  0x08022ef4: 9594      str      r4, [sp, #0x254]
  0x08022ef6: 9393      str      r3, [sp, #0x24c]
  0x08022ef8: 9291      str      r1, [sp, #0x248]
  0x08022efa: 9190      str      r0, [sp, #0x244]
  0x08022efc: 8f8f      ldrh     r7, [r1, #0x3c]
  0x08022efe: 8e8e      ldrh     r6, [r1, #0x34]
  0x08022f00: 8d8c      ldrh     r5, [r1, #0x24]
  0x08022f02: 8c8b      ldrh     r4, [r1, #0x1c]
  0x08022f04: 8b8a      ldrh     r3, [r1, #0x14]
  0x08022f06: 8989      ldrh     r1, [r1, #0xc]
  0x08022f08: 8888      ldrh     r0, [r1, #4]
  0x08022f0a: 8787      strh     r7, [r0, #0x3c]
  0x08022f0c: 8685      strh     r6, [r0, #0x2c]
  0x08022f0e: 8584      strh     r5, [r0, #0x24]
  0x08022f10: 8483      strh     r4, [r0, #0x1c]
  0x08022f12: 8382      strh     r3, [r0, #0x14]
  0x08022f14: 8281      strh     r2, [r0, #0xc]
  0x08022f16: 8180      strh     r1, [r0, #4]
  0x08022f18: 0000      movs     r0, r0
  0x08022f1a: ff07      lsls     r7, r7, #0x1f
  0x08022f1c: 7ff80000  .word    0x7FF80000
  0x08022f20: 4fea4103  lsl.w    r3, r1, #1
  0x08022f24: 4fea5353  lsr.w    r3, r3, #0x15
  0x08022f28: a3f58063  sub.w    r3, r3, #0x400
  0x08022f2c: d3f11e03  rsbs.w   r3, r3, #0x1e
  0x08022f30: c8bf      it       gt
  0x08022f32: d3f1210c  rsbsgt.w ip, r3, #0x21
  0x08022f36: 0cdd      ble      #0x8022f52
  0x08022f38: 4ff00042  mov.w    r2, #-0x80000000
  0x08022f3c: 42eac122  orr.w    r2, r2, r1, lsl #11
  0x08022f40: 42ea5052  orr.w    r2, r2, r0, lsr #21
  0x08022f44: 32fa03fc  lsrs.w   ip, r2, r3
  0x08022f48: 8ceae17c  eor.w    ip, ip, r1, asr #31
  0x08022f4c: acebe170  sub.w    r0, ip, r1, asr #31
  0x08022f50: 7047      bx       lr
  0x08022f52: 102b      cmp      r3, #0x10
  0x08022f54: c4bf      itt      gt
  0x08022f56: 0020      movgt    r0, #0
  0x08022f58: 7047      bxgt     lr
  0x08022f5a: 03f5787c  add.w    ip, r3, #0x3e0
  0x08022f5e: bcf1ff3f  cmp.w    ip, #-1
  0x08022f62: 04d0      beq      #0x8022f6e
  0x08022f64: 6ff00042  mvn      r2, #0x80000000
  0x08022f68: 82ea2100  eor.w    r0, r2, r1, asr #32
  0x08022f6c: 7047      bx       lr
  0x08022f6e: 70b5      push     {r4, r5, r6, lr}
  0x08022f70: 00f0daf8  bl       #0x8023128 ; __aeabi_dadd_core
  0x08022f74: 4992      str      r2, [sp, #0x124]
  0x08022f76: 2480      strh     r4, [r4]
  0x08022f78: 0020      movs     r0, #0
  0x08022f7a: 7047      bx       lr
  0x08022f7c: f2e7      b        #0x8022f64
  0x08022f7e: 10f00042  ands     r2, r0, #0x80000000
  0x08022f82: 48bf      it       mi
  0x08022f84: 4042      rsbmi    r0, r0, #0
  0x08022f86: b0fa80f3  clz      r3, r0
  0x08022f8a: 10fa03f1  lsls.w   r1, r0, r3
  0x08022f8e: 0ad0      beq      #0x8022fa6
  0x08022f90: c3f11d03  rsb.w    r3, r3, #0x1d
  0x08022f94: 03f58063  add.w    r3, r3, #0x400
  0x08022f98: 02eb0352  add.w    r2, r2, r3, lsl #20
  0x08022f9c: 4fea4150  lsl.w    r0, r1, #0x15
  0x08022fa0: 02ebd121  add.w    r1, r2, r1, lsr #11
  0x08022fa4: 7047      bx       lr
  0x08022fa6: 4ff00000  mov.w    r0, #0
  0x08022faa: 7047      bx       lr

; ===========================================================================
; Function: __aeabi_ui2d @ 0x08022FAC (size=40 bytes, subsystem=stdlib)
; Note:     Software unsigned-int->double conversion [high]
; Callers:  foc_isr_task_angle_speed, foc_startup_calc
__aeabi_ui2d:
  0x08022fac: b0fa80f3  clz      r3, r0
  0x08022fb0: 10fa03f1  lsls.w   r1, r0, r3
  0x08022fb4: 0ad0      beq      #0x8022fcc
  0x08022fb6: c3f11d03  rsb.w    r3, r3, #0x1d
  0x08022fba: 03f58063  add.w    r3, r3, #0x400
  0x08022fbe: 4fea0352  lsl.w    r2, r3, #0x14
  0x08022fc2: 4fea4150  lsl.w    r0, r1, #0x15
  0x08022fc6: 02ebd121  add.w    r1, r2, r1, lsr #11
  0x08022fca: 7047      bx       lr
  0x08022fcc: 4ff00000  mov.w    r0, #0
  0x08022fd0: 7047      bx       lr
  0x08022fd2: 0000      movs     r0, r0

; ===========================================================================
; Function: __aeabi_dmul @ 0x08022FD4 (size=340 bytes, subsystem=stdlib)
; Note:     Software double multiply; 64-bit mantissa product [high]
; Callers:  foc_isr_task_angle_speed, foc_startup_calc
; Callees:  __aeabi_dadd_core, 0x080231C4
__aeabi_dmul:
  0x08022fd4: 70b5      push     {r4, r5, r6, lr}
  0x08022fd6: dff848c1  ldr.w    ip, [pc, #0x148] ; =0x07FF0000
  0x08022fda: 1cea111e  ands.w   lr, ip, r1, lsr #4
  0x08022fde: 1ebf      ittt     ne
  0x08022fe0: 1cea1315  andsne.w r5, ip, r3, lsr #4
  0x08022fe4: 9eea0c0f  teqne.w  lr, ip
  0x08022fe8: 95ea0c0f  teqne.w  r5, ip
  0x08022fec: 00f06f80  beq.w    #0x80230ce
  0x08022ff0: 81ea0304  eor.w    r4, r1, r3
  0x08022ff4: 4eead47e  orr.w    lr, lr, r4, lsr #31
  0x08022ff8: ae44      add      lr, r5
  0x08022ffa: 21ea4c11  bic.w    r1, r1, ip, lsl #5
  0x08022ffe: 23ea4c13  bic.w    r3, r3, ip, lsl #5
  0x08023002: 41f48011  orr      r1, r1, #0x100000
  0x08023006: 43f48013  orr      r3, r3, #0x100000
  0x0802300a: aef17f7e  sub.w    lr, lr, #0x3fc0000
  0x0802300e: a1fb024c  umull    r4, ip, r1, r2
  0x08023012: a0fb0365  umull    r6, r5, r0, r3
  0x08023016: 3619      adds     r6, r6, r4
  0x08023018: 55eb0c05  adcs.w   r5, r5, ip
  0x0802301c: a1fb034c  umull    r4, ip, r1, r3
  0x08023020: 4cf10003  adc      r3, ip, #0
  0x08023024: a0fb021c  umull    r1, ip, r0, r2
  0x08023028: 16eb0c06  adds.w   r6, r6, ip
  0x0802302c: 6541      adcs     r5, r4
  0x0802302e: 53f10003  adcs     r3, r3, #0
  0x08023032: 0942      tst      r1, r1
  0x08023034: 18bf      it       ne
  0x08023036: 46f00106  orrne    r6, r6, #1
  0x0802303a: 13f4007f  tst.w    r3, #0x200
  0x0802303e: 0bd1      bne      #0x8023058
  0x08023040: 4fea0331  lsl.w    r1, r3, #0xc
  0x08023044: 4fea0530  lsl.w    r0, r5, #0xc
  0x08023048: 41ea1551  orr.w    r1, r1, r5, lsr #20
  0x0802304c: 40ea1650  orr.w    r0, r0, r6, lsr #20
  0x08023050: 3403      lsls     r4, r6, #0xc
  0x08023052: 6ff00302  mvn      r2, #3
  0x08023056: 0ae0      b        #0x802306e
  0x08023058: 4feac321  lsl.w    r1, r3, #0xb
  0x0802305c: 4feac520  lsl.w    r0, r5, #0xb
  0x08023060: 41ea5551  orr.w    r1, r1, r5, lsr #21
  0x08023064: 40ea5650  orr.w    r0, r0, r6, lsr #21
  0x08023068: f402      lsls     r4, r6, #0xb
  0x0802306a: 6ff00202  mvn      r2, #2
  0x0802306e: 02eb2e42  add.w    r2, r2, lr, asr #16
  0x08023072: 01eb0255  add.w    r5, r1, r2, lsl #20
  0x08023076: 85eace71  eor.w    r1, r5, lr, lsl #31
  0x0802307a: 0ad0      beq      #0x8023092
  0x0802307c: 5fea440c  lsls.w   ip, r4, #1
  0x08023080: 18bf      it       ne
  0x08023082: 24f00044  bicne    r4, r4, #0x80000000
  0x08023086: 50f10000  adcs     r0, r0, #0
  0x0802308a: 41f10001  adc      r1, r1, #0
  0x0802308e: 20ead470  bic.w    r0, r0, r4, lsr #31
  0x08023092: 40f2fe7c  movw     ip, #0x7fe
  0x08023096: 6245      cmp      r2, ip
  0x08023098: 00d2      bhs      #0x802309c
  0x0802309a: 70bd      pop      {r4, r5, r6, pc}
  0x0802309c: a842      cmp      r0, r5
  0x0802309e: 14bf      ite      ne
  0x080230a0: 4ff08044  movne.w  r4, #0x40000000
  0x080230a4: 4ff04044  moveq.w  r4, #-0x40000000
  0x080230a8: 002e      cmp      r6, #0
  0x080230aa: 08bf      it       eq
  0x080230ac: 0024      moveq    r4, #0
  0x080230ae: bef1806f  cmp.w    lr, #0x4000000
  0x080230b2: a8bf      it       ge
  0x080230b4: a1f1c041  subge.w  r1, r1, #0x60000000
  0x080230b8: bde87040  pop.w    {r4, r5, r6, lr}
  0x080230bc: 80f28280  bge.w    #0x80231c4
  0x080230c0: 01f1c041  add.w    r1, r1, #0x60000000
  0x080230c4: 01f00041  and      r1, r1, #0x80000000
  0x080230c8: 4ff00000  mov.w    r0, #0
  0x080230cc: 7047      bx       lr
  0x080230ce: 0cea1315  and.w    r5, ip, r3, lsr #4
  0x080230d2: 9eea0c0f  teq.w    lr, ip
  0x080230d6: 18bf      it       ne
  0x080230d8: 95ea0c0f  teqne.w  r5, ip
  0x080230dc: 06d0      beq      #0x80230ec
  0x080230de: 81ea030e  eor.w    lr, r1, r3
  0x080230e2: 4ff00000  mov.w    r0, #0
  0x080230e6: 0ef00041  and      r1, lr, #0x80000000
  0x080230ea: 70bd      pop      {r4, r5, r6, pc}
  0x080230ec: 00f01cf8  bl       #0x8023128 ; __aeabi_dadd_core
  0x080230f0: 8900      lsls     r1, r1, #2
  0x080230f2: 013e      subs     r6, #1
  0x080230f4: 00f007b8  b.w      #0x8023106
  0x080230f8: 00f009b8  b.w      #0x802310e
  0x080230fc: 4fea430c  lsl.w    ip, r3, #1
  0x08023100: 5fea5c5c  lsrs.w   ip, ip, #0x15
  0x08023104: 08d0      beq      #0x8023118
  0x08023106: 81ea0301  eor.w    r1, r1, r3
  0x0802310a: 00f05bb8  b.w      #0x80231c4
  0x0802310e: 4fea410c  lsl.w    ip, r1, #1
  0x08023112: 5fea5c5c  lsrs.w   ip, ip, #0x15
  0x08023116: f6d1      bne      #0x8023106
  0x08023118: 0249      ldr      r1, [pc, #8] ; =0x7FF80000
  0x0802311a: 4ff00000  mov.w    r0, #0
  0x0802311e: 7047      bx       lr
  0x08023120: 07ff0000  .word    0x07FF0000
  0x08023124: 7ff80000  .word    0x7FF80000

; ===========================================================================
; Function: __aeabi_dadd_core @ 0x08023128 (size=168 bytes, subsystem=stdlib)
; Note:     ARM EABI software double-precision add/sub core
; Callers:  __aeabi_dadd, __aeabi_dmul
__aeabi_dadd_core:
  0x08023128: 0ef1020e  add.w    lr, lr, #2
  0x0802312c: 2ef0030e  bic      lr, lr, #3
  0x08023130: 5ef8046b  ldr      r6, [lr], #4
  0x08023134: 3642      tst      r6, r6
  0x08023136: 05d4      bmi      #0x8023144
  0x08023138: 012a      cmp      r2, #1
  0x0802313a: 43eb0305  adc.w    r5, r3, r3
  0x0802313e: 15f5001f  cmn.w    r5, #0x200000
  0x08023142: 12d8      bhi      #0x802316a
  0x08023144: 0128      cmp      r0, #1
  0x08023146: 41eb010c  adc.w    ip, r1, r1
  0x0802314a: 1cf5001f  cmn.w    ip, #0x200000
  0x0802314e: 0cd8      bhi      #0x802316a
  0x08023150: 0ed1      bne      #0x8023170
  0x08023152: 4fead17c  lsr.w    ip, r1, #0x1f
  0x08023156: 0ceb4c0c  add.w    ip, ip, ip, lsl #1
  0x0802315a: 0cf1020c  add.w    ip, ip, #2
  0x0802315e: 15f5001f  cmn.w    r5, #0x200000
  0x08023162: 08bf      it       eq
  0x08023164: 4cebd37c  adceq.w  ip, ip, r3, lsr #31
  0x08023168: 04e0      b        #0x8023174
  0x0802316a: 4ff0080c  mov.w    ip, #8
  0x0802316e: 01e0      b        #0x8023174
  0x08023170: 4fead37c  lsr.w    ip, r3, #0x1f
  0x08023174: 0ceb4c05  add.w    r5, ip, ip, lsl #1
  0x08023178: 26fa05f6  lsr.w    r6, r6, r5
  0x0802317c: 06f00706  and      r6, r6, #7
  0x08023180: b6f1040c  subs.w   ip, r6, #4
  0x08023184: 06d2      bhs      #0x8023194
  0x08023186: 0eeb860c  add.w    ip, lr, r6, lsl #2
  0x0802318a: bde87040  pop.w    {r4, r5, r6, lr}
  0x0802318e: 4cf0010c  orr      ip, ip, #1
  0x08023192: 6047      bx       ip
  0x08023194: dfe80cf0  tbb      [pc, ip]
  0x08023198: 090b      lsrs     r1, r1, #0xc
  0x0802319a: 0202      lsls     r2, r0, #8
  0x0802319c: 4ff00041  mov.w    r1, #-0x80000000
  0x080231a0: a1f50021  sub.w    r1, r1, #0x80000
  0x080231a4: 4ff00000  mov.w    r0, #0
  0x080231a8: 70bd      pop      {r4, r5, r6, pc}
  0x080231aa: 1946      mov      r1, r3
  0x080231ac: 1046      mov      r0, r2
  0x080231ae: 0128      cmp      r0, #1
  0x080231b0: 51eb0104  adcs.w   r4, r1, r1
  0x080231b4: 18bf      it       ne
  0x080231b6: d4f50014  rsbsne.w r4, r4, #0x200000
  0x080231ba: 84bf      itt      hi
  0x080231bc: 0020      movhi    r0, #0
  0x080231be: 01f00041  andhi    r1, r1, #0x80000000
  0x080231c2: 70bd      pop      {r4, r5, r6, pc}
  0x080231c4: 0808      lsrs     r0, r1, #0x20
  0x080231c6: a0f50011  sub.w    r1, r0, #0x200000
  0x080231ca: 4fea3101  rrx      r1, r1
  0x080231ce: 7047      bx       lr
