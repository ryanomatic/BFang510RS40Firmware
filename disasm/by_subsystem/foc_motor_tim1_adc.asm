; Subsystem Disassembly: foc_motor_tim1_adc.asm
; Re-generate via: python tools/disassemble.py

; ===========================================================================
; Function: adc_init @ 0x0800AAD6 (size=68 bytes, subsystem=adc)
; Note:     Configure ADC CR1/CR2/SQR1
; Callers:  adc_sub_0801fb60, adc_sub_0802042c, adc_sub_08020ccc, adc_sub_08021566, adc_sub_08021622, adc_sub_08022050, adc_sub_08022322
; Callees:  0x0800AB04, sub_0800ab1e
adc_init:
  0x0800aad6: 4ff00002  mov.w    r2, #0
  0x0800aada: 0429      cmp      r1, #4
  0x0800aadc: c0f01280  blo.w    #0x800ab04
  0x0800aae0: 10f0030c  ands     ip, r0, #3
  0x0800aae4: 00f01b80  beq.w    #0x800ab1e ; sub_0800ab1e
  0x0800aae8: ccf1040c  rsb.w    ip, ip, #4
  0x0800aaec: bcf1020f  cmp.w    ip, #2
  0x0800aaf0: 18bf      it       ne
  0x0800aaf2: 00f8012b  strbne   r2, [r0], #1
  0x0800aaf6: a8bf      it       ge
  0x0800aaf8: 20f8022b  strhge   r2, [r0], #2
  0x0800aafc: a1eb0c01  sub.w    r1, r1, ip
  0x0800ab00: 00f00db8  b.w      #0x800ab1e ; sub_0800ab1e
  0x0800ab04: 5feac17c  lsls.w   ip, r1, #0x1f
  0x0800ab08: 24bf      itt      hs
  0x0800ab0a: 00f8012b  strbhs   r2, [r0], #1
  0x0800ab0e: 00f8012b  strbhs   r2, [r0], #1
  0x0800ab12: 48bf      it       mi
  0x0800ab14: 00f8012b  strbmi   r2, [r0], #1
  0x0800ab18: 7047      bx       lr

; ===========================================================================
; Function: adc_cmd @ 0x0800AB1A (size=4 bytes, subsystem=adc)
; Note:     Enable or disable ADC (ADON bit in ADC->CR2)
; Callers:  adc_sub_0801152e, adc_sub_0801cda8, usart3_sub_0801f8dc, adc_sub_0801fa5c
adc_cmd:
  0x0800ab1a: 4ff00002  mov.w    r2, #0

; ===========================================================================
; Function: foc_sub_0800ac70 @ 0x0800AC70 (size=76 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (ADC1, ADC2, ADC3)
; Callers:  foc_sub_08013628
; Callees:  hal_sub_0801aab0
; Periphs:  ADC1->SR, ADC2->SR, ADC3->SR
foc_sub_0800ac70:
  0x0800ac70: 10b5      push     {r4, lr}
  0x0800ac72: 42f20041  movw     r1, #0x2400
  0x0800ac76: c4f20101  movt     r1, #0x4001 ; =0x40012400 (ADC1->SR)
  0x0800ac7a: 8842      cmp      r0, r1
  0x0800ac7c: 0fd0      beq      #0x800ac9e
  0x0800ac7e: 43f60041  movw     r1, #0x3c00
  0x0800ac82: c4f20101  movt     r1, #0x4001 ; =0x40013C00 (ADC3->SR)
  0x0800ac86: 8842      cmp      r0, r1
  0x0800ac88: 0cd0      beq      #0x800aca4
  0x0800ac8a: 42f60001  movw     r1, #0x2800
  0x0800ac8e: c4f20101  movt     r1, #0x4001 ; =0x40012800 (ADC2->SR)
  0x0800ac92: 8842      cmp      r0, r1
  0x0800ac94: 18bf      it       ne
  0x0800ac96: 10bd      popne    {r4, pc}
  0x0800ac98: 4ff48064  mov.w    r4, #0x400
  0x0800ac9c: 04e0      b        #0x800aca8
  0x0800ac9e: 4ff40074  mov.w    r4, #0x200
  0x0800aca2: 01e0      b        #0x800aca8
  0x0800aca4: 4ff40044  mov.w    r4, #0x8000
  0x0800aca8: 2046      mov      r0, r4
  0x0800acaa: 0121      movs     r1, #1
  0x0800acac: 0ff000ff  bl       #0x801aab0 ; hal_sub_0801aab0
  0x0800acb0: 2046      mov      r0, r4
  0x0800acb2: 0021      movs     r1, #0
  0x0800acb4: bde81040  pop.w    {r4, lr}
  0x0800acb8: 0ff0fabe  b.w      #0x801aab0 ; hal_sub_0801aab0

; ===========================================================================
; Function: adc_regular_channel_config @ 0x0800AD74 (size=78 bytes, subsystem=adc)
; Note:     Configure ADC regular sequence channel & sample time
; Callers:  foc_sub_08013628, foc_sub_08013858, foc_sub_080139a4
adc_regular_channel_config:
  0x0800ad74: b0b5      push     {r4, r5, r7, lr}
  0x0800ad76: 01eb410c  add.w    ip, r1, r1, lsl #1
  0x0800ad7a: 4ff0100e  mov.w    lr, #0x10
  0x0800ad7e: 0929      cmp      r1, #9
  0x0800ad80: 88bf      it       hi
  0x0800ad82: acf11e0c  subhi.w  ip, ip, #0x1e
  0x0800ad86: 88bf      it       hi
  0x0800ad88: 4ff00c0e  movhi.w  lr, #0xc
  0x0800ad8c: 50f80e40  ldr.w    r4, [r0, lr]
  0x0800ad90: 0725      movs     r5, #7
  0x0800ad92: 05fa0cf5  lsl.w    r5, r5, ip
  0x0800ad96: ac43      bics     r4, r5
  0x0800ad98: 03fa0cf3  lsl.w    r3, r3, ip
  0x0800ad9c: 2343      orrs     r3, r4
  0x0800ad9e: 40f80e30  str.w    r3, [r0, lr]
  0x0800ada2: 836b      ldr      r3, [r0, #0x38]
  0x0800ada4: fc25      movs     r5, #0xfc
  0x0800ada6: 65ea1355  orn      r5, r5, r3, lsr #20
  0x0800adaa: 2a44      add      r2, r5
  0x0800adac: 0332      adds     r2, #3
  0x0800adae: d2b2      uxtb     r2, r2
  0x0800adb0: 02eb8202  add.w    r2, r2, r2, lsl #2
  0x0800adb4: 1f25      movs     r5, #0x1f
  0x0800adb6: 9540      lsls     r5, r2
  0x0800adb8: ab43      bics     r3, r5
  0x0800adba: 9140      lsls     r1, r2
  0x0800adbc: 1943      orrs     r1, r3
  0x0800adbe: 8163      str      r1, [r0, #0x38]
  0x0800adc0: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: adc_injected_channel_config @ 0x0800ADD8 (size=98 bytes, subsystem=adc)
; Note:     Configure ADC injected sequence channel & sample time
; Callers:  foc_sub_08013628, foc_sub_08013858, foc_sub_080139a4
adc_injected_channel_config:
  0x0800add8: b0b5      push     {r4, r5, r7, lr}
  0x0800adda: 01eb410c  add.w    ip, r1, r1, lsl #1
  0x0800adde: 4ff0100e  mov.w    lr, #0x10
  0x0800ade2: 0929      cmp      r1, #9
  0x0800ade4: 88bf      it       hi
  0x0800ade6: acf11e0c  subhi.w  ip, ip, #0x1e
  0x0800adea: 88bf      it       hi
  0x0800adec: 4ff00c0e  movhi.w  lr, #0xc
  0x0800adf0: 50f80e40  ldr.w    r4, [r0, lr]
  0x0800adf4: 0725      movs     r5, #7
  0x0800adf6: 05fa0cf5  lsl.w    r5, r5, ip
  0x0800adfa: ac43      bics     r4, r5
  0x0800adfc: 03fa0cf3  lsl.w    r3, r3, ip
  0x0800ae00: 2343      orrs     r3, r4
  0x0800ae02: 062a      cmp      r2, #6
  0x0800ae04: 40f80e30  str.w    r3, [r0, lr]
  0x0800ae08: 03d8      bhi      #0x800ae12
  0x0800ae0a: 3430      adds     r0, #0x34
  0x0800ae0c: 6ff00403  mvn      r3, #4
  0x0800ae10: 07e0      b        #0x800ae22
  0x0800ae12: 0c2a      cmp      r2, #0xc
  0x0800ae14: 87bf      ittee    hi
  0x0800ae16: 2c30      addhi    r0, #0x2c
  0x0800ae18: 6ff04003  mvnhi    r3, #0x40
  0x0800ae1c: 3030      addls    r0, #0x30
  0x0800ae1e: 6ff02203  mvnls    r3, #0x22
  0x0800ae22: 02eb8202  add.w    r2, r2, r2, lsl #2
  0x0800ae26: 0568      ldr      r5, [r0]
  0x0800ae28: 1a44      add      r2, r3
  0x0800ae2a: 1f23      movs     r3, #0x1f
  0x0800ae2c: 9340      lsls     r3, r2
  0x0800ae2e: 25ea0303  bic.w    r3, r5, r3
  0x0800ae32: 9140      lsls     r1, r2
  0x0800ae34: 1943      orrs     r1, r3
  0x0800ae36: 0160      str      r1, [r0]
  0x0800ae38: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: adc_sw_start_conv_cmd @ 0x0800AE44 (size=18 bytes, subsystem=adc)
; Note:     Trigger software ADC conversion (ADC->CR2)
; Callers:  TIM1_CC_IRQHandler
adc_sw_start_conv_cmd:
  0x0800ae44: 8268      ldr      r2, [r0, #8]
  0x0800ae46: 0029      cmp      r1, #0
  0x0800ae48: 42f4a003  orr      r3, r2, #0x500000
  0x0800ae4c: 08bf      it       eq
  0x0800ae4e: 22f4a003  biceq    r3, r2, #0x500000
  0x0800ae52: 8360      str      r3, [r0, #8]
  0x0800ae54: 7047      bx       lr

; ===========================================================================
; Function: foc_sub_0800ae70 @ 0x0800AE70 (size=104 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (ADC1)
; Callers:  foc_sub_08013628
; Periphs:  ADC1->CR2
foc_sub_0800ae70:
  0x0800ae70: 42f20841  movw     r1, #0x2408
  0x0800ae74: c4f20101  movt     r1, #0x4001 ; =0x40012408 (ADC1->CR2)
  0x0800ae78: 0a68      ldr      r2, [r1]
  0x0800ae7a: 0028      cmp      r0, #0
  0x0800ae7c: 42f40003  orr      r3, r2, #0x800000
  0x0800ae80: 08bf      it       eq
  0x0800ae82: 22f40003  biceq    r3, r2, #0x800000
  0x0800ae86: 0b60      str      r3, [r1]
  0x0800ae88: 7047      bx       lr
  0x0800ae8a: 7047      bx       lr
  0x0800ae8c: 43f66830  movw     r0, #0x3b68
  0x0800ae90: c2f20000  movt     r0, #0x2000 ; =0x20003B68 (g_bss_20003b68)
  0x0800ae94: b0f98e12  ldrsh.w  r1, [r0, #0x28e]
  0x0800ae98: 48f21f52  movw     r2, #0x851f
  0x0800ae9c: 0903      lsls     r1, r1, #0xc
  0x0800ae9e: c5f2eb12  movt     r2, #0x51eb ; =0x51EB851F
  0x0800aea2: 81fb0212  smull    r1, r2, r1, r2
  0x0800aea6: 41f20811  movw     r1, #0x1108
  0x0800aeaa: 90f88c32  ldrb.w   r3, [r0, #0x28c]
  0x0800aeae: c2f20001  movt     r1, #0x2000 ; =0x20001108 (g_bss_20001108)
  0x0800aeb2: 0b71      strb     r3, [r1, #4]
  0x0800aeb4: 5309      lsrs     r3, r2, #5
  0x0800aeb6: 03ebd272  add.w    r2, r3, r2, lsr #31
  0x0800aeba: ca80      strh     r2, [r1, #6]
  0x0800aebc: b0f89022  ldrh.w   r2, [r0, #0x290]
  0x0800aec0: b0f89202  ldrh.w   r0, [r0, #0x292]
  0x0800aec4: 40f2cd0c  movw     ip, #0xcd
  0x0800aec8: c0f2070c  movt     ip, #7 ; =0x000700CD
  0x0800aecc: 4042      rsbs     r0, r0, #0
  0x0800aece: c1f80ec0  str.w    ip, [r1, #0xe]
  0x0800aed2: 0a81      strh     r2, [r1, #8]
  0x0800aed4: 4881      strh     r0, [r1, #0xa]
  0x0800aed6: 7047      bx       lr

; ===========================================================================
; Function: adc_sub_0801152e @ 0x0801152E (size=10 bytes, subsystem=foc_motor)
; Note:     Calls ADC HAL helpers
; Callers:  foc_sub_08014478, usart3_sub_08019b9e
; Callees:  adc_cmd
adc_sub_0801152e:
  0x0801152e: 80b5      push     {r7, lr}
  0x08011530: 2c21      movs     r1, #0x2c
  0x08011532: f9f7f2fa  bl       #0x800ab1a ; adc_cmd
  0x08011536: 80bd      pop      {r7, pc}

; ===========================================================================
; Function: foc_sub_08013628 @ 0x08013628 (size=560 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (ADC1)
; Callers:  system_app_init
; Callees:  sub_0800ac4c, sub_0800ac5e, foc_sub_0800ac70, sub_0800acbc, sub_0800acce, sub_0800ace0, sub_0800ad20, adc_regular_channel_config, sub_0800adc2, adc_injected_channel_config, sub_0800ae60, foc_sub_0800ae70 ...
; Periphs:  ADC1->SR
foc_sub_08013628:
  0x08013628: 2de9f04f  push.w   {r4, r5, r6, r7, r8, sb, sl, fp, lr}
  0x0801362c: 85b0      sub      sp, #0x14
  0x0801362e: 4ff44040  mov.w    r0, #0xc000
  0x08013632: 07f003fa  bl       #0x801aa3c ; hal_sub_0801aa3c
  0x08013636: 4ff40070  mov.w    r0, #0x200
  0x0801363a: 0121      movs     r1, #1
  0x0801363c: 4ff00109  mov.w    sb, #1
  0x08013640: 07f02afa  bl       #0x801aa98 ; hal_sub_0801aa98
  0x08013644: 4ff48060  mov.w    r0, #0x400
  0x08013648: 0121      movs     r1, #1
  0x0801364a: 07f025fa  bl       #0x801aa98 ; hal_sub_0801aa98
  0x0801364e: 4ff40040  mov.w    r0, #0x8000
  0x08013652: 0121      movs     r1, #1
  0x08013654: 07f020fa  bl       #0x801aa98 ; hal_sub_0801aa98
  0x08013658: 42f20046  movw     r6, #0x2400
  0x0801365c: c4f20106  movt     r6, #0x4001 ; =0x40012400 (ADC1->SR)
  0x08013660: 3046      mov      r0, r6
  0x08013662: f7f705fb  bl       #0x800ac70 ; foc_sub_0800ac70
  0x08013666: 06f58065  add.w    r5, r6, #0x400
  0x0801366a: 2846      mov      r0, r5
  0x0801366c: f7f700fb  bl       #0x800ac70 ; foc_sub_0800ac70
  0x08013670: 06f5c054  add.w    r4, r6, #0x1800
  0x08013674: 2046      mov      r0, r4
  0x08013676: f7f7fbfa  bl       #0x800ac70 ; foc_sub_0800ac70
  0x0801367a: 3046      mov      r0, r6
  0x0801367c: 0121      movs     r1, #1
  0x0801367e: f7f7e5fa  bl       #0x800ac4c ; sub_0800ac4c
  0x08013682: 2846      mov      r0, r5
  0x08013684: 0121      movs     r1, #1
  0x08013686: f7f7e1fa  bl       #0x800ac4c ; sub_0800ac4c
  0x0801368a: 2046      mov      r0, r4
  0x0801368c: 0121      movs     r1, #1
  0x0801368e: f7f7ddfa  bl       #0x800ac4c ; sub_0800ac4c
  0x08013692: 6f46      mov      r7, sp
  0x08013694: 3846      mov      r0, r7
  0x08013696: f7f7e3fb  bl       #0x800ae60 ; sub_0800ae60
  0x0801369a: 4ff48038  mov.w    r8, #0x10000
  0x0801369e: adf80490  strh.w   sb, [sp, #4]
  0x080136a2: 4ff46029  mov.w    sb, #0xe0000
  0x080136a6: 4ff0000a  mov.w    sl, #0
  0x080136aa: 4ff0040b  mov.w    fp, #4
  0x080136ae: 3046      mov      r0, r6
  0x080136b0: 3946      mov      r1, r7
  0x080136b2: cdf80080  str.w    r8, [sp]
  0x080136b6: cdf80890  str.w    sb, [sp, #8]
  0x080136ba: cdf80ca0  str.w    sl, [sp, #0xc]
  0x080136be: 8df810b0  strb.w   fp, [sp, #0x10]
  0x080136c2: f7f72dfb  bl       #0x800ad20 ; sub_0800ad20
  0x080136c6: 0120      movs     r0, #1
  0x080136c8: f7f7d2fb  bl       #0x800ae70 ; foc_sub_0800ae70
  0x080136cc: 3046      mov      r0, r6
  0x080136ce: 0621      movs     r1, #6
  0x080136d0: 0122      movs     r2, #1
  0x080136d2: 0123      movs     r3, #1
  0x080136d4: f7f780fb  bl       #0x800add8 ; adc_injected_channel_config
  0x080136d8: 3046      mov      r0, r6
  0x080136da: 0721      movs     r1, #7
  0x080136dc: 0222      movs     r2, #2
  0x080136de: 0123      movs     r3, #1
  0x080136e0: f7f77afb  bl       #0x800add8 ; adc_injected_channel_config
  0x080136e4: 3046      mov      r0, r6
  0x080136e6: 1121      movs     r1, #0x11
  0x080136e8: 0322      movs     r2, #3
  0x080136ea: 0123      movs     r3, #1
  0x080136ec: f7f774fb  bl       #0x800add8 ; adc_injected_channel_config
  0x080136f0: 3046      mov      r0, r6
  0x080136f2: 1021      movs     r1, #0x10
  0x080136f4: 0422      movs     r2, #4
  0x080136f6: 0123      movs     r3, #1
  0x080136f8: f7f76efb  bl       #0x800add8 ; adc_injected_channel_config
  0x080136fc: 3046      mov      r0, r6
  0x080136fe: 0121      movs     r1, #1
  0x08013700: f7f7adfa  bl       #0x800ac5e ; sub_0800ac5e
  0x08013704: 3846      mov      r0, r7
  0x08013706: f7f7abfb  bl       #0x800ae60 ; sub_0800ae60
  0x0801370a: 0120      movs     r0, #1
  0x0801370c: adf80400  strh.w   r0, [sp, #4]
  0x08013710: 2846      mov      r0, r5
  0x08013712: 3946      mov      r1, r7
  0x08013714: cdf80080  str.w    r8, [sp]
  0x08013718: 4ff00108  mov.w    r8, #1
  0x0801371c: cde9029a  strd     sb, sl, [sp, #8]
  0x08013720: 8df810b0  strb.w   fp, [sp, #0x10]
  0x08013724: f7f7fcfa  bl       #0x800ad20 ; sub_0800ad20
  0x08013728: 2846      mov      r0, r5
  0x0801372a: 0421      movs     r1, #4
  0x0801372c: 0122      movs     r2, #1
  0x0801372e: 0123      movs     r3, #1
  0x08013730: f7f752fb  bl       #0x800add8 ; adc_injected_channel_config
  0x08013734: 2846      mov      r0, r5
  0x08013736: 0921      movs     r1, #9
  0x08013738: 0222      movs     r2, #2
  0x0801373a: 0123      movs     r3, #1
  0x0801373c: f7f74cfb  bl       #0x800add8 ; adc_injected_channel_config
  0x08013740: 2846      mov      r0, r5
  0x08013742: 0821      movs     r1, #8
  0x08013744: 0322      movs     r2, #3
  0x08013746: 0123      movs     r3, #1
  0x08013748: f7f746fb  bl       #0x800add8 ; adc_injected_channel_config
  0x0801374c: 2846      mov      r0, r5
  0x0801374e: 0e21      movs     r1, #0xe
  0x08013750: 0422      movs     r2, #4
  0x08013752: 0123      movs     r3, #1
  0x08013754: f7f740fb  bl       #0x800add8 ; adc_injected_channel_config
  0x08013758: 2846      mov      r0, r5
  0x0801375a: 0121      movs     r1, #1
  0x0801375c: f7f77ffa  bl       #0x800ac5e ; sub_0800ac5e
  0x08013760: 2846      mov      r0, r5
  0x08013762: 0121      movs     r1, #1
  0x08013764: f7f7aafa  bl       #0x800acbc ; sub_0800acbc
  0x08013768: 3846      mov      r0, r7
  0x0801376a: f7f779fb  bl       #0x800ae60 ; sub_0800ae60
  0x0801376e: 2046      mov      r0, r4
  0x08013770: 3946      mov      r1, r7
  0x08013772: cdf800a0  str.w    sl, [sp]
  0x08013776: adf80480  strh.w   r8, [sp, #4]
  0x0801377a: cde9029a  strd     sb, sl, [sp, #8]
  0x0801377e: 8df810b0  strb.w   fp, [sp, #0x10]
  0x08013782: f7f7cdfa  bl       #0x800ad20 ; sub_0800ad20
  0x08013786: 2046      mov      r0, r4
  0x08013788: 0021      movs     r1, #0
  0x0801378a: 0122      movs     r2, #1
  0x0801378c: 0123      movs     r3, #1
  0x0801378e: f7f723fb  bl       #0x800add8 ; adc_injected_channel_config
  0x08013792: 2046      mov      r0, r4
  0x08013794: 0021      movs     r1, #0
  0x08013796: 0222      movs     r2, #2
  0x08013798: 0123      movs     r3, #1
  0x0801379a: f7f71dfb  bl       #0x800add8 ; adc_injected_channel_config
  0x0801379e: 2046      mov      r0, r4
  0x080137a0: 0a21      movs     r1, #0xa
  0x080137a2: 0322      movs     r2, #3
  0x080137a4: 0123      movs     r3, #1
  0x080137a6: f7f717fb  bl       #0x800add8 ; adc_injected_channel_config
  0x080137aa: 2046      mov      r0, r4
  0x080137ac: 0a21      movs     r1, #0xa
  0x080137ae: 0422      movs     r2, #4
  0x080137b0: 0123      movs     r3, #1
  0x080137b2: f7f711fb  bl       #0x800add8 ; adc_injected_channel_config
  0x080137b6: 2046      mov      r0, r4
  0x080137b8: 0121      movs     r1, #1
  0x080137ba: f7f750fa  bl       #0x800ac5e ; sub_0800ac5e
  0x080137be: 3046      mov      r0, r6
  0x080137c0: 0221      movs     r1, #2
  0x080137c2: f7f7fefa  bl       #0x800adc2 ; sub_0800adc2
  0x080137c6: 3046      mov      r0, r6
  0x080137c8: 0521      movs     r1, #5
  0x080137ca: 0122      movs     r2, #1
  0x080137cc: 0023      movs     r3, #0
  0x080137ce: f7f7d1fa  bl       #0x800ad74 ; adc_regular_channel_config
  0x080137d2: 3046      mov      r0, r6
  0x080137d4: 0121      movs     r1, #1
  0x080137d6: 0222      movs     r2, #2
  0x080137d8: 0023      movs     r3, #0
  0x080137da: f7f7cbfa  bl       #0x800ad74 ; adc_regular_channel_config
  0x080137de: 3046      mov      r0, r6
  0x080137e0: 0021      movs     r1, #0
  0x080137e2: f7f77dfa  bl       #0x800ace0 ; sub_0800ace0
  0x080137e6: 3046      mov      r0, r6
  0x080137e8: 0121      movs     r1, #1
  0x080137ea: f7f770fa  bl       #0x800acce ; sub_0800acce
  0x080137ee: 2846      mov      r0, r5
  0x080137f0: 0221      movs     r1, #2
  0x080137f2: f7f7e6fa  bl       #0x800adc2 ; sub_0800adc2
  0x080137f6: 2846      mov      r0, r5
  0x080137f8: 0321      movs     r1, #3
  0x080137fa: 0122      movs     r2, #1
  0x080137fc: 0023      movs     r3, #0
  0x080137fe: f7f7b9fa  bl       #0x800ad74 ; adc_regular_channel_config
  0x08013802: 2846      mov      r0, r5
  0x08013804: 0f21      movs     r1, #0xf
  0x08013806: 0422      movs     r2, #4
  0x08013808: 0023      movs     r3, #0
  0x0801380a: f7f7b3fa  bl       #0x800ad74 ; adc_regular_channel_config
  0x0801380e: 2846      mov      r0, r5
  0x08013810: 4ff4e041  mov.w    r1, #0x7000
  0x08013814: f7f764fa  bl       #0x800ace0 ; sub_0800ace0
  0x08013818: 2846      mov      r0, r5
  0x0801381a: 0121      movs     r1, #1
  0x0801381c: f7f757fa  bl       #0x800acce ; sub_0800acce
  0x08013820: 2046      mov      r0, r4
  0x08013822: 0221      movs     r1, #2
  0x08013824: f7f7cdfa  bl       #0x800adc2 ; sub_0800adc2
  0x08013828: 2046      mov      r0, r4
  0x0801382a: 0221      movs     r1, #2
  0x0801382c: 0122      movs     r2, #1
  0x0801382e: 0023      movs     r3, #0
  0x08013830: f7f7a0fa  bl       #0x800ad74 ; adc_regular_channel_config
  0x08013834: 2046      mov      r0, r4
  0x08013836: 0d21      movs     r1, #0xd
  0x08013838: 0222      movs     r2, #2
  0x0801383a: 0023      movs     r3, #0
  0x0801383c: f7f79afa  bl       #0x800ad74 ; adc_regular_channel_config
  0x08013840: 2046      mov      r0, r4
  0x08013842: 0021      movs     r1, #0
  0x08013844: f7f74cfa  bl       #0x800ace0 ; sub_0800ace0
  0x08013848: 2046      mov      r0, r4
  0x0801384a: 0121      movs     r1, #1
  0x0801384c: f7f73ffa  bl       #0x800acce ; sub_0800acce
  0x08013850: 05b0      add      sp, #0x14
  0x08013852: bde8f08f  pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
  0x08013856: 0000      movs     r0, r0

; ===========================================================================
; Function: foc_sub_08013858 @ 0x08013858 (size=332 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (ADC1)
; Callers:  foc_sub_08018dfa
; Callees:  sub_0800acec, sub_0800ad18, adc_regular_channel_config, adc_injected_channel_config, sub_0800ae3a, sub_0800ae56
; Periphs:  ADC1->SR
foc_sub_08013858:
  0x08013858: 70b5      push     {r4, r5, r6, lr}
  0x0801385a: 42f20044  movw     r4, #0x2400
  0x0801385e: c4f20104  movt     r4, #0x4001 ; =0x40012400 (ADC1->SR)
  0x08013862: 2046      mov      r0, r4
  0x08013864: 0621      movs     r1, #6
  0x08013866: 0122      movs     r2, #1
  0x08013868: 0123      movs     r3, #1
  0x0801386a: f7f7b5fa  bl       #0x800add8 ; adc_injected_channel_config
  0x0801386e: 2046      mov      r0, r4
  0x08013870: 0721      movs     r1, #7
  0x08013872: 0222      movs     r2, #2
  0x08013874: 0123      movs     r3, #1
  0x08013876: f7f7affa  bl       #0x800add8 ; adc_injected_channel_config
  0x0801387a: 2046      mov      r0, r4
  0x0801387c: 1121      movs     r1, #0x11
  0x0801387e: 0322      movs     r2, #3
  0x08013880: 0123      movs     r3, #1
  0x08013882: f7f7a9fa  bl       #0x800add8 ; adc_injected_channel_config
  0x08013886: 2046      mov      r0, r4
  0x08013888: 1021      movs     r1, #0x10
  0x0801388a: 0422      movs     r2, #4
  0x0801388c: 0123      movs     r3, #1
  0x0801388e: f7f7a3fa  bl       #0x800add8 ; adc_injected_channel_config
  0x08013892: 04f58065  add.w    r5, r4, #0x400
  0x08013896: 2846      mov      r0, r5
  0x08013898: 0421      movs     r1, #4
  0x0801389a: 0122      movs     r2, #1
  0x0801389c: 0123      movs     r3, #1
  0x0801389e: f7f79bfa  bl       #0x800add8 ; adc_injected_channel_config
  0x080138a2: 2846      mov      r0, r5
  0x080138a4: 0921      movs     r1, #9
  0x080138a6: 0222      movs     r2, #2
  0x080138a8: 0123      movs     r3, #1
  0x080138aa: f7f795fa  bl       #0x800add8 ; adc_injected_channel_config
  0x080138ae: 2846      mov      r0, r5
  0x080138b0: 0821      movs     r1, #8
  0x080138b2: 0322      movs     r2, #3
  0x080138b4: 0123      movs     r3, #1
  0x080138b6: f7f78ffa  bl       #0x800add8 ; adc_injected_channel_config
  0x080138ba: 2846      mov      r0, r5
  0x080138bc: 0e21      movs     r1, #0xe
  0x080138be: 0422      movs     r2, #4
  0x080138c0: 0123      movs     r3, #1
  0x080138c2: f7f789fa  bl       #0x800add8 ; adc_injected_channel_config
  0x080138c6: 04f5c056  add.w    r6, r4, #0x1800
  0x080138ca: 3046      mov      r0, r6
  0x080138cc: 0021      movs     r1, #0
  0x080138ce: 0122      movs     r2, #1
  0x080138d0: 0123      movs     r3, #1
  0x080138d2: f7f781fa  bl       #0x800add8 ; adc_injected_channel_config
  0x080138d6: 3046      mov      r0, r6
  0x080138d8: 0021      movs     r1, #0
  0x080138da: 0222      movs     r2, #2
  0x080138dc: 0123      movs     r3, #1
  0x080138de: f7f77bfa  bl       #0x800add8 ; adc_injected_channel_config
  0x080138e2: 3046      mov      r0, r6
  0x080138e4: 0a21      movs     r1, #0xa
  0x080138e6: 0322      movs     r2, #3
  0x080138e8: 0123      movs     r3, #1
  0x080138ea: f7f775fa  bl       #0x800add8 ; adc_injected_channel_config
  0x080138ee: 3046      mov      r0, r6
  0x080138f0: 0a21      movs     r1, #0xa
  0x080138f2: 0422      movs     r2, #4
  0x080138f4: 0123      movs     r3, #1
  0x080138f6: f7f76ffa  bl       #0x800add8 ; adc_injected_channel_config
  0x080138fa: 2046      mov      r0, r4
  0x080138fc: 0521      movs     r1, #5
  0x080138fe: 0122      movs     r2, #1
  0x08013900: 0023      movs     r3, #0
  0x08013902: f7f737fa  bl       #0x800ad74 ; adc_regular_channel_config
  0x08013906: 2046      mov      r0, r4
  0x08013908: 0121      movs     r1, #1
  0x0801390a: 0222      movs     r2, #2
  0x0801390c: 0023      movs     r3, #0
  0x0801390e: f7f731fa  bl       #0x800ad74 ; adc_regular_channel_config
  0x08013912: 2846      mov      r0, r5
  0x08013914: 0321      movs     r1, #3
  0x08013916: 0122      movs     r2, #1
  0x08013918: 0023      movs     r3, #0
  0x0801391a: f7f72bfa  bl       #0x800ad74 ; adc_regular_channel_config
  0x0801391e: 2846      mov      r0, r5
  0x08013920: 0f21      movs     r1, #0xf
  0x08013922: 0222      movs     r2, #2
  0x08013924: 0023      movs     r3, #0
  0x08013926: f7f725fa  bl       #0x800ad74 ; adc_regular_channel_config
  0x0801392a: 3046      mov      r0, r6
  0x0801392c: 0221      movs     r1, #2
  0x0801392e: 0122      movs     r2, #1
  0x08013930: 0023      movs     r3, #0
  0x08013932: f7f71ffa  bl       #0x800ad74 ; adc_regular_channel_config
  0x08013936: 3046      mov      r0, r6
  0x08013938: 0d21      movs     r1, #0xd
  0x0801393a: 0222      movs     r2, #2
  0x0801393c: 0023      movs     r3, #0
  0x0801393e: f7f719fa  bl       #0x800ad74 ; adc_regular_channel_config
  0x08013942: 2046      mov      r0, r4
  0x08013944: f7f779fa  bl       #0x800ae3a ; sub_0800ae3a
  0x08013948: 2046      mov      r0, r4
  0x0801394a: f7f7e5f9  bl       #0x800ad18 ; sub_0800ad18
  0x0801394e: 0028      cmp      r0, #0
  0x08013950: fad1      bne      #0x8013948
  0x08013952: 2046      mov      r0, r4
  0x08013954: f7f77ffa  bl       #0x800ae56 ; sub_0800ae56
  0x08013958: 2046      mov      r0, r4
  0x0801395a: f7f7c7f9  bl       #0x800acec ; sub_0800acec
  0x0801395e: 0028      cmp      r0, #0
  0x08013960: fad1      bne      #0x8013958
  0x08013962: 2846      mov      r0, r5
  0x08013964: f7f769fa  bl       #0x800ae3a ; sub_0800ae3a
  0x08013968: 2846      mov      r0, r5
  0x0801396a: f7f7d5f9  bl       #0x800ad18 ; sub_0800ad18
  0x0801396e: 0028      cmp      r0, #0
  0x08013970: fad1      bne      #0x8013968
  0x08013972: 2846      mov      r0, r5
  0x08013974: f7f76ffa  bl       #0x800ae56 ; sub_0800ae56
  0x08013978: 2846      mov      r0, r5
  0x0801397a: f7f7b7f9  bl       #0x800acec ; sub_0800acec
  0x0801397e: 0028      cmp      r0, #0
  0x08013980: fad1      bne      #0x8013978
  0x08013982: 3046      mov      r0, r6
  0x08013984: f7f759fa  bl       #0x800ae3a ; sub_0800ae3a
  0x08013988: 3046      mov      r0, r6
  0x0801398a: f7f7c5f9  bl       #0x800ad18 ; sub_0800ad18
  0x0801398e: 0028      cmp      r0, #0
  0x08013990: fad1      bne      #0x8013988
  0x08013992: 3046      mov      r0, r6
  0x08013994: f7f75ffa  bl       #0x800ae56 ; sub_0800ae56
  0x08013998: 3046      mov      r0, r6
  0x0801399a: f7f7a7f9  bl       #0x800acec ; sub_0800acec
  0x0801399e: 0028      cmp      r0, #0
  0x080139a0: fad1      bne      #0x8013998
  0x080139a2: 70bd      pop      {r4, r5, r6, pc}

; ===========================================================================
; Function: foc_sub_080139a4 @ 0x080139A4 (size=332 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (ADC1)
; Callers:  foc_sub_08018dfa
; Callees:  sub_0800acec, sub_0800ad18, adc_regular_channel_config, adc_injected_channel_config, sub_0800ae3a, sub_0800ae56
; Periphs:  ADC1->SR
foc_sub_080139a4:
  0x080139a4: 70b5      push     {r4, r5, r6, lr}
  0x080139a6: 42f20044  movw     r4, #0x2400
  0x080139aa: c4f20104  movt     r4, #0x4001 ; =0x40012400 (ADC1->SR)
  0x080139ae: 2046      mov      r0, r4
  0x080139b0: 0621      movs     r1, #6
  0x080139b2: 0122      movs     r2, #1
  0x080139b4: 0123      movs     r3, #1
  0x080139b6: f7f70ffa  bl       #0x800add8 ; adc_injected_channel_config
  0x080139ba: 2046      mov      r0, r4
  0x080139bc: 0721      movs     r1, #7
  0x080139be: 0222      movs     r2, #2
  0x080139c0: 0123      movs     r3, #1
  0x080139c2: f7f709fa  bl       #0x800add8 ; adc_injected_channel_config
  0x080139c6: 2046      mov      r0, r4
  0x080139c8: 1121      movs     r1, #0x11
  0x080139ca: 0322      movs     r2, #3
  0x080139cc: 0123      movs     r3, #1
  0x080139ce: f7f703fa  bl       #0x800add8 ; adc_injected_channel_config
  0x080139d2: 2046      mov      r0, r4
  0x080139d4: 1021      movs     r1, #0x10
  0x080139d6: 0422      movs     r2, #4
  0x080139d8: 0123      movs     r3, #1
  0x080139da: f7f7fdf9  bl       #0x800add8 ; adc_injected_channel_config
  0x080139de: 04f58065  add.w    r5, r4, #0x400
  0x080139e2: 2846      mov      r0, r5
  0x080139e4: 0421      movs     r1, #4
  0x080139e6: 0122      movs     r2, #1
  0x080139e8: 0123      movs     r3, #1
  0x080139ea: f7f7f5f9  bl       #0x800add8 ; adc_injected_channel_config
  0x080139ee: 2846      mov      r0, r5
  0x080139f0: 0921      movs     r1, #9
  0x080139f2: 0222      movs     r2, #2
  0x080139f4: 0123      movs     r3, #1
  0x080139f6: f7f7eff9  bl       #0x800add8 ; adc_injected_channel_config
  0x080139fa: 2846      mov      r0, r5
  0x080139fc: 0821      movs     r1, #8
  0x080139fe: 0322      movs     r2, #3
  0x08013a00: 0123      movs     r3, #1
  0x08013a02: f7f7e9f9  bl       #0x800add8 ; adc_injected_channel_config
  0x08013a06: 2846      mov      r0, r5
  0x08013a08: 0e21      movs     r1, #0xe
  0x08013a0a: 0422      movs     r2, #4
  0x08013a0c: 0123      movs     r3, #1
  0x08013a0e: f7f7e3f9  bl       #0x800add8 ; adc_injected_channel_config
  0x08013a12: 04f5c056  add.w    r6, r4, #0x1800
  0x08013a16: 3046      mov      r0, r6
  0x08013a18: 0021      movs     r1, #0
  0x08013a1a: 0122      movs     r2, #1
  0x08013a1c: 0123      movs     r3, #1
  0x08013a1e: f7f7dbf9  bl       #0x800add8 ; adc_injected_channel_config
  0x08013a22: 3046      mov      r0, r6
  0x08013a24: 0021      movs     r1, #0
  0x08013a26: 0222      movs     r2, #2
  0x08013a28: 0123      movs     r3, #1
  0x08013a2a: f7f7d5f9  bl       #0x800add8 ; adc_injected_channel_config
  0x08013a2e: 3046      mov      r0, r6
  0x08013a30: 0a21      movs     r1, #0xa
  0x08013a32: 0322      movs     r2, #3
  0x08013a34: 0123      movs     r3, #1
  0x08013a36: f7f7cff9  bl       #0x800add8 ; adc_injected_channel_config
  0x08013a3a: 3046      mov      r0, r6
  0x08013a3c: 0a21      movs     r1, #0xa
  0x08013a3e: 0422      movs     r2, #4
  0x08013a40: 0123      movs     r3, #1
  0x08013a42: f7f7c9f9  bl       #0x800add8 ; adc_injected_channel_config
  0x08013a46: 2046      mov      r0, r4
  0x08013a48: 0521      movs     r1, #5
  0x08013a4a: 0122      movs     r2, #1
  0x08013a4c: 0023      movs     r3, #0
  0x08013a4e: f7f791f9  bl       #0x800ad74 ; adc_regular_channel_config
  0x08013a52: 2046      mov      r0, r4
  0x08013a54: 0121      movs     r1, #1
  0x08013a56: 0222      movs     r2, #2
  0x08013a58: 0023      movs     r3, #0
  0x08013a5a: f7f78bf9  bl       #0x800ad74 ; adc_regular_channel_config
  0x08013a5e: 2846      mov      r0, r5
  0x08013a60: 0321      movs     r1, #3
  0x08013a62: 0122      movs     r2, #1
  0x08013a64: 0023      movs     r3, #0
  0x08013a66: f7f785f9  bl       #0x800ad74 ; adc_regular_channel_config
  0x08013a6a: 2846      mov      r0, r5
  0x08013a6c: 0f21      movs     r1, #0xf
  0x08013a6e: 0222      movs     r2, #2
  0x08013a70: 0023      movs     r3, #0
  0x08013a72: f7f77ff9  bl       #0x800ad74 ; adc_regular_channel_config
  0x08013a76: 3046      mov      r0, r6
  0x08013a78: 0221      movs     r1, #2
  0x08013a7a: 0122      movs     r2, #1
  0x08013a7c: 0023      movs     r3, #0
  0x08013a7e: f7f779f9  bl       #0x800ad74 ; adc_regular_channel_config
  0x08013a82: 3046      mov      r0, r6
  0x08013a84: 0d21      movs     r1, #0xd
  0x08013a86: 0222      movs     r2, #2
  0x08013a88: 0023      movs     r3, #0
  0x08013a8a: f7f773f9  bl       #0x800ad74 ; adc_regular_channel_config
  0x08013a8e: 2046      mov      r0, r4
  0x08013a90: f7f7d3f9  bl       #0x800ae3a ; sub_0800ae3a
  0x08013a94: 2046      mov      r0, r4
  0x08013a96: f7f73ff9  bl       #0x800ad18 ; sub_0800ad18
  0x08013a9a: 0028      cmp      r0, #0
  0x08013a9c: fad1      bne      #0x8013a94
  0x08013a9e: 2046      mov      r0, r4
  0x08013aa0: f7f7d9f9  bl       #0x800ae56 ; sub_0800ae56
  0x08013aa4: 2046      mov      r0, r4
  0x08013aa6: f7f721f9  bl       #0x800acec ; sub_0800acec
  0x08013aaa: 0028      cmp      r0, #0
  0x08013aac: fad1      bne      #0x8013aa4
  0x08013aae: 2846      mov      r0, r5
  0x08013ab0: f7f7c3f9  bl       #0x800ae3a ; sub_0800ae3a
  0x08013ab4: 2846      mov      r0, r5
  0x08013ab6: f7f72ff9  bl       #0x800ad18 ; sub_0800ad18
  0x08013aba: 0028      cmp      r0, #0
  0x08013abc: fad1      bne      #0x8013ab4
  0x08013abe: 2846      mov      r0, r5
  0x08013ac0: f7f7c9f9  bl       #0x800ae56 ; sub_0800ae56
  0x08013ac4: 2846      mov      r0, r5
  0x08013ac6: f7f711f9  bl       #0x800acec ; sub_0800acec
  0x08013aca: 0028      cmp      r0, #0
  0x08013acc: fad1      bne      #0x8013ac4
  0x08013ace: 3046      mov      r0, r6
  0x08013ad0: f7f7b3f9  bl       #0x800ae3a ; sub_0800ae3a
  0x08013ad4: 3046      mov      r0, r6
  0x08013ad6: f7f71ff9  bl       #0x800ad18 ; sub_0800ad18
  0x08013ada: 0028      cmp      r0, #0
  0x08013adc: fad1      bne      #0x8013ad4
  0x08013ade: 3046      mov      r0, r6
  0x08013ae0: f7f7b9f9  bl       #0x800ae56 ; sub_0800ae56
  0x08013ae4: 3046      mov      r0, r6
  0x08013ae6: f7f701f9  bl       #0x800acec ; sub_0800acec
  0x08013aea: 0028      cmp      r0, #0
  0x08013aec: fad1      bne      #0x8013ae4
  0x08013aee: 70bd      pop      {r4, r5, r6, pc}

; ===========================================================================
; Function: foc_sub_08013af0 @ 0x08013AF0 (size=610 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM8)
; Callers:  TIM1_CC_IRQHandler
; Callees:  0x08013C68, 0x08013CF0, 0x08013D10, hal_sub_080182c4, sub_0801a74a, sub_0801b9e8, sub_0801b9ec, sub_0801be8a, __aeabi_ddiv, 0x08022F20, 0x08022F7E, __aeabi_helper_08022fac ...
; Periphs:  TIM8->CR1
foc_sub_08013af0:
  0x08013af0: 2de9f041  push.w   {r4, r5, r6, r7, r8, lr}
  0x08013af4: 40f6ec17  movw     r7, #0x9ec
  0x08013af8: c2f20007  movt     r7, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x08013afc: 3a7f      ldrb     r2, [r7, #0x1c]
  0x08013afe: 43f2b424  movw     r4, #0x32b4
  0x08013b02: f88d      ldrh     r0, [r7, #0x2e]
  0x08013b04: 398e      ldrh     r1, [r7, #0x30]
  0x08013b06: c2f20004  movt     r4, #0x2000 ; =0x200032B4 (g_bss_200032b4)
  0x08013b0a: 152a      cmp      r2, #0x15
  0x08013b0c: 2270      strb     r2, [r4]
  0x08013b0e: 6081      strh     r0, [r4, #0xa]
  0x08013b10: a181      strh     r1, [r4, #0xc]
  0x08013b12: 02d1      bne      #0x8013b1a
  0x08013b14: e085      strh     r0, [r4, #0x2e]
  0x08013b16: 6182      strh     r1, [r4, #0x12]
  0x08013b18: 01e0      b        #0x8013b1e
  0x08013b1a: 608a      ldrh     r0, [r4, #0x12]
  0x08013b1c: e085      strh     r0, [r4, #0x2e]
  0x08013b1e: a07f      ldrb     r0, [r4, #0x1e]
  0x08013b20: 0928      cmp      r0, #9
  0x08013b22: 0cdc      bgt      #0x8013b3e
  0x08013b24: 0028      cmp      r0, #0
  0x08013b26: 00f08580  beq.w    #0x8013c34
  0x08013b2a: 0128      cmp      r0, #1
  0x08013b2c: 40f0f080  bne.w    #0x8013d10
  0x08013b30: 208c      ldrh     r0, [r4, #0x20]
  0x08013b32: 3128      cmp      r0, #0x31
  0x08013b34: 80f0e880  bhs.w    #0x8013d08
  0x08013b38: 0130      adds     r0, #1
  0x08013b3a: 2084      strh     r0, [r4, #0x20]
  0x08013b3c: e8e0      b        #0x8013d10
  0x08013b3e: 0a28      cmp      r0, #0xa
  0x08013b40: 00f08080  beq.w    #0x8013c44
  0x08013b44: 0b28      cmp      r0, #0xb
  0x08013b46: 40f0e380  bne.w    #0x8013d10
  0x08013b4a: b7f8ca02  ldrh.w   r0, [r7, #0x2ca]
  0x08013b4e: 43f20045  movw     r5, #0x3400
  0x08013b52: c4f20105  movt     r5, #0x4001 ; =0x40013400 (TIM8->CR1)
  0x08013b56: e081      strh     r0, [r4, #0xe]
  0x08013b58: 2846      mov      r0, r5
  0x08013b5a: 07f045ff  bl       #0x801b9e8 ; sub_0801b9e8
  0x08013b5e: 6080      strh     r0, [r4, #2]
  0x08013b60: 2846      mov      r0, r5
  0x08013b62: 07f043ff  bl       #0x801b9ec ; sub_0801b9ec
  0x08013b66: 6188      ldrh     r1, [r4, #2]
  0x08013b68: 40f20112  movw     r2, #0x101
  0x08013b6c: c1eb0141  rsb      r1, r1, r1, lsl #16
  0x08013b70: c0f21002  movt     r2, #0x10 ; =0x00100101
  0x08013b74: a1fb0223  umull    r2, r3, r1, r2
  0x08013b78: 4ff0ff32  mov.w    r2, #-1
  0x08013b7c: a080      strh     r0, [r4, #4]
  0x08013b7e: 0028      cmp      r0, #0
  0x08013b80: 08bf      it       eq
  0x08013b82: 0122      moveq    r2, #1
  0x08013b84: c91a      subs     r1, r1, r3
  0x08013b86: b4f84a60  ldrh.w   r6, [r4, #0x4a]
  0x08013b8a: 03eb5101  add.w    r1, r3, r1, lsr #1
  0x08013b8e: 0123      movs     r3, #1
  0x08013b90: 03ebd121  add.w    r1, r3, r1, lsr #11
  0x08013b94: b042      cmp      r0, r6
  0x08013b96: 84f85720  strb.w   r2, [r4, #0x57]
  0x08013b9a: a185      strh     r1, [r4, #0x2c]
  0x08013b9c: 61d1      bne      #0x8013c62
  0x08013b9e: 238c      ldrh     r3, [r4, #0x20]
  0x08013ba0: e689      ldrh     r6, [r4, #0xe]
  0x08013ba2: 0133      adds     r3, #1
  0x08013ba4: 9db2      uxth     r5, r3
  0x08013ba6: b542      cmp      r5, r6
  0x08013ba8: 2384      strh     r3, [r4, #0x20]
  0x08013baa: 5dd3      blo      #0x8013c68
  0x08013bac: a38e      ldrh     r3, [r4, #0x34]
  0x08013bae: 0020      movs     r0, #0
  0x08013bb0: 2084      strh     r0, [r4, #0x20]
  0x08013bb2: cb1a      subs     r3, r1, r3
  0x08013bb4: 50b2      sxtb     r0, r2
  0x08013bb6: 4343      muls     r3, r0, r3
  0x08013bb8: 1ab2      sxth     r2, r3
  0x08013bba: 6386      strh     r3, [r4, #0x32]
  0x08013bbc: b2f1ff3f  cmp.w    r2, #-1
  0x08013bc0: a186      strh     r1, [r4, #0x34]
  0x08013bc2: dcbf      itt      le
  0x08013bc4: 5242      rsble    r2, r2, #0
  0x08013bc6: 6286      strhle   r2, [r4, #0x32]
  0x08013bc8: 91b2      uxth     r1, r2
  0x08013bca: 4ef66022  movw     r2, #0xea60
  0x08013bce: 5143      muls     r1, r2, r1
  0x08013bd0: 090c      lsrs     r1, r1, #0x10
  0x08013bd2: 4843      muls     r0, r1, r0
  0x08013bd4: 2546      mov      r5, r4
  0x08013bd6: 25f8380f  strh     r0, [r5, #0x38]!
  0x08013bda: 25f8020c  strh     r0, [r5, #-0x2]
  0x08013bde: 0ff0cef9  bl       #0x8022f7e
  0x08013be2: 42f61852  movw     r2, #0x2d18
  0x08013be6: 42f2fb13  movw     r3, #0x21fb
  0x08013bea: c5f24442  movt     r2, #0x5444 ; =0x54442D18
  0x08013bee: c4f20903  movt     r3, #0x4009 ; =0x400921FB
  0x08013bf2: 0ff0eff9  bl       #0x8022fd4 ; __aeabi_helper_08022fd4
  0x08013bf6: 8046      mov      r8, r0
  0x08013bf8: 15f8280c  ldrb     r0, [r5, #-0x28]
  0x08013bfc: 0e46      mov      r6, r1
  0x08013bfe: 0ff0d5f9  bl       #0x8022fac ; __aeabi_helper_08022fac
  0x08013c02: 0246      mov      r2, r0
  0x08013c04: 0b46      mov      r3, r1
  0x08013c06: 4046      mov      r0, r8
  0x08013c08: 3146      mov      r1, r6
  0x08013c0a: 0ff0e3f9  bl       #0x8022fd4 ; __aeabi_helper_08022fd4
  0x08013c0e: 0023      movs     r3, #0
  0x08013c10: c4f23e03  movt     r3, #0x403e
  0x08013c14: 0022      movs     r2, #0
  0x08013c16: 0ff02bf8  bl       #0x8022c70 ; __aeabi_ddiv
  0x08013c1a: 0ff081f9  bl       #0x8022f20
  0x08013c1e: 6883      strh     r0, [r5, #0x1a]
  0x08013c20: 2846      mov      r0, r5
  0x08013c22: 06f092fd  bl       #0x801a74a ; sub_0801a74a
  0x08013c26: aa89      ldrh     r2, [r5, #0xc]
  0x08013c28: 35f8340c  ldrh     r0, [r5, #-0x34]
  0x08013c2c: 35f80c1c  ldrh     r1, [r5, #-0xc]
  0x08013c30: aa83      strh     r2, [r5, #0x1c]
  0x08013c32: 19e0      b        #0x8013c68
  0x08013c34: 0020      movs     r0, #0
  0x08013c36: 2084      strh     r0, [r4, #0x20]
  0x08013c38: 84f84c00  strb.w   r0, [r4, #0x4c]
  0x08013c3c: 84f85800  strb.w   r0, [r4, #0x58]
  0x08013c40: 0120      movs     r0, #1
  0x08013c42: 64e0      b        #0x8013d0e
  0x08013c44: 04f03efb  bl       #0x80182c4 ; hal_sub_080182c4
  0x08013c48: e07f      ldrb     r0, [r4, #0x1f]
  0x08013c4a: 0128      cmp      r0, #1
  0x08013c4c: 60d1      bne      #0x8013d10
  0x08013c4e: 618d      ldrh     r1, [r4, #0x2a]
  0x08013c50: 43f20040  movw     r0, #0x3400
  0x08013c54: c4f20100  movt     r0, #0x4001 ; =0x40013400 (TIM8->CR1)
  0x08013c58: a184      strh     r1, [r4, #0x24]
  0x08013c5a: 08f016f9  bl       #0x801be8a ; sub_0801be8a
  0x08013c5e: 0b20      movs     r0, #0xb
  0x08013c60: 55e0      b        #0x8013d0e
  0x08013c62: 0022      movs     r2, #0
  0x08013c64: 2284      strh     r2, [r4, #0x20]
  0x08013c66: a186      strh     r1, [r4, #0x34]
  0x08013c68: 227c      ldrb     r2, [r4, #0x10]
  0x08013c6a: e38d      ldrh     r3, [r4, #0x2e]
  0x08013c6c: a4f84a00  strh.w   r0, [r4, #0x4a]
  0x08013c70: 01fb0230  mla      r0, r1, r2, r3
  0x08013c74: b4f95210  ldrsh.w  r1, [r4, #0x52]
  0x08013c78: a28a      ldrh     r2, [r4, #0x14]
  0x08013c7a: 2086      strh     r0, [r4, #0x30]
  0x08013c7c: 5143      muls     r1, r2, r1
  0x08013c7e: e28e      ldrh     r2, [r4, #0x36]
  0x08013c80: 00eb9130  add.w    r0, r0, r1, lsr #14
  0x08013c84: a4f85000  strh.w   r0, [r4, #0x50]
  0x08013c88: 1ab1      cbz      r2, #0x8013c92
  0x08013c8a: 0120      movs     r0, #1
  0x08013c8c: 84f85600  strb.w   r0, [r4, #0x56]
  0x08013c90: 02e0      b        #0x8013c98
  0x08013c92: b4f85400  ldrh.w   r0, [r4, #0x54]
  0x08013c96: 48b3      cbz      r0, #0x8013cec
  0x08013c98: 6088      ldrh     r0, [r4, #2]
  0x08013c9a: 6ff31f30  bfc      r0, #0xc, #0x14
  0x08013c9e: e084      strh     r0, [r4, #0x26]
  0x08013ca0: 04f010fb  bl       #0x80182c4 ; hal_sub_080182c4
  0x08013ca4: e07f      ldrb     r0, [r4, #0x1f]
  0x08013ca6: 0128      cmp      r0, #1
  0x08013ca8: 02bf      ittt     eq
  0x08013caa: 2078      ldrbeq   r0, [r4]
  0x08013cac: 94f85610  ldrbeq.w r1, [r4, #0x56]
  0x08013cb0: 50ea0100  orrseq.w r0, r0, r1
  0x08013cb4: 2cd1      bne      #0x8013d10
  0x08013cb6: e08c      ldrh     r0, [r4, #0x26]
  0x08013cb8: 618d      ldrh     r1, [r4, #0x2a]
  0x08013cba: 401a      subs     r0, r0, r1
  0x08013cbc: e17d      ldrb     r1, [r4, #0x17]
  0x08013cbe: 6ff31f30  bfc      r0, #0xc, #0x14
  0x08013cc2: 0129      cmp      r1, #1
  0x08013cc4: a4f84800  strh.w   r0, [r4, #0x48]
  0x08013cc8: 22d1      bne      #0x8013d10
  0x08013cca: 218b      ldrh     r1, [r4, #0x18]
  0x08013ccc: 8842      cmp      r0, r1
  0x08013cce: 1fd9      bls      #0x8013d10
  0x08013cd0: 618b      ldrh     r1, [r4, #0x1a]
  0x08013cd2: 8842      cmp      r0, r1
  0x08013cd4: 1cd2      bhs      #0x8013d10
  0x08013cd6: b4f84e00  ldrh.w   r0, [r4, #0x4e]
  0x08013cda: 0528      cmp      r0, #5
  0x08013cdc: 08d3      blo      #0x8013cf0
  0x08013cde: a17d      ldrb     r1, [r4, #0x16]
  0x08013ce0: 0520      movs     r0, #5
  0x08013ce2: a4f84e00  strh.w   r0, [r4, #0x4e]
  0x08013ce6: 84f85910  strb.w   r1, [r4, #0x59]
  0x08013cea: 04e0      b        #0x8013cf6
  0x08013cec: 0020      movs     r0, #0
  0x08013cee: cde7      b        #0x8013c8c
  0x08013cf0: 0130      adds     r0, #1
  0x08013cf2: a4f84e00  strh.w   r0, [r4, #0x4e]
  0x08013cf6: d7f8b802  ldr.w    r0, [r7, #0x2b8]
  0x08013cfa: 4ff6ff72  movw     r2, #0xffff
  0x08013cfe: 0188      ldrh     r1, [r0]
  0x08013d00: 9142      cmp      r1, r2
  0x08013d02: 1cbf      itt      ne
  0x08013d04: 0131      addne    r1, #1
  0x08013d06: 0180      strhne   r1, [r0]
  0x08013d08: 0020      movs     r0, #0
  0x08013d0a: 2084      strh     r0, [r4, #0x20]
  0x08013d0c: 0a20      movs     r0, #0xa
  0x08013d0e: a077      strb     r0, [r4, #0x1e]
  0x08013d10: b4f85410  ldrh.w   r1, [r4, #0x54]
  0x08013d14: e08e      ldrh     r0, [r4, #0x36]
  0x08013d16: a7f8d012  strh.w   r1, [r7, #0x2d0]
  0x08013d1a: b4f85010  ldrh.w   r1, [r4, #0x50]
  0x08013d1e: a7f8d202  strh.w   r0, [r7, #0x2d2]
  0x08013d22: b4f85200  ldrh.w   r0, [r4, #0x52]
  0x08013d26: a7f8ce12  strh.w   r1, [r7, #0x2ce]
  0x08013d2a: 94f85610  ldrb.w   r1, [r4, #0x56]
  0x08013d2e: 94f85820  ldrb.w   r2, [r4, #0x58]
  0x08013d32: 94f85930  ldrb.w   r3, [r4, #0x59]
  0x08013d36: a7f8d402  strh.w   r0, [r7, #0x2d4]
  0x08013d3a: 207f      ldrb     r0, [r4, #0x1c]
  0x08013d3c: 87f8e812  strb.w   r1, [r7, #0x2e8]
  0x08013d40: 42ea0301  orr.w    r1, r2, r3
  0x08013d44: 0843      orrs     r0, r1
  0x08013d46: 18bf      it       ne
  0x08013d48: 0120      movne    r0, #1
  0x08013d4a: 87f8e902  strb.w   r0, [r7, #0x2e9]
  0x08013d4e: bde8f081  pop.w    {r4, r5, r6, r7, r8, pc}

; ===========================================================================
; Function: foc_isr_task_0801425c @ 0x0801425C (size=126 bytes, subsystem=foc_motor)
; Note:     Called directly from TIM1_CC_IRQHandler (FOC loop)
; Callers:  TIM1_CC_IRQHandler
foc_isr_task_0801425c:
  0x0801425c: 80b5      push     {r7, lr}
  0x0801425e: 44f28400  movw     r0, #0x4084
  0x08014262: 40f6ec1c  movw     ip, #0x9ec
  0x08014266: c2f20000  movt     r0, #0x2000 ; =0x20004084 (g_bss_20004084)
  0x0801426a: c2f2000c  movt     ip, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x0801426e: b0f8d114  ldrh.w   r1, [r0, #0x4d1]
  0x08014272: 9cf83430  ldrb.w   r3, [ip, #0x34]
  0x08014276: 43f20c6e  movw     lr, #0x360c
  0x0801427a: c2f2000e  movt     lr, #0x2000 ; =0x2000360C (g_bss_2000360c)
  0x0801427e: 0129      cmp      r1, #1
  0x08014280: 8ef80030  strb.w   r3, [lr]
  0x08014284: 0ad1      bne      #0x801429c
  0x08014286: 591e      subs     r1, r3, #1
  0x08014288: 0529      cmp      r1, #5
  0x0801428a: 14d8      bhi      #0x80142b6
  0x0801428c: 0522      movs     r2, #5
  0x0801428e: dfe801f0  tbb      [pc, r1]
  0x08014292: 1013      .hword   0x1013 ; switch_tbl
  0x08014294: 0e03      .hword   0x0E03 ; switch_tbl
  0x08014296: 0303      .hword   0x0303 ; switch_tbl
  0x08014298: 1a46      mov      r2, r3
  0x0801429a: 0de0      b        #0x80142b8
  0x0801429c: 591e      subs     r1, r3, #1
  0x0801429e: 0529      cmp      r1, #5
  0x080142a0: 09d8      bhi      #0x80142b6
  0x080142a2: 0522      movs     r2, #5
  0x080142a4: dfe801f0  tbb      [pc, r1]
  0x080142a8: 0308      .hword   0x0308 ; switch_tbl
  0x080142aa: 0503      .hword   0x0503 ; switch_tbl
  0x080142ac: 0508      .hword   0x0508 ; switch_tbl
  0x080142ae: 0622      movs     r2, #6
  0x080142b0: 02e0      b        #0x80142b8
  0x080142b2: 0322      movs     r2, #3
  0x080142b4: 00e0      b        #0x80142b8
  0x080142b6: 0022      movs     r2, #0
  0x080142b8: bcf83210  ldrh.w   r1, [ip, #0x32]
  0x080142bc: 43f20970  movw     r0, #0x3709
  0x080142c0: 8142      cmp      r1, r0
  0x080142c2: 8ef80120  strb.w   r2, [lr, #1]
  0x080142c6: 05d8      bhi      #0x80142d4
  0x080142c8: 43f26660  movw     r0, #0x3666
  0x080142cc: 8142      cmp      r1, r0
  0x080142ce: 88bf      it       hi
  0x080142d0: 80bd      pophi    {r7, pc}
  0x080142d2: 0722      movs     r2, #7
  0x080142d4: 8ef80220  strb.w   r2, [lr, #2]
  0x080142d8: 80bd      pop      {r7, pc}

; ===========================================================================
; Function: foc_sub_08014478 @ 0x08014478 (size=198 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (ADC1)
; Callers:  system_app_init
; Callees:  sub_080113b6, hal_sub_080113cc, sub_080114e2, adc_sub_0801152e, rcc_ahb_clock_cmd
; Periphs:  ADC1->DR
foc_sub_08014478:
  0x08014478: 2de9f04f  push.w   {r4, r5, r6, r7, r8, sb, sl, fp, lr}
  0x0801447c: 8bb0      sub      sp, #0x2c
  0x0801447e: 0320      movs     r0, #3
  0x08014480: 0121      movs     r1, #1
  0x08014482: 06f0e5fa  bl       #0x801aa50 ; rcc_ahb_clock_cmd
  0x08014486: 0825      movs     r5, #8
  0x08014488: c4f20205  movt     r5, #0x4002
  0x0801448c: 2846      mov      r0, r5
  0x0801448e: fcf79dff  bl       #0x80113cc ; hal_sub_080113cc
  0x08014492: 6c46      mov      r4, sp
  0x08014494: 2046      mov      r0, r4
  0x08014496: fdf74af8  bl       #0x801152e ; adc_sub_0801152e
  0x0801449a: 40f20000  movw     r0, #0
  0x0801449e: 42f24c49  movw     sb, #0x244c
  0x080144a2: c2f20000  movt     r0, #0x2000 ; =0x20000000 (g_data_20000000)
  0x080144a6: c4f20109  movt     sb, #0x4001 ; =0x4001244C (ADC1->DR)
  0x080144aa: 0190      str      r0, [sp, #4]
  0x080144ac: 0026      movs     r6, #0
  0x080144ae: 4ff0040a  mov.w    sl, #4
  0x080144b2: 4ff40070  mov.w    r0, #0x200
  0x080144b6: cdf80090  str.w    sb, [sp]
  0x080144ba: 0296      str      r6, [sp, #8]
  0x080144bc: cde903a6  strd     sl, r6, [sp, #0xc]
  0x080144c0: 0690      str      r0, [sp, #0x18]
  0x080144c2: 4ff40060  mov.w    r0, #0x800
  0x080144c6: 4ff0800b  mov.w    fp, #0x80
  0x080144ca: 0790      str      r0, [sp, #0x1c]
  0x080144cc: 2027      movs     r7, #0x20
  0x080144ce: 4ff48058  mov.w    r8, #0x1000
  0x080144d2: 2846      mov      r0, r5
  0x080144d4: 2146      mov      r1, r4
  0x080144d6: cdf814b0  str.w    fp, [sp, #0x14]
  0x080144da: 0897      str      r7, [sp, #0x20]
  0x080144dc: cde90986  strd     r8, r6, [sp, #0x24]
  0x080144e0: fcf7ffff  bl       #0x80114e2 ; sub_080114e2
  0x080144e4: 2846      mov      r0, r5
  0x080144e6: 0121      movs     r1, #1
  0x080144e8: fcf765ff  bl       #0x80113b6 ; sub_080113b6
  0x080144ec: 05f58a65  add.w    r5, r5, #0x450
  0x080144f0: 2846      mov      r0, r5
  0x080144f2: fcf76bff  bl       #0x80113cc ; hal_sub_080113cc
  0x080144f6: 2046      mov      r0, r4
  0x080144f8: fdf719f8  bl       #0x801152e ; adc_sub_0801152e
  0x080144fc: 09f5c050  add.w    r0, sb, #0x1800
  0x08014500: 0090      str      r0, [sp]
  0x08014502: 40f20000  movw     r0, #0
  0x08014506: c2f20000  movt     r0, #0x2000 ; =0x20000000 (g_data_20000000)
  0x0801450a: 1030      adds     r0, #0x10
  0x0801450c: 01a9      add      r1, sp, #4
  0x0801450e: 81e84104  stm.w    r1, {r0, r6, sl}
  0x08014512: 4ff48070  mov.w    r0, #0x100
  0x08014516: cde9046b  strd     r6, fp, [sp, #0x10]
  0x0801451a: 0690      str      r0, [sp, #0x18]
  0x0801451c: 4ff48060  mov.w    r0, #0x400
  0x08014520: 07a9      add      r1, sp, #0x1c
  0x08014522: 81e88101  stm.w    r1, {r0, r7, r8}
  0x08014526: 2846      mov      r0, r5
  0x08014528: 2146      mov      r1, r4
  0x0801452a: 0a96      str      r6, [sp, #0x28]
  0x0801452c: fcf7d9ff  bl       #0x80114e2 ; sub_080114e2
  0x08014530: 2846      mov      r0, r5
  0x08014532: 0121      movs     r1, #1
  0x08014534: fcf73fff  bl       #0x80113b6 ; sub_080113b6
  0x08014538: 0bb0      add      sp, #0x2c
  0x0801453a: bde8f08f  pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}

; ===========================================================================
; Function: foc_sub_0801462a @ 0x0801462A (size=122 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM1)
; Callers:  TIM1_CC_IRQHandler
; Callees:  0x08014684, sub_0801b764
; Periphs:  TIM1->CR1
foc_sub_0801462a:
  0x0801462a: b0b5      push     {r4, r5, r7, lr}
  0x0801462c: 40f20000  movw     r0, #0
  0x08014630: c2f20000  movt     r0, #0x2000 ; =0x20000000 (g_data_20000000)
  0x08014634: c18b      ldrh     r1, [r0, #0x1e]
  0x08014636: 43f28830  movw     r0, #0x3388
  0x0801463a: c2f20000  movt     r0, #0x2000 ; =0x20003388 (g_bss_20003388)
  0x0801463e: 8288      ldrh     r2, [r0, #4]
  0x08014640: 40f6ec14  movw     r4, #0x9ec
  0x08014644: 5143      muls     r1, r2, r1
  0x08014646: 0a0b      lsrs     r2, r1, #0xc
  0x08014648: c2f20004  movt     r4, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x0801464c: 0280      strh     r2, [r0]
  0x0801464e: a4f80c23  strh.w   r2, [r4, #0x30c]
  0x08014652: c1f30f31  ubfx     r1, r1, #0xc, #0x10
  0x08014656: c288      ldrh     r2, [r0, #6]
  0x08014658: 9142      cmp      r1, r2
  0x0801465a: 02d2      bhs      #0x8014662
  0x0801465c: 0289      ldrh     r2, [r0, #8]
  0x0801465e: 9142      cmp      r1, r2
  0x08014660: 09d8      bhi      #0x8014676
  0x08014662: 8178      ldrb     r1, [r0, #2]
  0x08014664: 0129      cmp      r1, #1
  0x08014666: 06d1      bne      #0x8014676
  0x08014668: 817a      ldrb     r1, [r0, #0xa]
  0x0801466a: b4f8ca22  ldrh.w   r2, [r4, #0x2ca]
  0x0801466e: 8a42      cmp      r2, r1
  0x08014670: 08d9      bls      #0x8014684
  0x08014672: 0131      adds     r1, #1
  0x08014674: 00e0      b        #0x8014678
  0x08014676: 0021      movs     r1, #0
  0x08014678: 827b      ldrb     r2, [r0, #0xe]
  0x0801467a: 8172      strb     r1, [r0, #0xa]
  0x0801467c: 012a      cmp      r2, #1
  0x0801467e: 18bf      it       ne
  0x08014680: b0bd      popne    {r4, r5, r7, pc}
  0x08014682: 01e0      b        #0x8014688
  0x08014684: 0121      movs     r1, #1
  0x08014686: 8173      strb     r1, [r0, #0xe]
  0x08014688: 0120      movs     r0, #1
  0x0801468a: 84f80303  strb.w   r0, [r4, #0x303]
  0x0801468e: 42f60040  movw     r0, #0x2c00
  0x08014692: c4f20100  movt     r0, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x08014696: 0021      movs     r1, #0
  0x08014698: 0025      movs     r5, #0
  0x0801469a: 07f063f8  bl       #0x801b764 ; sub_0801b764
  0x0801469e: 84f83650  strb.w   r5, [r4, #0x36]
  0x080146a2: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: foc_isr_task_080162b8 @ 0x080162B8 (size=400 bytes, subsystem=foc_motor)
; Note:     Called directly from TIM1_CC_IRQHandler (FOC loop)
; Callers:  TIM1_CC_IRQHandler
; Callees:  0x0801640A
foc_isr_task_080162b8:
  0x080162b8: b0b5      push     {r4, r5, r7, lr}
  0x080162ba: 43f20c60  movw     r0, #0x360c
  0x080162be: 40f6ec1c  movw     ip, #0x9ec
  0x080162c2: c2f20000  movt     r0, #0x2000 ; =0x2000360C (g_bss_2000360c)
  0x080162c6: c2f2000c  movt     ip, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x080162ca: 8078      ldrb     r0, [r0, #2]
  0x080162cc: 9cf83610  ldrb.w   r1, [ip, #0x36]
  0x080162d0: 01fb00f2  mul      r2, r1, r0
  0x080162d4: d0b2      uxtb     r0, r2
  0x080162d6: 40f20001  movw     r1, #0
  0x080162da: 0338      subs     r0, #3
  0x080162dc: c2f20001  movt     r1, #0x2000 ; =0x20000000 (g_data_20000000)
  0x080162e0: 0428      cmp      r0, #4
  0x080162e2: 81f80821  strb.w   r2, [r1, #0x108]
  0x080162e6: 1dd8      bhi      #0x8016324
  0x080162e8: dfe800f0  tbb      [pc, r0]
  0x080162ec: 1c03      .hword   0x1C03 ; switch_tbl
  0x080162ee: 3e25      .hword   0x3E25 ; switch_tbl
  0x080162f0: 0053      .hword   0x0053 ; switch_tbl
  0x080162f2: 888b      ldrh     r0, [r1, #0x1c]
  0x080162f4: b1f9da30  ldrsh.w  r3, [r1, #0xda]
  0x080162f8: b1f97220  ldrsh.w  r2, [r1, #0x72]
  0x080162fc: 181a      subs     r0, r3, r0
  0x080162fe: 5043      muls     r0, r2, r0
  0x08016300: b1f9dc40  ldrsh.w  r4, [r1, #0xdc]
  0x08016304: 4fea902e  lsr.w    lr, r0, #0xa
  0x08016308: 088c      ldrh     r0, [r1, #0x20]
  0x0801630a: a1f84ce1  strh.w   lr, [r1, #0x14c]
  0x0801630e: 201a      subs     r0, r4, r0
  0x08016310: 4243      muls     r2, r0, r2
  0x08016312: 900a      lsrs     r0, r2, #0xa
  0x08016314: 0eeb9222  add.w    r2, lr, r2, lsr #10
  0x08016318: 5242      rsbs     r2, r2, #0
  0x0801631a: a1f85001  strh.w   r0, [r1, #0x150]
  0x0801631e: a1f84621  strh.w   r2, [r1, #0x146]
  0x08016322: 51e0      b        #0x80163c8
  0x08016324: 0020      movs     r0, #0
  0x08016326: 4ff0000e  mov.w    lr, #0
  0x0801632a: 0022      movs     r2, #0
  0x0801632c: a1f84601  strh.w   r0, [r1, #0x146]
  0x08016330: a1f84c01  strh.w   r0, [r1, #0x14c]
  0x08016334: 46e0      b        #0x80163c4
  0x08016336: 088b      ldrh     r0, [r1, #0x18]
  0x08016338: b1f9d820  ldrsh.w  r2, [r1, #0xd8]
  0x0801633c: b1f97230  ldrsh.w  r3, [r1, #0x72]
  0x08016340: 101a      subs     r0, r2, r0
  0x08016342: 5843      muls     r0, r3, r0
  0x08016344: b1f9dc40  ldrsh.w  r4, [r1, #0xdc]
  0x08016348: 820a      lsrs     r2, r0, #0xa
  0x0801634a: 088c      ldrh     r0, [r1, #0x20]
  0x0801634c: a1f84621  strh.w   r2, [r1, #0x146]
  0x08016350: 201a      subs     r0, r4, r0
  0x08016352: 4343      muls     r3, r0, r3
  0x08016354: 980a      lsrs     r0, r3, #0xa
  0x08016356: 02eb9323  add.w    r3, r2, r3, lsr #10
  0x0801635a: c3f1000e  rsb.w    lr, r3, #0
  0x0801635e: a1f85001  strh.w   r0, [r1, #0x150]
  0x08016362: a1f84ce1  strh.w   lr, [r1, #0x14c]
  0x08016366: 2fe0      b        #0x80163c8
  0x08016368: 088b      ldrh     r0, [r1, #0x18]
  0x0801636a: b1f9d820  ldrsh.w  r2, [r1, #0xd8]
  0x0801636e: b1f97230  ldrsh.w  r3, [r1, #0x72]
  0x08016372: 101a      subs     r0, r2, r0
  0x08016374: 5843      muls     r0, r3, r0
  0x08016376: b1f9da40  ldrsh.w  r4, [r1, #0xda]
  0x0801637a: 820a      lsrs     r2, r0, #0xa
  0x0801637c: 888b      ldrh     r0, [r1, #0x1c]
  0x0801637e: a1f84621  strh.w   r2, [r1, #0x146]
  0x08016382: 201a      subs     r0, r4, r0
  0x08016384: 5843      muls     r0, r3, r0
  0x08016386: 4fea902e  lsr.w    lr, r0, #0xa
  0x0801638a: 02eb9020  add.w    r0, r2, r0, lsr #10
  0x0801638e: 4042      rsbs     r0, r0, #0
  0x08016390: 16e0      b        #0x80163c0
  0x08016392: 088b      ldrh     r0, [r1, #0x18]
  0x08016394: b1f9d820  ldrsh.w  r2, [r1, #0xd8]
  0x08016398: b1f97230  ldrsh.w  r3, [r1, #0x72]
  0x0801639c: 101a      subs     r0, r2, r0
  0x0801639e: 5843      muls     r0, r3, r0
  0x080163a0: b1f9da40  ldrsh.w  r4, [r1, #0xda]
  0x080163a4: 820a      lsrs     r2, r0, #0xa
  0x080163a6: 888b      ldrh     r0, [r1, #0x1c]
  0x080163a8: b1f9dc50  ldrsh.w  r5, [r1, #0xdc]
  0x080163ac: 201a      subs     r0, r4, r0
  0x080163ae: 5843      muls     r0, r3, r0
  0x080163b0: 4fea902e  lsr.w    lr, r0, #0xa
  0x080163b4: 088c      ldrh     r0, [r1, #0x20]
  0x080163b6: a1f84621  strh.w   r2, [r1, #0x146]
  0x080163ba: 281a      subs     r0, r5, r0
  0x080163bc: 5843      muls     r0, r3, r0
  0x080163be: 800a      lsrs     r0, r0, #0xa
  0x080163c0: a1f84ce1  strh.w   lr, [r1, #0x14c]
  0x080163c4: a1f85001  strh.w   r0, [r1, #0x150]
  0x080163c8: 91f85230  ldrb.w   r3, [r1, #0x52]
  0x080163cc: b3b1      cbz      r3, #0x80163fc
  0x080163ce: 9cf8fe32  ldrb.w   r3, [ip, #0x2fe]
  0x080163d2: 012b      cmp      r3, #1
  0x080163d4: 12d0      beq      #0x80163fc
  0x080163d6: b1f95830  ldrsh.w  r3, [r1, #0x58]
  0x080163da: b1f93c41  ldrsh.w  r4, [r1, #0x13c]
  0x080163de: 9c42      cmp      r4, r3
  0x080163e0: 13dd      ble      #0x801640a
  0x080163e2: b1f95a50  ldrsh.w  r5, [r1, #0x5a]
  0x080163e6: ac42      cmp      r4, r5
  0x080163e8: 12da      bge      #0x8016410
  0x080163ea: b1f95e50  ldrsh.w  r5, [r1, #0x5e]
  0x080163ee: e31a      subs     r3, r4, r3
  0x080163f0: 6b43      muls     r3, r5, r3
  0x080163f2: 4ff48054  mov.w    r4, #0x1000
  0x080163f6: 04eb1333  add.w    r3, r4, r3, lsr #12
  0x080163fa: 0be0      b        #0x8016414
  0x080163fc: b1f95430  ldrsh.w  r3, [r1, #0x54]
  0x08016400: b1f95640  ldrsh.w  r4, [r1, #0x56]
  0x08016404: 2344      add      r3, r4
  0x08016406: 5b08      lsrs     r3, r3, #1
  0x08016408: 04e0      b        #0x8016414
  0x0801640a: b1f85430  ldrh.w   r3, [r1, #0x54]
  0x0801640e: 01e0      b        #0x8016414
  0x08016410: b1f85630  ldrh.w   r3, [r1, #0x56]
  0x08016414: a1f80a31  strh.w   r3, [r1, #0x10a]
  0x08016418: 1bb2      sxth     r3, r3
  0x0801641a: 12b2      sxth     r2, r2
  0x0801641c: 0ffa8ef5  sxth.w   r5, lr
  0x08016420: 00b2      sxth     r0, r0
  0x08016422: 5a43      muls     r2, r3, r2
  0x08016424: 5d43      muls     r5, r3, r5
  0x08016426: 5843      muls     r0, r3, r0
  0x08016428: 120b      lsrs     r2, r2, #0xc
  0x0801642a: 2d0b      lsrs     r5, r5, #0xc
  0x0801642c: 000b      lsrs     r0, r0, #0xc
  0x0801642e: a1f84821  strh.w   r2, [r1, #0x148]
  0x08016432: a1f84e51  strh.w   r5, [r1, #0x14e]
  0x08016436: a1f85201  strh.w   r0, [r1, #0x152]
  0x0801643a: acf81223  strh.w   r2, [ip, #0x312]
  0x0801643e: acf81453  strh.w   r5, [ip, #0x314]
  0x08016442: acf81603  strh.w   r0, [ip, #0x316]
  0x08016446: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: foc_isr_task_080164c6 @ 0x080164C6 (size=166 bytes, subsystem=foc_motor)
; Note:     Called directly from TIM1_CC_IRQHandler (FOC loop)
; Callers:  TIM1_CC_IRQHandler
; Callees:  sub_080131aa, 0x08016542
foc_isr_task_080164c6:
  0x080164c6: b0b5      push     {r4, r5, r7, lr}
  0x080164c8: 43f21064  movw     r4, #0x3610
  0x080164cc: c2f20004  movt     r4, #0x2000 ; =0x20003610 (g_bss_20003610)
  0x080164d0: 40f6ec15  movw     r5, #0x9ec
  0x080164d4: e07e      ldrb     r0, [r4, #0x1b]
  0x080164d6: c2f20005  movt     r5, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x080164da: 05f5e471  add.w    r1, r5, #0x1c8
  0x080164de: 0028      cmp      r0, #0
  0x080164e0: 08bf      it       eq
  0x080164e2: 05f5d471  addeq.w  r1, r5, #0x1a8
  0x080164e6: 0868      ldr      r0, [r1]
  0x080164e8: 05f5e671  add.w    r1, r5, #0x1cc
  0x080164ec: 08bf      it       eq
  0x080164ee: 05f5d671  addeq.w  r1, r5, #0x1ac
  0x080164f2: 0988      ldrh     r1, [r1]
  0x080164f4: fcf759fe  bl       #0x80131aa ; sub_080131aa
  0x080164f8: a070      strb     r0, [r4, #2]
  0x080164fa: 88b1      cbz      r0, #0x8016520
  0x080164fc: 94f86e00  ldrb.w   r0, [r4, #0x6e]
  0x08016500: b5f8ca12  ldrh.w   r1, [r5, #0x2ca]
  0x08016504: 0130      adds     r0, #1
  0x08016506: c2b2      uxtb     r2, r0
  0x08016508: b2eb510f  cmp.w    r2, r1, lsr #1
  0x0801650c: 84f86e00  strb.w   r0, [r4, #0x6e]
  0x08016510: 17d9      bls      #0x8016542
  0x08016512: 0120      movs     r0, #1
  0x08016514: 0021      movs     r1, #0
  0x08016516: 84f87000  strb.w   r0, [r4, #0x70]
  0x0801651a: a4f86e10  strh.w   r1, [r4, #0x6e]
  0x0801651e: 12e0      b        #0x8016546
  0x08016520: 94f86f00  ldrb.w   r0, [r4, #0x6f]
  0x08016524: b5f8ca12  ldrh.w   r1, [r5, #0x2ca]
  0x08016528: 0130      adds     r0, #1
  0x0801652a: c2b2      uxtb     r2, r0
  0x0801652c: b2eb510f  cmp.w    r2, r1, lsr #1
  0x08016530: 84f86f00  strb.w   r0, [r4, #0x6f]
  0x08016534: 05d9      bls      #0x8016542
  0x08016536: 0020      movs     r0, #0
  0x08016538: 84f87000  strb.w   r0, [r4, #0x70]
  0x0801653c: a4f86e00  strh.w   r0, [r4, #0x6e]
  0x08016540: 01e0      b        #0x8016546
  0x08016542: 94f87000  ldrb.w   r0, [r4, #0x70]
  0x08016546: 94f87110  ldrb.w   r1, [r4, #0x71]
  0x0801654a: 8142      cmp      r1, r0
  0x0801654c: 0ad0      beq      #0x8016564
  0x0801654e: 94f87310  ldrb.w   r1, [r4, #0x73]
  0x08016552: 20b9      cbnz     r0, #0x801655e
  0x08016554: b1fa81f1  clz      r1, r1
  0x08016558: 4909      lsrs     r1, r1, #5
  0x0801655a: 84f87310  strb.w   r1, [r4, #0x73]
  0x0801655e: 4140      eors     r1, r0
  0x08016560: 84f87210  strb.w   r1, [r4, #0x72]
  0x08016564: 84f87100  strb.w   r0, [r4, #0x71]
  0x08016568: b0bd      pop      {r4, r5, r7, pc}
  0x0801656a: 0000      movs     r0, r0

; ===========================================================================
; Function: foc_sub_0801656c @ 0x0801656C (size=160 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (ADC1)
; Callers:  TIM1_CC_IRQHandler
; Callees:  sub_0800ac46, sub_0800acf4, sub_0800acfe, 0x08016580
; Periphs:  ADC1->SR
foc_sub_0801656c:
  0x0801656c: b0b5      push     {r4, r5, r7, lr}
  0x0801656e: 42f20044  movw     r4, #0x2400
  0x08016572: 40f20005  movw     r5, #0
  0x08016576: c4f20104  movt     r4, #0x4001 ; =0x40012400 (ADC1->SR)
  0x0801657a: c2f20005  movt     r5, #0x2000 ; =0x20000000 (g_data_20000000)
  0x0801657e: 00bf      nop      
  0x08016580: 2046      mov      r0, r4
  0x08016582: 0421      movs     r1, #4
  0x08016584: f4f7b6fb  bl       #0x800acf4 ; sub_0800acf4
  0x08016588: 0128      cmp      r0, #1
  0x0801658a: 08d0      beq      #0x801659e
  0x0801658c: 95f80c01  ldrb.w   r0, [r5, #0x10c]
  0x08016590: 0130      adds     r0, #1
  0x08016592: c1b2      uxtb     r1, r0
  0x08016594: 0b29      cmp      r1, #0xb
  0x08016596: 85f80c01  strb.w   r0, [r5, #0x10c]
  0x0801659a: f1d3      blo      #0x8016580
  0x0801659c: 03e0      b        #0x80165a6
  0x0801659e: 2046      mov      r0, r4
  0x080165a0: 0421      movs     r1, #4
  0x080165a2: f4f750fb  bl       #0x800ac46 ; sub_0800ac46
  0x080165a6: d5f89400  ldr.w    r0, [r5, #0x94]
  0x080165aa: 95f89810  ldrb.w   r1, [r5, #0x98]
  0x080165ae: 0022      movs     r2, #0
  0x080165b0: 85f80c21  strb.w   r2, [r5, #0x10c]
  0x080165b4: f4f7a3fb  bl       #0x800acfe ; sub_0800acfe
  0x080165b8: d5f89c20  ldr.w    r2, [r5, #0x9c]
  0x080165bc: 95f8a010  ldrb.w   r1, [r5, #0xa0]
  0x080165c0: 2883      strh     r0, [r5, #0x18]
  0x080165c2: 1046      mov      r0, r2
  0x080165c4: f4f79bfb  bl       #0x800acfe ; sub_0800acfe
  0x080165c8: d5f8a420  ldr.w    r2, [r5, #0xa4]
  0x080165cc: 95f8a810  ldrb.w   r1, [r5, #0xa8]
  0x080165d0: a883      strh     r0, [r5, #0x1c]
  0x080165d2: 1046      mov      r0, r2
  0x080165d4: f4f793fb  bl       #0x800acfe ; sub_0800acfe
  0x080165d8: d5f8ac20  ldr.w    r2, [r5, #0xac]
  0x080165dc: 95f8b010  ldrb.w   r1, [r5, #0xb0]
  0x080165e0: 2884      strh     r0, [r5, #0x20]
  0x080165e2: 1046      mov      r0, r2
  0x080165e4: f4f78bfb  bl       #0x800acfe ; sub_0800acfe
  0x080165e8: d5f8b420  ldr.w    r2, [r5, #0xb4]
  0x080165ec: 95f8b810  ldrb.w   r1, [r5, #0xb8]
  0x080165f0: 6884      strh     r0, [r5, #0x22]
  0x080165f2: 1046      mov      r0, r2
  0x080165f4: f4f783fb  bl       #0x800acfe ; sub_0800acfe
  0x080165f8: d5f8bc20  ldr.w    r2, [r5, #0xbc]
  0x080165fc: 95f8c010  ldrb.w   r1, [r5, #0xc0]
  0x08016600: e883      strh     r0, [r5, #0x1e]
  0x08016602: 1046      mov      r0, r2
  0x08016604: f4f77bfb  bl       #0x800acfe ; sub_0800acfe
  0x08016608: 6883      strh     r0, [r5, #0x1a]
  0x0801660a: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: foc_isr_task_08016688 @ 0x08016688 (size=128 bytes, subsystem=foc_motor)
; Note:     Called directly from TIM1_CC_IRQHandler (FOC loop)
; Callers:  TIM1_CC_IRQHandler
; Callees:  sub_0801a74a
foc_isr_task_08016688:
  0x08016688: b0b5      push     {r4, r5, r7, lr}
  0x0801668a: 40f20004  movw     r4, #0
  0x0801668e: c2f20004  movt     r4, #0x2000 ; =0x20000000 (g_data_20000000)
  0x08016692: 608c      ldrh     r0, [r4, #0x22]
  0x08016694: b4f87410  ldrh.w   r1, [r4, #0x74]
  0x08016698: 4843      muls     r0, r1, r0
  0x0801669a: 40f6c451  movw     r1, #0xdc4
  0x0801669e: c2f20001  movt     r1, #0x2000 ; =0x20000DC4 (g_data_20000dc4)
  0x080166a2: c0f30f30  ubfx     r0, r0, #0xc, #0x10
  0x080166a6: 4988      ldrh     r1, [r1, #2]
  0x080166a8: 4843      muls     r0, r1, r0
  0x080166aa: 010b      lsrs     r1, r0, #0xc
  0x080166ac: 2046      mov      r0, r4
  0x080166ae: 20f8e81f  strh     r1, [r0, #0xe8]!
  0x080166b2: a4f84a11  strh.w   r1, [r4, #0x14a]
  0x080166b6: 04f048f8  bl       #0x801a74a ; sub_0801a74a
  0x080166ba: 40f6ec15  movw     r5, #0x9ec
  0x080166be: c2f20005  movt     r5, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x080166c2: b4f8f400  ldrh.w   r0, [r4, #0xf4]
  0x080166c6: d5f89812  ldr.w    r1, [r5, #0x298]
  0x080166ca: a5f80603  strh.w   r0, [r5, #0x306]
  0x080166ce: 0880      strh     r0, [r1]
  0x080166d0: b4f91a00  ldrsh.w  r0, [r4, #0x1a]
  0x080166d4: b4f8e410  ldrh.w   r1, [r4, #0xe4]
  0x080166d8: b4f87820  ldrh.w   r2, [r4, #0x78]
  0x080166dc: 401a      subs     r0, r0, r1
  0x080166de: 5043      muls     r0, r2, r0
  0x080166e0: 800a      lsrs     r0, r0, #0xa
  0x080166e2: 236c      ldr      r3, [r4, #0x40]
  0x080166e4: a4f85401  strh.w   r0, [r4, #0x154]
  0x080166e8: b3f90000  ldrsh.w  r0, [r3]
  0x080166ec: 401a      subs     r0, r0, r1
  0x080166ee: 5043      muls     r0, r2, r0
  0x080166f0: 800a      lsrs     r0, r0, #0xa
  0x080166f2: 24f8f80f  strh     r0, [r4, #0xf8]!
  0x080166f6: a4f84c00  strh.w   r0, [r4, #0x4c]
  0x080166fa: 2046      mov      r0, r4
  0x080166fc: 04f025f8  bl       #0x801a74a ; sub_0801a74a
  0x08016700: a089      ldrh     r0, [r4, #0xc]
  0x08016702: a5f80803  strh.w   r0, [r5, #0x308]
  0x08016706: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: foc_sub_0801806e @ 0x0801806E (size=340 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM1)
; Callers:  system_app_init
; Callees:  hal_sub_0801a576, hal_sub_0801aa98, sub_0801b700, sub_0801b712, sub_0801b73a, tim_clear_it_pending_bit, sub_0801b74c, sub_0801b752, sub_0801b764, spi_sub_0801b77c, sub_0801b9dc, sub_0801bb90 ...
; Periphs:  TIM1->CR1
foc_sub_0801806e:
  0x0801806e: f0b5      push     {r4, r5, r6, r7, lr}
  0x08018070: 8db0      sub      sp, #0x34
  0x08018072: 4ff40060  mov.w    r0, #0x800
  0x08018076: 0121      movs     r1, #1
  0x08018078: 0126      movs     r6, #1
  0x0801807a: 02f00dfd  bl       #0x801aa98 ; hal_sub_0801aa98
  0x0801807e: 42f60044  movw     r4, #0x2c00
  0x08018082: c4f20104  movt     r4, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x08018086: 2046      mov      r0, r4
  0x08018088: 03f078fb  bl       #0x801b77c ; spi_sub_0801b77c
  0x0801808c: 0aad      add      r5, sp, #0x28
  0x0801808e: 2846      mov      r0, r5
  0x08018090: 03f050ff  bl       #0x801bf34 ; sub_0801bf34
  0x08018094: 4ff48000  mov.w    r0, #0x400000
  0x08018098: 0a90      str      r0, [sp, #0x28]
  0x0801809a: 40f62f50  movw     r0, #0xd2f
  0x0801809e: c0f20010  movt     r0, #0x100 ; =0x01000D2F
  0x080180a2: 0b90      str      r0, [sp, #0x2c]
  0x080180a4: 2046      mov      r0, r4
  0x080180a6: 2946      mov      r1, r5
  0x080180a8: 8df83060  strb.w   r6, [sp, #0x30]
  0x080180ac: 03f0effe  bl       #0x801be8e ; foc_sub_0801be8e
  0x080180b0: 06ad      add      r5, sp, #0x18
  0x080180b2: 2846      mov      r0, r5
  0x080180b4: 03f072fe  bl       #0x801bd9c ; sub_0801bd9c
  0x080180b8: 0420      movs     r0, #4
  0x080180ba: c0f24b30  movt     r0, #0x34b
  0x080180be: 7026      movs     r6, #0x70
  0x080180c0: 0790      str      r0, [sp, #0x1c]
  0x080180c2: 4ff00070  mov.w    r0, #0x2000000
  0x080180c6: c0f20106  movt     r6, #1
  0x080180ca: 4ff40027  mov.w    r7, #0x80000
  0x080180ce: 0990      str      r0, [sp, #0x24]
  0x080180d0: 2046      mov      r0, r4
  0x080180d2: 2946      mov      r1, r5
  0x080180d4: 0696      str      r6, [sp, #0x18]
  0x080180d6: 0897      str      r7, [sp, #0x20]
  0x080180d8: 03f062fd  bl       #0x801bba0 ; sub_0801bba0
  0x080180dc: 2046      mov      r0, r4
  0x080180de: 2946      mov      r1, r5
  0x080180e0: 03f09ffd  bl       #0x801bc22 ; foc_sub_0801bc22
  0x080180e4: 2046      mov      r0, r4
  0x080180e6: 2946      mov      r1, r5
  0x080180e8: 03f0dffd  bl       #0x801bcaa ; foc_sub_0801bcaa
  0x080180ec: 2846      mov      r0, r5
  0x080180ee: 03f055fe  bl       #0x801bd9c ; sub_0801bd9c
  0x080180f2: 4ff48030  mov.w    r0, #0x10000
  0x080180f6: 0696      str      r6, [sp, #0x18]
  0x080180f8: cde90707  strd     r0, r7, [sp, #0x1c]
  0x080180fc: 0026      movs     r6, #0
  0x080180fe: 2046      mov      r0, r4
  0x08018100: 2946      mov      r1, r5
  0x08018102: 0996      str      r6, [sp, #0x24]
  0x08018104: 03f014fe  bl       #0x801bd30 ; foc_sub_0801bd30
  0x08018108: 2046      mov      r0, r4
  0x0801810a: 0121      movs     r1, #1
  0x0801810c: 03f0f8fa  bl       #0x801b700 ; sub_0801b700
  0x08018110: 2046      mov      r0, r4
  0x08018112: 0821      movs     r1, #8
  0x08018114: 03f07ffd  bl       #0x801bc16 ; sub_0801bc16
  0x08018118: 2046      mov      r0, r4
  0x0801811a: 0821      movs     r1, #8
  0x0801811c: 03f0befd  bl       #0x801bc9c ; sub_0801bc9c
  0x08018120: 2046      mov      r0, r4
  0x08018122: 0821      movs     r1, #8
  0x08018124: 03f0fefd  bl       #0x801bd24 ; sub_0801bd24
  0x08018128: 2046      mov      r0, r4
  0x0801812a: 0821      movs     r1, #8
  0x0801812c: 03f02ffe  bl       #0x801bd8e ; sub_0801bd8e
  0x08018130: 02ad      add      r5, sp, #8
  0x08018132: 2846      mov      r0, r5
  0x08018134: 03f001fb  bl       #0x801b73a ; sub_0801b73a
  0x08018138: 40f60000  movw     r0, #0x800
  0x0801813c: c0f20040  movt     r0, #0x400 ; =0x04000800
  0x08018140: 0290      str      r0, [sp, #8]
  0x08018142: 40f20010  movw     r0, #0x100
  0x08018146: c0f21b00  movt     r0, #0x1b ; =0x001B0100
  0x0801814a: cde90306  strd     r0, r6, [sp, #0xc]
  0x0801814e: 2046      mov      r0, r4
  0x08018150: 2946      mov      r1, r5
  0x08018152: adf81460  strh.w   r6, [sp, #0x14]
  0x08018156: 03f0dcfa  bl       #0x801b712 ; sub_0801b712
  0x0801815a: 2046      mov      r0, r4
  0x0801815c: 7021      movs     r1, #0x70
  0x0801815e: 03f079fe  bl       #0x801be54 ; sub_0801be54
  0x08018162: 2046      mov      r0, r4
  0x08018164: 0121      movs     r1, #1
  0x08018166: 03f0f4fa  bl       #0x801b752 ; sub_0801b752
  0x0801816a: 2046      mov      r0, r4
  0x0801816c: 0121      movs     r1, #1
  0x0801816e: 03f035fc  bl       #0x801b9dc ; sub_0801b9dc
  0x08018172: 2046      mov      r0, r4
  0x08018174: 8021      movs     r1, #0x80
  0x08018176: 03f0e9fa  bl       #0x801b74c ; sub_0801b74c
  0x0801817a: 2046      mov      r0, r4
  0x0801817c: 8021      movs     r1, #0x80
  0x0801817e: 0022      movs     r2, #0
  0x08018180: 03f006fd  bl       #0x801bb90 ; sub_0801bb90
  0x08018184: 2046      mov      r0, r4
  0x08018186: 0121      movs     r1, #1
  0x08018188: 03f0ddfa  bl       #0x801b746 ; tim_clear_it_pending_bit
  0x0801818c: 2046      mov      r0, r4
  0x0801818e: 0121      movs     r1, #1
  0x08018190: 0022      movs     r2, #0
  0x08018192: 03f0fdfc  bl       #0x801bb90 ; sub_0801bb90
  0x08018196: 2046      mov      r0, r4
  0x08018198: 1021      movs     r1, #0x10
  0x0801819a: 03f0d4fa  bl       #0x801b746 ; tim_clear_it_pending_bit
  0x0801819e: 2046      mov      r0, r4
  0x080181a0: 1021      movs     r1, #0x10
  0x080181a2: 0122      movs     r2, #1
  0x080181a4: 03f0f4fc  bl       #0x801bb90 ; sub_0801bb90
  0x080181a8: 1b20      movs     r0, #0x1b
  0x080181aa: c0f20010  movt     r0, #0x100
  0x080181ae: 0190      str      r0, [sp, #4]
  0x080181b0: 01a8      add      r0, sp, #4
  0x080181b2: 02f0e0f9  bl       #0x801a576 ; hal_sub_0801a576
  0x080181b6: 2046      mov      r0, r4
  0x080181b8: 0021      movs     r1, #0
  0x080181ba: 03f0d3fa  bl       #0x801b764 ; sub_0801b764
  0x080181be: 0db0      add      sp, #0x34
  0x080181c0: f0bd      pop      {r4, r5, r6, r7, pc}

; ===========================================================================
; Function: foc_sub_08018c98 @ 0x08018C98 (size=268 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM1)
; Callers:  TIM1_CC_IRQHandler
; Callees:  0x08018CCE, 0x08018CD6, 0x08018D14, 0x08018D1C, 0x08018D4C, sub_0801b764
; Periphs:  TIM1->CR1
foc_sub_08018c98:
  0x08018c98: b0b5      push     {r4, r5, r7, lr}
  0x08018c9a: 40f20000  movw     r0, #0
  0x08018c9e: c2f20000  movt     r0, #0x2000 ; =0x20000000 (g_data_20000000)
  0x08018ca2: b0f94421  ldrsh.w  r2, [r0, #0x144]
  0x08018ca6: b0f88c30  ldrh.w   r3, [r0, #0x8c]
  0x08018caa: 90f8c610  ldrb.w   r1, [r0, #0xc6]
  0x08018cae: 9a42      cmp      r2, r3
  0x08018cb0: 0ddd      ble      #0x8018cce
  0x08018cb2: 1429      cmp      r1, #0x14
  0x08018cb4: 0bd3      blo      #0x8018cce
  0x08018cb6: 40f6ec13  movw     r3, #0x9ec
  0x08018cba: c2f20003  movt     r3, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x08018cbe: 90f81021  ldrb.w   r2, [r0, #0x110]
  0x08018cc2: b3f8ca32  ldrh.w   r3, [r3, #0x2ca]
  0x08018cc6: 9342      cmp      r3, r2
  0x08018cc8: 05d9      bls      #0x8018cd6
  0x08018cca: 0132      adds     r2, #1
  0x08018ccc: 00e0      b        #0x8018cd0
  0x08018cce: 0022      movs     r2, #0
  0x08018cd0: 80f81021  strb.w   r2, [r0, #0x110]
  0x08018cd4: 02e0      b        #0x8018cdc
  0x08018cd6: 0122      movs     r2, #1
  0x08018cd8: 80f85621  strb.w   r2, [r0, #0x156]
  0x08018cdc: b0f98830  ldrsh.w  r3, [r0, #0x88]
  0x08018ce0: b0f94821  ldrsh.w  r2, [r0, #0x148]
  0x08018ce4: 9a42      cmp      r2, r3
  0x08018ce6: 07dc      bgt      #0x8018cf8
  0x08018ce8: b0f94e41  ldrsh.w  r4, [r0, #0x14e]
  0x08018cec: 9c42      cmp      r4, r3
  0x08018cee: 03dc      bgt      #0x8018cf8
  0x08018cf0: b0f952e1  ldrsh.w  lr, [r0, #0x152]
  0x08018cf4: 9e45      cmp      lr, r3
  0x08018cf6: 11dd      ble      #0x8018d1c
  0x08018cf8: 1429      cmp      r1, #0x14
  0x08018cfa: 27d3      blo      #0x8018d4c
  0x08018cfc: 40f6ec12  movw     r2, #0x9ec
  0x08018d00: c2f20002  movt     r2, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x08018d04: 90f81111  ldrb.w   r1, [r0, #0x111]
  0x08018d08: b2f8ca22  ldrh.w   r2, [r2, #0x2ca]
  0x08018d0c: 8a42      cmp      r2, r1
  0x08018d0e: 01d9      bls      #0x8018d14
  0x08018d10: 0131      adds     r1, #1
  0x08018d12: 1ce0      b        #0x8018d4e
  0x08018d14: 0121      movs     r1, #1
  0x08018d16: 80f85711  strb.w   r1, [r0, #0x157]
  0x08018d1a: 1ae0      b        #0x8018d52
  0x08018d1c: b0f98a50  ldrsh.w  r5, [r0, #0x8a]
  0x08018d20: 0023      movs     r3, #0
  0x08018d22: aa42      cmp      r2, r5
  0x08018d24: 4ff00002  mov.w    r2, #0
  0x08018d28: b8bf      it       lt
  0x08018d2a: 0122      movlt    r2, #1
  0x08018d2c: ac42      cmp      r4, r5
  0x08018d2e: 4ff0000c  mov.w    ip, #0
  0x08018d32: b8bf      it       lt
  0x08018d34: 0123      movlt    r3, #1
  0x08018d36: ae45      cmp      lr, r5
  0x08018d38: b8bf      it       lt
  0x08018d3a: 4ff0010c  movlt.w  ip, #1
  0x08018d3e: 1429      cmp      r1, #0x14
  0x08018d40: 04d3      blo      #0x8018d4c
  0x08018d42: 42ea0301  orr.w    r1, r2, r3
  0x08018d46: 51ea0c01  orrs.w   r1, r1, ip
  0x08018d4a: d7d1      bne      #0x8018cfc
  0x08018d4c: 0021      movs     r1, #0
  0x08018d4e: 80f81111  strb.w   r1, [r0, #0x111]
  0x08018d52: 90f88610  ldrb.w   r1, [r0, #0x86]
  0x08018d56: c9b1      cbz      r1, #0x8018d8c
  0x08018d58: 90f85611  ldrb.w   r1, [r0, #0x156]
  0x08018d5c: 0129      cmp      r1, #1
  0x08018d5e: 04d0      beq      #0x8018d6a
  0x08018d60: 90f85701  ldrb.w   r0, [r0, #0x157]
  0x08018d64: 0128      cmp      r0, #1
  0x08018d66: 18bf      it       ne
  0x08018d68: b0bd      popne    {r4, r5, r7, pc}
  0x08018d6a: 40f6ec14  movw     r4, #0x9ec
  0x08018d6e: c2f20004  movt     r4, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x08018d72: 0120      movs     r0, #1
  0x08018d74: 84f80203  strb.w   r0, [r4, #0x302]
  0x08018d78: 42f60040  movw     r0, #0x2c00
  0x08018d7c: c4f20100  movt     r0, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x08018d80: 0021      movs     r1, #0
  0x08018d82: 02f0effc  bl       #0x801b764 ; sub_0801b764
  0x08018d86: 04f13600  add.w    r0, r4, #0x36
  0x08018d8a: 08e0      b        #0x8018d9e
  0x08018d8c: 0021      movs     r1, #0
  0x08018d8e: a0f81011  strh.w   r1, [r0, #0x110]
  0x08018d92: 40f6ec10  movw     r0, #0x9ec
  0x08018d96: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x08018d9a: 00f20230  addw     r0, r0, #0x302
  0x08018d9e: 0021      movs     r1, #0
  0x08018da0: 0170      strb     r1, [r0]
  0x08018da2: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: foc_sub_08018dfa @ 0x08018DFA (size=370 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (ADC1)
; Callers:  main_state_machine_tick
; Callees:  foc_sub_08013858, foc_sub_080139a4, hal_sub_08016864, hal_sub_080169f4, sub_0801842a, hal_sub_080194dc
; Periphs:  ADC1->SR
foc_sub_08018dfa:
  0x08018dfa: b0b5      push     {r4, r5, r7, lr}
  0x08018dfc: 40f6ec14  movw     r4, #0x9ec
  0x08018e00: c2f20004  movt     r4, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x08018e04: b4f87803  ldrh.w   r0, [r4, #0x378]
  0x08018e08: 1728      cmp      r0, #0x17
  0x08018e0a: 5bd0      beq      #0x8018ec4
  0x08018e0c: 0828      cmp      r0, #8
  0x08018e0e: 40f0a980  bne.w    #0x8018f64
  0x08018e12: fdf727fd  bl       #0x8016864 ; hal_sub_08016864
  0x08018e16: 43f29450  movw     r0, #0x3594
  0x08018e1a: c2f20000  movt     r0, #0x2000 ; =0x20003594 (g_bss_20003594)
  0x08018e1e: 0221      movs     r1, #2
  0x08018e20: 8180      strh     r1, [r0, #4]
  0x08018e22: 00f05bfb  bl       #0x80194dc ; hal_sub_080194dc
  0x08018e26: 4ff08040  mov.w    r0, #0x40000000
  0x08018e2a: c4f88802  str.w    r0, [r4, #0x288]
  0x08018e2e: 43f29060  movw     r0, #0x3690
  0x08018e32: 48f67d71  movw     r1, #0x8f7d
  0x08018e36: c2f20000  movt     r0, #0x2000 ; =0x20003690 (g_bss_20003690)
  0x08018e3a: c0f60101  movt     r1, #0x801 ; =0x08018F7D
  0x08018e3e: 0160      str      r1, [r0]
  0x08018e40: faf70afd  bl       #0x8013858 ; foc_sub_08013858
  0x08018e44: 42f20041  movw     r1, #0x2400
  0x08018e48: c4f20101  movt     r1, #0x4001 ; =0x40012400 (ADC1->SR)
  0x08018e4c: 40f20000  movw     r0, #0
  0x08018e50: 01f5c052  add.w    r2, r1, #0x1800
  0x08018e54: c2f20000  movt     r0, #0x2000 ; =0x20000000 (g_data_20000000)
  0x08018e58: c0f89420  str.w    r2, [r0, #0x94]
  0x08018e5c: c0f8ac20  str.w    r2, [r0, #0xac]
  0x08018e60: 1422      movs     r2, #0x14
  0x08018e62: 1823      movs     r3, #0x18
  0x08018e64: 01f58064  add.w    r4, r1, #0x400
  0x08018e68: 00f11005  add.w    r5, r0, #0x10
  0x08018e6c: 00f12407  add.w    r7, r0, #0x24
  0x08018e70: 80f89820  strb.w   r2, [r0, #0x98]
  0x08018e74: 80f8b030  strb.w   r3, [r0, #0xb0]
  0x08018e78: c0f89c40  str.w    r4, [r0, #0x9c]
  0x08018e7c: c0f8b440  str.w    r4, [r0, #0xb4]
  0x08018e80: 80f8a020  strb.w   r2, [r0, #0xa0]
  0x08018e84: 80f8b830  strb.w   r3, [r0, #0xb8]
  0x08018e88: c0f8a410  str.w    r1, [r0, #0xa4]
  0x08018e8c: c0f8bc10  str.w    r1, [r0, #0xbc]
  0x08018e90: 80f8a820  strb.w   r2, [r0, #0xa8]
  0x08018e94: 80f8c030  strb.w   r3, [r0, #0xc0]
  0x08018e98: 811c      adds     r1, r0, #2
  0x08018e9a: 021d      adds     r2, r0, #4
  0x08018e9c: 831d      adds     r3, r0, #6
  0x08018e9e: 00f10a04  add.w    r4, r0, #0xa
  0x08018ea2: 00f1080c  add.w    ip, r0, #8
  0x08018ea6: 00f10c0e  add.w    lr, r0, #0xc
  0x08018eaa: 87e81f50  stm.w    r7, {r0, r1, r2, r3, r4, ip, lr}
  0x08018eae: 0564      str      r5, [r0, #0x40]
  0x08018eb0: 44f28400  movw     r0, #0x4084
  0x08018eb4: c2f20000  movt     r0, #0x2000 ; =0x20004084 (g_bss_20004084)
  0x08018eb8: 0021      movs     r1, #0
  0x08018eba: a0f89f15  strh.w   r1, [r0, #0x59f]
  0x08018ebe: a0f85515  strh.w   r1, [r0, #0x555]
  0x08018ec2: 4fe0      b        #0x8018f64
  0x08018ec4: fdf796fd  bl       #0x80169f4 ; hal_sub_080169f4
  0x08018ec8: 43f29450  movw     r0, #0x3594
  0x08018ecc: c2f20000  movt     r0, #0x2000 ; =0x20003594 (g_bss_20003594)
  0x08018ed0: 0221      movs     r1, #2
  0x08018ed2: 8180      strh     r1, [r0, #4]
  0x08018ed4: 00f002fb  bl       #0x80194dc ; hal_sub_080194dc
  0x08018ed8: 4ff08040  mov.w    r0, #0x40000000
  0x08018edc: c4f88802  str.w    r0, [r4, #0x288]
  0x08018ee0: 43f29060  movw     r0, #0x3690
  0x08018ee4: 48f68171  movw     r1, #0x8f81
  0x08018ee8: c2f20000  movt     r0, #0x2000 ; =0x20003690 (g_bss_20003690)
  0x08018eec: c0f60101  movt     r1, #0x801 ; =0x08018F81
  0x08018ef0: 0160      str      r1, [r0]
  0x08018ef2: faf757fd  bl       #0x80139a4 ; foc_sub_080139a4
  0x08018ef6: 42f20041  movw     r1, #0x2400
  0x08018efa: c4f20101  movt     r1, #0x4001 ; =0x40012400 (ADC1->SR)
  0x08018efe: 40f20000  movw     r0, #0
  0x08018f02: 01f5c052  add.w    r2, r1, #0x1800
  0x08018f06: c2f20000  movt     r0, #0x2000 ; =0x20000000 (g_data_20000000)
  0x08018f0a: c0f89420  str.w    r2, [r0, #0x94]
  0x08018f0e: c0f8ac20  str.w    r2, [r0, #0xac]
  0x08018f12: 1422      movs     r2, #0x14
  0x08018f14: 1823      movs     r3, #0x18
  0x08018f16: 01f58065  add.w    r5, r1, #0x400
  0x08018f1a: 00f12407  add.w    r7, r0, #0x24
  0x08018f1e: 80f89820  strb.w   r2, [r0, #0x98]
  0x08018f22: 80f8b030  strb.w   r3, [r0, #0xb0]
  0x08018f26: c0f89c50  str.w    r5, [r0, #0x9c]
  0x08018f2a: c0f8b450  str.w    r5, [r0, #0xb4]
  0x08018f2e: 80f8a020  strb.w   r2, [r0, #0xa0]
  0x08018f32: 80f8b830  strb.w   r3, [r0, #0xb8]
  0x08018f36: c0f8a410  str.w    r1, [r0, #0xa4]
  0x08018f3a: c0f8bc10  str.w    r1, [r0, #0xbc]
  0x08018f3e: 80f8a820  strb.w   r2, [r0, #0xa8]
  0x08018f42: 80f8c030  strb.w   r3, [r0, #0xc0]
  0x08018f46: 811c      adds     r1, r0, #2
  0x08018f48: 021d      adds     r2, r0, #4
  0x08018f4a: 831d      adds     r3, r0, #6
  0x08018f4c: 00f10a05  add.w    r5, r0, #0xa
  0x08018f50: 00f10804  add.w    r4, r0, #8
  0x08018f54: 00f10c0c  add.w    ip, r0, #0xc
  0x08018f58: 00f1100e  add.w    lr, r0, #0x10
  0x08018f5c: 2fc7      stm      r7!, {r0, r1, r2, r3, r5}
  0x08018f5e: 3830      adds     r0, #0x38
  0x08018f60: 80e81050  stm.w    r0, {r4, ip, lr}
  0x08018f64: bde8b040  pop.w    {r4, r5, r7, lr}
  0x08018f68: fff75fba  b.w      #0x801842a ; sub_0801842a

; ===========================================================================
; Function: foc_sub_0801970c @ 0x0801970C (size=146 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM8)
; Callers:  system_app_init
; Callees:  sub_08013080, sub_080131c6, hal_sub_0801aa98, tim_clear_it_pending_bit, sub_0801b752, spi_sub_0801b77c, sub_0801b9ac, foc_sub_0801b9fe, sub_0801bb84, sub_0801be8a, foc_sub_0801be8e, sub_0801bf34
; Periphs:  TIM8->CR1
foc_sub_0801970c:
  0x0801970c: 70b5      push     {r4, r5, r6, lr}
  0x0801970e: 88b0      sub      sp, #0x20
  0x08019710: 4ff40050  mov.w    r0, #0x2000
  0x08019714: 0121      movs     r1, #1
  0x08019716: 01f0bff9  bl       #0x801aa98 ; hal_sub_0801aa98
  0x0801971a: 01ad      add      r5, sp, #4
  0x0801971c: 2846      mov      r0, r5
  0x0801971e: f9f752fd  bl       #0x80131c6 ; sub_080131c6
  0x08019722: c020      movs     r0, #0xc0
  0x08019724: 43f20044  movw     r4, #0x3400
  0x08019728: adf80400  strh.w   r0, [sp, #4]
  0x0801972c: 0420      movs     r0, #4
  0x0801972e: c4f20104  movt     r4, #0x4001 ; =0x40013400 (TIM8->CR1)
  0x08019732: 8df80700  strb.w   r0, [sp, #7]
  0x08019736: a4f51050  sub.w    r0, r4, #0x2400
  0x0801973a: 2946      mov      r1, r5
  0x0801973c: f9f7a0fc  bl       #0x8013080 ; sub_08013080
  0x08019740: 2046      mov      r0, r4
  0x08019742: 02f01bf8  bl       #0x801b77c ; spi_sub_0801b77c
  0x08019746: 05ad      add      r5, sp, #0x14
  0x08019748: 2846      mov      r0, r5
  0x0801974a: 02f0f3fb  bl       #0x801bf34 ; sub_0801bf34
  0x0801974e: 40f6ff70  movw     r0, #0xfff
  0x08019752: 0690      str      r0, [sp, #0x18]
  0x08019754: 0026      movs     r6, #0
  0x08019756: 2046      mov      r0, r4
  0x08019758: 2946      mov      r1, r5
  0x0801975a: 0596      str      r6, [sp, #0x14]
  0x0801975c: 02f097fb  bl       #0x801be8e ; foc_sub_0801be8e
  0x08019760: 2046      mov      r0, r4
  0x08019762: 0321      movs     r1, #3
  0x08019764: 0222      movs     r2, #2
  0x08019766: 0223      movs     r3, #2
  0x08019768: 02f020f9  bl       #0x801b9ac ; sub_0801b9ac
  0x0801976c: 02ad      add      r5, sp, #8
  0x0801976e: 2846      mov      r0, r5
  0x08019770: 02f008fa  bl       #0x801bb84 ; sub_0801bb84
  0x08019774: 2046      mov      r0, r4
  0x08019776: 2946      mov      r1, r5
  0x08019778: adf81060  strh.w   r6, [sp, #0x10]
  0x0801977c: 02f03ff9  bl       #0x801b9fe ; foc_sub_0801b9fe
  0x08019780: 2046      mov      r0, r4
  0x08019782: 41f6ff61  movw     r1, #0x1eff
  0x08019786: 01f0deff  bl       #0x801b746 ; tim_clear_it_pending_bit
  0x0801978a: 2046      mov      r0, r4
  0x0801978c: 0021      movs     r1, #0
  0x0801978e: 02f07cfb  bl       #0x801be8a ; sub_0801be8a
  0x08019792: 2046      mov      r0, r4
  0x08019794: 0121      movs     r1, #1
  0x08019796: 01f0dcff  bl       #0x801b752 ; sub_0801b752
  0x0801979a: 08b0      add      sp, #0x20
  0x0801979c: 70bd      pop      {r4, r5, r6, pc}

; ===========================================================================
; Function: foc_isr_task_08019c04 @ 0x08019C04 (size=412 bytes, subsystem=foc_motor)
; Note:     Called directly from TIM1_CC_IRQHandler (FOC loop)
; Callers:  TIM1_CC_IRQHandler
; Callees:  sub_080131aa, 0x08019CEA, 0x08019D72, 0x08019D9C
foc_isr_task_08019c04:
  0x08019c04: f0b5      push     {r4, r5, r6, r7, lr}
  0x08019c06: 81b0      sub      sp, #4
  0x08019c08: 43f29074  movw     r4, #0x3790
  0x08019c0c: c2f20004  movt     r4, #0x2000 ; =0x20003790 (g_bss_20003790)
  0x08019c10: 607b      ldrb     r0, [r4, #0xd]
  0x08019c12: 0728      cmp      r0, #7
  0x08019c14: c0f0c280  blo.w    #0x8019d9c
  0x08019c18: 40f6ec11  movw     r1, #0x9ec
  0x08019c1c: c2f20001  movt     r1, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x08019c20: d1f8c001  ldr.w    r0, [r1, #0x1c0]
  0x08019c24: b1f8c411  ldrh.w   r1, [r1, #0x1c4]
  0x08019c28: f9f7bffa  bl       #0x80131aa ; sub_080131aa
  0x08019c2c: 0128      cmp      r0, #1
  0x08019c2e: a072      strb     r0, [r4, #0xa]
  0x08019c30: 0cd1      bne      #0x8019c4c
  0x08019c32: 94f83010  ldrb.w   r1, [r4, #0x30]
  0x08019c36: 94f89300  ldrb.w   r0, [r4, #0x93]
  0x08019c3a: 0022      movs     r2, #0
  0x08019c3c: 8842      cmp      r0, r1
  0x08019c3e: 84f89420  strb.w   r2, [r4, #0x94]
  0x08019c42: 12d2      bhs      #0x8019c6a
  0x08019c44: 0130      adds     r0, #1
  0x08019c46: 84f89300  strb.w   r0, [r4, #0x93]
  0x08019c4a: 11e0      b        #0x8019c70
  0x08019c4c: 94f83120  ldrb.w   r2, [r4, #0x31]
  0x08019c50: 94f89400  ldrb.w   r0, [r4, #0x94]
  0x08019c54: 0021      movs     r1, #0
  0x08019c56: 9042      cmp      r0, r2
  0x08019c58: 84f89310  strb.w   r1, [r4, #0x93]
  0x08019c5c: 3abf      itte     lo
  0x08019c5e: 0130      addlo    r0, #1
  0x08019c60: 84f89400  strblo.w r0, [r4, #0x94]
  0x08019c64: 84f89210  strbhs.w r1, [r4, #0x92]
  0x08019c68: 02e0      b        #0x8019c70
  0x08019c6a: 0120      movs     r0, #1
  0x08019c6c: 84f89200  strb.w   r0, [r4, #0x92]
  0x08019c70: b4f8b610  ldrh.w   r1, [r4, #0xb6]
  0x08019c74: 94f89200  ldrb.w   r0, [r4, #0x92]
  0x08019c78: 94f89520  ldrb.w   r2, [r4, #0x95]
  0x08019c7c: 0131      adds     r1, #1
  0x08019c7e: 9042      cmp      r0, r2
  0x08019c80: a4f8b610  strh.w   r1, [r4, #0xb6]
  0x08019c84: 08d1      bne      #0x8019c98
  0x08019c86: b4f8b810  ldrh.w   r1, [r4, #0xb8]
  0x08019c8a: a26b      ldr      r2, [r4, #0x38]
  0x08019c8c: 8a42      cmp      r2, r1
  0x08019c8e: 2cd9      bls      #0x8019cea
  0x08019c90: 0131      adds     r1, #1
  0x08019c92: a4f8b810  strh.w   r1, [r4, #0xb8]
  0x08019c96: 7fe0      b        #0x8019d98
  0x08019c98: 0022      movs     r2, #0
  0x08019c9a: a4f8b820  strh.w   r2, [r4, #0xb8]
  0x08019c9e: 04f19807  add.w    r7, r4, #0x98
  0x08019ca2: 8ccf      ldm      r7, {r2, r3, r7}
  0x08019ca4: 5e1c      adds     r6, r3, #1
  0x08019ca6: 0132      adds     r2, #1
  0x08019ca8: c4e92626  strd     r2, r6, [r4, #0x98]
  0x08019cac: 7b1c      adds     r3, r7, #1
  0x08019cae: b4f8ae70  ldrh.w   r7, [r4, #0xae]
  0x08019cb2: e58e      ldrh     r5, [r4, #0x36]
  0x08019cb4: 0122      movs     r2, #1
  0x08019cb6: c4f8a030  str.w    r3, [r4, #0xa0]
  0x08019cba: af42      cmp      r7, r5
  0x08019cbc: 38bf      it       lo
  0x08019cbe: 7a1c      addlo    r2, r7, #1
  0x08019cc0: 1ffa82fe  uxth.w   lr, r2
  0x08019cc4: 4ff0010c  mov.w    ip, #1
  0x08019cc8: 04eb4e06  add.w    r6, r4, lr, lsl #1
  0x08019ccc: 022b      cmp      r3, #2
  0x08019cce: a4f8ae20  strh.w   r2, [r4, #0xae]
  0x08019cd2: a6f8b810  strh.w   r1, [r6, #0xb8]
  0x08019cd6: 18d8      bhi      #0x8019d0a
  0x08019cd8: a16b      ldr      r1, [r4, #0x38]
  0x08019cda: a4f8aac0  strh.w   ip, [r4, #0xaa]
  0x08019cde: a4f8a810  strh.w   r1, [r4, #0xa8]
  0x08019ce2: 0221      movs     r1, #2
  0x08019ce4: a4f8b410  strh.w   r1, [r4, #0xb4]
  0x08019ce8: 56e0      b        #0x8019d98
  0x08019cea: 4ff48031  mov.w    r1, #0x10000
  0x08019cee: c4f8a810  str.w    r1, [r4, #0xa8]
  0x08019cf2: 0022      movs     r2, #0
  0x08019cf4: c4f8ae10  str.w    r1, [r4, #0xae]
  0x08019cf8: 4ff00211  mov.w    r1, #0x20002
  0x08019cfc: c4f89820  str.w    r2, [r4, #0x98]
  0x08019d00: c4f8a020  str.w    r2, [r4, #0xa0]
  0x08019d04: c4f8b210  str.w    r1, [r4, #0xb2]
  0x08019d08: 46e0      b        #0x8019d98
  0x08019d0a: df07      lsls     r7, r3, #0x1f
  0x08019d0c: 44d0      beq      #0x8019d98
  0x08019d0e: 02eb050c  add.w    ip, r2, r5
  0x08019d12: 6646      mov      r6, ip
  0x08019d14: bef1020f  cmp.w    lr, #2
  0x08019d18: 88bf      it       hi
  0x08019d1a: 1646      movhi    r6, r2
  0x08019d1c: 023e      subs     r6, #2
  0x08019d1e: a4f8b060  strh.w   r6, [r4, #0xb0]
  0x08019d22: b6b2      uxth     r6, r6
  0x08019d24: 04eb4606  add.w    r6, r4, r6, lsl #1
  0x08019d28: b6f8b860  ldrh.w   r6, [r6, #0xb8]
  0x08019d2c: ab42      cmp      r3, r5
  0x08019d2e: a1eb0606  sub.w    r6, r1, r6
  0x08019d32: a4f8ac60  strh.w   r6, [r4, #0xac]
  0x08019d36: 3cbf      itt      lo
  0x08019d38: 013b      sublo    r3, #1
  0x08019d3a: a4f8b230  strhlo.w r3, [r4, #0xb2]
  0x08019d3e: a38e      ldrh     r3, [r4, #0x34]
  0x08019d40: b4f8a850  ldrh.w   r5, [r4, #0xa8]
  0x08019d44: b6b2      uxth     r6, r6
  0x08019d46: 9f19      adds     r7, r3, r6
  0x08019d48: af42      cmp      r7, r5
  0x08019d4a: 06d2      bhs      #0x8019d5a
  0x08019d4c: b4f8b470  ldrh.w   r7, [r4, #0xb4]
  0x08019d50: 042f      cmp      r7, #4
  0x08019d52: 24bf      itt      hs
  0x08019d54: 023f      subhs    r7, #2
  0x08019d56: a4f8b470  strhhs.w r7, [r4, #0xb4]
  0x08019d5a: 9e1b      subs     r6, r3, r6
  0x08019d5c: b4f8b430  ldrh.w   r3, [r4, #0xb4]
  0x08019d60: ae42      cmp      r6, r5
  0x08019d62: 06dd      ble      #0x8019d72
  0x08019d64: b4f8b250  ldrh.w   r5, [r4, #0xb2]
  0x08019d68: ab42      cmp      r3, r5
  0x08019d6a: 3cbf      itt      lo
  0x08019d6c: 0233      addlo    r3, #2
  0x08019d6e: a4f8b430  strhlo.w r3, [r4, #0xb4]
  0x08019d72: 9db2      uxth     r5, r3
  0x08019d74: ae45      cmp      lr, r5
  0x08019d76: 88bf      it       hi
  0x08019d78: 9446      movhi    ip, r2
  0x08019d7a: aceb0302  sub.w    r2, ip, r3
  0x08019d7e: a4f8b020  strh.w   r2, [r4, #0xb0]
  0x08019d82: 92b2      uxth     r2, r2
  0x08019d84: 04eb4202  add.w    r2, r4, r2, lsl #1
  0x08019d88: b2f8b820  ldrh.w   r2, [r2, #0xb8]
  0x08019d8c: 891a      subs     r1, r1, r2
  0x08019d8e: a4f8a810  strh.w   r1, [r4, #0xa8]
  0x08019d92: 6908      lsrs     r1, r5, #1
  0x08019d94: a4f8aa10  strh.w   r1, [r4, #0xaa]
  0x08019d98: 84f89500  strb.w   r0, [r4, #0x95]
  0x08019d9c: 01b0      add      sp, #4
  0x08019d9e: f0bd      pop      {r4, r5, r6, r7, pc}

; ===========================================================================
; Function: foc_sub_0801a838 @ 0x0801A838 (size=168 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM1)
; Callers:  foc_sub_0801f86e
; Callees:  0x0801A894, sub_0801be74, sub_0801be78, sub_0801be7c, sub_0801be80, 0x0801BE84
; Periphs:  TIM1->CR1
foc_sub_0801a838:
  0x0801a838: b0b5      push     {r4, r5, r7, lr}
  0x0801a83a: 40f6ec10  movw     r0, #0x9ec
  0x0801a83e: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x0801a842: c18b      ldrh     r1, [r0, #0x1e]
  0x0801a844: 43f2fa55  movw     r5, #0x35fa
  0x0801a848: 028c      ldrh     r2, [r0, #0x20]
  0x0801a84a: c2f20005  movt     r5, #0x2000 ; =0x200035FA (g_bss_200035fa)
  0x0801a84e: 438c      ldrh     r3, [r0, #0x22]
  0x0801a850: 848c      ldrh     r4, [r0, #0x24]
  0x0801a852: 6a80      strh     r2, [r5, #2]
  0x0801a854: 4a43      muls     r2, r1, r2
  0x0801a856: 2980      strh     r1, [r5]
  0x0801a858: ab80      strh     r3, [r5, #4]
  0x0801a85a: ec80      strh     r4, [r5, #6]
  0x0801a85c: 900b      lsrs     r0, r2, #0xe
  0x0801a85e: c2f38f32  ubfx     r2, r2, #0xe, #0x10
  0x0801a862: 4b43      muls     r3, r1, r3
  0x0801a864: 4c43      muls     r4, r1, r4
  0x0801a866: 9b0b      lsrs     r3, r3, #0xe
  0x0801a868: a40b      lsrs     r4, r4, #0xe
  0x0801a86a: 4ff4d87c  mov.w    ip, #0x1b0
  0x0801a86e: b2f5d87f  cmp.w    r2, #0x1b0
  0x0801a872: 6881      strh     r0, [r5, #0xa]
  0x0801a874: ab81      strh     r3, [r5, #0xc]
  0x0801a876: ec81      strh     r4, [r5, #0xe]
  0x0801a878: a5f808c0  strh.w   ip, [r5, #8]
  0x0801a87c: 0ad3      blo      #0x801a894
  0x0801a87e: 98b2      uxth     r0, r3
  0x0801a880: b0f5d87f  cmp.w    r0, #0x1b0
  0x0801a884: 01d2      bhs      #0x801a88a
  0x0801a886: 1846      mov      r0, r3
  0x0801a888: 04e0      b        #0x801a894
  0x0801a88a: a0b2      uxth     r0, r4
  0x0801a88c: 0009      lsrs     r0, r0, #4
  0x0801a88e: 1a28      cmp      r0, #0x1a
  0x0801a890: 08d8      bhi      #0x801a8a4
  0x0801a892: 2046      mov      r0, r4
  0x0801a894: 82b2      uxth     r2, r0
  0x0801a896: 112a      cmp      r2, #0x11
  0x0801a898: 2881      strh     r0, [r5, #8]
  0x0801a89a: 05d2      bhs      #0x801a8a8
  0x0801a89c: 0204      lsls     r2, r0, #0x10
  0x0801a89e: 08bf      it       eq
  0x0801a8a0: 0120      moveq    r0, #1
  0x0801a8a2: 02e0      b        #0x801a8aa
  0x0801a8a4: 4ff4d870  mov.w    r0, #0x1b0
  0x0801a8a8: 1038      subs     r0, #0x10
  0x0801a8aa: 42f60044  movw     r4, #0x2c00
  0x0801a8ae: c4f20104  movt     r4, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x0801a8b2: 2882      strh     r0, [r5, #0x10]
  0x0801a8b4: 2046      mov      r0, r4
  0x0801a8b6: 01f0ddfa  bl       #0x801be74 ; sub_0801be74
  0x0801a8ba: 6989      ldrh     r1, [r5, #0xa]
  0x0801a8bc: 2046      mov      r0, r4
  0x0801a8be: 01f0dbfa  bl       #0x801be78 ; sub_0801be78
  0x0801a8c2: a989      ldrh     r1, [r5, #0xc]
  0x0801a8c4: 2046      mov      r0, r4
  0x0801a8c6: 01f0d9fa  bl       #0x801be7c ; sub_0801be7c
  0x0801a8ca: e989      ldrh     r1, [r5, #0xe]
  0x0801a8cc: 2046      mov      r0, r4
  0x0801a8ce: 01f0d7fa  bl       #0x801be80 ; sub_0801be80
  0x0801a8d2: 298a      ldrh     r1, [r5, #0x10]
  0x0801a8d4: 2046      mov      r0, r4
  0x0801a8d6: bde8b040  pop.w    {r4, r5, r7, lr}
  0x0801a8da: 01f0d3ba  b.w      #0x801be84
  0x0801a8de: 7047      bx       lr

; ===========================================================================
; Function: foc_sub_0801b578 @ 0x0801B578 (size=132 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM1, TIM3, TIM4, TIM5, TIM8)
; Callers:  foc_sub_0801b9fe, sub_0801bda8
; Periphs:  TIM1->CR1, TIM3+0x0, TIM4+0x0, TIM4+0x3FF, TIM5+0x0, TIM8->CR1
foc_sub_0801b578:
  0x0801b578: 10b5      push     {r4, lr}
  0x0801b57a: b0f820e0  ldrh.w   lr, [r0, #0x20]
  0x0801b57e: 42ea0312  orr.w    r2, r2, r3, lsl #4
  0x0801b582: 2ef0010e  bic      lr, lr, #1
  0x0801b586: a0f820e0  strh.w   lr, [r0, #0x20]
  0x0801b58a: 048b      ldrh     r4, [r0, #0x18]
  0x0801b58c: 40f6ff33  movw     r3, #0xbff
  0x0801b590: b0f820e0  ldrh.w   lr, [r0, #0x20]
  0x0801b594: 24f0f304  bic      r4, r4, #0xf3
  0x0801b598: c4f20003  movt     r3, #0x4000 ; =0x40000BFF (TIM4+0x3FF)
  0x0801b59c: 4ff6fc7c  movw     ip, #0xfffc
  0x0801b5a0: 9842      cmp      r0, r3
  0x0801b5a2: 42ea0402  orr.w    r2, r2, r4
  0x0801b5a6: 0ddc      bgt      #0x801b5c4
  0x0801b5a8: b0f1804f  cmp.w    r0, #0x40000000
  0x0801b5ac: 1ed0      beq      #0x801b5ec
  0x0801b5ae: 40f20043  movw     r3, #0x400
  0x0801b5b2: c4f20003  movt     r3, #0x4000 ; =0x40000400 (TIM3+0x0)
  0x0801b5b6: 9842      cmp      r0, r3
  0x0801b5b8: 18d0      beq      #0x801b5ec
  0x0801b5ba: 40f60003  movw     r3, #0x800
  0x0801b5be: c4f20003  movt     r3, #0x4000 ; =0x40000800 (TIM4+0x0)
  0x0801b5c2: 0fe0      b        #0x801b5e4
  0x0801b5c4: 40f60043  movw     r3, #0xc00
  0x0801b5c8: c4f20003  movt     r3, #0x4000 ; =0x40000C00 (TIM5+0x0)
  0x0801b5cc: 9842      cmp      r0, r3
  0x0801b5ce: 0dd0      beq      #0x801b5ec
  0x0801b5d0: 42f60043  movw     r3, #0x2c00
  0x0801b5d4: c4f20103  movt     r3, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x0801b5d8: 9842      cmp      r0, r3
  0x0801b5da: 07d0      beq      #0x801b5ec
  0x0801b5dc: 43f20043  movw     r3, #0x3400
  0x0801b5e0: c4f20103  movt     r3, #0x4001 ; =0x40013400 (TIM8->CR1)
  0x0801b5e4: 9842      cmp      r0, r3
  0x0801b5e6: 18bf      it       ne
  0x0801b5e8: acf1080c  subne.w  ip, ip, #8
  0x0801b5ec: 0eea0c03  and.w    r3, lr, ip
  0x0801b5f0: 1943      orrs     r1, r3
  0x0801b5f2: 41f00101  orr      r1, r1, #1
  0x0801b5f6: 0283      strh     r2, [r0, #0x18]
  0x0801b5f8: 0184      strh     r1, [r0, #0x20]
  0x0801b5fa: 10bd      pop      {r4, pc}

; ===========================================================================
; Function: foc_sub_0801b5fc @ 0x0801B5FC (size=140 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM1, TIM3, TIM4, TIM5, TIM8)
; Callers:  foc_sub_0801b9fe, sub_0801bda8
; Periphs:  TIM1->CR1, TIM3+0x0, TIM4+0x0, TIM4+0x3FF, TIM5+0x0, TIM8->CR1
foc_sub_0801b5fc:
  0x0801b5fc: 10b5      push     {r4, lr}
  0x0801b5fe: b0f820c0  ldrh.w   ip, [r0, #0x20]
  0x0801b602: 1b03      lsls     r3, r3, #0xc
  0x0801b604: 2cf0100c  bic      ip, ip, #0x10
  0x0801b608: a0f820c0  strh.w   ip, [r0, #0x20]
  0x0801b60c: b0f818e0  ldrh.w   lr, [r0, #0x18]
  0x0801b610: 40f6ff44  movw     r4, #0xcff
  0x0801b614: 43ea0222  orr.w    r2, r3, r2, lsl #8
  0x0801b618: 40f6ff33  movw     r3, #0xbff
  0x0801b61c: b0f820c0  ldrh.w   ip, [r0, #0x20]
  0x0801b620: 04ea0e04  and.w    r4, r4, lr
  0x0801b624: c4f20003  movt     r3, #0x4000 ; =0x40000BFF (TIM4+0x3FF)
  0x0801b628: 9842      cmp      r0, r3
  0x0801b62a: 42ea0402  orr.w    r2, r2, r4
  0x0801b62e: 0ddc      bgt      #0x801b64c
  0x0801b630: b0f1804f  cmp.w    r0, #0x40000000
  0x0801b634: 1cd0      beq      #0x801b670
  0x0801b636: 40f20043  movw     r3, #0x400
  0x0801b63a: c4f20003  movt     r3, #0x4000 ; =0x40000400 (TIM3+0x0)
  0x0801b63e: 9842      cmp      r0, r3
  0x0801b640: 16d0      beq      #0x801b670
  0x0801b642: 40f60003  movw     r3, #0x800
  0x0801b646: c4f20003  movt     r3, #0x4000 ; =0x40000800 (TIM4+0x0)
  0x0801b64a: 0fe0      b        #0x801b66c
  0x0801b64c: 40f60043  movw     r3, #0xc00
  0x0801b650: c4f20003  movt     r3, #0x4000 ; =0x40000C00 (TIM5+0x0)
  0x0801b654: 9842      cmp      r0, r3
  0x0801b656: 0bd0      beq      #0x801b670
  0x0801b658: 43f20043  movw     r3, #0x3400
  0x0801b65c: c4f20103  movt     r3, #0x4001 ; =0x40013400 (TIM8->CR1)
  0x0801b660: 9842      cmp      r0, r3
  0x0801b662: 05d0      beq      #0x801b670
  0x0801b664: 42f60043  movw     r3, #0x2c00
  0x0801b668: c4f20103  movt     r3, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x0801b66c: 9842      cmp      r0, r3
  0x0801b66e: 08d1      bne      #0x801b682
  0x0801b670: 0b01      lsls     r3, r1, #4
  0x0801b672: 2cf03001  bic      r1, ip, #0x30
  0x0801b676: 1943      orrs     r1, r3
  0x0801b678: 41f01001  orr      r1, r1, #0x10
  0x0801b67c: 0283      strh     r2, [r0, #0x18]
  0x0801b67e: 0184      strh     r1, [r0, #0x20]
  0x0801b680: 10bd      pop      {r4, pc}
  0x0801b682: 2cf0b003  bic      r3, ip, #0xb0
  0x0801b686: f6e7      b        #0x801b676

; ===========================================================================
; Function: TIM1_CC_IRQHandler @ 0x0801B688 (size=120 bytes, subsystem=foc_motor)
; Note:     Primary FOC motor control ISR triggered by TIM1 CC4
; Callees:  adc_sw_start_conv_cmd, foc_sub_08013af0, foc_isr_task_0801425c, foc_sub_0801462a, foc_isr_task_080162b8, foc_isr_task_080164c6, foc_sub_0801656c, foc_isr_task_08016688, foc_sub_08018c98, foc_isr_task_08019c04, tim_clear_it_pending_bit, tim_get_it_status ...
; Periphs:  ADC1->SR
TIM1_CC_IRQHandler:
  0x0801b688: b0b5      push     {r4, r5, r7, lr}
  0x0801b68a: 42f20045  movw     r5, #0x2400
  0x0801b68e: c4f20105  movt     r5, #0x4001 ; =0x40012400 (ADC1->SR)
  0x0801b692: 05f50064  add.w    r4, r5, #0x800
  0x0801b696: 2046      mov      r0, r4
  0x0801b698: 1021      movs     r1, #0x10
  0x0801b69a: 00f0abf9  bl       #0x801b9f4 ; tim_get_it_status
  0x0801b69e: 0128      cmp      r0, #1
  0x0801b6a0: 28d1      bne      #0x801b6f4
  0x0801b6a2: 2046      mov      r0, r4
  0x0801b6a4: 1021      movs     r1, #0x10
  0x0801b6a6: 00f04ef8  bl       #0x801b746 ; tim_clear_it_pending_bit
  0x0801b6aa: f8f721fa  bl       #0x8013af0 ; foc_sub_08013af0
  0x0801b6ae: faf75dff  bl       #0x801656c ; foc_sub_0801656c
  0x0801b6b2: faf7e9ff  bl       #0x8016688 ; foc_isr_task_08016688
  0x0801b6b6: f8f7b8ff  bl       #0x801462a ; foc_sub_0801462a
  0x0801b6ba: f8f7cffd  bl       #0x801425c ; foc_isr_task_0801425c
  0x0801b6be: faf7fbfd  bl       #0x80162b8 ; foc_isr_task_080162b8
  0x0801b6c2: fdf7e9fa  bl       #0x8018c98 ; foc_sub_08018c98
  0x0801b6c6: 07f016fa  bl       #0x8022af6 ; foc_isr_task_08022af6
  0x0801b6ca: 03f035fc  bl       #0x801ef38 ; foc_isr_task_0801ef38
  0x0801b6ce: 07f0eef8  bl       #0x80228ae ; foc_isr_task_080228ae
  0x0801b6d2: 04f0ccf8  bl       #0x801f86e ; foc_sub_0801f86e
  0x0801b6d6: faf7f6fe  bl       #0x80164c6 ; foc_isr_task_080164c6
  0x0801b6da: fef793fa  bl       #0x8019c04 ; foc_isr_task_08019c04
  0x0801b6de: 02f07dfe  bl       #0x801e3dc ; foc_isr_task_0801e3dc
  0x0801b6e2: 2846      mov      r0, r5
  0x0801b6e4: 0121      movs     r1, #1
  0x0801b6e6: eff7adfb  bl       #0x800ae44 ; adc_sw_start_conv_cmd
  0x0801b6ea: 05f5c050  add.w    r0, r5, #0x1800
  0x0801b6ee: 0121      movs     r1, #1
  0x0801b6f0: eff7a8fb  bl       #0x800ae44 ; adc_sw_start_conv_cmd
  0x0801b6f4: 2046      mov      r0, r4
  0x0801b6f6: 1021      movs     r1, #0x10
  0x0801b6f8: bde8b040  pop.w    {r4, r5, r7, lr}
  0x0801b6fc: 00f023b8  b.w      #0x801b746 ; tim_clear_it_pending_bit

; ===========================================================================
; Function: tim_clear_it_pending_bit @ 0x0801B746 (size=6 bytes, subsystem=foc_motor)
; Note:     Clear TIMx->SR interrupt pending flag
; Callers:  foc_sub_0801806e, hal_sub_080182c4, hal_sub_08019590, hal_sub_0801964e, foc_sub_0801970c, hal_sub_080197f0, TIM1_CC_IRQHandler
tim_clear_it_pending_bit:
  0x0801b746: c943      mvns     r1, r1
  0x0801b748: 0182      strh     r1, [r0, #0x10]
  0x0801b74a: 7047      bx       lr

; ===========================================================================
; Function: tim_get_it_status @ 0x0801B9F4 (size=10 bytes, subsystem=foc_motor)
; Note:     Check TIMx->SR & TIMx->DIER interrupt status
; Callers:  hal_sub_080182c4, hal_sub_080197f0, TIM1_CC_IRQHandler
tim_get_it_status:
  0x0801b9f4: 008a      ldrh     r0, [r0, #0x10]
  0x0801b9f6: 0840      ands     r0, r1
  0x0801b9f8: 18bf      it       ne
  0x0801b9fa: 0120      movne    r0, #1
  0x0801b9fc: 7047      bx       lr

; ===========================================================================
; Function: foc_sub_0801b9fe @ 0x0801B9FE (size=390 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM1, TIM3, TIM4, TIM5, TIM8)
; Callers:  foc_sub_0801970c
; Callees:  foc_sub_0801b578, foc_sub_0801b5fc
; Periphs:  TIM1->CR1, TIM3+0x0, TIM4+0x0, TIM4+0x3FF, TIM5+0x0, TIM8->CR1
foc_sub_0801b9fe:
  0x0801b9fe: 70b5      push     {r4, r5, r6, lr}
  0x0801ba00: 0d46      mov      r5, r1
  0x0801ba02: 0988      ldrh     r1, [r1]
  0x0801ba04: 0446      mov      r4, r0
  0x0801ba06: 0429      cmp      r1, #4
  0x0801ba08: 0dd0      beq      #0x801ba26
  0x0801ba0a: d9b9      cbnz     r1, #0x801ba44
  0x0801ba0c: 6988      ldrh     r1, [r5, #2]
  0x0801ba0e: aa88      ldrh     r2, [r5, #4]
  0x0801ba10: 2b89      ldrh     r3, [r5, #8]
  0x0801ba12: 2046      mov      r0, r4
  0x0801ba14: fff7b0fd  bl       #0x801b578 ; foc_sub_0801b578
  0x0801ba18: e988      ldrh     r1, [r5, #6]
  0x0801ba1a: 34f8180f  ldrh     r0, [r4, #0x18]!
  0x0801ba1e: 20f00c00  bic      r0, r0, #0xc
  0x0801ba22: 2080      strh     r0, [r4]
  0x0801ba24: 0ce0      b        #0x801ba40
  0x0801ba26: 6988      ldrh     r1, [r5, #2]
  0x0801ba28: aa88      ldrh     r2, [r5, #4]
  0x0801ba2a: 2b89      ldrh     r3, [r5, #8]
  0x0801ba2c: 2046      mov      r0, r4
  0x0801ba2e: fff7e5fd  bl       #0x801b5fc ; foc_sub_0801b5fc
  0x0801ba32: e888      ldrh     r0, [r5, #6]
  0x0801ba34: 34f8181f  ldrh     r1, [r4, #0x18]!
  0x0801ba38: 21f44061  bic      r1, r1, #0xc00
  0x0801ba3c: 2180      strh     r1, [r4]
  0x0801ba3e: 0102      lsls     r1, r0, #8
  0x0801ba40: 2046      mov      r0, r4
  0x0801ba42: 9be0      b        #0x801bb7c
  0x0801ba44: b5f802e0  ldrh.w   lr, [r5, #2]
  0x0801ba48: aa88      ldrh     r2, [r5, #4]
  0x0801ba4a: 2b89      ldrh     r3, [r5, #8]
  0x0801ba4c: 208c      ldrh     r0, [r4, #0x20]
  0x0801ba4e: 0829      cmp      r1, #8
  0x0801ba50: 25d1      bne      #0x801ba9e
  0x0801ba52: 20f48070  bic      r0, r0, #0x100
  0x0801ba56: 2084      strh     r0, [r4, #0x20]
  0x0801ba58: 2046      mov      r0, r4
  0x0801ba5a: 30f81c1f  ldrh     r1, [r0, #0x1c]!
  0x0801ba5e: 42ea0312  orr.w    r2, r2, r3, lsl #4
  0x0801ba62: 21f0f301  bic      r1, r1, #0xf3
  0x0801ba66: 42ea0103  orr.w    r3, r2, r1
  0x0801ba6a: 40f6ff32  movw     r2, #0xbff
  0x0801ba6e: b4f820c0  ldrh.w   ip, [r4, #0x20]
  0x0801ba72: 6ff44051  mvn      r1, #0x3000
  0x0801ba76: c4f20002  movt     r2, #0x4000 ; =0x40000BFF (TIM4+0x3FF)
  0x0801ba7a: 9442      cmp      r4, r2
  0x0801ba7c: 01f51452  add.w    r2, r1, #0x2500
  0x0801ba80: 33dc      bgt      #0x801baea
  0x0801ba82: b4f1804f  cmp.w    r4, #0x40000000
  0x0801ba86: 42d0      beq      #0x801bb0e
  0x0801ba88: 40f20041  movw     r1, #0x400
  0x0801ba8c: c4f20001  movt     r1, #0x4000 ; =0x40000400 (TIM3+0x0)
  0x0801ba90: 8c42      cmp      r4, r1
  0x0801ba92: 3cd0      beq      #0x801bb0e
  0x0801ba94: 40f60001  movw     r1, #0x800
  0x0801ba98: c4f20001  movt     r1, #0x4000 ; =0x40000800 (TIM4+0x0)
  0x0801ba9c: 35e0      b        #0x801bb0a
  0x0801ba9e: 20f48050  bic      r0, r0, #0x1000
  0x0801baa2: 2084      strh     r0, [r4, #0x20]
  0x0801baa4: 2046      mov      r0, r4
  0x0801baa6: 30f81c1f  ldrh     r1, [r0, #0x1c]!
  0x0801baaa: 40f6ff46  movw     r6, #0xcff
  0x0801baae: 1b03      lsls     r3, r3, #0xc
  0x0801bab0: 3140      ands     r1, r6
  0x0801bab2: 43ea0222  orr.w    r2, r3, r2, lsl #8
  0x0801bab6: 42ea0103  orr.w    r3, r2, r1
  0x0801baba: 40f6ff31  movw     r1, #0xbff
  0x0801babe: b4f820c0  ldrh.w   ip, [r4, #0x20]
  0x0801bac2: c4f20001  movt     r1, #0x4000 ; =0x40000BFF (TIM4+0x3FF)
  0x0801bac6: 8c42      cmp      r4, r1
  0x0801bac8: 46f6ff52  movw     r2, #0x6dff
  0x0801bacc: 32dc      bgt      #0x801bb34
  0x0801bace: b4f1804f  cmp.w    r4, #0x40000000
  0x0801bad2: 41d0      beq      #0x801bb58
  0x0801bad4: 40f20041  movw     r1, #0x400
  0x0801bad8: c4f20001  movt     r1, #0x4000 ; =0x40000400 (TIM3+0x0)
  0x0801badc: 8c42      cmp      r4, r1
  0x0801bade: 3bd0      beq      #0x801bb58
  0x0801bae0: 40f60001  movw     r1, #0x800
  0x0801bae4: c4f20001  movt     r1, #0x4000 ; =0x40000800 (TIM4+0x0)
  0x0801bae8: 34e0      b        #0x801bb54
  0x0801baea: 40f60041  movw     r1, #0xc00
  0x0801baee: c4f20001  movt     r1, #0x4000 ; =0x40000C00 (TIM5+0x0)
  0x0801baf2: 8c42      cmp      r4, r1
  0x0801baf4: 0bd0      beq      #0x801bb0e
  0x0801baf6: 43f20041  movw     r1, #0x3400
  0x0801bafa: c4f20101  movt     r1, #0x4001 ; =0x40013400 (TIM8->CR1)
  0x0801bafe: 8c42      cmp      r4, r1
  0x0801bb00: 05d0      beq      #0x801bb0e
  0x0801bb02: 42f60041  movw     r1, #0x2c00
  0x0801bb06: c4f20101  movt     r1, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x0801bb0a: 8c42      cmp      r4, r1
  0x0801bb0c: 05d1      bne      #0x801bb1a
  0x0801bb0e: 4cf6ff71  movw     r1, #0xcfff
  0x0801bb12: 4fea0e2e  lsl.w    lr, lr, #8
  0x0801bb16: 01f53452  add.w    r2, r1, #0x2d00
  0x0801bb1a: 0cea0201  and.w    r1, ip, r2
  0x0801bb1e: 41ea0e01  orr.w    r1, r1, lr
  0x0801bb22: 41f48071  orr      r1, r1, #0x100
  0x0801bb26: a383      strh     r3, [r4, #0x1c]
  0x0801bb28: 2184      strh     r1, [r4, #0x20]
  0x0801bb2a: e988      ldrh     r1, [r5, #6]
  0x0801bb2c: a28b      ldrh     r2, [r4, #0x1c]
  0x0801bb2e: 22f00c02  bic      r2, r2, #0xc
  0x0801bb32: 22e0      b        #0x801bb7a
  0x0801bb34: 40f60041  movw     r1, #0xc00
  0x0801bb38: c4f20001  movt     r1, #0x4000 ; =0x40000C00 (TIM5+0x0)
  0x0801bb3c: 8c42      cmp      r4, r1
  0x0801bb3e: 0bd0      beq      #0x801bb58
  0x0801bb40: 43f20041  movw     r1, #0x3400
  0x0801bb44: c4f20101  movt     r1, #0x4001 ; =0x40013400 (TIM8->CR1)
  0x0801bb48: 8c42      cmp      r4, r1
  0x0801bb4a: 05d0      beq      #0x801bb58
  0x0801bb4c: 42f60041  movw     r1, #0x2c00
  0x0801bb50: c4f20101  movt     r1, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x0801bb54: 8c42      cmp      r4, r1
  0x0801bb56: 03d1      bne      #0x801bb60
  0x0801bb58: 4cf6ff72  movw     r2, #0xcfff
  0x0801bb5c: 4fea0e3e  lsl.w    lr, lr, #0xc
  0x0801bb60: 0cea0201  and.w    r1, ip, r2
  0x0801bb64: 41ea0e01  orr.w    r1, r1, lr
  0x0801bb68: 41f48051  orr      r1, r1, #0x1000
  0x0801bb6c: a383      strh     r3, [r4, #0x1c]
  0x0801bb6e: 2184      strh     r1, [r4, #0x20]
  0x0801bb70: e988      ldrh     r1, [r5, #6]
  0x0801bb72: a28b      ldrh     r2, [r4, #0x1c]
  0x0801bb74: 0902      lsls     r1, r1, #8
  0x0801bb76: 22f44062  bic      r2, r2, #0xc00
  0x0801bb7a: a283      strh     r2, [r4, #0x1c]
  0x0801bb7c: 0288      ldrh     r2, [r0]
  0x0801bb7e: 1143      orrs     r1, r2
  0x0801bb80: 0180      strh     r1, [r0]
  0x0801bb82: 70bd      pop      {r4, r5, r6, pc}

; ===========================================================================
; Function: foc_sub_0801bc22 @ 0x0801BC22 (size=122 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM1, TIM8)
; Callers:  foc_sub_0801806e
; Periphs:  TIM1->CR1, TIM8->CR1
foc_sub_0801bc22:
  0x0801bc22: 10b5      push     {r4, lr}
  0x0801bc24: 028c      ldrh     r2, [r0, #0x20]
  0x0801bc26: 22f01002  bic      r2, r2, #0x10
  0x0801bc2a: 0284      strh     r2, [r0, #0x20]
  0x0801bc2c: 048c      ldrh     r4, [r0, #0x20]
  0x0801bc2e: b0f804e0  ldrh.w   lr, [r0, #4]
  0x0801bc32: 038b      ldrh     r3, [r0, #0x18]
  0x0801bc34: 0a88      ldrh     r2, [r1]
  0x0801bc36: 23f4e643  bic      r3, r3, #0x7300
  0x0801bc3a: 43ea022c  orr.w    ip, r3, r2, lsl #8
  0x0801bc3e: 0a89      ldrh     r2, [r1, #8]
  0x0801bc40: 24f02003  bic      r3, r4, #0x20
  0x0801bc44: 43ea0212  orr.w    r2, r3, r2, lsl #4
  0x0801bc48: 4b88      ldrh     r3, [r1, #2]
  0x0801bc4a: 43f20044  movw     r4, #0x3400
  0x0801bc4e: c4f20104  movt     r4, #0x4001 ; =0x40013400 (TIM8->CR1)
  0x0801bc52: a042      cmp      r0, r4
  0x0801bc54: 42ea0312  orr.w    r2, r2, r3, lsl #4
  0x0801bc58: 05d0      beq      #0x801bc66
  0x0801bc5a: 42f60043  movw     r3, #0x2c00
  0x0801bc5e: c4f20103  movt     r3, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x0801bc62: 9842      cmp      r0, r3
  0x0801bc64: 12d1      bne      #0x801bc8c
  0x0801bc66: 4b89      ldrh     r3, [r1, #0xa]
  0x0801bc68: 6ff04004  mvn      r4, #0x40
  0x0801bc6c: 22f0c002  bic      r2, r2, #0xc0
  0x0801bc70: 04ea0313  and.w    r3, r4, r3, lsl #4
  0x0801bc74: 8c88      ldrh     r4, [r1, #4]
  0x0801bc76: 1a43      orrs     r2, r3
  0x0801bc78: 42ea0412  orr.w    r2, r2, r4, lsl #4
  0x0801bc7c: 8c89      ldrh     r4, [r1, #0xc]
  0x0801bc7e: 2ef4406e  bic      lr, lr, #0xc00
  0x0801bc82: cb89      ldrh     r3, [r1, #0xe]
  0x0801bc84: 4eea8404  orr.w    r4, lr, r4, lsl #2
  0x0801bc88: 44ea830e  orr.w    lr, r4, r3, lsl #2
  0x0801bc8c: a0f804e0  strh.w   lr, [r0, #4]
  0x0801bc90: a0f818c0  strh.w   ip, [r0, #0x18]
  0x0801bc94: c988      ldrh     r1, [r1, #6]
  0x0801bc96: 0187      strh     r1, [r0, #0x38]
  0x0801bc98: 0284      strh     r2, [r0, #0x20]
  0x0801bc9a: 10bd      pop      {r4, pc}

; ===========================================================================
; Function: foc_sub_0801bcaa @ 0x0801BCAA (size=122 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM1, TIM8)
; Callers:  foc_sub_0801806e
; Periphs:  TIM1->CR1, TIM8->CR1
foc_sub_0801bcaa:
  0x0801bcaa: 10b5      push     {r4, lr}
  0x0801bcac: 028c      ldrh     r2, [r0, #0x20]
  0x0801bcae: 22f48072  bic      r2, r2, #0x100
  0x0801bcb2: 0284      strh     r2, [r0, #0x20]
  0x0801bcb4: 048c      ldrh     r4, [r0, #0x20]
  0x0801bcb6: b0f804e0  ldrh.w   lr, [r0, #4]
  0x0801bcba: 838b      ldrh     r3, [r0, #0x1c]
  0x0801bcbc: 0a88      ldrh     r2, [r1]
  0x0801bcbe: 23f07303  bic      r3, r3, #0x73
  0x0801bcc2: 43ea020c  orr.w    ip, r3, r2
  0x0801bcc6: 0a89      ldrh     r2, [r1, #8]
  0x0801bcc8: 24f40073  bic      r3, r4, #0x200
  0x0801bccc: 43ea0222  orr.w    r2, r3, r2, lsl #8
  0x0801bcd0: 4b88      ldrh     r3, [r1, #2]
  0x0801bcd2: 43f20044  movw     r4, #0x3400
  0x0801bcd6: c4f20104  movt     r4, #0x4001 ; =0x40013400 (TIM8->CR1)
  0x0801bcda: a042      cmp      r0, r4
  0x0801bcdc: 42ea0322  orr.w    r2, r2, r3, lsl #8
  0x0801bce0: 05d0      beq      #0x801bcee
  0x0801bce2: 42f60043  movw     r3, #0x2c00
  0x0801bce6: c4f20103  movt     r3, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x0801bcea: 9842      cmp      r0, r3
  0x0801bcec: 12d1      bne      #0x801bd14
  0x0801bcee: 4b89      ldrh     r3, [r1, #0xa]
  0x0801bcf0: 40f2ff44  movw     r4, #0x4ff
  0x0801bcf4: 1b02      lsls     r3, r3, #8
  0x0801bcf6: 22f44062  bic      r2, r2, #0xc00
  0x0801bcfa: a343      bics     r3, r4
  0x0801bcfc: 8c88      ldrh     r4, [r1, #4]
  0x0801bcfe: 1a43      orrs     r2, r3
  0x0801bd00: 42ea0422  orr.w    r2, r2, r4, lsl #8
  0x0801bd04: 8c89      ldrh     r4, [r1, #0xc]
  0x0801bd06: 2ef4405e  bic      lr, lr, #0x3000
  0x0801bd0a: cb89      ldrh     r3, [r1, #0xe]
  0x0801bd0c: 4eea0414  orr.w    r4, lr, r4, lsl #4
  0x0801bd10: 44ea031e  orr.w    lr, r4, r3, lsl #4
  0x0801bd14: a0f804e0  strh.w   lr, [r0, #4]
  0x0801bd18: a0f81cc0  strh.w   ip, [r0, #0x1c]
  0x0801bd1c: c988      ldrh     r1, [r1, #6]
  0x0801bd1e: 8187      strh     r1, [r0, #0x3c]
  0x0801bd20: 0284      strh     r2, [r0, #0x20]
  0x0801bd22: 10bd      pop      {r4, pc}

; ===========================================================================
; Function: foc_sub_0801bd30 @ 0x0801BD30 (size=94 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM1)
; Callers:  foc_sub_0801806e, hal_sub_080194dc
; Periphs:  TIM1->CR1
foc_sub_0801bd30:
  0x0801bd30: b0b5      push     {r4, r5, r7, lr}
  0x0801bd32: 028c      ldrh     r2, [r0, #0x20]
  0x0801bd34: 43f20044  movw     r4, #0x3400
  0x0801bd38: 22f48052  bic      r2, r2, #0x1000
  0x0801bd3c: 0284      strh     r2, [r0, #0x20]
  0x0801bd3e: b0f820e0  ldrh.w   lr, [r0, #0x20]
  0x0801bd42: 8588      ldrh     r5, [r0, #4]
  0x0801bd44: 838b      ldrh     r3, [r0, #0x1c]
  0x0801bd46: 0a88      ldrh     r2, [r1]
  0x0801bd48: 23f4e643  bic      r3, r3, #0x7300
  0x0801bd4c: 43ea022c  orr.w    ip, r3, r2, lsl #8
  0x0801bd50: 0a89      ldrh     r2, [r1, #8]
  0x0801bd52: 2ef40053  bic      r3, lr, #0x2000
  0x0801bd56: 43ea0232  orr.w    r2, r3, r2, lsl #12
  0x0801bd5a: 4b88      ldrh     r3, [r1, #2]
  0x0801bd5c: c4f20104  movt     r4, #0x4001
  0x0801bd60: a042      cmp      r0, r4
  0x0801bd62: 42ea0333  orr.w    r3, r2, r3, lsl #12
  0x0801bd66: 05d0      beq      #0x801bd74
  0x0801bd68: 42f60042  movw     r2, #0x2c00
  0x0801bd6c: c4f20102  movt     r2, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x0801bd70: 9042      cmp      r0, r2
  0x0801bd72: 04d1      bne      #0x801bd7e
  0x0801bd74: 8a89      ldrh     r2, [r1, #0xc]
  0x0801bd76: 25f48045  bic      r5, r5, #0x4000
  0x0801bd7a: 45ea8215  orr.w    r5, r5, r2, lsl #6
  0x0801bd7e: 8580      strh     r5, [r0, #4]
  0x0801bd80: a0f81cc0  strh.w   ip, [r0, #0x1c]
  0x0801bd84: c988      ldrh     r1, [r1, #6]
  0x0801bd86: a0f84010  strh.w   r1, [r0, #0x40]
  0x0801bd8a: 0384      strh     r3, [r0, #0x20]
  0x0801bd8c: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: foc_sub_0801be8e @ 0x0801BE8E (size=166 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM1, TIM3, TIM4, TIM5, TIM7, TIM8)
; Callers:  foc_sub_0801806e, hal_sub_080194dc, hal_sub_08019590, hal_sub_0801964e, foc_sub_0801970c
; Periphs:  TIM1->CR1, TIM3+0x0, TIM4+0x0, TIM4+0x3FF, TIM5+0x0, TIM7+0x0, TIM8->CR1
foc_sub_0801be8e:
  0x0801be8e: 40f6ff33  movw     r3, #0xbff
  0x0801be92: b0f800c0  ldrh.w   ip, [r0]
  0x0801be96: c4f20003  movt     r3, #0x4000 ; =0x40000BFF (TIM4+0x3FF)
  0x0801be9a: 9842      cmp      r0, r3
  0x0801be9c: 0ddc      bgt      #0x801beba
  0x0801be9e: b0f1804f  cmp.w    r0, #0x40000000
  0x0801bea2: 1cd0      beq      #0x801bede
  0x0801bea4: 40f20043  movw     r3, #0x400
  0x0801bea8: c4f20003  movt     r3, #0x4000 ; =0x40000400 (TIM3+0x0)
  0x0801beac: 9842      cmp      r0, r3
  0x0801beae: 16d0      beq      #0x801bede
  0x0801beb0: 40f60003  movw     r3, #0x800
  0x0801beb4: c4f20003  movt     r3, #0x4000 ; =0x40000800 (TIM4+0x0)
  0x0801beb8: 0fe0      b        #0x801beda
  0x0801beba: 40f60043  movw     r3, #0xc00
  0x0801bebe: c4f20003  movt     r3, #0x4000 ; =0x40000C00 (TIM5+0x0)
  0x0801bec2: 9842      cmp      r0, r3
  0x0801bec4: 0bd0      beq      #0x801bede
  0x0801bec6: 43f20043  movw     r3, #0x3400
  0x0801beca: c4f20103  movt     r3, #0x4001 ; =0x40013400 (TIM8->CR1)
  0x0801bece: 9842      cmp      r0, r3
  0x0801bed0: 05d0      beq      #0x801bede
  0x0801bed2: 42f60043  movw     r3, #0x2c00
  0x0801bed6: c4f20103  movt     r3, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x0801beda: 9842      cmp      r0, r3
  0x0801bedc: 04d1      bne      #0x801bee8
  0x0801bede: 4b88      ldrh     r3, [r1, #2]
  0x0801bee0: 2cf07002  bic      r2, ip, #0x70
  0x0801bee4: 43ea020c  orr.w    ip, r3, r2
  0x0801bee8: 41f20042  movw     r2, #0x1400
  0x0801beec: 40f48063  orr      r3, r0, #0x400
  0x0801bef0: c4f20002  movt     r2, #0x4000 ; =0x40001400 (TIM7+0x0)
  0x0801bef4: 9342      cmp      r3, r2
  0x0801bef6: 04d0      beq      #0x801bf02
  0x0801bef8: ca88      ldrh     r2, [r1, #6]
  0x0801befa: 2cf44073  bic      r3, ip, #0x300
  0x0801befe: 42ea030c  orr.w    ip, r2, r3
  0x0801bf02: a0f800c0  strh.w   ip, [r0]
  0x0801bf06: 8a88      ldrh     r2, [r1, #4]
  0x0801bf08: 8285      strh     r2, [r0, #0x2c]
  0x0801bf0a: a0f18042  sub.w    r2, r0, #0x40000000
  0x0801bf0e: a2f59632  sub.w    r2, r2, #0x12c00
  0x0801bf12: 0b88      ldrh     r3, [r1]
  0x0801bf14: 4feab222  ror.w    r2, r2, #0xa
  0x0801bf18: 072a      cmp      r2, #7
  0x0801bf1a: 0385      strh     r3, [r0, #0x28]
  0x0801bf1c: 07d8      bhi      #0x801bf2e
  0x0801bf1e: 0123      movs     r3, #1
  0x0801bf20: 03fa02f2  lsl.w    r2, r3, r2
  0x0801bf24: 12f0e50f  tst.w    r2, #0xe5
  0x0801bf28: 1cbf      itt      ne
  0x0801bf2a: 097a      ldrbne   r1, [r1, #8]
  0x0801bf2c: 0186      strhne   r1, [r0, #0x30]
  0x0801bf2e: 0121      movs     r1, #1
  0x0801bf30: 8182      strh     r1, [r0, #0x14]
  0x0801bf32: 7047      bx       lr

; ===========================================================================
; Function: adc_sub_0801cda8 @ 0x0801CDA8 (size=5684 bytes, subsystem=foc_motor)
; Note:     Calls ADC HAL helpers
; Callers:  sub_0801e520
; Callees:  adc_cmd
adc_sub_0801cda8:
  0x0801cda8: 2de9f04f  push.w   {r4, r5, r6, r7, r8, sb, sl, fp, lr}
  0x0801cdac: a5b0      sub      sp, #0x94
  0x0801cdae: 43f65a30  movw     r0, #0x3b5a
  0x0801cdb2: c2f20000  movt     r0, #0x2000 ; =0x20003B5A (g_main_state_ctx)
  0x0801cdb6: 41f68824  movw     r4, #0x1a88
  0x0801cdba: 43f6683b  movw     fp, #0x3b68
  0x0801cdbe: 00f10801  add.w    r1, r0, #8
  0x0801cdc2: c2f20004  movt     r4, #0x2000 ; =0x20001A88 (g_bss_20001a88)
  0x0801cdc6: c2f2000b  movt     fp, #0x2000 ; =0x20003B68 (g_bss_20003b68)
  0x0801cdca: 41f2f41e  movw     lr, #0x11f4
  0x0801cdce: 0bf52572  add.w    r2, fp, #0x294
  0x0801cdd2: 40f6ec1c  movw     ip, #0x9ec
  0x0801cdd6: 2160      str      r1, [r4]
  0x0801cdd8: 41f26451  movw     r1, #0x1564
  0x0801cddc: c2f2000e  movt     lr, #0x2000 ; =0x200011F4 (g_bss_200011f4)
  0x0801cde0: 2492      str      r2, [sp, #0x90]
  0x0801cde2: 821c      adds     r2, r0, #2
  0x0801cde4: 0430      adds     r0, #4
  0x0801cde6: c2f2000c  movt     ip, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x0801cdea: c2f20001  movt     r1, #0x2000 ; =0x20001564 (g_bss_20001564)
  0x0801cdee: 0bf2b127  addw     r7, fp, #0x2b1
  0x0801cdf2: 0cf2ee26  addw     r6, ip, #0x2ee
  0x0801cdf6: c4e90420  strd     r2, r0, [r4, #0x10]
  0x0801cdfa: 01f15a00  add.w    r0, r1, #0x5a
  0x0801cdfe: 0ef10808  add.w    r8, lr, #8
  0x0801ce02: c4e90676  strd     r7, r6, [r4, #0x18]
  0x0801ce06: c4e90808  strd     r0, r8, [r4, #0x20]
  0x0801ce0a: 41f26810  movw     r0, #0x1168
  0x0801ce0e: 8a46      mov      sl, r1
  0x0801ce10: 0ef10a01  add.w    r1, lr, #0xa
  0x0801ce14: 0ef10c02  add.w    r2, lr, #0xc
  0x0801ce18: 0cf13507  add.w    r7, ip, #0x35
  0x0801ce1c: c2f20000  movt     r0, #0x2000 ; =0x20001168 (g_bss_20001168)
  0x0801ce20: 04f14005  add.w    r5, r4, #0x40
  0x0801ce24: c4e90a12  strd     r1, r2, [r4, #0x28]
  0x0801ce28: e763      str      r7, [r4, #0x3c]
  0x0801ce2a: 811c      adds     r1, r0, #2
  0x0801ce2c: 0bf10102  add.w    r2, fp, #1
  0x0801ce30: 0bf19a07  add.w    r7, fp, #0x9a
  0x0801ce34: 0bf19803  add.w    r3, fp, #0x98
  0x0801ce38: 0bf54476  add.w    r6, fp, #0x310
  0x0801ce3c: 87c5      stm      r5!, {r0, r1, r2, r7}
  0x0801ce3e: 43f29070  movw     r0, #0x3790
  0x0801ce42: c4e91436  strd     r3, r6, [r4, #0x50]
  0x0801ce46: c2f20000  movt     r0, #0x2000 ; =0x20003790 (g_bss_20003790)
  0x0801ce4a: dbf8d022  ldr.w    r2, [fp, #0x2d0]
  0x0801ce4e: dcf8a032  ldr.w    r3, [ip, #0x2a0]
  0x0801ce52: 00f2ce29  addw     sb, r0, #0x2ce
  0x0801ce56: 00f53471  add.w    r1, r0, #0x2d0
  0x0801ce5a: 41f27026  movw     r6, #0x1270
  0x0801ce5e: c2f20006  movt     r6, #0x2000 ; =0x20001270 (g_bss_20001270)
  0x0801ce62: c4e91a91  strd     sb, r1, [r4, #0x68]
  0x0801ce66: c4e91c23  strd     r2, r3, [r4, #0x70]
  0x0801ce6a: 44f23402  movw     r2, #0x4034
  0x0801ce6e: 0c36      adds     r6, #0xc
  0x0801ce70: c2f20002  movt     r2, #0x2000 ; =0x20004034 (g_bss_20004034)
  0x0801ce74: e667      str      r6, [r4, #0x7c]
  0x0801ce76: 02f11601  add.w    r1, r2, #0x16
  0x0801ce7a: 02f11403  add.w    r3, r2, #0x14
  0x0801ce7e: 02f10e06  add.w    r6, r2, #0xe
  0x0801ce82: c4e92213  strd     r1, r3, [r4, #0x88]
  0x0801ce86: c4f89460  str.w    r6, [r4, #0x94]
  0x0801ce8a: 0cf20a31  addw     r1, ip, #0x30a
  0x0801ce8e: 02f13a03  add.w    r3, r2, #0x3a
  0x0801ce92: 02f14006  add.w    r6, r2, #0x40
  0x0801ce96: 02f14407  add.w    r7, r2, #0x44
  0x0801ce9a: c4e92913  strd     r1, r3, [r4, #0xa4]
  0x0801ce9e: c4e92c67  strd     r6, r7, [r4, #0xb0]
  0x0801cea2: 42f6d067  movw     r7, #0x2ed0
  0x0801cea6: 02f14200  add.w    r0, r2, #0x42
  0x0801ceaa: c2f20007  movt     r7, #0x2000 ; =0x20002ED0 (g_bss_20002ed0)
  0x0801ceae: c4f8b800  str.w    r0, [r4, #0xb8]
  0x0801ceb2: 07f58070  add.w    r0, r7, #0x100
  0x0801ceb6: 07f14801  add.w    r1, r7, #0x48
  0x0801ceba: 07f58c73  add.w    r3, r7, #0x118
  0x0801cebe: 07f15806  add.w    r6, r7, #0x58
  0x0801cec2: c4f8c000  str.w    r0, [r4, #0xc0]
  0x0801cec6: 07f23630  addw     r0, r7, #0x336
  0x0801ceca: 04f1d005  add.w    r5, r4, #0xd0
  0x0801cece: c4f8c410  str.w    r1, [r4, #0xc4]
  0x0801ced2: 07f54e71  add.w    r1, r7, #0x338
  0x0801ced6: c4f8c830  str.w    r3, [r4, #0xc8]
  0x0801ceda: 07f54d73  add.w    r3, r7, #0x334
  0x0801cede: c4f8cc60  str.w    r6, [r4, #0xcc]
  0x0801cee2: 07f22e36  addw     r6, r7, #0x32e
  0x0801cee6: 4bc5      stm      r5!, {r0, r1, r3, r6}
  0x0801cee8: 07f23a30  addw     r0, r7, #0x33a
  0x0801ceec: 07f54f71  add.w    r1, r7, #0x33c
  0x0801cef0: 07f23e33  addw     r3, r7, #0x33e
  0x0801cef4: 07f55076  add.w    r6, r7, #0x340
  0x0801cef8: c4f8e000  str.w    r0, [r4, #0xe0]
  0x0801cefc: 07f28630  addw     r0, r7, #0x386
  0x0801cf00: 04f1f005  add.w    r5, r4, #0xf0
  0x0801cf04: c4f8e410  str.w    r1, [r4, #0xe4]
  0x0801cf08: 07f57671  add.w    r1, r7, #0x3d8
  0x0801cf0c: c4f8e830  str.w    r3, [r4, #0xe8]
  0x0801cf10: 07f2da33  addw     r3, r7, #0x3da
  0x0801cf14: c4f8ec60  str.w    r6, [r4, #0xec]
  0x0801cf18: 07f57776  add.w    r6, r7, #0x3dc
  0x0801cf1c: 4bc5      stm      r5!, {r0, r1, r3, r6}
  0x0801cf1e: 41f27045  movw     r5, #0x1470
  0x0801cf22: c2f20005  movt     r5, #0x2000 ; =0x20001470 (g_bss_20001470)
  0x0801cf26: 41f2f861  movw     r1, #0x16f8
  0x0801cf2a: 05f12000  add.w    r0, r5, #0x20
  0x0801cf2e: 05f10e03  add.w    r3, r5, #0xe
  0x0801cf32: c2f20001  movt     r1, #0x2000 ; =0x200016F8 (g_bss_200016f8)
  0x0801cf36: c4f80001  str.w    r0, [r4, #0x100]
  0x0801cf3a: 881c      adds     r0, r1, #2
  0x0801cf3c: c4f80431  str.w    r3, [r4, #0x104]
  0x0801cf40: 05f10a03  add.w    r3, r5, #0xa
  0x0801cf44: c4f81001  str.w    r0, [r4, #0x110]
  0x0801cf48: 05f1aa00  add.w    r0, r5, #0xaa
  0x0801cf4c: c4f81431  str.w    r3, [r4, #0x114]
  0x0801cf50: 05f1c203  add.w    r3, r5, #0xc2
  0x0801cf54: c4e94603  strd     r0, r3, [r4, #0x118]
  0x0801cf58: 05f1c400  add.w    r0, r5, #0xc4
  0x0801cf5c: 05f1d003  add.w    r3, r5, #0xd0
  0x0801cf60: c4f82001  str.w    r0, [r4, #0x120]
  0x0801cf64: 05f1d400  add.w    r0, r5, #0xd4
  0x0801cf68: c4f82831  str.w    r3, [r4, #0x128]
  0x0801cf6c: 05f1da03  add.w    r3, r5, #0xda
  0x0801cf70: c4f82c01  str.w    r0, [r4, #0x12c]
  0x0801cf74: 05f1e000  add.w    r0, r5, #0xe0
  0x0801cf78: c4f83031  str.w    r3, [r4, #0x130]
  0x0801cf7c: 05f1ee03  add.w    r3, r5, #0xee
  0x0801cf80: c4f83401  str.w    r0, [r4, #0x134]
  0x0801cf84: 0ef16c00  add.w    r0, lr, #0x6c
  0x0801cf88: c4e94e30  strd     r3, r0, [r4, #0x138]
  0x0801cf8c: 05f11800  add.w    r0, r5, #0x18
  0x0801cf90: 01f15003  add.w    r3, r1, #0x50
  0x0801cf94: c4f84001  str.w    r0, [r4, #0x140]
  0x0801cf98: 01f13c00  add.w    r0, r1, #0x3c
  0x0801cf9c: c4f84431  str.w    r3, [r4, #0x144]
  0x0801cfa0: 01f15103  add.w    r3, r1, #0x51
  0x0801cfa4: c4f84801  str.w    r0, [r4, #0x148]
  0x0801cfa8: 0af15e00  add.w    r0, sl, #0x5e
  0x0801cfac: c4e95339  strd     r3, sb, [r4, #0x14c]
  0x0801cfb0: c4f85401  str.w    r0, [r4, #0x154]
  0x0801cfb4: dbf87400  ldr.w    r0, [fp, #0x74]
  0x0801cfb8: 8e46      mov      lr, r1
  0x0801cfba: c4f85c81  str.w    r8, [r4, #0x15c]
  0x0801cfbe: 05f1d601  add.w    r1, r5, #0xd6
  0x0801cfc2: 04f5b278  add.w    r8, r4, #0x164
  0x0801cfc6: 05f1d203  add.w    r3, r5, #0xd2
  0x0801cfca: 05f10806  add.w    r6, r5, #8
  0x0801cfce: 88e84900  stm.w    r8, {r0, r3, r6}
  0x0801cfd2: c4f87011  str.w    r1, [r4, #0x170]
  0x0801cfd6: 41f2ec61  movw     r1, #0x16ec
  0x0801cfda: 40f2000a  movw     sl, #0
  0x0801cfde: c2f20001  movt     r1, #0x2000 ; =0x200016EC (g_bss_200016ec)
  0x0801cfe2: c2f2000a  movt     sl, #0x2000 ; =0x20000000 (g_data_20000000)
  0x0801cfe6: 01f10a03  add.w    r3, r1, #0xa
  0x0801cfea: c4e97013  strd     r1, r3, [r4, #0x1c0]
  0x0801cfee: 0af25711  addw     r1, sl, #0x157
  0x0801cff2: 41f22c16  movw     r6, #0x112c
  0x0801cff6: c4f8e011  str.w    r1, [r4, #0x1e0]
  0x0801cffa: 0cf20131  addw     r1, ip, #0x301
  0x0801cffe: c2f20006  movt     r6, #0x2000 ; =0x2000112C (g_bss_2000112c)
  0x0801d002: baf81e00  ldrh.w   r0, [sl, #0x1e]
  0x0801d006: c4f8e811  str.w    r1, [r4, #0x1e8]
  0x0801d00a: 06f13201  add.w    r1, r6, #0x32
  0x0801d00e: c4f8f811  str.w    r1, [r4, #0x1f8]
  0x0801d012: 06f13401  add.w    r1, r6, #0x34
  0x0801d016: c4f8fc11  str.w    r1, [r4, #0x1fc]
  0x0801d01a: baf82210  ldrh.w   r1, [sl, #0x22]
  0x0801d01e: c4f8a801  str.w    r0, [r4, #0x1a8]
  0x0801d022: c4f80402  str.w    r0, [r4, #0x204]
  0x0801d026: daf82400  ldr.w    r0, [sl, #0x24]
  0x0801d02a: c4f8a411  str.w    r1, [r4, #0x1a4]
  0x0801d02e: c4f80812  str.w    r1, [r4, #0x208]
  0x0801d032: daf82810  ldr.w    r1, [sl, #0x28]
  0x0801d036: c4f8ac01  str.w    r0, [r4, #0x1ac]
  0x0801d03a: c4f81402  str.w    r0, [r4, #0x214]
  0x0801d03e: daf83800  ldr.w    r0, [sl, #0x38]
  0x0801d042: c4f8cc11  str.w    r1, [r4, #0x1cc]
  0x0801d046: c4f81012  str.w    r1, [r4, #0x210]
  0x0801d04a: daf82c10  ldr.w    r1, [sl, #0x2c]
  0x0801d04e: c4f81c02  str.w    r0, [r4, #0x21c]
  0x0801d052: 0af11800  add.w    r0, sl, #0x18
  0x0801d056: c4f88001  str.w    r0, [r4, #0x180]
  0x0801d05a: c4f82402  str.w    r0, [r4, #0x224]
  0x0801d05e: 0af12000  add.w    r0, sl, #0x20
  0x0801d062: c4f81812  str.w    r1, [r4, #0x218]
  0x0801d066: daf83c10  ldr.w    r1, [sl, #0x3c]
  0x0801d06a: c4f89801  str.w    r0, [r4, #0x198]
  0x0801d06e: c4f82c02  str.w    r0, [r4, #0x22c]
  0x0801d072: daf83000  ldr.w    r0, [sl, #0x30]
  0x0801d076: c4f82012  str.w    r1, [r4, #0x220]
  0x0801d07a: 0af11c01  add.w    r1, sl, #0x1c
  0x0801d07e: c4f8d401  str.w    r0, [r4, #0x1d4]
  0x0801d082: c4f83802  str.w    r0, [r4, #0x238]
  0x0801d086: daf83400  ldr.w    r0, [sl, #0x34]
  0x0801d08a: c4f88c11  str.w    r1, [r4, #0x18c]
  0x0801d08e: c4f82812  str.w    r1, [r4, #0x228]
  0x0801d092: daf84010  ldr.w    r1, [sl, #0x40]
  0x0801d096: c4f83c02  str.w    r0, [r4, #0x23c]
  0x0801d09a: 0cf20e30  addw     r0, ip, #0x30e
  0x0801d09e: c4f8b811  str.w    r1, [r4, #0x1b8]
  0x0801d0a2: c4f83412  str.w    r1, [r4, #0x234]
  0x0801d0a6: 0cf54271  add.w    r1, ip, #0x308
  0x0801d0aa: c4f84002  str.w    r0, [r4, #0x240]
  0x0801d0ae: 0cf54370  add.w    r0, ip, #0x30c
  0x0801d0b2: e165      str      r1, [r4, #0x5c]
  0x0801d0b4: c4f84402  str.w    r0, [r4, #0x244]
  0x0801d0b8: 0cf54470  add.w    r0, ip, #0x310
  0x0801d0bc: c4f8a010  str.w    r1, [r4, #0xa0]
  0x0801d0c0: c4f87412  str.w    r1, [r4, #0x274]
  0x0801d0c4: 0cf21e31  addw     r1, ip, #0x31e
  0x0801d0c8: c4f85002  str.w    r0, [r4, #0x250]
  0x0801d0cc: 0cf54670  add.w    r0, ip, #0x318
  0x0801d0d0: a167      str      r1, [r4, #0x78]
  0x0801d0d2: c4f87812  str.w    r1, [r4, #0x278]
  0x0801d0d6: 0cf54871  add.w    r1, ip, #0x320
  0x0801d0da: c4f85402  str.w    r0, [r4, #0x254]
  0x0801d0de: 0cf54a70  add.w    r0, ip, #0x328
  0x0801d0e2: c4f87c12  str.w    r1, [r4, #0x27c]
  0x0801d0e6: 0bf10701  add.w    r1, fp, #7
  0x0801d0ea: c4f85c02  str.w    r0, [r4, #0x25c]
  0x0801d0ee: 0cf22630  addw     r0, ip, #0x326
  0x0801d0f2: c4f88012  str.w    r1, [r4, #0x280]
  0x0801d0f6: 0bf10801  add.w    r1, fp, #8
  0x0801d0fa: c4f86002  str.w    r0, [r4, #0x260]
  0x0801d0fe: 0cf21230  addw     r0, ip, #0x312
  0x0801d102: c4f88412  str.w    r1, [r4, #0x284]
  0x0801d106: 0bf10901  add.w    r1, fp, #9
  0x0801d10a: c4f86402  str.w    r0, [r4, #0x264]
  0x0801d10e: 0cf54570  add.w    r0, ip, #0x314
  0x0801d112: c4f88812  str.w    r1, [r4, #0x288]
  0x0801d116: 0bf11801  add.w    r1, fp, #0x18
  0x0801d11a: c4f86802  str.w    r0, [r4, #0x268]
  0x0801d11e: 0cf21630  addw     r0, ip, #0x316
  0x0801d122: c4f88c12  str.w    r1, [r4, #0x28c]
  0x0801d126: 0bf11a01  add.w    r1, fp, #0x1a
  0x0801d12a: 0af5ab73  add.w    r3, sl, #0x156
  0x0801d12e: c4f86c02  str.w    r0, [r4, #0x26c]
  0x0801d132: 0af5aa70  add.w    r0, sl, #0x154
  0x0801d136: c4f89012  str.w    r1, [r4, #0x290]
  0x0801d13a: 0bf11c01  add.w    r1, fp, #0x1c
  0x0801d13e: c4f8e431  str.w    r3, [r4, #0x1e4]
  0x0801d142: 0af18c03  add.w    r3, sl, #0x8c
  0x0801d146: c4f87002  str.w    r0, [r4, #0x270]
  0x0801d14a: 0bf12000  add.w    r0, fp, #0x20
  0x0801d14e: c4f89412  str.w    r1, [r4, #0x294]
  0x0801d152: 0bf12601  add.w    r1, fp, #0x26
  0x0801d156: c4f8ec31  str.w    r3, [r4, #0x1ec]
  0x0801d15a: 2066      str      r0, [r4, #0x60]
  0x0801d15c: c4f87c01  str.w    r0, [r4, #0x17c]
  0x0801d160: c4e9a601  strd     r0, r1, [r4, #0x298]
  0x0801d164: 0bf12e00  add.w    r0, fp, #0x2e
  0x0801d168: 0bf13701  add.w    r1, fp, #0x37
  0x0801d16c: c4f8a002  str.w    r0, [r4, #0x2a0]
  0x0801d170: 0bf13900  add.w    r0, fp, #0x39
  0x0801d174: c4f8a412  str.w    r1, [r4, #0x2a4]
  0x0801d178: 0bf14401  add.w    r1, fp, #0x44
  0x0801d17c: c4f8a802  str.w    r0, [r4, #0x2a8]
  0x0801d180: 0bf15c00  add.w    r0, fp, #0x5c
  0x0801d184: c4f8ac12  str.w    r1, [r4, #0x2ac]
  0x0801d188: 0bf1d801  add.w    r1, fp, #0xd8
  0x0801d18c: c4f8b002  str.w    r0, [r4, #0x2b0]
  0x0801d190: 0bf15f00  add.w    r0, fp, #0x5f
  0x0801d194: c4f8b412  str.w    r1, [r4, #0x2b4]
  0x0801d198: c4f8bc02  str.w    r0, [r4, #0x2bc]
  0x0801d19c: dbe92101  ldrd     r0, r1, [fp, #0x84]
  0x0801d1a0: 249b      ldr      r3, [sp, #0x90]
  0x0801d1a2: c4f8c412  str.w    r1, [r4, #0x2c4]
  0x0801d1a6: dbf88c10  ldr.w    r1, [fp, #0x8c]
  0x0801d1aa: a360      str      r3, [r4, #8]
  0x0801d1ac: c4f8cc32  str.w    r3, [r4, #0x2cc]
  0x0801d1b0: 0bf52673  add.w    r3, fp, #0x298
  0x0801d1b4: c4f8c812  str.w    r1, [r4, #0x2c8]
  0x0801d1b8: 0bf2a621  addw     r1, fp, #0x2a6
  0x0801d1bc: c4f8d032  str.w    r3, [r4, #0x2d0]
  0x0801d1c0: 0bf52973  add.w    r3, fp, #0x2a4
  0x0801d1c4: c4f8c002  str.w    r0, [r4, #0x2c0]
  0x0801d1c8: c4e90d13  strd     r1, r3, [r4, #0x34]
  0x0801d1cc: c4e9b631  strd     r3, r1, [r4, #0x2d8]
  0x0801d1d0: 0bf52a71  add.w    r1, fp, #0x2a8
  0x0801d1d4: c4f8e012  str.w    r1, [r4, #0x2e0]
  0x0801d1d8: 0bf52b71  add.w    r1, fp, #0x2ac
  0x0801d1dc: 0bf2aa23  addw     r3, fp, #0x2aa
  0x0801d1e0: c4f8e812  str.w    r1, [r4, #0x2e8]
  0x0801d1e4: dbf8f812  ldr.w    r1, [fp, #0x2f8]
  0x0801d1e8: c4f8e432  str.w    r3, [r4, #0x2e4]
  0x0801d1ec: 0bf2b223  addw     r3, fp, #0x2b2
  0x0801d1f0: c4e9bb33  strd     r3, r3, [r4, #0x2ec]
  0x0801d1f4: c4f8f412  str.w    r1, [r4, #0x2f4]
  0x0801d1f8: dbf8d812  ldr.w    r1, [fp, #0x2d8]
  0x0801d1fc: 42f6bc30  movw     r0, #0x2bbc
  0x0801d200: c4f8f812  str.w    r1, [r4, #0x2f8]
  0x0801d204: 911c      adds     r1, r2, #2
  0x0801d206: c4f80413  str.w    r1, [r4, #0x304]
  0x0801d20a: 111d      adds     r1, r2, #4
  0x0801d20c: c4f80813  str.w    r1, [r4, #0x308]
  0x0801d210: 911d      adds     r1, r2, #6
  0x0801d212: c4f80c13  str.w    r1, [r4, #0x30c]
  0x0801d216: 02f10801  add.w    r1, r2, #8
  0x0801d21a: c4f88410  str.w    r1, [r4, #0x84]
  0x0801d21e: c4f81013  str.w    r1, [r4, #0x310]
  0x0801d222: 02f10c01  add.w    r1, r2, #0xc
  0x0801d226: c4f81413  str.w    r1, [r4, #0x314]
  0x0801d22a: 02f11801  add.w    r1, r2, #0x18
  0x0801d22e: c4f82413  str.w    r1, [r4, #0x324]
  0x0801d232: 02f11a01  add.w    r1, r2, #0x1a
  0x0801d236: c4f89c10  str.w    r1, [r4, #0x9c]
  0x0801d23a: c4f82813  str.w    r1, [r4, #0x328]
  0x0801d23e: 02f11c01  add.w    r1, r2, #0x1c
  0x0801d242: c4f82c13  str.w    r1, [r4, #0x32c]
  0x0801d246: 02f11e01  add.w    r1, r2, #0x1e
  0x0801d24a: c4f89810  str.w    r1, [r4, #0x98]
  0x0801d24e: c4f83013  str.w    r1, [r4, #0x330]
  0x0801d252: 02f12001  add.w    r1, r2, #0x20
  0x0801d256: c2f20000  movt     r0, #0x2000
  0x0801d25a: c4f83413  str.w    r1, [r4, #0x334]
  0x0801d25e: 02f12201  add.w    r1, r2, #0x22
  0x0801d262: c4f83813  str.w    r1, [r4, #0x338]
  0x0801d266: 00f1c801  add.w    r1, r0, #0xc8
  0x0801d26a: c4f84013  str.w    r1, [r4, #0x340]
  0x0801d26e: 00f1c901  add.w    r1, r0, #0xc9
  0x0801d272: c4f84413  str.w    r1, [r4, #0x344]
  0x0801d276: 00f1ca01  add.w    r1, r0, #0xca
  0x0801d27a: c4f84813  str.w    r1, [r4, #0x348]
  0x0801d27e: 00f1cc01  add.w    r1, r0, #0xcc
  0x0801d282: c4f84c13  str.w    r1, [r4, #0x34c]
  0x0801d286: 00f1ce01  add.w    r1, r0, #0xce
  0x0801d28a: c4f85013  str.w    r1, [r4, #0x350]
  0x0801d28e: 00f1d001  add.w    r1, r0, #0xd0
  0x0801d292: c4f85413  str.w    r1, [r4, #0x354]
  0x0801d296: 00f1d201  add.w    r1, r0, #0xd2
  0x0801d29a: c4f85813  str.w    r1, [r4, #0x358]
  0x0801d29e: 00f1d601  add.w    r1, r0, #0xd6
  0x0801d2a2: c4f85c13  str.w    r1, [r4, #0x35c]
  0x0801d2a6: 00f1d401  add.w    r1, r0, #0xd4
  0x0801d2aa: c4f86013  str.w    r1, [r4, #0x360]
  0x0801d2ae: 02f13001  add.w    r1, r2, #0x30
  0x0801d2b2: c4f86413  str.w    r1, [r4, #0x364]
  0x0801d2b6: 02f13201  add.w    r1, r2, #0x32
  0x0801d2ba: c4f86813  str.w    r1, [r4, #0x368]
  0x0801d2be: 02f13401  add.w    r1, r2, #0x34
  0x0801d2c2: c4f86c13  str.w    r1, [r4, #0x36c]
  0x0801d2c6: 02f13601  add.w    r1, r2, #0x36
  0x0801d2ca: c4f87013  str.w    r1, [r4, #0x370]
  0x0801d2ce: 02f13701  add.w    r1, r2, #0x37
  0x0801d2d2: 00f11603  add.w    r3, r0, #0x16
  0x0801d2d6: c4f88020  str.w    r2, [r4, #0x80]
  0x0801d2da: c4f8bc10  str.w    r1, [r4, #0xbc]
  0x0801d2de: c4f87413  str.w    r1, [r4, #0x374]
  0x0801d2e2: 02f13c01  add.w    r1, r2, #0x3c
  0x0801d2e6: c4f80023  str.w    r2, [r4, #0x300]
  0x0801d2ea: 3e32      adds     r2, #0x3e
  0x0801d2ec: e360      str      r3, [r4, #0xc]
  0x0801d2ee: c4f83c33  str.w    r3, [r4, #0x33c]
  0x0801d2f2: c4f8ac10  str.w    r1, [r4, #0xac]
  0x0801d2f6: c4e9de21  strd     r2, r1, [r4, #0x378]
  0x0801d2fa: 43f2b422  movw     r2, #0x32b4
  0x0801d2fe: c2f20002  movt     r2, #0x2000 ; =0x200032B4 (g_bss_200032b4)
  0x0801d302: 02f11e01  add.w    r1, r2, #0x1e
  0x0801d306: c4f88013  str.w    r1, [r4, #0x380]
  0x0801d30a: 02f14c01  add.w    r1, r2, #0x4c
  0x0801d30e: c4f88413  str.w    r1, [r4, #0x384]
  0x0801d312: 02f15801  add.w    r1, r2, #0x58
  0x0801d316: c4f88813  str.w    r1, [r4, #0x388]
  0x0801d31a: 02f12401  add.w    r1, r2, #0x24
  0x0801d31e: c4f88c13  str.w    r1, [r4, #0x38c]
  0x0801d322: 02f12a01  add.w    r1, r2, #0x2a
  0x0801d326: c4f89013  str.w    r1, [r4, #0x390]
  0x0801d32a: 02f12601  add.w    r1, r2, #0x26
  0x0801d32e: c4f89413  str.w    r1, [r4, #0x394]
  0x0801d332: 911c      adds     r1, r2, #2
  0x0801d334: c4f89813  str.w    r1, [r4, #0x398]
  0x0801d338: 111d      adds     r1, r2, #4
  0x0801d33a: c4f89c13  str.w    r1, [r4, #0x39c]
  0x0801d33e: 02f12c01  add.w    r1, r2, #0x2c
  0x0801d342: c4f8a013  str.w    r1, [r4, #0x3a0]
  0x0801d346: 02f15001  add.w    r1, r2, #0x50
  0x0801d34a: c4f8a413  str.w    r1, [r4, #0x3a4]
  0x0801d34e: 02f13601  add.w    r1, r2, #0x36
  0x0801d352: c4f8a813  str.w    r1, [r4, #0x3a8]
  0x0801d356: 02f15201  add.w    r1, r2, #0x52
  0x0801d35a: c4f8ac13  str.w    r1, [r4, #0x3ac]
  0x0801d35e: 02f14e01  add.w    r1, r2, #0x4e
  0x0801d362: c4f8b013  str.w    r1, [r4, #0x3b0]
  0x0801d366: 02f15901  add.w    r1, r2, #0x59
  0x0801d36a: c4f8b413  str.w    r1, [r4, #0x3b4]
  0x0801d36e: 911d      adds     r1, r2, #6
  0x0801d370: c4f8b813  str.w    r1, [r4, #0x3b8]
  0x0801d374: 02f10801  add.w    r1, r2, #8
  0x0801d378: c4f8bc13  str.w    r1, [r4, #0x3bc]
  0x0801d37c: 00f15101  add.w    r1, r0, #0x51
  0x0801d380: c4f8c013  str.w    r1, [r4, #0x3c0]
  0x0801d384: 00f10c01  add.w    r1, r0, #0xc
  0x0801d388: c4f8c413  str.w    r1, [r4, #0x3c4]
  0x0801d38c: 00f16001  add.w    r1, r0, #0x60
  0x0801d390: c4f8c813  str.w    r1, [r4, #0x3c8]
  0x0801d394: 00f16201  add.w    r1, r0, #0x62
  0x0801d398: c4f8cc13  str.w    r1, [r4, #0x3cc]
  0x0801d39c: 00f16401  add.w    r1, r0, #0x64
  0x0801d3a0: c4f8d013  str.w    r1, [r4, #0x3d0]
  0x0801d3a4: 00f16601  add.w    r1, r0, #0x66
  0x0801d3a8: c4f8d413  str.w    r1, [r4, #0x3d4]
  0x0801d3ac: 00f16801  add.w    r1, r0, #0x68
  0x0801d3b0: c4f8d813  str.w    r1, [r4, #0x3d8]
  0x0801d3b4: 00f16a01  add.w    r1, r0, #0x6a
  0x0801d3b8: c4f8dc13  str.w    r1, [r4, #0x3dc]
  0x0801d3bc: 00f16c01  add.w    r1, r0, #0x6c
  0x0801d3c0: c4f8e013  str.w    r1, [r4, #0x3e0]
  0x0801d3c4: 00f1ba01  add.w    r1, r0, #0xba
  0x0801d3c8: c430      adds     r0, #0xc4
  0x0801d3ca: c4f8e803  str.w    r0, [r4, #0x3e8]
  0x0801d3ce: 0cf1d600  add.w    r0, ip, #0xd6
  0x0801d3d2: c4f8e413  str.w    r1, [r4, #0x3e4]
  0x0801d3d6: 0cf53471  add.w    r1, ip, #0x2d0
  0x0801d3da: 41f28023  movw     r3, #0x1280
  0x0801d3de: c4f8f003  str.w    r0, [r4, #0x3f0]
  0x0801d3e2: 02f14800  add.w    r0, r2, #0x48
  0x0801d3e6: 6166      str      r1, [r4, #0x64]
  0x0801d3e8: c2f20003  movt     r3, #0x2000 ; =0x20001280 (g_bss_20001280)
  0x0801d3ec: c4f8ec13  str.w    r1, [r4, #0x3ec]
  0x0801d3f0: c4f8f403  str.w    r0, [r4, #0x3f4]
  0x0801d3f4: 02f11800  add.w    r0, r2, #0x18
  0x0801d3f8: 02f11a01  add.w    r1, r2, #0x1a
  0x0801d3fc: c4e9fe01  strd     r0, r1, [r4, #0x3f8]
  0x0801d400: 03f13400  add.w    r0, r3, #0x34
  0x0801d404: c4f80004  str.w    r0, [r4, #0x400]
  0x0801d408: 03f10c00  add.w    r0, r3, #0xc
  0x0801d40c: 03f13601  add.w    r1, r3, #0x36
  0x0801d410: c4f80804  str.w    r0, [r4, #0x408]
  0x0801d414: 0bf2e920  addw     r0, fp, #0x2e9
  0x0801d418: c4f80414  str.w    r1, [r4, #0x404]
  0x0801d41c: 03f10e01  add.w    r1, r3, #0xe
  0x0801d420: c4f81804  str.w    r0, [r4, #0x418]
  0x0801d424: 41f25470  movw     r0, #0x1754
  0x0801d428: c4f80c14  str.w    r1, [r4, #0x40c]
  0x0801d42c: 03f12801  add.w    r1, r3, #0x28
  0x0801d430: c2f20000  movt     r0, #0x2000 ; =0x20001754 (g_bss_20001754)
  0x0801d434: c4f81c14  str.w    r1, [r4, #0x41c]
  0x0801d438: 00f10c01  add.w    r1, r0, #0xc
  0x0801d43c: c4f82414  str.w    r1, [r4, #0x424]
  0x0801d440: 00f11001  add.w    r1, r0, #0x10
  0x0801d444: c4f82814  str.w    r1, [r4, #0x428]
  0x0801d448: 00f11401  add.w    r1, r0, #0x14
  0x0801d44c: c4f82c14  str.w    r1, [r4, #0x42c]
  0x0801d450: 00f10e01  add.w    r1, r0, #0xe
  0x0801d454: 1630      adds     r0, #0x16
  0x0801d456: c4f83c04  str.w    r0, [r4, #0x43c]
  0x0801d45a: 05f1e800  add.w    r0, r5, #0xe8
  0x0801d45e: c4f84404  str.w    r0, [r4, #0x444]
  0x0801d462: 0ef11e00  add.w    r0, lr, #0x1e
  0x0801d466: c4f85404  str.w    r0, [r4, #0x454]
  0x0801d46a: 41f2f410  movw     r0, #0x11f4
  0x0801d46e: c2f20000  movt     r0, #0x2000 ; =0x200011F4 (g_bss_200011f4)
  0x0801d472: c4f83014  str.w    r1, [r4, #0x430]
  0x0801d476: 05f1cc01  add.w    r1, r5, #0xcc
  0x0801d47a: 4c30      adds     r0, #0x4c
  0x0801d47c: c4f82411  str.w    r1, [r4, #0x124]
  0x0801d480: c4f84014  str.w    r1, [r4, #0x440]
  0x0801d484: 0ef11c01  add.w    r1, lr, #0x1c
  0x0801d488: c4f85c04  str.w    r0, [r4, #0x45c]
  0x0801d48c: 0cf59d70  add.w    r0, ip, #0x13a
  0x0801d490: c4f85014  str.w    r1, [r4, #0x450]
  0x0801d494: 0ef12001  add.w    r1, lr, #0x20
  0x0801d498: c4f87004  str.w    r0, [r4, #0x470]
  0x0801d49c: 0cf59f70  add.w    r0, ip, #0x13e
  0x0801d4a0: c4f85814  str.w    r1, [r4, #0x458]
  0x0801d4a4: 0cf59e71  add.w    r1, ip, #0x13c
  0x0801d4a8: c4f87804  str.w    r0, [r4, #0x478]
  0x0801d4ac: 44f20000  movw     r0, #0x4000
  0x0801d4b0: c4f87414  str.w    r1, [r4, #0x474]
  0x0801d4b4: 0cf5a071  add.w    r1, ip, #0x140
  0x0801d4b8: c2f20000  movt     r0, #0x2000 ; =0x20004000 (g_bss_20004000)
  0x0801d4bc: c4f87c14  str.w    r1, [r4, #0x47c]
  0x0801d4c0: 811c      adds     r1, r0, #2
  0x0801d4c2: c4f88414  str.w    r1, [r4, #0x484]
  0x0801d4c6: 011d      adds     r1, r0, #4
  0x0801d4c8: c4f88814  str.w    r1, [r4, #0x488]
  0x0801d4cc: 811d      adds     r1, r0, #6
  0x0801d4ce: c4f88c14  str.w    r1, [r4, #0x48c]
  0x0801d4d2: 00f10801  add.w    r1, r0, #8
  0x0801d4d6: c4f89014  str.w    r1, [r4, #0x490]
  0x0801d4da: 00f10a01  add.w    r1, r0, #0xa
  0x0801d4de: c4f89414  str.w    r1, [r4, #0x494]
  0x0801d4e2: 00f10c01  add.w    r1, r0, #0xc
  0x0801d4e6: c4f89814  str.w    r1, [r4, #0x498]
  0x0801d4ea: 00f10e01  add.w    r1, r0, #0xe
  0x0801d4ee: c4f89c14  str.w    r1, [r4, #0x49c]
  0x0801d4f2: 00f11001  add.w    r1, r0, #0x10
  0x0801d4f6: c4f8a014  str.w    r1, [r4, #0x4a0]
  0x0801d4fa: 00f11201  add.w    r1, r0, #0x12
  0x0801d4fe: c4f8a414  str.w    r1, [r4, #0x4a4]
  0x0801d502: 00f11401  add.w    r1, r0, #0x14
  0x0801d506: c4f8a814  str.w    r1, [r4, #0x4a8]
  0x0801d50a: 00f11601  add.w    r1, r0, #0x16
  0x0801d50e: c4f8ac14  str.w    r1, [r4, #0x4ac]
  0x0801d512: 00f11801  add.w    r1, r0, #0x18
  0x0801d516: c4f8b014  str.w    r1, [r4, #0x4b0]
  0x0801d51a: 00f11a01  add.w    r1, r0, #0x1a
  0x0801d51e: c4f8b414  str.w    r1, [r4, #0x4b4]
  0x0801d522: 00f11c01  add.w    r1, r0, #0x1c
  0x0801d526: 0cf20636  addw     r6, ip, #0x306
  0x0801d52a: c4f8b814  str.w    r1, [r4, #0x4b8]
  0x0801d52e: 0af59c71  add.w    r1, sl, #0x138
  0x0801d532: c4e99261  strd     r6, r1, [r4, #0x248]
  0x0801d536: c4f88004  str.w    r0, [r4, #0x480]
  0x0801d53a: 1e30      adds     r0, #0x1e
  0x0801d53c: c4f8bc04  str.w    r0, [r4, #0x4bc]
  0x0801d540: 0af16c00  add.w    r0, sl, #0x6c
  0x0801d544: c4f8c004  str.w    r0, [r4, #0x4c0]
  0x0801d548: 0af16e00  add.w    r0, sl, #0x6e
  0x0801d54c: c4f8c404  str.w    r0, [r4, #0x4c4]
  0x0801d550: 0af17600  add.w    r0, sl, #0x76
  0x0801d554: c4f8c804  str.w    r0, [r4, #0x4c8]
  0x0801d558: 0af17000  add.w    r0, sl, #0x70
  0x0801d55c: c4f8cc04  str.w    r0, [r4, #0x4cc]
  0x0801d560: 0af17400  add.w    r0, sl, #0x74
  0x0801d564: c4f8d004  str.w    r0, [r4, #0x4d0]
  0x0801d568: daf82c00  ldr.w    r0, [sl, #0x2c]
  0x0801d56c: 2291      str      r1, [sp, #0x88]
  0x0801d56e: c4f8ec04  str.w    r0, [r4, #0x4ec]
  0x0801d572: 43f22470  movw     r0, #0x3724
  0x0801d576: c2f20000  movt     r0, #0x2000 ; =0x20003724 (g_bss_20003724)
  0x0801d57a: 811c      adds     r1, r0, #2
  0x0801d57c: c4f8f004  str.w    r0, [r4, #0x4f0]
  0x0801d580: 0c30      adds     r0, #0xc
  0x0801d582: c4f8f804  str.w    r0, [r4, #0x4f8]
  0x0801d586: 0cf21a30  addw     r0, ip, #0x31a
  0x0801d58a: c4f85802  str.w    r0, [r4, #0x258]
  0x0801d58e: c4f8fc04  str.w    r0, [r4, #0x4fc]
  0x0801d592: 07f51870  add.w    r0, r7, #0x260
  0x0801d596: c4f80005  str.w    r0, [r4, #0x500]
  0x0801d59a: 07f26220  addw     r0, r7, #0x262
  0x0801d59e: c4f80405  str.w    r0, [r4, #0x504]
  0x0801d5a2: 07f51970  add.w    r0, r7, #0x264
  0x0801d5a6: c4f80805  str.w    r0, [r4, #0x508]
  0x0801d5aa: 07f26620  addw     r0, r7, #0x266
  0x0801d5ae: c4f80c05  str.w    r0, [r4, #0x50c]
  0x0801d5b2: 07f52370  add.w    r0, r7, #0x28c
  0x0801d5b6: c4f81005  str.w    r0, [r4, #0x510]
  0x0801d5ba: 07f52d70  add.w    r0, r7, #0x2b4
  0x0801d5be: c4f81405  str.w    r0, [r4, #0x514]
  0x0801d5c2: 0af18a00  add.w    r0, sl, #0x8a
  0x0801d5c6: 1690      str      r0, [sp, #0x58]
  0x0801d5c8: c4f8f401  str.w    r0, [r4, #0x1f4]
  0x0801d5cc: 0af18800  add.w    r0, sl, #0x88
  0x0801d5d0: 1590      str      r0, [sp, #0x54]
  0x0801d5d2: c4f8f001  str.w    r0, [r4, #0x1f0]
  0x0801d5d6: 07f53770  add.w    r0, r7, #0x2dc
  0x0801d5da: c4f81805  str.w    r0, [r4, #0x518]
  0x0801d5de: 07f54170  add.w    r0, r7, #0x304
  0x0801d5e2: c4f81c05  str.w    r0, [r4, #0x51c]
  0x0801d5e6: 07f54270  add.w    r0, r7, #0x308
  0x0801d5ea: c4f82005  str.w    r0, [r4, #0x520]
  0x0801d5ee: 07f20a30  addw     r0, r7, #0x30a
  0x0801d5f2: 4ff00009  mov.w    sb, #0
  0x0801d5f6: c4f82405  str.w    r0, [r4, #0x524]
  0x0801d5fa: 07f54370  add.w    r0, r7, #0x30c
  0x0801d5fe: c4f83092  str.w    sb, [r4, #0x230]
  0x0801d602: c4f8f414  str.w    r1, [r4, #0x4f4]
  0x0801d606: c4f80c92  str.w    sb, [r4, #0x20c]
  0x0801d60a: c4f80092  str.w    sb, [r4, #0x200]
  0x0801d60e: c4e97699  strd     sb, sb, [r4, #0x1d8]
  0x0801d612: c4f82805  str.w    r0, [r4, #0x528]
  0x0801d616: 07f20e30  addw     r0, r7, #0x30e
  0x0801d61a: c4f82c05  str.w    r0, [r4, #0x52c]
  0x0801d61e: 07f5f770  add.w    r0, r7, #0x1ee
  0x0801d622: c4f83005  str.w    r0, [r4, #0x530]
  0x0801d626: 07f54470  add.w    r0, r7, #0x310
  0x0801d62a: c4f83405  str.w    r0, [r4, #0x534]
  0x0801d62e: 07f21230  addw     r0, r7, #0x312
  0x0801d632: c4f83805  str.w    r0, [r4, #0x538]
  0x0801d636: 07f54570  add.w    r0, r7, #0x314
  0x0801d63a: c4f8d091  str.w    sb, [r4, #0x1d0]
  0x0801d63e: c4f8c891  str.w    sb, [r4, #0x1c8]
  0x0801d642: c4f8bc91  str.w    sb, [r4, #0x1bc]
  0x0801d646: c4e96c99  strd     sb, sb, [r4, #0x1b0]
  0x0801d64a: c4f83c05  str.w    r0, [r4, #0x53c]
  0x0801d64e: 07f50570  add.w    r0, r7, #0x214
  0x0801d652: c4f84005  str.w    r0, [r4, #0x540]
  0x0801d656: 07f51b70  add.w    r0, r7, #0x26c
  0x0801d65a: c4f84405  str.w    r0, [r4, #0x544]
  0x0801d65e: 07f26e20  addw     r0, r7, #0x26e
  0x0801d662: c4e96799  strd     sb, sb, [r4, #0x19c]
  0x0801d666: c4f84805  str.w    r0, [r4, #0x548]
  0x0801d66a: 07f52570  add.w    r0, r7, #0x294
  0x0801d66e: c4e96499  strd     sb, sb, [r4, #0x190]
  0x0801d672: c4f84c05  str.w    r0, [r4, #0x54c]
  0x0801d676: 07f29620  addw     r0, r7, #0x296
  0x0801d67a: c4e96199  strd     sb, sb, [r4, #0x184]
  0x0801d67e: c4f85005  str.w    r0, [r4, #0x550]
  0x0801d682: 07f27a20  addw     r0, r7, #0x27a
  0x0801d686: c4f85405  str.w    r0, [r4, #0x554]
  0x0801d68a: 03f13000  add.w    r0, r3, #0x30
  0x0801d68e: 2390      str      r0, [sp, #0x8c]
  0x0801d690: c4f87801  str.w    r0, [r4, #0x178]
  0x0801d694: 43f29070  movw     r0, #0x3790
  0x0801d698: c2f20000  movt     r0, #0x2000 ; =0x20003790 (g_bss_20003790)
  0x0801d69c: 00f53370  add.w    r0, r0, #0x2cc
  0x0801d6a0: 2190      str      r0, [sp, #0x84]
  0x0801d6a2: c4f87401  str.w    r0, [r4, #0x174]
  0x0801d6a6: 07f51e70  add.w    r0, r7, #0x278
  0x0801d6aa: c4f85805  str.w    r0, [r4, #0x558]
  0x0801d6ae: 07f52f70  add.w    r0, r7, #0x2bc
  0x0801d6b2: c4f85c05  str.w    r0, [r4, #0x55c]
  0x0801d6b6: 07f2be20  addw     r0, r7, #0x2be
  0x0801d6ba: c4f86005  str.w    r0, [r4, #0x560]
  0x0801d6be: 07f53970  add.w    r0, r7, #0x2e4
  0x0801d6c2: c4f86405  str.w    r0, [r4, #0x564]
  0x0801d6c6: 07f2e620  addw     r0, r7, #0x2e6
  0x0801d6ca: c4f86805  str.w    r0, [r4, #0x568]
  0x0801d6ce: 0bf29e20  addw     r0, fp, #0x29e
  0x0801d6d2: f046      mov      r8, lr
  0x0801d6d4: b646      mov      lr, r6
  0x0801d6d6: c4f86061  str.w    r6, [r4, #0x160]
  0x0801d6da: 1196      str      r6, [sp, #0x44]
  0x0801d6dc: c4f85801  str.w    r0, [r4, #0x158]
  0x0801d6e0: 0646      mov      r6, r0
  0x0801d6e2: 1390      str      r0, [sp, #0x4c]
  0x0801d6e4: 07f22220  addw     r0, r7, #0x222
  0x0801d6e8: c4f86c05  str.w    r0, [r4, #0x56c]
  0x0801d6ec: 07f50970  add.w    r0, r7, #0x224
  0x0801d6f0: c4f87005  str.w    r0, [r4, #0x570]
  0x0801d6f4: 07f21620  addw     r0, r7, #0x216
  0x0801d6f8: c4f87405  str.w    r0, [r4, #0x574]
  0x0801d6fc: 07f50670  add.w    r0, r7, #0x218
  0x0801d700: 43f21061  movw     r1, #0x3610
  0x0801d704: c4f87805  str.w    r0, [r4, #0x578]
  0x0801d708: 07f50770  add.w    r0, r7, #0x21c
  0x0801d70c: c2f20001  movt     r1, #0x2000 ; =0x20003610 (g_bss_20003610)
  0x0801d710: c4f87c05  str.w    r0, [r4, #0x57c]
  0x0801d714: 01f12600  add.w    r0, r1, #0x26
  0x0801d718: c4f88005  str.w    r0, [r4, #0x580]
  0x0801d71c: 01f12a00  add.w    r0, r1, #0x2a
  0x0801d720: c4f88405  str.w    r0, [r4, #0x584]
  0x0801d724: 01f12e00  add.w    r0, r1, #0x2e
  0x0801d728: c4f88805  str.w    r0, [r4, #0x588]
  0x0801d72c: 01f13000  add.w    r0, r1, #0x30
  0x0801d730: c4f88c05  str.w    r0, [r4, #0x58c]
  0x0801d734: 01f17a00  add.w    r0, r1, #0x7a
  0x0801d738: c4f89005  str.w    r0, [r4, #0x590]
  0x0801d73c: 01f14600  add.w    r0, r1, #0x46
  0x0801d740: c4f89405  str.w    r0, [r4, #0x594]
  0x0801d744: 01f12c00  add.w    r0, r1, #0x2c
  0x0801d748: c4f89805  str.w    r0, [r4, #0x598]
  0x0801d74c: 01f17c00  add.w    r0, r1, #0x7c
  0x0801d750: c4f89c05  str.w    r0, [r4, #0x59c]
  0x0801d754: 01f12800  add.w    r0, r1, #0x28
  0x0801d758: c4f8a005  str.w    r0, [r4, #0x5a0]
  0x0801d75c: 01f12000  add.w    r0, r1, #0x20
  0x0801d760: 43f2b452  movw     r2, #0x35b4
  0x0801d764: c4f8a405  str.w    r0, [r4, #0x5a4]
  0x0801d768: 01f12100  add.w    r0, r1, #0x21
  0x0801d76c: c2f20002  movt     r2, #0x2000 ; =0x200035B4 (g_bss_200035b4)
  0x0801d770: c4f8a805  str.w    r0, [r4, #0x5a8]
  0x0801d774: 01f17800  add.w    r0, r1, #0x78
  0x0801d778: 02f10801  add.w    r1, r2, #8
  0x0801d77c: c4f8c815  str.w    r1, [r4, #0x5c8]
  0x0801d780: 02f11c01  add.w    r1, r2, #0x1c
  0x0801d784: c4f8cc15  str.w    r1, [r4, #0x5cc]
  0x0801d788: 911c      adds     r1, r2, #2
  0x0801d78a: c4f8d415  str.w    r1, [r4, #0x5d4]
  0x0801d78e: 111d      adds     r1, r2, #4
  0x0801d790: c4f8d815  str.w    r1, [r4, #0x5d8]
  0x0801d794: 02f11001  add.w    r1, r2, #0x10
  0x0801d798: c4f8dc15  str.w    r1, [r4, #0x5dc]
  0x0801d79c: 02f11201  add.w    r1, r2, #0x12
  0x0801d7a0: c4f8e015  str.w    r1, [r4, #0x5e0]
  0x0801d7a4: 02f11401  add.w    r1, r2, #0x14
  0x0801d7a8: c4f8e415  str.w    r1, [r4, #0x5e4]
  0x0801d7ac: 02f11601  add.w    r1, r2, #0x16
  0x0801d7b0: c4f8e815  str.w    r1, [r4, #0x5e8]
  0x0801d7b4: 02f11801  add.w    r1, r2, #0x18
  0x0801d7b8: c4f8ac05  str.w    r0, [r4, #0x5ac]
  0x0801d7bc: 02f10a00  add.w    r0, r2, #0xa
  0x0801d7c0: c4f8ec15  str.w    r1, [r4, #0x5ec]
  0x0801d7c4: c4f8d025  str.w    r2, [r4, #0x5d0]
  0x0801d7c8: 02f11a01  add.w    r1, r2, #0x1a
  0x0801d7cc: 43f21852  movw     r2, #0x3518
  0x0801d7d0: c2f20002  movt     r2, #0x2000 ; =0x20003518 (g_bss_20003518)
  0x0801d7d4: c4f8f015  str.w    r1, [r4, #0x5f0]
  0x0801d7d8: 02f10801  add.w    r1, r2, #8
  0x0801d7dc: c4f80016  str.w    r1, [r4, #0x600]
  0x0801d7e0: 02f15e01  add.w    r1, r2, #0x5e
  0x0801d7e4: c4f80416  str.w    r1, [r4, #0x604]
  0x0801d7e8: 02f16401  add.w    r1, r2, #0x64
  0x0801d7ec: c4f80816  str.w    r1, [r4, #0x608]
  0x0801d7f0: 02f15801  add.w    r1, r2, #0x58
  0x0801d7f4: c4f80c16  str.w    r1, [r4, #0x60c]
  0x0801d7f8: 43f2e451  movw     r1, #0x35e4
  0x0801d7fc: c2f20001  movt     r1, #0x2000 ; =0x200035E4 (g_bss_200035e4)
  0x0801d800: c4f8c405  str.w    r0, [r4, #0x5c4]
  0x0801d804: 05f10c00  add.w    r0, r5, #0xc
  0x0801d808: ca1d      adds     r2, r1, #7
  0x0801d80a: c4f80801  str.w    r0, [r4, #0x108]
  0x0801d80e: c4f81426  str.w    r2, [r4, #0x614]
  0x0801d812: 8a1d      adds     r2, r1, #6
  0x0801d814: c4f84406  str.w    r0, [r4, #0x644]
  0x0801d818: 08f12a00  add.w    r0, r8, #0x2a
  0x0801d81c: c4f81826  str.w    r2, [r4, #0x618]
  0x0801d820: 8a1c      adds     r2, r1, #2
  0x0801d822: c4f84806  str.w    r0, [r4, #0x648]
  0x0801d826: 08f15800  add.w    r0, r8, #0x58
  0x0801d82a: c4f82026  str.w    r2, [r4, #0x620]
  0x0801d82e: 0a1d      adds     r2, r1, #4
  0x0801d830: c4f84c06  str.w    r0, [r4, #0x64c]
  0x0801d834: 0cf52f70  add.w    r0, ip, #0x2bc
  0x0801d838: c4f82426  str.w    r2, [r4, #0x624]
  0x0801d83c: 01f11002  add.w    r2, r1, #0x10
  0x0801d840: c4f85406  str.w    r0, [r4, #0x654]
  0x0801d844: 41f2f410  movw     r0, #0x11f4
  0x0801d848: c4f82826  str.w    r2, [r4, #0x628]
  0x0801d84c: 01f11202  add.w    r2, r1, #0x12
  0x0801d850: c2f20000  movt     r0, #0x2000 ; =0x200011F4 (g_bss_200011f4)
  0x0801d854: c4f82c26  str.w    r2, [r4, #0x62c]
  0x0801d858: 01f10a02  add.w    r2, r1, #0xa
  0x0801d85c: 5030      adds     r0, #0x50
  0x0801d85e: c4f8e024  str.w    r2, [r4, #0x4e0]
  0x0801d862: c4f83026  str.w    r2, [r4, #0x630]
  0x0801d866: 01f11402  add.w    r2, r1, #0x14
  0x0801d86a: c4f81c16  str.w    r1, [r4, #0x61c]
  0x0801d86e: 1531      adds     r1, #0x15
  0x0801d870: 1490      str      r0, [sp, #0x50]
  0x0801d872: 6060      str      r0, [r4, #4]
  0x0801d874: 0bf15d00  add.w    r0, fp, #0x5d
  0x0801d878: c4f83816  str.w    r1, [r4, #0x638]
  0x0801d87c: 0cf53a71  add.w    r1, ip, #0x2e8
  0x0801d880: 2490      str      r0, [sp, #0x90]
  0x0801d882: c4f8b802  str.w    r0, [r4, #0x2b8]
  0x0801d886: 41f27c30  movw     r0, #0x137c
  0x0801d88a: c4f84016  str.w    r1, [r4, #0x640]
  0x0801d88e: c2f20000  movt     r0, #0x2000 ; =0x2000137C (g_bss_2000137c)
  0x0801d892: 41f2bc61  movw     r1, #0x16bc
  0x0801d896: 1430      adds     r0, #0x14
  0x0801d898: c2f20001  movt     r1, #0x2000 ; =0x200016BC (g_bss_200016bc)
  0x0801d89c: c4f80c81  str.w    r8, [r4, #0x10c]
  0x0801d8a0: c4f83426  str.w    r2, [r4, #0x634]
  0x0801d8a4: c4f89090  str.w    sb, [r4, #0x90]
  0x0801d8a8: 2663      str      r6, [r4, #0x30]
  0x0801d8aa: c4f858e0  str.w    lr, [r4, #0x58]
  0x0801d8ae: c4f8d492  str.w    sb, [r4, #0x2d4]
  0x0801d8b2: c4f8fc92  str.w    sb, [r4, #0x2fc]
  0x0801d8b6: c4e9c699  strd     sb, sb, [r4, #0x318]
  0x0801d8ba: 2090      str      r0, [sp, #0x80]
  0x0801d8bc: c4f81004  str.w    r0, [r4, #0x410]
  0x0801d8c0: 881d      adds     r0, r1, #6
  0x0801d8c2: 0290      str      r0, [sp, #8]
  0x0801d8c4: c4f86404  str.w    r0, [r4, #0x464]
  0x0801d8c8: 01f10800  add.w    r0, r1, #8
  0x0801d8cc: 0390      str      r0, [sp, #0xc]
  0x0801d8ce: c4f86c04  str.w    r0, [r4, #0x46c]
  0x0801d8d2: 0af17800  add.w    r0, sl, #0x78
  0x0801d8d6: 0590      str      r0, [sp, #0x14]
  0x0801d8d8: c4f8d404  str.w    r0, [r4, #0x4d4]
  0x0801d8dc: 0af17200  add.w    r0, sl, #0x72
  0x0801d8e0: 0490      str      r0, [sp, #0x10]
  0x0801d8e2: c4f8d804  str.w    r0, [r4, #0x4d8]
  0x0801d8e6: 08f12200  add.w    r0, r8, #0x22
  0x0801d8ea: 0190      str      r0, [sp, #4]
  0x0801d8ec: c4f8c005  str.w    r0, [r4, #0x5c0]
  0x0801d8f0: 04f5cb60  add.w    r0, r4, #0x658
  0x0801d8f4: 1821      movs     r1, #0x18
  0x0801d8f6: c4f82093  str.w    sb, [r4, #0x320]
  0x0801d8fa: c4f81494  str.w    sb, [r4, #0x414]
  0x0801d8fe: c4f82094  str.w    sb, [r4, #0x420]
  0x0801d902: c4f83494  str.w    sb, [r4, #0x434]
  0x0801d906: c4f83894  str.w    sb, [r4, #0x438]
  0x0801d90a: c4f84894  str.w    sb, [r4, #0x448]
  0x0801d90e: c4f84c94  str.w    sb, [r4, #0x44c]
  0x0801d912: c4f86094  str.w    sb, [r4, #0x460]
  0x0801d916: c4f86894  str.w    sb, [r4, #0x468]
  0x0801d91a: c4f8dc94  str.w    sb, [r4, #0x4dc]
  0x0801d91e: c4f8e494  str.w    sb, [r4, #0x4e4]
  0x0801d922: c4f8e894  str.w    sb, [r4, #0x4e8]
  0x0801d926: c4f8b095  str.w    sb, [r4, #0x5b0]
  0x0801d92a: c4f8b495  str.w    sb, [r4, #0x5b4]
  0x0801d92e: c4f8b895  str.w    sb, [r4, #0x5b8]
  0x0801d932: c4f8bc95  str.w    sb, [r4, #0x5bc]
  0x0801d936: c4f8f495  str.w    sb, [r4, #0x5f4]
  0x0801d93a: c4f8f895  str.w    sb, [r4, #0x5f8]
  0x0801d93e: c4f8fc95  str.w    sb, [r4, #0x5fc]
  0x0801d942: c4f81096  str.w    sb, [r4, #0x610]
  0x0801d946: c4f83c96  str.w    sb, [r4, #0x63c]
  0x0801d94a: c4f85096  str.w    sb, [r4, #0x650]
  0x0801d94e: edf7e4f8  bl       #0x800ab1a ; adc_cmd
  0x0801d952: 44f2840b  movw     fp, #0x4084
  0x0801d956: 4af24a1c  movw     ip, #0xa14a
  0x0801d95a: c2f2000b  movt     fp, #0x2000 ; =0x20004084 (g_bss_20004084)
  0x0801d95e: 44f65035  movw     r5, #0x4b50
  0x0801d962: c0f6030c  movt     ip, #0x803 ; =0x0803A14A
  0x0801d966: 4cf6000e  movw     lr, #0xc800
  0x0801d96a: 0beb0508  add.w    r8, fp, r5
  0x0801d96e: 0cf14001  add.w    r1, ip, #0x40
  0x0801d972: c0f6030e  movt     lr, #0x803 ; =0x0803C800
  0x0801d976: 08f10400  add.w    r0, r8, #4
  0x0801d97a: 08f10602  add.w    r2, r8, #6
  0x0801d97e: c4f874c6  str.w    ip, [r4, #0x674]
  0x0801d982: 08f1400c  add.w    ip, r8, #0x40
  0x0801d986: 0ef14003  add.w    r3, lr, #0x40
  0x0801d98a: 08f10205  add.w    r5, r8, #2
  0x0801d98e: c4f87ce6  str.w    lr, [r4, #0x67c]
  0x0801d992: c4f88806  str.w    r0, [r4, #0x688]
  0x0801d996: c4f88c26  str.w    r2, [r4, #0x68c]
  0x0801d99a: 08f10800  add.w    r0, r8, #8
  0x0801d99e: 08f10c02  add.w    r2, r8, #0xc
  0x0801d9a2: 08f1420e  add.w    lr, r8, #0x42
  0x0801d9a6: c4f8a4c6  str.w    ip, [r4, #0x6a4]
  0x0801d9aa: 08f1540c  add.w    ip, r8, #0x54
  0x0801d9ae: c4f87016  str.w    r1, [r4, #0x670]
  0x0801d9b2: c4f87836  str.w    r3, [r4, #0x678]
  0x0801d9b6: c4f88456  str.w    r5, [r4, #0x684]
  0x0801d9ba: 08f10a01  add.w    r1, r8, #0xa
  0x0801d9be: 08f10e03  add.w    r3, r8, #0xe
  0x0801d9c2: 08f11005  add.w    r5, r8, #0x10
  0x0801d9c6: 08f14406  add.w    r6, r8, #0x44
  0x0801d9ca: c4f89006  str.w    r0, [r4, #0x690]
  0x0801d9ce: c4f89826  str.w    r2, [r4, #0x698]
  0x0801d9d2: c4f8a8e6  str.w    lr, [r4, #0x6a8]
  0x0801d9d6: 08f14600  add.w    r0, r8, #0x46
  0x0801d9da: 08f14a02  add.w    r2, r8, #0x4a
  0x0801d9de: 08f1560e  add.w    lr, r8, #0x56
  0x0801d9e2: c4f8c8c6  str.w    ip, [r4, #0x6c8]
  0x0801d9e6: 08f1640c  add.w    ip, r8, #0x64
  0x0801d9ea: c4f89416  str.w    r1, [r4, #0x694]
  0x0801d9ee: c4f89c36  str.w    r3, [r4, #0x69c]
  0x0801d9f2: c4f8a056  str.w    r5, [r4, #0x6a0]
  0x0801d9f6: c4f8ac66  str.w    r6, [r4, #0x6ac]
  0x0801d9fa: 08f14801  add.w    r1, r8, #0x48
  0x0801d9fe: 08f14c03  add.w    r3, r8, #0x4c
  0x0801da02: 08f14e06  add.w    r6, r8, #0x4e
  0x0801da06: 08f15005  add.w    r5, r8, #0x50
  0x0801da0a: c4f8b006  str.w    r0, [r4, #0x6b0]
  0x0801da0e: c4f8b826  str.w    r2, [r4, #0x6b8]
  0x0801da12: c4f8cce6  str.w    lr, [r4, #0x6cc]
  0x0801da16: 08f15800  add.w    r0, r8, #0x58
  0x0801da1a: 08f15a02  add.w    r2, r8, #0x5a
  0x0801da1e: 08f1660e  add.w    lr, r8, #0x66
  0x0801da22: c4f8e8c6  str.w    ip, [r4, #0x6e8]
  0x0801da26: 08f1680c  add.w    ip, r8, #0x68
  0x0801da2a: c4f8b416  str.w    r1, [r4, #0x6b4]
  0x0801da2e: c4f8bc36  str.w    r3, [r4, #0x6bc]
  0x0801da32: c4f8c066  str.w    r6, [r4, #0x6c0]
  0x0801da36: c4f8c456  str.w    r5, [r4, #0x6c4]
  0x0801da3a: 08f15c01  add.w    r1, r8, #0x5c
  0x0801da3e: 08f17203  add.w    r3, r8, #0x72
  0x0801da42: 08f16006  add.w    r6, r8, #0x60
  0x0801da46: 08f16205  add.w    r5, r8, #0x62
  0x0801da4a: c4f8d006  str.w    r0, [r4, #0x6d0]
  0x0801da4e: c4f8d826  str.w    r2, [r4, #0x6d8]
  0x0801da52: c4f8ece6  str.w    lr, [r4, #0x6ec]
  0x0801da56: 08f16a0e  add.w    lr, r8, #0x6a
  0x0801da5a: 08f15202  add.w    r2, r8, #0x52
  0x0801da5e: 0bf11400  add.w    r0, fp, #0x14
  0x0801da62: c4f8f0c6  str.w    ip, [r4, #0x6f0]
  0x0801da66: 04f5df6c  add.w    ip, r4, #0x6f8
  0x0801da6a: c4f88086  str.w    r8, [r4, #0x680]
  0x0801da6e: c4f8d416  str.w    r1, [r4, #0x6d4]
  0x0801da72: c4f8dc36  str.w    r3, [r4, #0x6dc]
  0x0801da76: c4f8e066  str.w    r6, [r4, #0x6e0]
  0x0801da7a: c4f8e456  str.w    r5, [r4, #0x6e4]
  0x0801da7e: 08f16c03  add.w    r3, r8, #0x6c
  0x0801da82: 0bf11206  add.w    r6, fp, #0x12
  0x0801da86: 1f90      str      r0, [sp, #0x7c]
  0x0801da88: 0bf11501  add.w    r1, fp, #0x15
  0x0801da8c: c4f8f4e6  str.w    lr, [r4, #0x6f4]
  0x0801da90: 8ce84c00  stm.w    ip, {r2, r3, r6}
  0x0801da94: c4f80807  str.w    r0, [r4, #0x708]
  0x0801da98: 0bf12200  add.w    r0, fp, #0x22
  0x0801da9c: 1e91      str      r1, [sp, #0x78]
  0x0801da9e: c4f80c17  str.w    r1, [r4, #0x70c]
  0x0801daa2: 0bf11701  add.w    r1, fp, #0x17
  0x0801daa6: 1d90      str      r0, [sp, #0x74]
  0x0801daa8: c4f82807  str.w    r0, [r4, #0x728]
  0x0801daac: 0bf1ff00  add.w    r0, fp, #0xff
  0x0801dab0: 1c91      str      r1, [sp, #0x70]
  0x0801dab2: c4f81017  str.w    r1, [r4, #0x710]
  0x0801dab6: 0bf58071  add.w    r1, fp, #0x100
  0x0801daba: c4f83407  str.w    r0, [r4, #0x734]
  0x0801dabe: 0bf20110  addw     r0, fp, #0x101
  0x0801dac2: c4f83817  str.w    r1, [r4, #0x738]
  0x0801dac6: c4f83c07  str.w    r0, [r4, #0x73c]
  0x0801daca: 0bf12e00  add.w    r0, fp, #0x2e
  0x0801dace: 0bf12f01  add.w    r1, fp, #0x2f
  0x0801dad2: c4f85007  str.w    r0, [r4, #0x750]
  0x0801dad6: 0bf13100  add.w    r0, fp, #0x31
  0x0801dada: c4f85417  str.w    r1, [r4, #0x754]
  0x0801dade: 0bf13601  add.w    r1, fp, #0x36
  0x0801dae2: c4f85807  str.w    r0, [r4, #0x758]
  0x0801dae6: c4f86417  str.w    r1, [r4, #0x764]
  0x0801daea: 0bf15300  add.w    r0, fp, #0x53
  0x0801daee: 0bf15401  add.w    r1, fp, #0x54
  0x0801daf2: c4f87807  str.w    r0, [r4, #0x778]
  0x0801daf6: 0bf17800  add.w    r0, fp, #0x78
  0x0801dafa: c4f87c17  str.w    r1, [r4, #0x77c]
  0x0801dafe: 0bf17901  add.w    r1, fp, #0x79
  0x0801db02: c4f88007  str.w    r0, [r4, #0x780]
  0x0801db06: c4f88417  str.w    r1, [r4, #0x784]
  0x0801db0a: 0bf19b00  add.w    r0, fp, #0x9b
  0x0801db0e: 0bf19d01  add.w    r1, fp, #0x9d
  0x0801db12: c4f89807  str.w    r0, [r4, #0x798]
  0x0801db16: 0bf19c00  add.w    r0, fp, #0x9c
  0x0801db1a: c4f8a017  str.w    r1, [r4, #0x7a0]
  0x0801db1e: 0bf1aa01  add.w    r1, fp, #0xaa
  0x0801db22: 0bf11803  add.w    r3, fp, #0x18
  0x0801db26: c4f8a407  str.w    r0, [r4, #0x7a4]
  0x0801db2a: 0bf1ab00  add.w    r0, fp, #0xab
  0x0801db2e: c4f8a817  str.w    r1, [r4, #0x7a8]
  0x0801db32: 08f18201  add.w    r1, r8, #0x82
  0x0801db36: 1b93      str      r3, [sp, #0x6c]
  0x0801db38: c4f81437  str.w    r3, [r4, #0x714]
  0x0801db3c: c4f8ac07  str.w    r0, [r4, #0x7ac]
  0x0801db40: 0bf17300  add.w    r0, fp, #0x73
  0x0801db44: c4f8b817  str.w    r1, [r4, #0x7b8]
  0x0801db48: 0bf15601  add.w    r1, fp, #0x56
  0x0801db4c: 40f6ec13  movw     r3, #0x9ec
  0x0801db50: c4f8b007  str.w    r0, [r4, #0x7b0]
  0x0801db54: 08f18000  add.w    r0, r8, #0x80
  0x0801db58: c4f8c017  str.w    r1, [r4, #0x7c0]
  0x0801db5c: 0bf15b01  add.w    r1, fp, #0x5b
  0x0801db60: c2f20003  movt     r3, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x0801db64: c4f8bc07  str.w    r0, [r4, #0x7bc]
  0x0801db68: 0bf15800  add.w    r0, fp, #0x58
  0x0801db6c: c4f8cc17  str.w    r1, [r4, #0x7cc]
  0x0801db70: d3f85c13  ldr.w    r1, [r3, #0x35c]
  0x0801db74: c4f8c407  str.w    r0, [r4, #0x7c4]
  0x0801db78: 0bf15c00  add.w    r0, fp, #0x5c
  0x0801db7c: c4f8d007  str.w    r0, [r4, #0x7d0]
  0x0801db80: 881c      adds     r0, r1, #2
  0x0801db82: c4f8d807  str.w    r0, [r4, #0x7d8]
  0x0801db86: 081d      adds     r0, r1, #4
  0x0801db88: c4f8dc07  str.w    r0, [r4, #0x7dc]
  0x0801db8c: 881d      adds     r0, r1, #6
  0x0801db8e: c4f8e007  str.w    r0, [r4, #0x7e0]
  0x0801db92: 01f10800  add.w    r0, r1, #8
  0x0801db96: c4f8e407  str.w    r0, [r4, #0x7e4]
  0x0801db9a: d3f86c03  ldr.w    r0, [r3, #0x36c]
  0x0801db9e: 0bf11a06  add.w    r6, fp, #0x1a
  0x0801dba2: c4f8e807  str.w    r0, [r4, #0x7e8]
  0x0801dba6: 0230      adds     r0, #2
  0x0801dba8: c4f8ec07  str.w    r0, [r4, #0x7ec]
  0x0801dbac: 0bf1dd00  add.w    r0, fp, #0xdd
  0x0801dbb0: c4f8f007  str.w    r0, [r4, #0x7f0]
  0x0801dbb4: d3f87003  ldr.w    r0, [r3, #0x370]
  0x0801dbb8: 1a96      str      r6, [sp, #0x68]
  0x0801dbba: 0bf11e02  add.w    r2, fp, #0x1e
  0x0801dbbe: c4f81867  str.w    r6, [r4, #0x718]
  0x0801dbc2: 43f66836  movw     r6, #0x3b68
  0x0801dbc6: 1892      str      r2, [sp, #0x60]
  0x0801dbc8: c4f82027  str.w    r2, [r4, #0x720]
  0x0801dbcc: c4f8d417  str.w    r1, [r4, #0x7d4]
  0x0801dbd0: c4f8f407  str.w    r0, [r4, #0x7f4]
  0x0801dbd4: 0230      adds     r0, #2
  0x0801dbd6: 0a31      adds     r1, #0xa
  0x0801dbd8: c2f20006  movt     r6, #0x2000 ; =0x20003B68 (g_bss_20003b68)
  0x0801dbdc: 41f28022  movw     r2, #0x1280
  0x0801dbe0: c4f8f807  str.w    r0, [r4, #0x7f8]
  0x0801dbe4: 06f58270  add.w    r0, r6, #0x104
  0x0801dbe8: c4f8fc17  str.w    r1, [r4, #0x7fc]
  0x0801dbec: 06f58371  add.w    r1, r6, #0x106
  0x0801dbf0: c2f20002  movt     r2, #0x2000 ; =0x20001280 (g_bss_20001280)
  0x0801dbf4: c4f80008  str.w    r0, [r4, #0x800]
  0x0801dbf8: 02f11400  add.w    r0, r2, #0x14
  0x0801dbfc: c4f80418  str.w    r1, [r4, #0x804]
  0x0801dc00: 02f11601  add.w    r1, r2, #0x16
  0x0801dc04: c4f80808  str.w    r0, [r4, #0x808]
  0x0801dc08: c4f80c18  str.w    r1, [r4, #0x80c]
  0x0801dc0c: d3e91410  ldrd     r1, r0, [r3, #0x50]
  0x0801dc10: 43f21852  movw     r2, #0x3518
  0x0801dc14: c4f81008  str.w    r0, [r4, #0x810]
  0x0801dc18: 0230      adds     r0, #2
  0x0801dc1a: c4f81408  str.w    r0, [r4, #0x814]
  0x0801dc1e: d86c      ldr      r0, [r3, #0x4c]
  0x0801dc20: c4f81818  str.w    r1, [r4, #0x818]
  0x0801dc24: 0231      adds     r1, #2
  0x0801dc26: c4f81c18  str.w    r1, [r4, #0x81c]
  0x0801dc2a: 996c      ldr      r1, [r3, #0x48]
  0x0801dc2c: c4f82008  str.w    r0, [r4, #0x820]
  0x0801dc30: 0230      adds     r0, #2
  0x0801dc32: c4f82408  str.w    r0, [r4, #0x824]
  0x0801dc36: 881c      adds     r0, r1, #2
  0x0801dc38: c4f82c08  str.w    r0, [r4, #0x82c]
  0x0801dc3c: 06f5db70  add.w    r0, r6, #0x1b6
  0x0801dc40: c4f83008  str.w    r0, [r4, #0x830]
  0x0801dc44: 06f5dc70  add.w    r0, r6, #0x1b8
  0x0801dc48: c4f83408  str.w    r0, [r4, #0x834]
  0x0801dc4c: 06f5df70  add.w    r0, r6, #0x1be
  0x0801dc50: c4f83808  str.w    r0, [r4, #0x838]
  0x0801dc54: 06f5dd70  add.w    r0, r6, #0x1ba
  0x0801dc58: c4f83c08  str.w    r0, [r4, #0x83c]
  0x0801dc5c: 06f5d970  add.w    r0, r6, #0x1b2
  0x0801dc60: c4f82818  str.w    r1, [r4, #0x828]
  0x0801dc64: c4f84008  str.w    r0, [r4, #0x840]
  0x0801dc68: 40f6c450  movw     r0, #0xdc4
  0x0801dc6c: 1199      ldr      r1, [sp, #0x44]
  0x0801dc6e: c2f20000  movt     r0, #0x2000 ; =0x20000DC4 (g_data_20000dc4)
  0x0801dc72: c2f20002  movt     r2, #0x2000
  0x0801dc76: c4f85018  str.w    r1, [r4, #0x850]
  0x0801dc7a: 811c      adds     r1, r0, #2
  0x0801dc7c: c4f85408  str.w    r0, [r4, #0x854]
  0x0801dc80: 02f16a00  add.w    r0, r2, #0x6a
  0x0801dc84: c4f85c08  str.w    r0, [r4, #0x85c]
  0x0801dc88: 02f17000  add.w    r0, r2, #0x70
  0x0801dc8c: c4f86408  str.w    r0, [r4, #0x864]
  0x0801dc90: 901d      adds     r0, r2, #6
  0x0801dc92: c4f85818  str.w    r1, [r4, #0x858]
  0x0801dc96: 02f16e01  add.w    r1, r2, #0x6e
  0x0801dc9a: c4f86c08  str.w    r0, [r4, #0x86c]
  0x0801dc9e: 43f21800  movw     r0, #0x3018
  0x0801dca2: c4f86018  str.w    r1, [r4, #0x860]
  0x0801dca6: 02f12c01  add.w    r1, r2, #0x2c
  0x0801dcaa: c0f60000  movt     r0, #0x800 ; =0x08003018
  0x0801dcae: c4f86818  str.w    r1, [r4, #0x868]
  0x0801dcb2: 811c      adds     r1, r0, #2
  0x0801dcb4: c4f87408  str.w    r0, [r4, #0x874]
  0x0801dcb8: 0430      adds     r0, #4
  0x0801dcba: c4f87c08  str.w    r0, [r4, #0x87c]
  0x0801dcbe: 06f58a70  add.w    r0, r6, #0x114
  0x0801dcc2: c4f88008  str.w    r0, [r4, #0x880]
  0x0801dcc6: 0bf12600  add.w    r0, fp, #0x26
  0x0801dcca: 0a90      str      r0, [sp, #0x28]
  0x0801dccc: c4f84407  str.w    r0, [r4, #0x744]
  0x0801dcd0: 0bf12800  add.w    r0, fp, #0x28
  0x0801dcd4: 0990      str      r0, [sp, #0x24]
  0x0801dcd6: c4f84807  str.w    r0, [r4, #0x748]
  0x0801dcda: 0bf12c00  add.w    r0, fp, #0x2c
  0x0801dcde: 0d90      str      r0, [sp, #0x34]
  0x0801dce0: c4f84c07  str.w    r0, [r4, #0x74c]
  0x0801dce4: 0bf13300  add.w    r0, fp, #0x33
  0x0801dce8: 0c90      str      r0, [sp, #0x30]
  0x0801dcea: c4f85c07  str.w    r0, [r4, #0x75c]
  0x0801dcee: 0bf13500  add.w    r0, fp, #0x35
  0x0801dcf2: 0e90      str      r0, [sp, #0x38]
  0x0801dcf4: c4f86007  str.w    r0, [r4, #0x760]
  0x0801dcf8: 0bf13800  add.w    r0, fp, #0x38
  0x0801dcfc: 0b90      str      r0, [sp, #0x2c]
  0x0801dcfe: c4f86807  str.w    r0, [r4, #0x768]
  0x0801dd02: 0bf15000  add.w    r0, fp, #0x50
  0x0801dd06: 1190      str      r0, [sp, #0x44]
  0x0801dd08: c4f87007  str.w    r0, [r4, #0x770]
  0x0801dd0c: 0bf15200  add.w    r0, fp, #0x52
  0x0801dd10: 0bf11005  add.w    r5, fp, #0x10
  0x0801dd14: 1090      str      r0, [sp, #0x40]
  0x0801dd16: c4f87407  str.w    r0, [r4, #0x774]
  0x0801dd1a: 0bf19a00  add.w    r0, fp, #0x9a
  0x0801dd1e: c4f80457  str.w    r5, [r4, #0x704]
  0x0801dd22: 0bf11c05  add.w    r5, fp, #0x1c
  0x0801dd26: c4f87818  str.w    r1, [r4, #0x878]
  0x0801dd2a: 0bf12501  add.w    r1, fp, #0x25
  0x0801dd2e: 0f90      str      r0, [sp, #0x3c]
  0x0801dd30: c4f89c07  str.w    r0, [r4, #0x79c]
  0x0801dd34: 0bf15a00  add.w    r0, fp, #0x5a
  0x0801dd38: 1995      str      r5, [sp, #0x64]
  0x0801dd3a: 0bf1200e  add.w    lr, fp, #0x20
  0x0801dd3e: 0bf1230c  add.w    ip, fp, #0x23
  0x0801dd42: c4f81c57  str.w    r5, [r4, #0x71c]
  0x0801dd46: 0bf12405  add.w    r5, fp, #0x24
  0x0801dd4a: 0791      str      r1, [sp, #0x1c]
  0x0801dd4c: c4f84017  str.w    r1, [r4, #0x740]
  0x0801dd50: 0890      str      r0, [sp, #0x20]
  0x0801dd52: c4f8c807  str.w    r0, [r4, #0x7c8]
  0x0801dd56: 04f68400  addw     r0, r4, #0x884
  0x0801dd5a: 1821      movs     r1, #0x18
  0x0801dd5c: cdf85ce0  str.w    lr, [sp, #0x5c]
  0x0801dd60: cdf848c0  str.w    ip, [sp, #0x48]
  0x0801dd64: c4f824e7  str.w    lr, [r4, #0x724]
  0x0801dd68: c4f82cc7  str.w    ip, [r4, #0x72c]
  0x0801dd6c: 0695      str      r5, [sp, #0x18]
  0x0801dd6e: c4f83057  str.w    r5, [r4, #0x730]
  0x0801dd72: c4f86c97  str.w    sb, [r4, #0x76c]
  0x0801dd76: c4f88897  str.w    sb, [r4, #0x788]
  0x0801dd7a: c4f88c97  str.w    sb, [r4, #0x78c]
  0x0801dd7e: c4f89097  str.w    sb, [r4, #0x790]
  0x0801dd82: c4f89497  str.w    sb, [r4, #0x794]
  0x0801dd86: c4f8b497  str.w    sb, [r4, #0x7b4]
  0x0801dd8a: c4f84498  str.w    sb, [r4, #0x844]
  0x0801dd8e: c4f84898  str.w    sb, [r4, #0x848]
  0x0801dd92: c4f84c98  str.w    sb, [r4, #0x84c]
  0x0801dd96: c4f87098  str.w    sb, [r4, #0x870]
  0x0801dd9a: ecf7befe  bl       #0x800ab1a ; adc_cmd
  0x0801dd9e: 41f22c16  movw     r6, #0x112c
  0x0801dda2: c2f20006  movt     r6, #0x2000 ; =0x2000112C (g_bss_2000112c)
  0x0801dda6: 06f11800  add.w    r0, r6, #0x18
  0x0801ddaa: 06f10c01  add.w    r1, r6, #0xc
  0x0801ddae: 06f12c02  add.w    r2, r6, #0x2c
  0x0801ddb2: 06f12403  add.w    r3, r6, #0x24
  0x0801ddb6: 2536      adds     r6, #0x25
  0x0801ddb8: c4f89c08  str.w    r0, [r4, #0x89c]
  0x0801ddbc: c4f8a018  str.w    r1, [r4, #0x8a0]
  0x0801ddc0: 04f50b60  add.w    r0, r4, #0x8b0
  0x0801ddc4: 1421      movs     r1, #0x14
  0x0801ddc6: c4f8a428  str.w    r2, [r4, #0x8a4]
  0x0801ddca: c4f8a838  str.w    r3, [r4, #0x8a8]
  0x0801ddce: c4f8ac68  str.w    r6, [r4, #0x8ac]
  0x0801ddd2: ecf7a2fe  bl       #0x800ab1a ; adc_cmd
  0x0801ddd6: 43f60272  movw     r2, #0x3f02
  0x0801ddda: 42f23d20  movw     r0, #0x223d
  0x0801ddde: c2f20002  movt     r2, #0x2000 ; =0x20003F02 (g_bss_20003f02)
  0x0801dde2: 5844      add      r0, fp
  0x0801dde4: 02f14a03  add.w    r3, r2, #0x4a
  0x0801dde8: 811c      adds     r1, r0, #2
  0x0801ddea: c4f8d438  str.w    r3, [r4, #0x8d4]
  0x0801ddee: 41f2cc53  movw     r3, #0x15cc
  0x0801ddf2: 41f2645e  movw     lr, #0x1564
  0x0801ddf6: c4f8c408  str.w    r0, [r4, #0x8c4]
  0x0801ddfa: c4f8c818  str.w    r1, [r4, #0x8c8]
  0x0801ddfe: 02f14e00  add.w    r0, r2, #0x4e
  0x0801de02: 02f15001  add.w    r1, r2, #0x50
  0x0801de06: c2f20003  movt     r3, #0x2000 ; =0x200015CC (g_bss_200015cc)
  0x0801de0a: c2f2000e  movt     lr, #0x2000 ; =0x20001564 (g_bss_20001564)
  0x0801de0e: 02f14b06  add.w    r6, r2, #0x4b
  0x0801de12: 02f14c05  add.w    r5, r2, #0x4c
  0x0801de16: 02f14d0c  add.w    ip, r2, #0x4d
  0x0801de1a: 0bf1de02  add.w    r2, fp, #0xde
  0x0801de1e: aa33      adds     r3, #0xaa
  0x0801de20: c4f8e408  str.w    r0, [r4, #0x8e4]
  0x0801de24: c4f8e818  str.w    r1, [r4, #0x8e8]
  0x0801de28: 0ef10400  add.w    r0, lr, #4
  0x0801de2c: 0ef10601  add.w    r1, lr, #6
  0x0801de30: c4f8d868  str.w    r6, [r4, #0x8d8]
  0x0801de34: c4f8dc58  str.w    r5, [r4, #0x8dc]
  0x0801de38: c4f8e0c8  str.w    ip, [r4, #0x8e0]
  0x0801de3c: 0093      str      r3, [sp]
  0x0801de3e: c4f8ec28  str.w    r2, [r4, #0x8ec]
  0x0801de42: c4f80039  str.w    r3, [r4, #0x900]
  0x0801de46: 0ef10802  add.w    r2, lr, #8
  0x0801de4a: 0ef10a03  add.w    r3, lr, #0xa
  0x0801de4e: 0ef10c06  add.w    r6, lr, #0xc
  0x0801de52: 0ef10e05  add.w    r5, lr, #0xe
  0x0801de56: 0ef1100c  add.w    ip, lr, #0x10
  0x0801de5a: 0ef1120e  add.w    lr, lr, #0x12
  0x0801de5e: c4f80409  str.w    r0, [r4, #0x904]
  0x0801de62: c4f80819  str.w    r1, [r4, #0x908]
  0x0801de66: 04f62410  addw     r0, r4, #0x924
  0x0801de6a: 8c21      movs     r1, #0x8c
  0x0801de6c: c4f8cc98  str.w    sb, [r4, #0x8cc]
  0x0801de70: c4f8d098  str.w    sb, [r4, #0x8d0]
  0x0801de74: c4f8f098  str.w    sb, [r4, #0x8f0]
  0x0801de78: c4f8f498  str.w    sb, [r4, #0x8f4]
  0x0801de7c: c4f8f898  str.w    sb, [r4, #0x8f8]
  0x0801de80: c4f8fc98  str.w    sb, [r4, #0x8fc]
  0x0801de84: c4f80c29  str.w    r2, [r4, #0x90c]
  0x0801de88: c4f81039  str.w    r3, [r4, #0x910]
  0x0801de8c: c4f81469  str.w    r6, [r4, #0x914]
  0x0801de90: c4f81859  str.w    r5, [r4, #0x918]
  0x0801de94: c4f81cc9  str.w    ip, [r4, #0x91c]
  0x0801de98: c4f820e9  str.w    lr, [r4, #0x920]
  0x0801de9c: ecf73dfe  bl       #0x800ab1a ; adc_cmd
  0x0801dea0: 41f2f861  movw     r1, #0x16f8
  0x0801dea4: c2f20001  movt     r1, #0x2000 ; =0x200016F8 (g_bss_200016f8)
  0x0801dea8: 01f11500  add.w    r0, r1, #0x15
  0x0801deac: c4f8b009  str.w    r0, [r4, #0x9b0]
  0x0801deb0: 0198      ldr      r0, [sp, #4]
  0x0801deb2: 1631      adds     r1, #0x16
  0x0801deb4: c4f8b419  str.w    r1, [r4, #0x9b4]
  0x0801deb8: c4f8b809  str.w    r0, [r4, #0x9b8]
  0x0801debc: 04f6bc10  addw     r0, r4, #0x9bc
  0x0801dec0: 4421      movs     r1, #0x44
  0x0801dec2: ecf72afe  bl       #0x800ab1a ; adc_cmd
  0x0801dec6: 0299      ldr      r1, [sp, #8]
  0x0801dec8: 41f2bc60  movw     r0, #0x16bc
  0x0801decc: c2f20000  movt     r0, #0x2000 ; =0x200016BC (g_bss_200016bc)
  0x0801ded0: c4f8001a  str.w    r1, [r4, #0xa00]
  0x0801ded4: 0399      ldr      r1, [sp, #0xc]
  0x0801ded6: 0a30      adds     r0, #0xa
  0x0801ded8: c4f8081a  str.w    r1, [r4, #0xa08]
  0x0801dedc: c4f80c0a  str.w    r0, [r4, #0xa0c]
  0x0801dee0: 04f52160  add.w    r0, r4, #0xa10
  0x0801dee4: 2c21      movs     r1, #0x2c
  0x0801dee6: c4f8049a  str.w    sb, [r4, #0xa04]
  0x0801deea: ecf716fe  bl       #0x800ab1a ; adc_cmd
  0x0801deee: 42f69440  movw     r0, #0x2c94
  0x0801def2: c2f20000  movt     r0, #0x2000 ; =0x20002C94 (g_bss_20002c94)
  0x0801def6: 00f1f601  add.w    r1, r0, #0xf6
  0x0801defa: 00f1f402  add.w    r2, r0, #0xf4
  0x0801defe: 00f59373  add.w    r3, r0, #0x126
  0x0801df02: 00f59270  add.w    r0, r0, #0x124
  0x0801df06: c4f83c1a  str.w    r1, [r4, #0xa3c]
  0x0801df0a: c4f8480a  str.w    r0, [r4, #0xa48]
  0x0801df0e: 04f64c20  addw     r0, r4, #0xa4c
  0x0801df12: 3421      movs     r1, #0x34
  0x0801df14: c4f8402a  str.w    r2, [r4, #0xa40]
  0x0801df18: c4f8443a  str.w    r3, [r4, #0xa44]
  0x0801df1c: ecf7fdfd  bl       #0x800ab1a ; adc_cmd
  0x0801df20: 07f5a370  add.w    r0, r7, #0x146
  0x0801df24: 07f5a271  add.w    r1, r7, #0x144
  0x0801df28: 04f5286c  add.w    ip, r4, #0xa80
  0x0801df2c: 07f5bb72  add.w    r2, r7, #0x176
  0x0801df30: 07f5ba73  add.w    r3, r7, #0x174
  0x0801df34: 8ce80f00  stm.w    ip, {r0, r1, r2, r3}
  0x0801df38: 04f52960  add.w    r0, r4, #0xa90
  0x0801df3c: 7021      movs     r1, #0x70
  0x0801df3e: ecf7ecfd  bl       #0x800ab1a ; adc_cmd
  0x0801df42: 0af17c00  add.w    r0, sl, #0x7c
  0x0801df46: c4f8080b  str.w    r0, [r4, #0xb08]
  0x0801df4a: 1598      ldr      r0, [sp, #0x54]
  0x0801df4c: 43f2d45c  movw     ip, #0x35d4
  0x0801df50: 049f      ldr      r7, [sp, #0x10]
  0x0801df52: c2f2000c  movt     ip, #0x2000 ; =0x200035D4 (g_bss_200035d4)
  0x0801df56: c4f8180b  str.w    r0, [r4, #0xb18]
  0x0801df5a: 1698      ldr      r0, [sp, #0x58]
  0x0801df5c: 0cf10e05  add.w    r5, ip, #0xe
  0x0801df60: 0af17e01  add.w    r1, sl, #0x7e
  0x0801df64: 0af18202  add.w    r2, sl, #0x82
  0x0801df68: 0af18403  add.w    r3, sl, #0x84
  0x0801df6c: c4f8007b  str.w    r7, [r4, #0xb00]
  0x0801df70: 059f      ldr      r7, [sp, #0x14]
  0x0801df72: c4f8385b  str.w    r5, [r4, #0xb38]
  0x0801df76: 40f6ec15  movw     r5, #0x9ec
  0x0801df7a: c4f80c1b  str.w    r1, [r4, #0xb0c]
  0x0801df7e: c4f8102b  str.w    r2, [r4, #0xb10]
  0x0801df82: c4f8143b  str.w    r3, [r4, #0xb14]
  0x0801df86: c4f81c0b  str.w    r0, [r4, #0xb1c]
  0x0801df8a: 0af1da01  add.w    r1, sl, #0xda
  0x0801df8e: 0af1dc02  add.w    r2, sl, #0xdc
  0x0801df92: 0af1e403  add.w    r3, sl, #0xe4
  0x0801df96: 0af1c600  add.w    r0, sl, #0xc6
  0x0801df9a: c2f20005  movt     r5, #0x2000
  0x0801df9e: c4f8047b  str.w    r7, [r4, #0xb04]
  0x0801dfa2: 0af1d80e  add.w    lr, sl, #0xd8
  0x0801dfa6: 0af1de07  add.w    r7, sl, #0xde
  0x0801dfaa: 0af1e606  add.w    r6, sl, #0xe6
  0x0801dfae: c4f8241b  str.w    r1, [r4, #0xb24]
  0x0801dfb2: c4f8282b  str.w    r2, [r4, #0xb28]
  0x0801dfb6: c4f82c3b  str.w    r3, [r4, #0xb2c]
  0x0801dfba: c4f83c0b  str.w    r0, [r4, #0xb3c]
  0x0801dfbe: 05f2f120  addw     r0, r5, #0x2f1
  0x0801dfc2: 05f53c71  add.w    r1, r5, #0x2f0
  0x0801dfc6: 0cf10a02  add.w    r2, ip, #0xa
  0x0801dfca: 0cf10c03  add.w    r3, ip, #0xc
  0x0801dfce: 04f5346c  add.w    ip, r4, #0xb40
  0x0801dfd2: c4f820eb  str.w    lr, [r4, #0xb20]
  0x0801dfd6: c4f8307b  str.w    r7, [r4, #0xb30]
  0x0801dfda: c4f8346b  str.w    r6, [r4, #0xb34]
  0x0801dfde: 8ce80f02  stm.w    ip, {r0, r1, r2, r3, sb}
  0x0801dfe2: 05f19a00  add.w    r0, r5, #0x9a
  0x0801dfe6: 43f21851  movw     r1, #0x3518
  0x0801dfea: c2f20001  movt     r1, #0x2000 ; =0x20003518 (g_bss_20003518)
  0x0801dfee: c4f8600b  str.w    r0, [r4, #0xb60]
  0x0801dff2: 2298      ldr      r0, [sp, #0x88]
  0x0801dff4: 2a31      adds     r1, #0x2a
  0x0801dff6: 05f19607  add.w    r7, r5, #0x96
  0x0801dffa: 05f19806  add.w    r6, r5, #0x98
  0x0801dffe: c4f8641b  str.w    r1, [r4, #0xb64]
  0x0801e002: c4f8680b  str.w    r0, [r4, #0xb68]
  0x0801e006: 04f66c30  addw     r0, r4, #0xb6c
  0x0801e00a: 1821      movs     r1, #0x18
  0x0801e00c: c4f8549b  str.w    sb, [r4, #0xb54]
  0x0801e010: c4f8587b  str.w    r7, [r4, #0xb58]
  0x0801e014: c4f85c6b  str.w    r6, [r4, #0xb5c]
  0x0801e018: ecf77ffd  bl       #0x800ab1a ; adc_cmd
  0x0801e01c: 43f21061  movw     r1, #0x3610
  0x0801e020: c2f20001  movt     r1, #0x2000 ; =0x20003610 (g_bss_20003610)
  0x0801e024: 01f14c00  add.w    r0, r1, #0x4c
  0x0801e028: 0e31      adds     r1, #0xe
  0x0801e02a: c4f8840b  str.w    r0, [r4, #0xb84]
  0x0801e02e: c4f8881b  str.w    r1, [r4, #0xb88]
  0x0801e032: 04f68c30  addw     r0, r4, #0xb8c
  0x0801e036: 3421      movs     r1, #0x34
  0x0801e038: ecf76ffd  bl       #0x800ab1a ; adc_cmd
  0x0801e03c: 43f29460  movw     r0, #0x3694
  0x0801e040: c2f20000  movt     r0, #0x2000 ; =0x20003694 (g_bss_20003694)
  0x0801e044: 40f26413  movw     r3, #0x164
  0x0801e048: 43f21447  movw     r7, #0x3414
  0x0801e04c: 00f11801  add.w    r1, r0, #0x18
  0x0801e050: 1a30      adds     r0, #0x1a
  0x0801e052: c2f20003  movt     r3, #0x2000 ; =0x20000164 (g_data_20000164)
  0x0801e056: c2f20007  movt     r7, #0x2000 ; =0x20003414 (g_bss_20003414)
  0x0801e05a: 0af59e72  add.w    r2, sl, #0x13c
  0x0801e05e: 0a33      adds     r3, #0xa
  0x0801e060: 07f1ec06  add.w    r6, r7, #0xec
  0x0801e064: 07f18e05  add.w    r5, r7, #0x8e
  0x0801e068: c4f8c40b  str.w    r0, [r4, #0xbc4]
  0x0801e06c: 07f19200  add.w    r0, r7, #0x92
  0x0801e070: 04f53e6e  add.w    lr, r4, #0xbe0
  0x0801e074: c4f8c01b  str.w    r1, [r4, #0xbc0]
  0x0801e078: c4f8c82b  str.w    r2, [r4, #0xbc8]
  0x0801e07c: c4f8cc9b  str.w    sb, [r4, #0xbcc]
  0x0801e080: c4f8d03b  str.w    r3, [r4, #0xbd0]
  0x0801e084: c4f8d49b  str.w    sb, [r4, #0xbd4]
  0x0801e088: c4f8d86b  str.w    r6, [r4, #0xbd8]
  0x0801e08c: c4f8dc5b  str.w    r5, [r4, #0xbdc]
  0x0801e090: 07f19401  add.w    r1, r7, #0x94
  0x0801e094: 07f1c202  add.w    r2, r7, #0xc2
  0x0801e098: 07f1be03  add.w    r3, r7, #0xbe
  0x0801e09c: 07f1c006  add.w    r6, r7, #0xc0
  0x0801e0a0: 8ee84f00  stm.w    lr, {r0, r1, r2, r3, r6}
  0x0801e0a4: 43f2d460  movw     r0, #0x36d4
  0x0801e0a8: c2f20000  movt     r0, #0x2000 ; =0x200036D4 (g_bss_200036d4)
  0x0801e0ac: 1830      adds     r0, #0x18
  0x0801e0ae: 07f1b805  add.w    r5, r7, #0xb8
  0x0801e0b2: 07f1bc0c  add.w    ip, r7, #0xbc
  0x0801e0b6: ba37      adds     r7, #0xba
  0x0801e0b8: c4f8000c  str.w    r0, [r4, #0xc00]
  0x0801e0bc: 04f60440  addw     r0, r4, #0xc04
  0x0801e0c0: 2c21      movs     r1, #0x2c
  0x0801e0c2: c4f8f45b  str.w    r5, [r4, #0xbf4]
  0x0801e0c6: c4f8f8cb  str.w    ip, [r4, #0xbf8]
  0x0801e0ca: c4f8fc7b  str.w    r7, [r4, #0xbfc]
  0x0801e0ce: ecf724fd  bl       #0x800ab1a ; adc_cmd
  0x0801e0d2: 43f29077  movw     r7, #0x3790
  0x0801e0d6: c2f20007  movt     r7, #0x2000 ; =0x20003790 (g_bss_20003790)
  0x0801e0da: 07f10e00  add.w    r0, r7, #0xe
  0x0801e0de: 07f11401  add.w    r1, r7, #0x14
  0x0801e0e2: 04f5436c  add.w    ip, r4, #0xc30
  0x0801e0e6: 07f12402  add.w    r2, r7, #0x24
  0x0801e0ea: 07f12603  add.w    r3, r7, #0x26
  0x0801e0ee: 8ce80302  stm.w    ip, {r0, r1, sb}
  0x0801e0f2: 04f54560  add.w    r0, r4, #0xc50
  0x0801e0f6: 1421      movs     r1, #0x14
  0x0801e0f8: c4f83c9c  str.w    sb, [r4, #0xc3c]
  0x0801e0fc: c4f8409c  str.w    sb, [r4, #0xc40]
  0x0801e100: c4f8449c  str.w    sb, [r4, #0xc44]
  0x0801e104: c4f8482c  str.w    r2, [r4, #0xc48]
  0x0801e108: c4f84c3c  str.w    r3, [r4, #0xc4c]
  0x0801e10c: ecf705fd  bl       #0x800ab1a ; adc_cmd
  0x0801e110: 07f14e00  add.w    r0, r7, #0x4e
  0x0801e114: 07f16001  add.w    r1, r7, #0x60
  0x0801e118: 41f2cc57  movw     r7, #0x15cc
  0x0801e11c: c4f8640c  str.w    r0, [r4, #0xc64]
  0x0801e120: 2198      ldr      r0, [sp, #0x84]
  0x0801e122: c2f20007  movt     r7, #0x2000 ; =0x200015CC (g_bss_200015cc)
  0x0801e126: c4f8680c  str.w    r0, [r4, #0xc68]
  0x0801e12a: 07f13400  add.w    r0, r7, #0x34
  0x0801e12e: c4f8840c  str.w    r0, [r4, #0xc84]
  0x0801e132: 1398      ldr      r0, [sp, #0x4c]
  0x0801e134: 07f10e02  add.w    r2, r7, #0xe
  0x0801e138: c4f8900c  str.w    r0, [r4, #0xc90]
  0x0801e13c: 1498      ldr      r0, [sp, #0x50]
  0x0801e13e: c4f8781c  str.w    r1, [r4, #0xc78]
  0x0801e142: c4f8940c  str.w    r0, [r4, #0xc94]
  0x0801e146: 0098      ldr      r0, [sp]
  0x0801e148: 07f1b001  add.w    r1, r7, #0xb0
  0x0801e14c: c4f89c0c  str.w    r0, [r4, #0xc9c]
  0x0801e150: 07f17800  add.w    r0, r7, #0x78
  0x0801e154: c4f8802c  str.w    r2, [r4, #0xc80]
  0x0801e158: 07f1b402  add.w    r2, r7, #0xb4
  0x0801e15c: 07f1a803  add.w    r3, r7, #0xa8
  0x0801e160: c4f8881c  str.w    r1, [r4, #0xc88]
  0x0801e164: c4f8a80c  str.w    r0, [r4, #0xca8]
  0x0801e168: 04f6ac40  addw     r0, r4, #0xcac
  0x0801e16c: 5421      movs     r1, #0x54
  0x0801e16e: c4f86c9c  str.w    sb, [r4, #0xc6c]
  0x0801e172: c4f8709c  str.w    sb, [r4, #0xc70]
  0x0801e176: c4f8749c  str.w    sb, [r4, #0xc74]
  0x0801e17a: c4f87c9c  str.w    sb, [r4, #0xc7c]
  0x0801e17e: c4f88c2c  str.w    r2, [r4, #0xc8c]
  0x0801e182: c4f8983c  str.w    r3, [r4, #0xc98]
  0x0801e186: c4f8a09c  str.w    sb, [r4, #0xca0]
  0x0801e18a: c4f8a49c  str.w    sb, [r4, #0xca4]
  0x0801e18e: ecf7c4fc  bl       #0x800ab1a ; adc_cmd
  0x0801e192: 41f28023  movw     r3, #0x1280
  0x0801e196: c2f20003  movt     r3, #0x2000 ; =0x20001280 (g_bss_20001280)
  0x0801e19a: 03f13200  add.w    r0, r3, #0x32
  0x0801e19e: 04f5506c  add.w    ip, r4, #0xd00
  0x0801e1a2: 03f14c01  add.w    r1, r3, #0x4c
  0x0801e1a6: 03f15002  add.w    r2, r3, #0x50
  0x0801e1aa: 8ce80700  stm.w    ip, {r0, r1, r2}
  0x0801e1ae: 2398      ldr      r0, [sp, #0x8c]
  0x0801e1b0: 5c33      adds     r3, #0x5c
  0x0801e1b2: c4f80c0d  str.w    r0, [r4, #0xd0c]
  0x0801e1b6: 04f61450  addw     r0, r4, #0xd14
  0x0801e1ba: 6c21      movs     r1, #0x6c
  0x0801e1bc: c4f8103d  str.w    r3, [r4, #0xd10]
  0x0801e1c0: ecf7abfc  bl       #0x800ab1a ; adc_cmd
  0x0801e1c4: 41f27c30  movw     r0, #0x137c
  0x0801e1c8: c2f20000  movt     r0, #0x2000 ; =0x2000137C (g_bss_2000137c)
  0x0801e1cc: 00f11e01  add.w    r1, r0, #0x1e
  0x0801e1d0: c4f8841d  str.w    r1, [r4, #0xd84]
  0x0801e1d4: 2099      ldr      r1, [sp, #0x80]
  0x0801e1d6: 00f1130e  add.w    lr, r0, #0x13
  0x0801e1da: 00f12002  add.w    r2, r0, #0x20
  0x0801e1de: 00f12203  add.w    r3, r0, #0x22
  0x0801e1e2: 00f12407  add.w    r7, r0, #0x24
  0x0801e1e6: 00f11606  add.w    r6, r0, #0x16
  0x0801e1ea: 00f11805  add.w    r5, r0, #0x18
  0x0801e1ee: 00f1280c  add.w    ip, r0, #0x28
  0x0801e1f2: 2730      adds     r0, #0x27
  0x0801e1f4: c4f8a01d  str.w    r1, [r4, #0xda0]
  0x0801e1f8: c4f8a40d  str.w    r0, [r4, #0xda4]
  0x0801e1fc: 04f6a850  addw     r0, r4, #0xda8
  0x0801e200: 5821      movs     r1, #0x58
  0x0801e202: c4f880ed  str.w    lr, [r4, #0xd80]
  0x0801e206: c4f8882d  str.w    r2, [r4, #0xd88]
  0x0801e20a: c4f88c3d  str.w    r3, [r4, #0xd8c]
  0x0801e20e: c4f8907d  str.w    r7, [r4, #0xd90]
  0x0801e212: c4f8946d  str.w    r6, [r4, #0xd94]
  0x0801e216: c4f8985d  str.w    r5, [r4, #0xd98]
  0x0801e21a: c4f89ccd  str.w    ip, [r4, #0xd9c]
  0x0801e21e: ecf77cfc  bl       #0x800ab1a ; adc_cmd
  0x0801e222: 41f2a830  movw     r0, #0x13a8
  0x0801e226: c2f20000  movt     r0, #0x2000 ; =0x200013A8 (g_bss_200013a8)
  0x0801e22a: 00f18c01  add.w    r1, r0, #0x8c
  0x0801e22e: 00f18a02  add.w    r2, r0, #0x8a
  0x0801e232: 00f12e03  add.w    r3, r0, #0x2e
  0x0801e236: 00f14c07  add.w    r7, r0, #0x4c
  0x0801e23a: 04f56069  add.w    sb, r4, #0xe00
  0x0801e23e: 00f14e06  add.w    r6, r0, #0x4e
  0x0801e242: 00f15005  add.w    r5, r0, #0x50
  0x0801e246: 00f1520c  add.w    ip, r0, #0x52
  0x0801e24a: 00f1540e  add.w    lr, r0, #0x54
  0x0801e24e: 89e88e00  stm.w    sb, {r1, r2, r3, r7}
  0x0801e252: 00f15601  add.w    r1, r0, #0x56
  0x0801e256: 00f15802  add.w    r2, r0, #0x58
  0x0801e25a: 00f15a03  add.w    r3, r0, #0x5a
  0x0801e25e: 00f15c07  add.w    r7, r0, #0x5c
  0x0801e262: 04f56269  add.w    sb, r4, #0xe20
  0x0801e266: c4f8106e  str.w    r6, [r4, #0xe10]
  0x0801e26a: c4f8145e  str.w    r5, [r4, #0xe14]
  0x0801e26e: c4f818ce  str.w    ip, [r4, #0xe18]
  0x0801e272: c4f81cee  str.w    lr, [r4, #0xe1c]
  0x0801e276: 00f18406  add.w    r6, r0, #0x84
  0x0801e27a: 00f1c205  add.w    r5, r0, #0xc2
  0x0801e27e: 00f1b80c  add.w    ip, r0, #0xb8
  0x0801e282: 00f1bc0e  add.w    lr, r0, #0xbc
  0x0801e286: 89e88e00  stm.w    sb, {r1, r2, r3, r7}
  0x0801e28a: 00f17401  add.w    r1, r0, #0x74
  0x0801e28e: 00f1c602  add.w    r2, r0, #0xc6
  0x0801e292: 00f10c03  add.w    r3, r0, #0xc
  0x0801e296: d0e90470  ldrd     r7, r0, [r0, #0x10]
  0x0801e29a: c4f83cee  str.w    lr, [r4, #0xe3c]
  0x0801e29e: 04f5646e  add.w    lr, r4, #0xe40
  0x0801e2a2: c4f8306e  str.w    r6, [r4, #0xe30]
  0x0801e2a6: c4f8345e  str.w    r5, [r4, #0xe34]
  0x0801e2aa: c4f838ce  str.w    ip, [r4, #0xe38]
  0x0801e2ae: 08f13606  add.w    r6, r8, #0x36
  0x0801e2b2: 08f13805  add.w    r5, r8, #0x38
  0x0801e2b6: 08f13a0c  add.w    ip, r8, #0x3a
  0x0801e2ba: 8ee88e00  stm.w    lr, {r1, r2, r3, r7}
  0x0801e2be: c4f8500e  str.w    r0, [r4, #0xe50]
  0x0801e2c2: 08f13c00  add.w    r0, r8, #0x3c
  0x0801e2c6: 08f19801  add.w    r1, r8, #0x98
  0x0801e2ca: 04f56663  add.w    r3, r4, #0xe60
  0x0801e2ce: c4f8546e  str.w    r6, [r4, #0xe54]
  0x0801e2d2: c4f8585e  str.w    r5, [r4, #0xe58]
  0x0801e2d6: c4f85cce  str.w    ip, [r4, #0xe5c]
  0x0801e2da: 08f19a02  add.w    r2, r8, #0x9a
  0x0801e2de: 07c3      stm      r3!, {r0, r1, r2}
  0x0801e2e0: 04f66c60  addw     r0, r4, #0xe6c
  0x0801e2e4: 9421      movs     r1, #0x94
  0x0801e2e6: ecf718fc  bl       #0x800ab1a ; adc_cmd
  0x0801e2ea: 40f6ec10  movw     r0, #0x9ec
  0x0801e2ee: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x0801e2f2: 00f55e70  add.w    r0, r0, #0x378
  0x0801e2f6: c4f8000f  str.w    r0, [r4, #0xf00]
  0x0801e2fa: 04f60470  addw     r0, r4, #0xf04
  0x0801e2fe: 8021      movs     r1, #0x80
  0x0801e300: ecf70bfc  bl       #0x800ab1a ; adc_cmd
  0x0801e304: 1f98      ldr      r0, [sp, #0x7c]
  0x0801e306: 43f66831  movw     r1, #0x3b68
  0x0801e30a: c4f8840f  str.w    r0, [r4, #0xf84]
  0x0801e30e: 1e98      ldr      r0, [sp, #0x78]
  0x0801e310: c2f20001  movt     r1, #0x2000 ; =0x20003B68 (g_bss_20003b68)
  0x0801e314: c4f8880f  str.w    r0, [r4, #0xf88]
  0x0801e318: 1c98      ldr      r0, [sp, #0x70]
  0x0801e31a: c4f88c0f  str.w    r0, [r4, #0xf8c]
  0x0801e31e: 1b98      ldr      r0, [sp, #0x6c]
  0x0801e320: c4f8900f  str.w    r0, [r4, #0xf90]
  0x0801e324: 1a98      ldr      r0, [sp, #0x68]
  0x0801e326: c4f8940f  str.w    r0, [r4, #0xf94]
  0x0801e32a: 1998      ldr      r0, [sp, #0x64]
  0x0801e32c: c4f8980f  str.w    r0, [r4, #0xf98]
  0x0801e330: 1898      ldr      r0, [sp, #0x60]
  0x0801e332: c4f89c0f  str.w    r0, [r4, #0xf9c]
  0x0801e336: 1798      ldr      r0, [sp, #0x5c]
  0x0801e338: c4f8a00f  str.w    r0, [r4, #0xfa0]
  0x0801e33c: 1d98      ldr      r0, [sp, #0x74]
  0x0801e33e: c4f8a40f  str.w    r0, [r4, #0xfa4]
  0x0801e342: 1298      ldr      r0, [sp, #0x48]
  0x0801e344: c4f8a80f  str.w    r0, [r4, #0xfa8]
  0x0801e348: 0698      ldr      r0, [sp, #0x18]
  0x0801e34a: c4f8ac0f  str.w    r0, [r4, #0xfac]
  0x0801e34e: 0798      ldr      r0, [sp, #0x1c]
  0x0801e350: c4f8b00f  str.w    r0, [r4, #0xfb0]
  0x0801e354: 0a98      ldr      r0, [sp, #0x28]
  0x0801e356: c4f8b40f  str.w    r0, [r4, #0xfb4]
  0x0801e35a: 0998      ldr      r0, [sp, #0x24]
  0x0801e35c: c4f8b80f  str.w    r0, [r4, #0xfb8]
  0x0801e360: 0bf12900  add.w    r0, fp, #0x29
  0x0801e364: c4f8bc0f  str.w    r0, [r4, #0xfbc]
  0x0801e368: 0bf12a00  add.w    r0, fp, #0x2a
  0x0801e36c: c4f8c00f  str.w    r0, [r4, #0xfc0]
  0x0801e370: 0bf12b00  add.w    r0, fp, #0x2b
  0x0801e374: c4f8c40f  str.w    r0, [r4, #0xfc4]
  0x0801e378: 0d98      ldr      r0, [sp, #0x34]
  0x0801e37a: c4f8c80f  str.w    r0, [r4, #0xfc8]
  0x0801e37e: 0c98      ldr      r0, [sp, #0x30]
  0x0801e380: c4f8cc0f  str.w    r0, [r4, #0xfcc]
  0x0801e384: 0b98      ldr      r0, [sp, #0x2c]
  0x0801e386: c4f8d00f  str.w    r0, [r4, #0xfd0]
  0x0801e38a: 0e98      ldr      r0, [sp, #0x38]
  0x0801e38c: c4f8d40f  str.w    r0, [r4, #0xfd4]
  0x0801e390: 0898      ldr      r0, [sp, #0x20]
  0x0801e392: c4f8d80f  str.w    r0, [r4, #0xfd8]
  0x0801e396: 0bf15d00  add.w    r0, fp, #0x5d
  0x0801e39a: c4f8dc0f  str.w    r0, [r4, #0xfdc]
  0x0801e39e: 0bf15f00  add.w    r0, fp, #0x5f
  0x0801e3a2: c4f8e00f  str.w    r0, [r4, #0xfe0]
  0x0801e3a6: 1098      ldr      r0, [sp, #0x40]
  0x0801e3a8: c4f8e40f  str.w    r0, [r4, #0xfe4]
  0x0801e3ac: 1198      ldr      r0, [sp, #0x44]
  0x0801e3ae: c4f8e80f  str.w    r0, [r4, #0xfe8]
  0x0801e3b2: 2498      ldr      r0, [sp, #0x90]
  0x0801e3b4: c4f8ec0f  str.w    r0, [r4, #0xfec]
  0x0801e3b8: 0f98      ldr      r0, [sp, #0x3c]
  0x0801e3ba: c4f8f00f  str.w    r0, [r4, #0xff0]
  0x0801e3be: 01f16000  add.w    r0, r1, #0x60
  0x0801e3c2: c4f8f40f  str.w    r0, [r4, #0xff4]
  0x0801e3c6: 01f16500  add.w    r0, r1, #0x65
  0x0801e3ca: c4f8f80f  str.w    r0, [r4, #0xff8]
  0x0801e3ce: 01f16600  add.w    r0, r1, #0x66
  0x0801e3d2: c4f8fc0f  str.w    r0, [r4, #0xffc]
  0x0801e3d6: 25b0      add      sp, #0x94
  0x0801e3d8: bde8f08f  pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}

; ===========================================================================
; Function: foc_isr_task_0801e3dc @ 0x0801E3DC (size=196 bytes, subsystem=foc_motor)
; Note:     Called directly from TIM1_CC_IRQHandler (FOC loop)
; Callers:  TIM1_CC_IRQHandler
; Callees:  sub_08011722, sub_08011774, 0x080118D0, sub_080119ec
foc_isr_task_0801e3dc:
  0x0801e3dc: 10b5      push     {r4, lr}
  0x0801e3de: 40f2b610  movw     r0, #0x1b6
  0x0801e3e2: c2f20000  movt     r0, #0x2000 ; =0x200001B6 (g_data_200001b6)
  0x0801e3e6: 017b      ldrb     r1, [r0, #0xc]
  0x0801e3e8: 0129      cmp      r1, #1
  0x0801e3ea: 22d0      beq      #0x801e432
  0x0801e3ec: 0229      cmp      r1, #2
  0x0801e3ee: 31d1      bne      #0x801e454
  0x0801e3f0: 0121      movs     r1, #1
  0x0801e3f2: a0f83110  strh.w   r1, [r0, #0x31]
  0x0801e3f6: 0021      movs     r1, #0
  0x0801e3f8: c185      strh     r1, [r0, #0x2e]
  0x0801e3fa: 0173      strb     r1, [r0, #0xc]
  0x0801e3fc: 00eb4103  add.w    r3, r0, r1, lsl #1
  0x0801e400: 0022      movs     r2, #0
  0x0801e402: 0131      adds     r1, #1
  0x0801e404: da86      strh     r2, [r3, #0x36]
  0x0801e406: a3f83621  strh.w   r2, [r3, #0x136]
  0x0801e40a: a3f83622  strh.w   r2, [r3, #0x236]
  0x0801e40e: a3f83623  strh.w   r2, [r3, #0x336]
  0x0801e412: a3f83624  strh.w   r2, [r3, #0x436]
  0x0801e416: a3f83625  strh.w   r2, [r3, #0x536]
  0x0801e41a: a3f83626  strh.w   r2, [r3, #0x636]
  0x0801e41e: a3f83627  strh.w   r2, [r3, #0x736]
  0x0801e422: cbb2      uxtb     r3, r1
  0x0801e424: 812b      cmp      r3, #0x81
  0x0801e426: 80f83210  strb.w   r1, [r0, #0x32]
  0x0801e42a: 28bf      it       hs
  0x0801e42c: a0f83120  strhhs.w r2, [r0, #0x31]
  0x0801e430: 10bd      pop      {r4, pc}
  0x0801e432: 0221      movs     r1, #2
  0x0801e434: a0f83110  strh.w   r1, [r0, #0x31]
  0x0801e438: 0021      movs     r1, #0
  0x0801e43a: 0173      strb     r1, [r0, #0xc]
  0x0801e43c: 40f2b614  movw     r4, #0x1b6
  0x0801e440: c2f20004  movt     r4, #0x2000 ; =0x200001B6 (g_data_200001b6)
  0x0801e444: 2046      mov      r0, r4
  0x0801e446: f3f7d1fa  bl       #0x80119ec ; sub_080119ec
  0x0801e44a: 2046      mov      r0, r4
  0x0801e44c: bde81040  pop.w    {r4, lr}
  0x0801e450: f3f73eba  b.w      #0x80118d0
  0x0801e454: 90f83110  ldrb.w   r1, [r0, #0x31]
  0x0801e458: 0022      movs     r2, #0
  0x0801e45a: 0139      subs     r1, #1
  0x0801e45c: 0429      cmp      r1, #4
  0x0801e45e: 0273      strb     r2, [r0, #0xc]
  0x0801e460: 88bf      it       hi
  0x0801e462: 10bd      pophi    {r4, pc}
  0x0801e464: dfe801f0  tbb      [pc, r1]
  0x0801e468: 0405      .hword   0x0405 ; switch_tbl
  0x0801e46a: 0308      .hword   0x0308 ; switch_tbl
  0x0801e46c: 0014      .hword   0x0014 ; switch_tbl
  0x0801e46e: dfe7      b        #0x801e430
  0x0801e470: e4e7      b        #0x801e43c
  0x0801e472: 90f83210  ldrb.w   r1, [r0, #0x32]
  0x0801e476: c1e7      b        #0x801e3fc
  0x0801e478: 40f2b614  movw     r4, #0x1b6
  0x0801e47c: c2f20004  movt     r4, #0x2000 ; =0x200001B6 (g_data_200001b6)
  0x0801e480: 2046      mov      r0, r4
  0x0801e482: f3f7b3fa  bl       #0x80119ec ; sub_080119ec
  0x0801e486: 2046      mov      r0, r4
  0x0801e488: bde81040  pop.w    {r4, lr}
  0x0801e48c: f3f772b9  b.w      #0x8011774 ; sub_08011774
  0x0801e490: 40f2b610  movw     r0, #0x1b6
  0x0801e494: c2f20000  movt     r0, #0x2000 ; =0x200001B6 (g_data_200001b6)
  0x0801e498: bde81040  pop.w    {r4, lr}
  0x0801e49c: f3f741b9  b.w      #0x8011722 ; sub_08011722

; ===========================================================================
; Function: foc_isr_task_0801ef38 @ 0x0801EF38 (size=378 bytes, subsystem=foc_motor)
; Note:     Called directly from TIM1_CC_IRQHandler (FOC loop)
; Callers:  TIM1_CC_IRQHandler
; Callees:  sub_08012300, sub_08012364, sub_08012430, sub_08012c90, sub_08012d10
foc_isr_task_0801ef38:
  0x0801ef38: f0b5      push     {r4, r5, r6, r7, lr}
  0x0801ef3a: 81b0      sub      sp, #4
  0x0801ef3c: 42f6bc30  movw     r0, #0x2bbc
  0x0801ef40: c2f20000  movt     r0, #0x2000 ; =0x20002BBC (g_bss_20002bbc)
  0x0801ef44: 90f8c810  ldrb.w   r1, [r0, #0xc8]
  0x0801ef48: 0329      cmp      r1, #3
  0x0801ef4a: 00f2b080  bhi.w    #0x801f0ae
  0x0801ef4e: dfe801f0  tbb      [pc, r1]
  0x0801ef52: 2002      .hword   0x2002 ; switch_tbl
  0x0801ef54: 824d      .hword   0x824D ; switch_tbl
  0x0801ef56: 42f6d064  movw     r4, #0x2ed0
  0x0801ef5a: c2f20004  movt     r4, #0x2000 ; =0x20002ED0 (g_bss_20002ed0)
  0x0801ef5e: 2046      mov      r0, r4
  0x0801ef60: f3f700fa  bl       #0x8012364 ; sub_08012364
  0x0801ef64: 42f69445  movw     r5, #0x2c94
  0x0801ef68: c2f20005  movt     r5, #0x2000 ; =0x20002C94 (g_bss_20002c94)
  0x0801ef6c: 2846      mov      r0, r5
  0x0801ef6e: f3f78ffe  bl       #0x8012c90 ; sub_08012c90
  0x0801ef72: 44f23400  movw     r0, #0x4034
  0x0801ef76: c2f20000  movt     r0, #0x2000 ; =0x20004034 (g_bss_20004034)
  0x0801ef7a: 0021      movs     r1, #0
  0x0801ef7c: 0187      strh     r1, [r0, #0x38]
  0x0801ef7e: 4ff02021  mov.w    r1, #0x20002000
  0x0801ef82: 828a      ldrh     r2, [r0, #0x14]
  0x0801ef84: 0163      str      r1, [r0, #0x30]
  0x0801ef86: 4ff40051  mov.w    r1, #0x2000
  0x0801ef8a: 4163      str      r1, [r0, #0x34]
  0x0801ef8c: 6283      strh     r2, [r4, #0x1a]
  0x0801ef8e: 2a83      strh     r2, [r5, #0x18]
  0x0801ef90: 8de0      b        #0x801f0ae
  0x0801ef92: 44f23405  movw     r5, #0x4034
  0x0801ef96: 90f8c910  ldrb.w   r1, [r0, #0xc9]
  0x0801ef9a: 42f6d064  movw     r4, #0x2ed0
  0x0801ef9e: c2f20005  movt     r5, #0x2000 ; =0x20004034 (g_bss_20004034)
  0x0801efa2: c2f20004  movt     r4, #0x2000 ; =0x20002ED0 (g_bss_20002ed0)
  0x0801efa6: 6a88      ldrh     r2, [r5, #2]
  0x0801efa8: 2170      strb     r1, [r4]
  0x0801efaa: 6968      ldr      r1, [r5, #4]
  0x0801efac: eb68      ldr      r3, [r5, #0xc]
  0x0801efae: 6280      strh     r2, [r4, #2]
  0x0801efb0: aa68      ldr      r2, [r5, #8]
  0x0801efb2: d0f8cc60  ldr.w    r6, [r0, #0xcc]
  0x0801efb6: b0f8d200  ldrh.w   r0, [r0, #0xd2]
  0x0801efba: c4e90113  strd     r1, r3, [r4, #4]
  0x0801efbe: 698a      ldrh     r1, [r5, #0x12]
  0x0801efc0: c4e90326  strd     r2, r6, [r4, #0xc]
  0x0801efc4: a082      strh     r0, [r4, #0x14]
  0x0801efc6: e88a      ldrh     r0, [r5, #0x16]
  0x0801efc8: 2183      strh     r1, [r4, #0x18]
  0x0801efca: a98a      ldrh     r1, [r5, #0x14]
  0x0801efcc: e082      strh     r0, [r4, #0x16]
  0x0801efce: 2046      mov      r0, r4
  0x0801efd0: 6183      strh     r1, [r4, #0x1a]
  0x0801efd2: f3f72dfa  bl       #0x8012430 ; sub_08012430
  0x0801efd6: b4f84603  ldrh.w   r0, [r4, #0x346]
  0x0801efda: b4f8d813  ldrh.w   r1, [r4, #0x3d8]
  0x0801efde: 2887      strh     r0, [r5, #0x38]
  0x0801efe0: 2986      strh     r1, [r5, #0x30]
  0x0801efe2: d4f8da03  ldr.w    r0, [r4, #0x3da]
  0x0801efe6: 94f8de13  ldrb.w   r1, [r4, #0x3de]
  0x0801efea: 2ce0      b        #0x801f046
  0x0801efec: 90f8ca10  ldrb.w   r1, [r0, #0xca]
  0x0801eff0: 42f69444  movw     r4, #0x2c94
  0x0801eff4: 44f23405  movw     r5, #0x4034
  0x0801eff8: c2f20004  movt     r4, #0x2000 ; =0x20002C94 (g_bss_20002c94)
  0x0801effc: c2f20005  movt     r5, #0x2000 ; =0x20004034 (g_bss_20004034)
  0x0801f000: 2170      strb     r1, [r4]
  0x0801f002: 6968      ldr      r1, [r5, #4]
  0x0801f004: 2b89      ldrh     r3, [r5, #8]
  0x0801f006: 6a88      ldrh     r2, [r5, #2]
  0x0801f008: c4f81210  str.w    r1, [r4, #0x12]
  0x0801f00c: e381      strh     r3, [r4, #0xe]
  0x0801f00e: d0f8d430  ldr.w    r3, [r0, #0xd4]
  0x0801f012: d0e93310  ldrd     r1, r0, [r0, #0xcc]
  0x0801f016: 2282      strh     r2, [r4, #0x10]
  0x0801f018: d5f81220  ldr.w    r2, [r5, #0x12]
  0x0801f01c: c4f80200  str.w    r0, [r4, #2]
  0x0801f020: 2046      mov      r0, r4
  0x0801f022: c4f80a30  str.w    r3, [r4, #0xa]
  0x0801f026: c4f80610  str.w    r1, [r4, #6]
  0x0801f02a: c4f81620  str.w    r2, [r4, #0x16]
  0x0801f02e: f3f76ffe  bl       #0x8012d10 ; sub_08012d10
  0x0801f032: b4f89e01  ldrh.w   r0, [r4, #0x19e]
  0x0801f036: b4f83012  ldrh.w   r1, [r4, #0x230]
  0x0801f03a: 2887      strh     r0, [r5, #0x38]
  0x0801f03c: 2986      strh     r1, [r5, #0x30]
  0x0801f03e: d4f83202  ldr.w    r0, [r4, #0x232]
  0x0801f042: 94f83612  ldrb.w   r1, [r4, #0x236]
  0x0801f046: c5f83200  str.w    r0, [r5, #0x32]
  0x0801f04a: 0120      movs     r0, #1
  0x0801f04c: 85f83610  strb.w   r1, [r5, #0x36]
  0x0801f050: 85f83700  strb.w   r0, [r5, #0x37]
  0x0801f054: 2be0      b        #0x801f0ae
  0x0801f056: 42f6d064  movw     r4, #0x2ed0
  0x0801f05a: c2f20004  movt     r4, #0x2000 ; =0x20002ED0 (g_bss_20002ed0)
  0x0801f05e: 2046      mov      r0, r4
  0x0801f060: f3f780f9  bl       #0x8012364 ; sub_08012364
  0x0801f064: 42f69445  movw     r5, #0x2c94
  0x0801f068: c2f20005  movt     r5, #0x2000 ; =0x20002C94 (g_bss_20002c94)
  0x0801f06c: 2846      mov      r0, r5
  0x0801f06e: f3f70ffe  bl       #0x8012c90 ; sub_08012c90
  0x0801f072: 44f23407  movw     r7, #0x4034
  0x0801f076: c2f20007  movt     r7, #0x2000 ; =0x20004034 (g_bss_20004034)
  0x0801f07a: 7888      ldrh     r0, [r7, #2]
  0x0801f07c: 42f60836  movw     r6, #0x2b08
  0x0801f080: c2f20006  movt     r6, #0x2000 ; =0x20002B08 (g_bss_20002b08)
  0x0801f084: 3080      strh     r0, [r6]
  0x0801f086: 7868      ldr      r0, [r7, #4]
  0x0801f088: b989      ldrh     r1, [r7, #0xc]
  0x0801f08a: c6f80200  str.w    r0, [r6, #2]
  0x0801f08e: 3046      mov      r0, r6
  0x0801f090: f180      strh     r1, [r6, #6]
  0x0801f092: f3f735f9  bl       #0x8012300 ; sub_08012300
  0x0801f096: b6f85400  ldrh.w   r0, [r6, #0x54]
  0x0801f09a: b98a      ldrh     r1, [r7, #0x14]
  0x0801f09c: 3886      strh     r0, [r7, #0x30]
  0x0801f09e: 7886      strh     r0, [r7, #0x32]
  0x0801f0a0: b886      strh     r0, [r7, #0x34]
  0x0801f0a2: 4ff48070  mov.w    r0, #0x100
  0x0801f0a6: c7f83600  str.w    r0, [r7, #0x36]
  0x0801f0aa: 6183      strh     r1, [r4, #0x1a]
  0x0801f0ac: 2983      strh     r1, [r5, #0x18]
  0x0801f0ae: 01b0      add      sp, #4
  0x0801f0b0: f0bd      pop      {r4, r5, r6, r7, pc}

; ===========================================================================
; Function: foc_sub_0801f86e @ 0x0801F86E (size=72 bytes, subsystem=foc_motor)
; Note:     Accesses motor/PWM/ADC (TIM1)
; Callers:  TIM1_CC_IRQHandler
; Callees:  foc_sub_0801a838, sub_0801b764
; Periphs:  TIM1->CR1
foc_sub_0801f86e:
  0x0801f86e: b0b5      push     {r4, r5, r7, lr}
  0x0801f870: 40f6ec15  movw     r5, #0x9ec
  0x0801f874: c2f20005  movt     r5, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x0801f878: 95f83500  ldrb.w   r0, [r5, #0x35]
  0x0801f87c: 0024      movs     r4, #0
  0x0801f87e: 0128      cmp      r0, #1
  0x0801f880: 0cd1      bne      #0x801f89c
  0x0801f882: 95f80203  ldrb.w   r0, [r5, #0x302]
  0x0801f886: 95f8e912  ldrb.w   r1, [r5, #0x2e9]
  0x0801f88a: 95f80323  ldrb.w   r2, [r5, #0x303]
  0x0801f88e: 0843      orrs     r0, r1
  0x0801f890: 1043      orrs     r0, r2
  0x0801f892: 03d1      bne      #0x801f89c
  0x0801f894: 95f83600  ldrb.w   r0, [r5, #0x36]
  0x0801f898: 48b9      cbnz     r0, #0x801f8ae
  0x0801f89a: 0124      movs     r4, #1
  0x0801f89c: 42f60040  movw     r0, #0x2c00
  0x0801f8a0: c4f20100  movt     r0, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x0801f8a4: 2146      mov      r1, r4
  0x0801f8a6: fbf75dff  bl       #0x801b764 ; sub_0801b764
  0x0801f8aa: 85f83640  strb.w   r4, [r5, #0x36]
  0x0801f8ae: bde8b040  pop.w    {r4, r5, r7, lr}
  0x0801f8b2: faf7c1bf  b.w      #0x801a838 ; foc_sub_0801a838

; ===========================================================================
; Function: adc_sub_0801fa5c @ 0x0801FA5C (size=260 bytes, subsystem=foc_motor)
; Note:     Calls ADC HAL helpers
; Callees:  adc_cmd, 0x0801F968
adc_sub_0801fa5c:
  0x0801fa5c: 4ff0ff32  mov.w    r2, #-1
  0x0801fa60: c1f83b23  str.w    r2, [r1, #0x33b]
  0x0801fa64: 1988      ldrh     r1, [r3]
  0x0801fa66: c4f83d00  str.w    r0, [r4, #0x3d]
  0x0801fa6a: 0131      adds     r1, #1
  0x0801fa6c: 1980      strh     r1, [r3]
  0x0801fa6e: 57e0      b        #0x801fb20
  0x0801fa70: aa28      cmp      r0, #0xaa
  0x0801fa72: 54d1      bne      #0x801fb1e
  0x0801fa74: 0221      movs     r1, #2
  0x0801fa76: 84f84510  strb.w   r1, [r4, #0x45]
  0x0801fa7a: 6070      strb     r0, [r4, #1]
  0x0801fa7c: a174      strb     r1, [r4, #0x12]
  0x0801fa7e: b0bd      pop      {r4, r5, r7, pc}
  0x0801fa80: 94f82a10  ldrb.w   r1, [r4, #0x2a]
  0x0801fa84: 6054      strb     r0, [r4, r1]
  0x0801fa86: 94f82a00  ldrb.w   r0, [r4, #0x2a]
  0x0801fa8a: 0028      cmp      r0, #0
  0x0801fa8c: 4bd0      beq      #0x801fb26
  0x0801fa8e: 0020      movs     r0, #0
  0x0801fa90: 84f82a00  strb.w   r0, [r4, #0x2a]
  0x0801fa94: 40f6ec10  movw     r0, #0x9ec
  0x0801fa98: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x0801fa9c: b0f83623  ldrh.w   r2, [r0, #0x336]
  0x0801faa0: 2188      ldrh     r1, [r4]
  0x0801faa2: 0132      adds     r2, #1
  0x0801faa4: 8a42      cmp      r2, r1
  0x0801faa6: a4f83910  strh.w   r1, [r4, #0x39]
  0x0801faaa: 40d1      bne      #0x801fb2e
  0x0801faac: 90f83b23  ldrb.w   r2, [r0, #0x33b]
  0x0801fab0: 90f83c33  ldrb.w   r3, [r0, #0x33c]
  0x0801fab4: 90f83d53  ldrb.w   r5, [r0, #0x33d]
  0x0801fab8: 84f82e20  strb.w   r2, [r4, #0x2e]
  0x0801fabc: 90f83e23  ldrb.w   r2, [r0, #0x33e]
  0x0801fac0: 84f82d30  strb.w   r3, [r4, #0x2d]
  0x0801fac4: 84f82c50  strb.w   r5, [r4, #0x2c]
  0x0801fac8: 84f82b20  strb.w   r2, [r4, #0x2b]
  0x0801facc: d4f82b20  ldr.w    r2, [r4, #0x2b]
  0x0801fad0: a0f83613  strh.w   r1, [r0, #0x336]
  0x0801fad4: 02f10801  add.w    r1, r2, #8
  0x0801fad8: 0a0e      lsrs     r2, r1, #0x18
  0x0801fada: 80f83b23  strb.w   r2, [r0, #0x33b]
  0x0801fade: 0a0c      lsrs     r2, r1, #0x10
  0x0801fae0: 80f83c23  strb.w   r2, [r0, #0x33c]
  0x0801fae4: 0a0a      lsrs     r2, r1, #8
  0x0801fae6: 80f83d23  strb.w   r2, [r0, #0x33d]
  0x0801faea: a26c      ldr      r2, [r4, #0x48]
  0x0801faec: 80f83e13  strb.w   r1, [r0, #0x33e]
  0x0801faf0: 1088      ldrh     r0, [r2]
  0x0801faf2: d4f83d30  ldr.w    r3, [r4, #0x3d]
  0x0801faf6: 0130      adds     r0, #1
  0x0801faf8: 1080      strh     r0, [r2]
  0x0801fafa: 581a      subs     r0, r3, r1
  0x0801fafc: 0828      cmp      r0, #8
  0x0801fafe: c4f82b10  str.w    r1, [r4, #0x2b]
  0x0801fb02: c4f84100  str.w    r0, [r4, #0x41]
  0x0801fb06: 3ff62faf  bhi.w    #0x801f968
  0x0801fb0a: 0420      movs     r0, #4
  0x0801fb0c: 84f84500  strb.w   r0, [r4, #0x45]
  0x0801fb10: 2046      mov      r0, r4
  0x0801fb12: 1221      movs     r1, #0x12
  0x0801fb14: ebf701f8  bl       #0x800ab1a ; adc_cmd
  0x0801fb18: b0bd      pop      {r4, r5, r7, pc}
  0x0801fb1a: 0130      adds     r0, #1
  0x0801fb1c: 04e0      b        #0x801fb28
  0x0801fb1e: 0020      movs     r0, #0
  0x0801fb20: 84f84500  strb.w   r0, [r4, #0x45]
  0x0801fb24: b0bd      pop      {r4, r5, r7, pc}
  0x0801fb26: 0120      movs     r0, #1
  0x0801fb28: 84f82a00  strb.w   r0, [r4, #0x2a]
  0x0801fb2c: b0bd      pop      {r4, r5, r7, pc}
  0x0801fb2e: 0420      movs     r0, #4
  0x0801fb30: 12e0      b        #0x801fb58
  0x0801fb32: 0021      movs     r1, #0
  0x0801fb34: 84f84510  strb.w   r1, [r4, #0x45]
  0x0801fb38: 0321      movs     r1, #3
  0x0801fb3a: 04e0      b        #0x801fb46
  0x0801fb3c: 0020      movs     r0, #0
  0x0801fb3e: 84f84500  strb.w   r0, [r4, #0x45]
  0x0801fb42: a079      ldrb     r0, [r4, #6]
  0x0801fb44: 0121      movs     r1, #1
  0x0801fb46: 84f84710  strb.w   r1, [r4, #0x47]
  0x0801fb4a: 0928      cmp      r0, #9
  0x0801fb4c: fff40caf  blo.w    #0x801f968
  0x0801fb50: 0020      movs     r0, #0
  0x0801fb52: 84f84500  strb.w   r0, [r4, #0x45]
  0x0801fb56: 0220      movs     r0, #2
  0x0801fb58: 84f84700  strb.w   r0, [r4, #0x47]
  0x0801fb5c: b0bd      pop      {r4, r5, r7, pc}
  0x0801fb5e: 0000      movs     r0, r0

; ===========================================================================
; Function: adc_sub_0801fb60 @ 0x0801FB60 (size=2208 bytes, subsystem=foc_motor)
; Note:     Calls ADC HAL helpers
; Callers:  sub_0800d430
; Callees:  adc_init
adc_sub_0801fb60:
  0x0801fb60: 2de9f041  push.w   {r4, r5, r6, r7, r8, lr}
  0x0801fb64: 44f28404  movw     r4, #0x4084
  0x0801fb68: 1e21      movs     r1, #0x1e
  0x0801fb6a: 0328      cmp      r0, #3
  0x0801fb6c: c2f20004  movt     r4, #0x2000 ; =0x20004084 (g_bss_20004084)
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
  0x0801ff72: eaf7b0fd  bl       #0x800aad6 ; adc_init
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
  0x0801ffd6: eaf77efd  bl       #0x800aad6 ; adc_init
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
  0x08020148: eaf7c5fc  bl       #0x800aad6 ; adc_init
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
  0x080203f8: eaf76dfb  bl       #0x800aad6 ; adc_init
  0x080203fc: bde8f081  pop.w    {r4, r5, r6, r7, r8, pc}

; ===========================================================================
; Function: adc_sub_0802042c @ 0x0802042C (size=2208 bytes, subsystem=foc_motor)
; Note:     Calls ADC HAL helpers
; Callers:  sub_0800d430
; Callees:  adc_init
adc_sub_0802042c:
  0x0802042c: 2de9f041  push.w   {r4, r5, r6, r7, r8, lr}
  0x08020430: 44f28404  movw     r4, #0x4084
  0x08020434: 1e21      movs     r1, #0x1e
  0x08020436: 0328      cmp      r0, #3
  0x08020438: c2f20004  movt     r4, #0x2000 ; =0x20004084 (g_bss_20004084)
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
  0x0802083e: eaf74af9  bl       #0x800aad6 ; adc_init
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
  0x080208a2: eaf718f9  bl       #0x800aad6 ; adc_init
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
  0x08020a14: eaf75ff8  bl       #0x800aad6 ; adc_init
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
  0x08020cc4: e9f707ff  bl       #0x800aad6 ; adc_init
  0x08020cc8: bde8f081  pop.w    {r4, r5, r6, r7, r8, pc}

; ===========================================================================
; Function: adc_sub_08020ccc @ 0x08020CCC (size=2202 bytes, subsystem=foc_motor)
; Note:     Calls ADC HAL helpers
; Callers:  sub_0800d430, flash_crc_sub_08015294, sub_08020400
; Callees:  adc_init
adc_sub_08020ccc:
  0x08020ccc: f0b5      push     {r4, r5, r6, r7, lr}
  0x08020cce: 81b0      sub      sp, #4
  0x08020cd0: 44f28404  movw     r4, #0x4084
  0x08020cd4: 1e21      movs     r1, #0x1e
  0x08020cd6: 0328      cmp      r0, #3
  0x08020cd8: c2f20004  movt     r4, #0x2000 ; =0x20004084 (g_bss_20004084)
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
  0x080210dc: e9f7fbfc  bl       #0x800aad6 ; adc_init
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
  0x08021140: e9f7c9fc  bl       #0x800aad6 ; adc_init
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
  0x080212ae: e9f712fc  bl       #0x800aad6 ; adc_init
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
  0x0802155e: e9f7bafa  bl       #0x800aad6 ; adc_init
  0x08021562: 01b0      add      sp, #4
  0x08021564: f0bd      pop      {r4, r5, r6, r7, pc}

; ===========================================================================
; Function: adc_sub_08021566 @ 0x08021566 (size=22 bytes, subsystem=foc_motor)
; Note:     Calls ADC HAL helpers
; Callers:  flash_param_sub_080147d4
; Callees:  adc_init
adc_sub_08021566:
  0x08021566: 80b5      push     {r7, lr}
  0x08021568: 44f28400  movw     r0, #0x4084
  0x0802156c: c2f20000  movt     r0, #0x2000 ; =0x20004084 (g_bss_20004084)
  0x08021570: f730      adds     r0, #0xf7
  0x08021572: 40f20e51  movw     r1, #0x50e
  0x08021576: e9f7aefa  bl       #0x800aad6 ; adc_init
  0x0802157a: 80bd      pop      {r7, pc}

; ===========================================================================
; Function: adc_sub_08021622 @ 0x08021622 (size=2606 bytes, subsystem=foc_motor)
; Note:     Calls ADC HAL helpers
; Callees:  adc_init
adc_sub_08021622:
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
  0x08021a9c: e9f71bf8  bl       #0x800aad6 ; adc_init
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
  0x08021b18: e8f7ddff  bl       #0x800aad6 ; adc_init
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
  0x08021cea: e8f7f4fe  bl       #0x800aad6 ; adc_init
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
  0x08022048: e8f745fd  bl       #0x800aad6 ; adc_init
  0x0802204c: bde8f081  pop.w    {r4, r5, r6, r7, r8, pc}

; ===========================================================================
; Function: adc_sub_08022050 @ 0x08022050 (size=28 bytes, subsystem=foc_motor)
; Note:     Calls ADC HAL helpers
; Callers:  flash_param_sub_080147d4
; Callees:  adc_init
adc_sub_08022050:
  0x08022050: 80b5      push     {r7, lr}
  0x08022052: 44f28400  movw     r0, #0x4084
  0x08022056: c2f20000  movt     r0, #0x2000 ; =0x20004084 (g_bss_20004084)
  0x0802205a: 41f22101  movw     r1, #0x1021
  0x0802205e: 0844      add      r0, r1
  0x08022060: 40f20e51  movw     r1, #0x50e
  0x08022064: e8f737fd  bl       #0x800aad6 ; adc_init
  0x08022068: 80bd      pop      {r7, pc}
  0x0802206a: 0000      movs     r0, r0

; ===========================================================================
; Function: adc_sub_08022322 @ 0x08022322 (size=404 bytes, subsystem=foc_motor)
; Note:     Calls ADC HAL helpers
; Callers:  main_state_machine_tick
; Callees:  adc_init
adc_sub_08022322:
  0x08022322: f0b5      push     {r4, r5, r6, r7, lr}
  0x08022324: 81b0      sub      sp, #4
  0x08022326: 43f66835  movw     r5, #0x3b68
  0x0802232a: c2f20005  movt     r5, #0x2000 ; =0x20003B68 (g_bss_20003b68)
  0x0802232e: 40f6ec14  movw     r4, #0x9ec
  0x08022332: b5f8ae02  ldrh.w   r0, [r5, #0x2ae]
  0x08022336: c2f20004  movt     r4, #0x2000 ; =0x200009EC (g_data_200009ec)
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
  0x08022362: c2f20006  movt     r6, #0x2000 ; =0x20004084 (g_bss_20004084)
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
  0x0802238e: e8f7a2fb  bl       #0x800aad6 ; adc_init
  0x08022392: 44f6d030  movw     r0, #0x4bd0
  0x08022396: 3044      add      r0, r6
  0x08022398: 4ff4c071  mov.w    r1, #0x180
  0x0802239c: e8f79bfb  bl       #0x800aad6 ; adc_init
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

; ===========================================================================
; Function: foc_isr_task_080228ae @ 0x080228AE (size=120 bytes, subsystem=foc_motor)
; Note:     Called directly from TIM1_CC_IRQHandler (FOC loop)
; Callers:  TIM1_CC_IRQHandler
foc_isr_task_080228ae:
  0x080228ae: 10b5      push     {r4, lr}
  0x080228b0: 44f23401  movw     r1, #0x4034
  0x080228b4: 44f28400  movw     r0, #0x4084
  0x080228b8: c2f20001  movt     r1, #0x2000 ; =0x20004034 (g_bss_20004034)
  0x080228bc: c2f20000  movt     r0, #0x2000 ; =0x20004084 (g_bss_20004084)
  0x080228c0: b1f834e0  ldrh.w   lr, [r1, #0x34]
  0x080228c4: b0f8d1c4  ldrh.w   ip, [r0, #0x4d1]
  0x080228c8: 7346      mov      r3, lr
  0x080228ca: 0a8e      ldrh     r2, [r1, #0x30]
  0x080228cc: bcf1010f  cmp.w    ip, #1
  0x080228d0: 08bf      it       eq
  0x080228d2: 1346      moveq    r3, r2
  0x080228d4: 40f6ec10  movw     r0, #0x9ec
  0x080228d8: 4c8e      ldrh     r4, [r1, #0x32]
  0x080228da: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x080228de: 0384      strh     r3, [r0, #0x20]
  0x080228e0: 4484      strh     r4, [r0, #0x22]
  0x080228e2: bcf1010f  cmp.w    ip, #1
  0x080228e6: 08bf      it       eq
  0x080228e8: 7246      moveq    r2, lr
  0x080228ea: 0b8f      ldrh     r3, [r1, #0x38]
  0x080228ec: 8284      strh     r2, [r0, #0x24]
  0x080228ee: 91f82420  ldrb.w   r2, [r1, #0x24]
  0x080228f2: 4386      strh     r3, [r0, #0x32]
  0x080228f4: 91f83630  ldrb.w   r3, [r1, #0x36]
  0x080228f8: 80f82820  strb.w   r2, [r0, #0x28]
  0x080228fc: 0a8d      ldrh     r2, [r1, #0x28]
  0x080228fe: 91f82740  ldrb.w   r4, [r1, #0x27]
  0x08022902: 80f83430  strb.w   r3, [r0, #0x34]
  0x08022906: b1f82530  ldrh.w   r3, [r1, #0x25]
  0x0802290a: 8285      strh     r2, [r0, #0x2c]
  0x0802290c: d1f82a20  ldr.w    r2, [r1, #0x2a]
  0x08022910: 91f83710  ldrb.w   r1, [r1, #0x37]
  0x08022914: a0f82930  strh.w   r3, [r0, #0x29]
  0x08022918: 80f82b40  strb.w   r4, [r0, #0x2b]
  0x0802291c: c0f82e20  str.w    r2, [r0, #0x2e]
  0x08022920: 80f83510  strb.w   r1, [r0, #0x35]
  0x08022924: 10bd      pop      {r4, pc}

; ===========================================================================
; Function: foc_isr_task_08022af6 @ 0x08022AF6 (size=184 bytes, subsystem=foc_motor)
; Note:     Called directly from TIM1_CC_IRQHandler (FOC loop)
; Callers:  TIM1_CC_IRQHandler
foc_isr_task_08022af6:
  0x08022af6: f0b5      push     {r4, r5, r6, r7, lr}
  0x08022af8: 40f6ec10  movw     r0, #0x9ec
  0x08022afc: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_data_200009ec)
  0x08022b00: b0f80613  ldrh.w   r1, [r0, #0x306]
  0x08022b04: 41f25972  movw     r2, #0x1759
  0x08022b08: 8903      lsls     r1, r1, #0xe
  0x08022b0a: cdf2b712  movt     r2, #0xd1b7 ; =0xD1B71759
  0x08022b0e: b0f90833  ldrsh.w  r3, [r0, #0x308]
  0x08022b12: a1fb022c  umull    r2, ip, r1, r2
  0x08022b16: 48f6ad3e  movw     lr, #0x8bad
  0x08022b1a: 9a03      lsls     r2, r3, #0xe
  0x08022b1c: c6f6db0e  movt     lr, #0x68db ; =0x68DB8BAD
  0x08022b20: 82fb0e12  smull    r1, r2, r2, lr
  0x08022b24: 44f28401  movw     r1, #0x4084
  0x08022b28: c2f20001  movt     r1, #0x2000 ; =0x20004084 (g_bss_20004084)
  0x08022b2c: b0f81643  ldrh.w   r4, [r0, #0x316]
  0x08022b30: b1f8d114  ldrh.w   r1, [r1, #0x4d1]
  0x08022b34: 2546      mov      r5, r4
  0x08022b36: b0f81233  ldrh.w   r3, [r0, #0x312]
  0x08022b3a: 0129      cmp      r1, #1
  0x08022b3c: 08bf      it       eq
  0x08022b3e: 1d46      moveq    r5, r3
  0x08022b40: 2db2      sxth     r5, r5
  0x08022b42: ad03      lsls     r5, r5, #0xe
  0x08022b44: b0f91463  ldrsh.w  r6, [r0, #0x314]
  0x08022b48: 85fb0e57  smull    r5, r7, r5, lr
  0x08022b4c: 0129      cmp      r1, #1
  0x08022b4e: 08bf      it       eq
  0x08022b50: 2346      moveq    r3, r4
  0x08022b52: 19b2      sxth     r1, r3
  0x08022b54: b503      lsls     r5, r6, #0xe
  0x08022b56: 8903      lsls     r1, r1, #0xe
  0x08022b58: 85fb0e56  smull    r5, r6, r5, lr
  0x08022b5c: 81fb0e13  smull    r1, r3, r1, lr
  0x08022b60: 90f8ea12  ldrb.w   r1, [r0, #0x2ea]
  0x08022b64: 44f23405  movw     r5, #0x4034
  0x08022b68: c2f20005  movt     r5, #0x2000 ; =0x20004034 (g_bss_20004034)
  0x08022b6c: 2974      strb     r1, [r5, #0x10]
  0x08022b6e: b0f8ce12  ldrh.w   r1, [r0, #0x2ce]
  0x08022b72: b0f8d442  ldrh.w   r4, [r0, #0x2d4]
  0x08022b76: a981      strh     r1, [r5, #0xc]
  0x08022b78: 4fea5c31  lsr.w    r1, ip, #0xd
  0x08022b7c: 2981      strh     r1, [r5, #8]
  0x08022b7e: 110b      lsrs     r1, r2, #0xc
  0x08022b80: 01ebd271  add.w    r1, r1, r2, lsr #31
  0x08022b84: 6981      strh     r1, [r5, #0xa]
  0x08022b86: 390b      lsrs     r1, r7, #0xc
  0x08022b88: 01ebd771  add.w    r1, r1, r7, lsr #31
  0x08022b8c: 6980      strh     r1, [r5, #2]
  0x08022b8e: 310b      lsrs     r1, r6, #0xc
  0x08022b90: 01ebd671  add.w    r1, r1, r6, lsr #31
  0x08022b94: a980      strh     r1, [r5, #4]
  0x08022b96: 190b      lsrs     r1, r3, #0xc
  0x08022b98: 01ebd371  add.w    r1, r1, r3, lsr #31
  0x08022b9c: e980      strh     r1, [r5, #6]
  0x08022b9e: b0f8c812  ldrh.w   r1, [r0, #0x2c8]
  0x08022ba2: b0f8cc02  ldrh.w   r0, [r0, #0x2cc]
  0x08022ba6: ec81      strh     r4, [r5, #0xe]
  0x08022ba8: 6982      strh     r1, [r5, #0x12]
  0x08022baa: a882      strh     r0, [r5, #0x14]
  0x08022bac: f0bd      pop      {r4, r5, r6, r7, pc}
