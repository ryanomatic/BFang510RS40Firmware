; Subsystem Disassembly: foc_motor_tim1_adc.asm
; Re-generate via: python tools/disassemble.py

; ===========================================================================
; Function: adc_reset_pulse @ 0x0800AC70 (size=76 bytes, subsystem=foc_motor)
; Note:     Pulses ADC1/2/3 reset via RCC APB2RSTR [high]
; Callers:  adc_init_all
; Callees:  rcc_apb2rstr_reset_cmd
; Periphs:  ADC1->SR, ADC2->SR, ADC3->SR
adc_reset_pulse:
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
  0x0800acac: 0ff000ff  bl       #0x801aab0 ; rcc_apb2rstr_reset_cmd
  0x0800acb0: 2046      mov      r0, r4
  0x0800acb2: 0021      movs     r1, #0
  0x0800acb4: bde81040  pop.w    {r4, lr}
  0x0800acb8: 0ff0fabe  b.w      #0x801aab0 ; rcc_apb2rstr_reset_cmd

; ===========================================================================
; Function: adc_regular_channel_config @ 0x0800AD74 (size=78 bytes, subsystem=adc)
; Note:     Configure ADC regular sequence channel & sample time
; Callers:  adc_init_all, adc_reconfig_poll_map8, adc_reconfig_poll_map17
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
; Callers:  adc_init_all, adc_reconfig_poll_map8, adc_reconfig_poll_map17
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
; Function: adc1_tempsensor_vref_cmd @ 0x0800AE70 (size=104 bytes, subsystem=foc_motor)
; Note:     Sets/clears ADC1 CR2.TSVREFE (bit 23), temperature sensor and Vref [high]
; Callers:  adc_init_all
; Periphs:  ADC1->CR2
adc1_tempsensor_vref_cmd:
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
  0x0800ae90: c2f20000  movt     r0, #0x2000 ; =0x20003B68 (g_ctrl_ctx)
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
; Function: memset_wrapper_0x2c @ 0x0801152E (size=10 bytes, subsystem=foc_motor)
; Note:     Zeroes 0x2c bytes via ARMCC memset [high]
; Callers:  dma_init_adc1_adc3, usart3_dma_tx_setup
; Callees:  __aeabi_memclr4
memset_wrapper_0x2c:
  0x0801152e: 80b5      push     {r7, lr}
  0x08011530: 2c21      movs     r1, #0x2c
  0x08011532: f9f7f2fa  bl       #0x800ab1a ; __aeabi_memclr4
  0x08011536: 80bd      pop      {r7, pc}

; ===========================================================================
; Function: adc_init_all @ 0x08013628 (size=560 bytes, subsystem=foc_motor)
; Note:     Inits ADC1/2/3 injected+regular channels for FOC sampling [high]
; Callers:  system_app_init
; Callees:  sub_0800ac4c, sub_0800ac5e, adc_reset_pulse, sub_0800acbc, sub_0800acce, sub_0800ace0, sub_0800ad20, adc_regular_channel_config, sub_0800adc2, adc_injected_channel_config, sub_0800ae60, adc1_tempsensor_vref_cmd ...
; Periphs:  ADC1->SR
adc_init_all:
  0x08013628: 2de9f04f  push.w   {r4, r5, r6, r7, r8, sb, sl, fp, lr}
  0x0801362c: 85b0      sub      sp, #0x14
  0x0801362e: 4ff44040  mov.w    r0, #0xc000
  0x08013632: 07f003fa  bl       #0x801aa3c ; rcc_adc_prescaler_config
  0x08013636: 4ff40070  mov.w    r0, #0x200
  0x0801363a: 0121      movs     r1, #1
  0x0801363c: 4ff00109  mov.w    sb, #1
  0x08013640: 07f02afa  bl       #0x801aa98 ; rcc_apb2enr_clock_cmd
  0x08013644: 4ff48060  mov.w    r0, #0x400
  0x08013648: 0121      movs     r1, #1
  0x0801364a: 07f025fa  bl       #0x801aa98 ; rcc_apb2enr_clock_cmd
  0x0801364e: 4ff40040  mov.w    r0, #0x8000
  0x08013652: 0121      movs     r1, #1
  0x08013654: 07f020fa  bl       #0x801aa98 ; rcc_apb2enr_clock_cmd
  0x08013658: 42f20046  movw     r6, #0x2400
  0x0801365c: c4f20106  movt     r6, #0x4001 ; =0x40012400 (ADC1->SR)
  0x08013660: 3046      mov      r0, r6
  0x08013662: f7f705fb  bl       #0x800ac70 ; adc_reset_pulse
  0x08013666: 06f58065  add.w    r5, r6, #0x400
  0x0801366a: 2846      mov      r0, r5
  0x0801366c: f7f700fb  bl       #0x800ac70 ; adc_reset_pulse
  0x08013670: 06f5c054  add.w    r4, r6, #0x1800
  0x08013674: 2046      mov      r0, r4
  0x08013676: f7f7fbfa  bl       #0x800ac70 ; adc_reset_pulse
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
  0x080136c8: f7f7d2fb  bl       #0x800ae70 ; adc1_tempsensor_vref_cmd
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
; Function: adc_reconfig_poll_map8 @ 0x08013858 (size=332 bytes, subsystem=foc_motor)
; Note:     Reconfigures ADC channels, polls conv complete (map 8) [med]
; Callers:  foc_adc_channel_map_select
; Callees:  sub_0800acec, sub_0800ad18, adc_regular_channel_config, adc_injected_channel_config, sub_0800ae3a, sub_0800ae56
; Periphs:  ADC1->SR
adc_reconfig_poll_map8:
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
; Function: adc_reconfig_poll_map17 @ 0x080139A4 (size=332 bytes, subsystem=foc_motor)
; Note:     Reconfigures ADC channels, polls conv complete (map 0x17) [med]
; Callers:  foc_adc_channel_map_select
; Callees:  sub_0800acec, sub_0800ad18, adc_regular_channel_config, adc_injected_channel_config, sub_0800ae3a, sub_0800ae56
; Periphs:  ADC1->SR
adc_reconfig_poll_map17:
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
; Function: foc_isr_task_angle_speed @ 0x08013AF0 (size=610 bytes, subsystem=foc_motor)
; Note:     Rotor angle/speed from TIM8 encoder, IIR, fault 0x08 [high]
; Callers:  TIM1_CC_IRQHandler
; Callees:  0x08013C68, 0x08013CF0, 0x08013D10, tim5_capture_tick, iir_filter_step, sub_0801b9e8, sub_0801b9ec, sub_0801be8a, __aeabi_ddiv, 0x08022F20, 0x08022F7E, __aeabi_ui2d ...
; Periphs:  TIM8->CR1
foc_isr_task_angle_speed:
  0x08013af0: 2de9f041  push.w   {r4, r5, r6, r7, r8, lr}
  0x08013af4: 40f6ec17  movw     r7, #0x9ec
  0x08013af8: c2f20007  movt     r7, #0x2000 ; =0x200009EC (g_hw_state)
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
  0x08013bf2: 0ff0eff9  bl       #0x8022fd4 ; __aeabi_dmul
  0x08013bf6: 8046      mov      r8, r0
  0x08013bf8: 15f8280c  ldrb     r0, [r5, #-0x28]
  0x08013bfc: 0e46      mov      r6, r1
  0x08013bfe: 0ff0d5f9  bl       #0x8022fac ; __aeabi_ui2d
  0x08013c02: 0246      mov      r2, r0
  0x08013c04: 0b46      mov      r3, r1
  0x08013c06: 4046      mov      r0, r8
  0x08013c08: 3146      mov      r1, r6
  0x08013c0a: 0ff0e3f9  bl       #0x8022fd4 ; __aeabi_dmul
  0x08013c0e: 0023      movs     r3, #0
  0x08013c10: c4f23e03  movt     r3, #0x403e
  0x08013c14: 0022      movs     r2, #0
  0x08013c16: 0ff02bf8  bl       #0x8022c70 ; __aeabi_ddiv
  0x08013c1a: 0ff081f9  bl       #0x8022f20
  0x08013c1e: 6883      strh     r0, [r5, #0x1a]
  0x08013c20: 2846      mov      r0, r5
  0x08013c22: 06f092fd  bl       #0x801a74a ; iir_filter_step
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
  0x08013c44: 04f03efb  bl       #0x80182c4 ; tim5_capture_tick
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
  0x08013ca0: 04f010fb  bl       #0x80182c4 ; tim5_capture_tick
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
; Function: foc_isr_task_svpwm_sector @ 0x0801425C (size=126 bytes, subsystem=foc_motor)
; Note:     Decodes commutation sector 1-6 to PWM vector [high]
; Callers:  TIM1_CC_IRQHandler
foc_isr_task_svpwm_sector:
  0x0801425c: 80b5      push     {r7, lr}
  0x0801425e: 44f28400  movw     r0, #0x4084
  0x08014262: 40f6ec1c  movw     ip, #0x9ec
  0x08014266: c2f20000  movt     r0, #0x2000 ; =0x20004084 (g_param_store)
  0x0801426a: c2f2000c  movt     ip, #0x2000 ; =0x200009EC (g_hw_state)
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
; Function: dma_init_adc1_adc3 @ 0x08014478 (size=198 bytes, subsystem=foc_motor)
; Note:     DMA1/DMA2 circular transfer ADC1/ADC3 DR to SRAM [high]
; Callers:  system_app_init
; Callees:  sub_080113b6, dma_channel_deinit, sub_080114e2, memset_wrapper_0x2c, rcc_ahb_clock_cmd
; Periphs:  ADC1->DR
dma_init_adc1_adc3:
  0x08014478: 2de9f04f  push.w   {r4, r5, r6, r7, r8, sb, sl, fp, lr}
  0x0801447c: 8bb0      sub      sp, #0x2c
  0x0801447e: 0320      movs     r0, #3
  0x08014480: 0121      movs     r1, #1
  0x08014482: 06f0e5fa  bl       #0x801aa50 ; rcc_ahb_clock_cmd
  0x08014486: 0825      movs     r5, #8
  0x08014488: c4f20205  movt     r5, #0x4002
  0x0801448c: 2846      mov      r0, r5
  0x0801448e: fcf79dff  bl       #0x80113cc ; dma_channel_deinit
  0x08014492: 6c46      mov      r4, sp
  0x08014494: 2046      mov      r0, r4
  0x08014496: fdf74af8  bl       #0x801152e ; memset_wrapper_0x2c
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
  0x080144f2: fcf76bff  bl       #0x80113cc ; dma_channel_deinit
  0x080144f6: 2046      mov      r0, r4
  0x080144f8: fdf719f8  bl       #0x801152e ; memset_wrapper_0x2c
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
; Function: foc_isr_task_overcurrent_fault @ 0x0801462A (size=122 bytes, subsystem=foc_motor)
; Note:     Speed/current threshold fault, disables TIM1, error 0x35 [high]
; Callers:  TIM1_CC_IRQHandler
; Callees:  0x08014684, tim_main_output_cmd
; Periphs:  TIM1->CR1
foc_isr_task_overcurrent_fault:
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
  0x08014648: c2f20004  movt     r4, #0x2000 ; =0x200009EC (g_hw_state)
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
  0x0801469a: 07f063f8  bl       #0x801b764 ; tim_main_output_cmd
  0x0801469e: 84f83650  strb.w   r5, [r4, #0x36]
  0x080146a2: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: foc_isr_task_inv_park_duty @ 0x080162B8 (size=400 bytes, subsystem=foc_motor)
; Note:     Inverse Park, 3-phase voltage + duty scaling [high]
; Callers:  TIM1_CC_IRQHandler
; Callees:  0x0801640A
foc_isr_task_inv_park_duty:
  0x080162b8: b0b5      push     {r4, r5, r7, lr}
  0x080162ba: 43f20c60  movw     r0, #0x360c
  0x080162be: 40f6ec1c  movw     ip, #0x9ec
  0x080162c2: c2f20000  movt     r0, #0x2000 ; =0x2000360C (g_bss_2000360c)
  0x080162c6: c2f2000c  movt     ip, #0x2000 ; =0x200009EC (g_hw_state)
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
; Function: foc_isr_task_cadence_decode @ 0x080164C6 (size=166 bytes, subsystem=foc_motor)
; Note:     Debounced quadrature/cadence edge decode [med]
; Callers:  TIM1_CC_IRQHandler
; Callees:  hal_gpio_level_test, 0x08016542
foc_isr_task_cadence_decode:
  0x080164c6: b0b5      push     {r4, r5, r7, lr}
  0x080164c8: 43f21064  movw     r4, #0x3610
  0x080164cc: c2f20004  movt     r4, #0x2000 ; =0x20003610 (g_cadence_ctx)
  0x080164d0: 40f6ec15  movw     r5, #0x9ec
  0x080164d4: e07e      ldrb     r0, [r4, #0x1b]
  0x080164d6: c2f20005  movt     r5, #0x2000 ; =0x200009EC (g_hw_state)
  0x080164da: 05f5e471  add.w    r1, r5, #0x1c8
  0x080164de: 0028      cmp      r0, #0
  0x080164e0: 08bf      it       eq
  0x080164e2: 05f5d471  addeq.w  r1, r5, #0x1a8
  0x080164e6: 0868      ldr      r0, [r1]
  0x080164e8: 05f5e671  add.w    r1, r5, #0x1cc
  0x080164ec: 08bf      it       eq
  0x080164ee: 05f5d671  addeq.w  r1, r5, #0x1ac
  0x080164f2: 0988      ldrh     r1, [r1]
  0x080164f4: fcf759fe  bl       #0x80131aa ; hal_gpio_level_test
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
; Function: foc_isr_task_current_sample @ 0x0801656C (size=160 bytes, subsystem=foc_motor)
; Note:     Samples 6 injected ADC phase-current channels [high]
; Callers:  TIM1_CC_IRQHandler
; Callees:  sub_0800ac46, sub_0800acf4, sub_0800acfe, 0x08016580
; Periphs:  ADC1->SR
foc_isr_task_current_sample:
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
; Function: foc_isr_task_park_transform @ 0x08016688 (size=128 bytes, subsystem=foc_motor)
; Note:     Park transform: dq currents, IIR filter [high]
; Callers:  TIM1_CC_IRQHandler
; Callees:  iir_filter_step
foc_isr_task_park_transform:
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
  0x080166b6: 04f048f8  bl       #0x801a74a ; iir_filter_step
  0x080166ba: 40f6ec15  movw     r5, #0x9ec
  0x080166be: c2f20005  movt     r5, #0x2000 ; =0x200009EC (g_hw_state)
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
  0x080166fc: 04f025f8  bl       #0x801a74a ; iir_filter_step
  0x08016700: a089      ldrh     r0, [r4, #0xc]
  0x08016702: a5f80803  strh.w   r0, [r5, #0x308]
  0x08016706: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: tim1_pwm_init @ 0x0801806E (size=340 bytes, subsystem=foc_motor)
; Note:     Configures TIM1 complementary PWM, deadtime, break [high]
; Callers:  system_app_init
; Callees:  nvic_irq_enable, rcc_apb2enr_clock_cmd, sub_0801b700, sub_0801b712, sub_0801b73a, tim_clear_it_pending_bit, sub_0801b74c, sub_0801b752, tim_main_output_cmd, rcc_reset_by_periph_base, sub_0801b9dc, sub_0801bb90 ...
; Periphs:  TIM1->CR1
tim1_pwm_init:
  0x0801806e: f0b5      push     {r4, r5, r6, r7, lr}
  0x08018070: 8db0      sub      sp, #0x34
  0x08018072: 4ff40060  mov.w    r0, #0x800
  0x08018076: 0121      movs     r1, #1
  0x08018078: 0126      movs     r6, #1
  0x0801807a: 02f00dfd  bl       #0x801aa98 ; rcc_apb2enr_clock_cmd
  0x0801807e: 42f60044  movw     r4, #0x2c00
  0x08018082: c4f20104  movt     r4, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x08018086: 2046      mov      r0, r4
  0x08018088: 03f078fb  bl       #0x801b77c ; rcc_reset_by_periph_base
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
  0x080180ac: 03f0effe  bl       #0x801be8e ; tim_timebase_init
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
  0x080180e0: 03f09ffd  bl       #0x801bc22 ; tim_oc2_init
  0x080180e4: 2046      mov      r0, r4
  0x080180e6: 2946      mov      r1, r5
  0x080180e8: 03f0dffd  bl       #0x801bcaa ; tim_oc3_init
  0x080180ec: 2846      mov      r0, r5
  0x080180ee: 03f055fe  bl       #0x801bd9c ; sub_0801bd9c
  0x080180f2: 4ff48030  mov.w    r0, #0x10000
  0x080180f6: 0696      str      r6, [sp, #0x18]
  0x080180f8: cde90707  strd     r0, r7, [sp, #0x1c]
  0x080180fc: 0026      movs     r6, #0
  0x080180fe: 2046      mov      r0, r4
  0x08018100: 2946      mov      r1, r5
  0x08018102: 0996      str      r6, [sp, #0x24]
  0x08018104: 03f014fe  bl       #0x801bd30 ; tim_oc4_init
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
  0x080181b2: 02f0e0f9  bl       #0x801a576 ; nvic_irq_enable
  0x080181b6: 2046      mov      r0, r4
  0x080181b8: 0021      movs     r1, #0
  0x080181ba: 03f0d3fa  bl       #0x801b764 ; tim_main_output_cmd
  0x080181be: 0db0      add      sp, #0x34
  0x080181c0: f0bd      pop      {r4, r5, r6, r7, pc}

; ===========================================================================
; Function: foc_isr_task_oc_fault_monitor @ 0x08018C98 (size=268 bytes, subsystem=foc_motor)
; Note:     Overcurrent limits on duty currents, fault 0x27 [high]
; Callers:  TIM1_CC_IRQHandler
; Callees:  0x08018CCE, 0x08018CD6, 0x08018D14, 0x08018D1C, 0x08018D4C, tim_main_output_cmd
; Periphs:  TIM1->CR1
foc_isr_task_oc_fault_monitor:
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
  0x08018cba: c2f20003  movt     r3, #0x2000 ; =0x200009EC (g_hw_state)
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
  0x08018d00: c2f20002  movt     r2, #0x2000 ; =0x200009EC (g_hw_state)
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
  0x08018d6e: c2f20004  movt     r4, #0x2000 ; =0x200009EC (g_hw_state)
  0x08018d72: 0120      movs     r0, #1
  0x08018d74: 84f80203  strb.w   r0, [r4, #0x302]
  0x08018d78: 42f60040  movw     r0, #0x2c00
  0x08018d7c: c4f20100  movt     r0, #0x4001 ; =0x40012C00 (TIM1->CR1)
  0x08018d80: 0021      movs     r1, #0
  0x08018d82: 02f0effc  bl       #0x801b764 ; tim_main_output_cmd
  0x08018d86: 04f13600  add.w    r0, r4, #0x36
  0x08018d8a: 08e0      b        #0x8018d9e
  0x08018d8c: 0021      movs     r1, #0
  0x08018d8e: a0f81011  strh.w   r1, [r0, #0x110]
  0x08018d92: 40f6ec10  movw     r0, #0x9ec
  0x08018d96: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_hw_state)
  0x08018d9a: 00f20230  addw     r0, r0, #0x302
  0x08018d9e: 0021      movs     r1, #0
  0x08018da0: 0170      strb     r1, [r0]
  0x08018da2: b0bd      pop      {r4, r5, r7, pc}

; ===========================================================================
; Function: foc_adc_channel_map_select @ 0x08018DFA (size=370 bytes, subsystem=foc_motor)
; Note:     Selects ADC channel map for motor variant 8 vs 0x17 [med]
; Callers:  main_state_machine_tick
; Callees:  adc_reconfig_poll_map8, adc_reconfig_poll_map17, gpio_config_table_init_a, gpio_config_table_init_b, hal_gpio_config_all, tim2_ch4_pwm_init
; Periphs:  ADC1->SR
foc_adc_channel_map_select:
  0x08018dfa: b0b5      push     {r4, r5, r7, lr}
  0x08018dfc: 40f6ec14  movw     r4, #0x9ec
  0x08018e00: c2f20004  movt     r4, #0x2000 ; =0x200009EC (g_hw_state)
  0x08018e04: b4f87803  ldrh.w   r0, [r4, #0x378]
  0x08018e08: 1728      cmp      r0, #0x17
  0x08018e0a: 5bd0      beq      #0x8018ec4
  0x08018e0c: 0828      cmp      r0, #8
  0x08018e0e: 40f0a980  bne.w    #0x8018f64
  0x08018e12: fdf727fd  bl       #0x8016864 ; gpio_config_table_init_a
  0x08018e16: 43f29450  movw     r0, #0x3594
  0x08018e1a: c2f20000  movt     r0, #0x2000 ; =0x20003594 (g_bss_20003594)
  0x08018e1e: 0221      movs     r1, #2
  0x08018e20: 8180      strh     r1, [r0, #4]
  0x08018e22: 00f05bfb  bl       #0x80194dc ; tim2_ch4_pwm_init
  0x08018e26: 4ff08040  mov.w    r0, #0x40000000
  0x08018e2a: c4f88802  str.w    r0, [r4, #0x288]
  0x08018e2e: 43f29060  movw     r0, #0x3690
  0x08018e32: 48f67d71  movw     r1, #0x8f7d
  0x08018e36: c2f20000  movt     r0, #0x2000 ; =0x20003690 (g_bss_20003690)
  0x08018e3a: c0f60101  movt     r1, #0x801 ; =0x08018F7D
  0x08018e3e: 0160      str      r1, [r0]
  0x08018e40: faf70afd  bl       #0x8013858 ; adc_reconfig_poll_map8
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
  0x08018eb4: c2f20000  movt     r0, #0x2000 ; =0x20004084 (g_param_store)
  0x08018eb8: 0021      movs     r1, #0
  0x08018eba: a0f89f15  strh.w   r1, [r0, #0x59f]
  0x08018ebe: a0f85515  strh.w   r1, [r0, #0x555]
  0x08018ec2: 4fe0      b        #0x8018f64
  0x08018ec4: fdf796fd  bl       #0x80169f4 ; gpio_config_table_init_b
  0x08018ec8: 43f29450  movw     r0, #0x3594
  0x08018ecc: c2f20000  movt     r0, #0x2000 ; =0x20003594 (g_bss_20003594)
  0x08018ed0: 0221      movs     r1, #2
  0x08018ed2: 8180      strh     r1, [r0, #4]
  0x08018ed4: 00f002fb  bl       #0x80194dc ; tim2_ch4_pwm_init
  0x08018ed8: 4ff08040  mov.w    r0, #0x40000000
  0x08018edc: c4f88802  str.w    r0, [r4, #0x288]
  0x08018ee0: 43f29060  movw     r0, #0x3690
  0x08018ee4: 48f68171  movw     r1, #0x8f81
  0x08018ee8: c2f20000  movt     r0, #0x2000 ; =0x20003690 (g_bss_20003690)
  0x08018eec: c0f60101  movt     r1, #0x801 ; =0x08018F81
  0x08018ef0: 0160      str      r1, [r0]
  0x08018ef2: faf757fd  bl       #0x80139a4 ; adc_reconfig_poll_map17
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
  0x08018f68: fff75fba  b.w      #0x801842a ; hal_gpio_config_all

; ===========================================================================
; Function: tim8_encoder_init @ 0x0801970C (size=146 bytes, subsystem=foc_motor)
; Note:     Initializes TIM8 encoder/Hall capture interface [med]
; Callers:  system_app_init
; Callees:  hal_gpio_config_apply, sub_080131c6, rcc_apb2enr_clock_cmd, tim_clear_it_pending_bit, sub_0801b752, rcc_reset_by_periph_base, sub_0801b9ac, tim_ic_init, sub_0801bb84, sub_0801be8a, tim_timebase_init, sub_0801bf34
; Periphs:  TIM8->CR1
tim8_encoder_init:
  0x0801970c: 70b5      push     {r4, r5, r6, lr}
  0x0801970e: 88b0      sub      sp, #0x20
  0x08019710: 4ff40050  mov.w    r0, #0x2000
  0x08019714: 0121      movs     r1, #1
  0x08019716: 01f0bff9  bl       #0x801aa98 ; rcc_apb2enr_clock_cmd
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
  0x0801973c: f9f7a0fc  bl       #0x8013080 ; hal_gpio_config_apply
  0x08019740: 2046      mov      r0, r4
  0x08019742: 02f01bf8  bl       #0x801b77c ; rcc_reset_by_periph_base
  0x08019746: 05ad      add      r5, sp, #0x14
  0x08019748: 2846      mov      r0, r5
  0x0801974a: 02f0f3fb  bl       #0x801bf34 ; sub_0801bf34
  0x0801974e: 40f6ff70  movw     r0, #0xfff
  0x08019752: 0690      str      r0, [sp, #0x18]
  0x08019754: 0026      movs     r6, #0
  0x08019756: 2046      mov      r0, r4
  0x08019758: 2946      mov      r1, r5
  0x0801975a: 0596      str      r6, [sp, #0x14]
  0x0801975c: 02f097fb  bl       #0x801be8e ; tim_timebase_init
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
  0x0801977c: 02f03ff9  bl       #0x801b9fe ; tim_ic_init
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
; Function: foc_isr_task_cadence_period @ 0x08019C04 (size=412 bytes, subsystem=foc_motor)
; Note:     Cadence edge timestamp ring-buffer and period measure [med]
; Callers:  TIM1_CC_IRQHandler
; Callees:  hal_gpio_level_test, 0x08019CEA, 0x08019D72, 0x08019D9C
foc_isr_task_cadence_period:
  0x08019c04: f0b5      push     {r4, r5, r6, r7, lr}
  0x08019c06: 81b0      sub      sp, #4
  0x08019c08: 43f29074  movw     r4, #0x3790
  0x08019c0c: c2f20004  movt     r4, #0x2000 ; =0x20003790 (g_bss_20003790)
  0x08019c10: 607b      ldrb     r0, [r4, #0xd]
  0x08019c12: 0728      cmp      r0, #7
  0x08019c14: c0f0c280  blo.w    #0x8019d9c
  0x08019c18: 40f6ec11  movw     r1, #0x9ec
  0x08019c1c: c2f20001  movt     r1, #0x2000 ; =0x200009EC (g_hw_state)
  0x08019c20: d1f8c001  ldr.w    r0, [r1, #0x1c0]
  0x08019c24: b1f8c411  ldrh.w   r1, [r1, #0x1c4]
  0x08019c28: f9f7bffa  bl       #0x80131aa ; hal_gpio_level_test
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
; Function: tim1_ccr3_write_svpwm @ 0x0801A838 (size=168 bytes, subsystem=foc_motor)
; Note:     Writes scaled SVPWM duty to TIM1 CCR1-3 + CCR4 [high]
; Callers:  foc_isr_task_tim1_enable_gate
; Callees:  0x0801A894, sub_0801be74, sub_0801be78, sub_0801be7c, sub_0801be80, 0x0801BE84
; Periphs:  TIM1->CR1
tim1_ccr3_write_svpwm:
  0x0801a838: b0b5      push     {r4, r5, r7, lr}
  0x0801a83a: 40f6ec10  movw     r0, #0x9ec
  0x0801a83e: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_hw_state)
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
; Function: tim_ti1_config @ 0x0801B578 (size=132 bytes, subsystem=foc_motor)
; Note:     Input capture config for CH1 (CCMR1/CCER) [high]
; Callers:  tim_ic_init, tim_pwm_input_config
; Periphs:  TIM1->CR1, TIM3+0x0, TIM4+0x0, TIM4+0x3FF, TIM5+0x0, TIM8->CR1
tim_ti1_config:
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
; Function: tim_ti2_config @ 0x0801B5FC (size=140 bytes, subsystem=foc_motor)
; Note:     Input capture config for CH2 (CCMR1/CCER) [high]
; Callers:  tim_ic_init, tim_pwm_input_config
; Periphs:  TIM1->CR1, TIM3+0x0, TIM4+0x0, TIM4+0x3FF, TIM5+0x0, TIM8->CR1
tim_ti2_config:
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
; Callees:  adc_sw_start_conv_cmd, foc_isr_task_angle_speed, foc_isr_task_svpwm_sector, foc_isr_task_overcurrent_fault, foc_isr_task_inv_park_duty, foc_isr_task_cadence_decode, foc_isr_task_current_sample, foc_isr_task_park_transform, foc_isr_task_oc_fault_monitor, foc_isr_task_cadence_period, tim_clear_it_pending_bit, tim_get_it_status ...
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
  0x0801b6aa: f8f721fa  bl       #0x8013af0 ; foc_isr_task_angle_speed
  0x0801b6ae: faf75dff  bl       #0x801656c ; foc_isr_task_current_sample
  0x0801b6b2: faf7e9ff  bl       #0x8016688 ; foc_isr_task_park_transform
  0x0801b6b6: f8f7b8ff  bl       #0x801462a ; foc_isr_task_overcurrent_fault
  0x0801b6ba: f8f7cffd  bl       #0x801425c ; foc_isr_task_svpwm_sector
  0x0801b6be: faf7fbfd  bl       #0x80162b8 ; foc_isr_task_inv_park_duty
  0x0801b6c2: fdf7e9fa  bl       #0x8018c98 ; foc_isr_task_oc_fault_monitor
  0x0801b6c6: 07f016fa  bl       #0x8022af6 ; foc_isr_task_cmd_scale_pack
  0x0801b6ca: 03f035fc  bl       #0x801ef38 ; foc_isr_task_mode_select
  0x0801b6ce: 07f0eef8  bl       #0x80228ae ; foc_isr_task_cmd_latch
  0x0801b6d2: 04f0ccf8  bl       #0x801f86e ; foc_isr_task_tim1_enable_gate
  0x0801b6d6: faf7f6fe  bl       #0x80164c6 ; foc_isr_task_cadence_decode
  0x0801b6da: fef793fa  bl       #0x8019c04 ; foc_isr_task_cadence_period
  0x0801b6de: 02f07dfe  bl       #0x801e3dc ; foc_isr_task_diag_logger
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
; Callers:  tim1_pwm_init, tim5_capture_tick, tim3_pwm_input_init, tim5_pwm_input_init, tim8_encoder_init, torque_sensor_hw_read, TIM1_CC_IRQHandler
tim_clear_it_pending_bit:
  0x0801b746: c943      mvns     r1, r1
  0x0801b748: 0182      strh     r1, [r0, #0x10]
  0x0801b74a: 7047      bx       lr

; ===========================================================================
; Function: tim_get_it_status @ 0x0801B9F4 (size=10 bytes, subsystem=foc_motor)
; Note:     Check TIMx->SR & TIMx->DIER interrupt status
; Callers:  tim5_capture_tick, torque_sensor_hw_read, TIM1_CC_IRQHandler
tim_get_it_status:
  0x0801b9f4: 008a      ldrh     r0, [r0, #0x10]
  0x0801b9f6: 0840      ands     r0, r1
  0x0801b9f8: 18bf      it       ne
  0x0801b9fa: 0120      movne    r0, #1
  0x0801b9fc: 7047      bx       lr

; ===========================================================================
; Function: tim_ic_init @ 0x0801B9FE (size=390 bytes, subsystem=foc_motor)
; Note:     Input capture init, channel 0/4/8/12 = CH1..CH4 [high]
; Callers:  tim8_encoder_init
; Callees:  tim_ti1_config, tim_ti2_config
; Periphs:  TIM1->CR1, TIM3+0x0, TIM4+0x0, TIM4+0x3FF, TIM5+0x0, TIM8->CR1
tim_ic_init:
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
  0x0801ba14: fff7b0fd  bl       #0x801b578 ; tim_ti1_config
  0x0801ba18: e988      ldrh     r1, [r5, #6]
  0x0801ba1a: 34f8180f  ldrh     r0, [r4, #0x18]!
  0x0801ba1e: 20f00c00  bic      r0, r0, #0xc
  0x0801ba22: 2080      strh     r0, [r4]
  0x0801ba24: 0ce0      b        #0x801ba40
  0x0801ba26: 6988      ldrh     r1, [r5, #2]
  0x0801ba28: aa88      ldrh     r2, [r5, #4]
  0x0801ba2a: 2b89      ldrh     r3, [r5, #8]
  0x0801ba2c: 2046      mov      r0, r4
  0x0801ba2e: fff7e5fd  bl       #0x801b5fc ; tim_ti2_config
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
; Function: tim_oc2_init @ 0x0801BC22 (size=122 bytes, subsystem=foc_motor)
; Note:     Output compare init CH2 (CCR2, CCMR1, CCER) [high]
; Callers:  tim1_pwm_init
; Periphs:  TIM1->CR1, TIM8->CR1
tim_oc2_init:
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
; Function: tim_oc3_init @ 0x0801BCAA (size=122 bytes, subsystem=foc_motor)
; Note:     Output compare init CH3 (CCR3, CCMR2, CCER) [high]
; Callers:  tim1_pwm_init
; Periphs:  TIM1->CR1, TIM8->CR1
tim_oc3_init:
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
; Function: tim_oc4_init @ 0x0801BD30 (size=94 bytes, subsystem=foc_motor)
; Note:     Output compare init CH4 (CCR4, CCMR2, CCER) [high]
; Callers:  tim1_pwm_init, tim2_ch4_pwm_init
; Periphs:  TIM1->CR1
tim_oc4_init:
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
; Function: tim_timebase_init @ 0x0801BE8E (size=166 bytes, subsystem=foc_motor)
; Note:     Timebase init: CR1, ARR, PSC, RCR, EGR [high]
; Callers:  tim1_pwm_init, tim2_ch4_pwm_init, tim3_pwm_input_init, tim5_pwm_input_init, tim8_encoder_init
; Periphs:  TIM1->CR1, TIM3+0x0, TIM4+0x0, TIM4+0x3FF, TIM5+0x0, TIM7+0x0, TIM8->CR1
tim_timebase_init:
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
; Function: foc_isr_task_diag_logger @ 0x0801E3DC (size=196 bytes, subsystem=foc_motor)
; Note:     Diagnostic ring-buffer logger, threshold triggers [low]
; Callers:  TIM1_CC_IRQHandler
; Callees:  foc_task_counter_step, foc_task_counter_step_b, 0x080118D0, foc_fault_flag_collect
foc_isr_task_diag_logger:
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
  0x0801e446: f3f7d1fa  bl       #0x80119ec ; foc_fault_flag_collect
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
  0x0801e482: f3f7b3fa  bl       #0x80119ec ; foc_fault_flag_collect
  0x0801e486: 2046      mov      r0, r4
  0x0801e488: bde81040  pop.w    {r4, lr}
  0x0801e48c: f3f772b9  b.w      #0x8011774 ; foc_task_counter_step_b
  0x0801e490: 40f2b610  movw     r0, #0x1b6
  0x0801e494: c2f20000  movt     r0, #0x2000 ; =0x200001B6 (g_data_200001b6)
  0x0801e498: bde81040  pop.w    {r4, lr}
  0x0801e49c: f3f741b9  b.w      #0x8011722 ; foc_task_counter_step

; ===========================================================================
; Function: foc_isr_task_mode_select @ 0x0801EF38 (size=378 bytes, subsystem=foc_motor)
; Note:     FOC control-mode selector -> g_foc_cmd [med]
; Callers:  TIM1_CC_IRQHandler
; Callees:  foc_sensor_fusion_step, foc_filter_init_all, foc_control_step_a, sub_08012c90, foc_control_step_c
foc_isr_task_mode_select:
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
  0x0801ef60: f3f700fa  bl       #0x8012364 ; foc_filter_init_all
  0x0801ef64: 42f69445  movw     r5, #0x2c94
  0x0801ef68: c2f20005  movt     r5, #0x2000 ; =0x20002C94 (g_bss_20002c94)
  0x0801ef6c: 2846      mov      r0, r5
  0x0801ef6e: f3f78ffe  bl       #0x8012c90 ; sub_08012c90
  0x0801ef72: 44f23400  movw     r0, #0x4034
  0x0801ef76: c2f20000  movt     r0, #0x2000 ; =0x20004034 (g_foc_cmd)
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
  0x0801ef9e: c2f20005  movt     r5, #0x2000 ; =0x20004034 (g_foc_cmd)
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
  0x0801efd2: f3f72dfa  bl       #0x8012430 ; foc_control_step_a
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
  0x0801effc: c2f20005  movt     r5, #0x2000 ; =0x20004034 (g_foc_cmd)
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
  0x0801f02e: f3f76ffe  bl       #0x8012d10 ; foc_control_step_c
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
  0x0801f060: f3f780f9  bl       #0x8012364 ; foc_filter_init_all
  0x0801f064: 42f69445  movw     r5, #0x2c94
  0x0801f068: c2f20005  movt     r5, #0x2000 ; =0x20002C94 (g_bss_20002c94)
  0x0801f06c: 2846      mov      r0, r5
  0x0801f06e: f3f70ffe  bl       #0x8012c90 ; sub_08012c90
  0x0801f072: 44f23407  movw     r7, #0x4034
  0x0801f076: c2f20007  movt     r7, #0x2000 ; =0x20004034 (g_foc_cmd)
  0x0801f07a: 7888      ldrh     r0, [r7, #2]
  0x0801f07c: 42f60836  movw     r6, #0x2b08
  0x0801f080: c2f20006  movt     r6, #0x2000 ; =0x20002B08 (g_bss_20002b08)
  0x0801f084: 3080      strh     r0, [r6]
  0x0801f086: 7868      ldr      r0, [r7, #4]
  0x0801f088: b989      ldrh     r1, [r7, #0xc]
  0x0801f08a: c6f80200  str.w    r0, [r6, #2]
  0x0801f08e: 3046      mov      r0, r6
  0x0801f090: f180      strh     r1, [r6, #6]
  0x0801f092: f3f735f9  bl       #0x8012300 ; foc_sensor_fusion_step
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
; Function: foc_isr_task_tim1_enable_gate @ 0x0801F86E (size=72 bytes, subsystem=foc_motor)
; Note:     Enables TIM1 PWM when armed, no faults; writes CCRs [high]
; Callers:  TIM1_CC_IRQHandler
; Callees:  tim1_ccr3_write_svpwm, tim_main_output_cmd
; Periphs:  TIM1->CR1
foc_isr_task_tim1_enable_gate:
  0x0801f86e: b0b5      push     {r4, r5, r7, lr}
  0x0801f870: 40f6ec15  movw     r5, #0x9ec
  0x0801f874: c2f20005  movt     r5, #0x2000 ; =0x200009EC (g_hw_state)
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
  0x0801f8a6: fbf75dff  bl       #0x801b764 ; tim_main_output_cmd
  0x0801f8aa: 85f83640  strb.w   r4, [r5, #0x36]
  0x0801f8ae: bde8b040  pop.w    {r4, r5, r7, lr}
  0x0801f8b2: faf7c1bf  b.w      #0x801a838 ; tim1_ccr3_write_svpwm

; ===========================================================================
; Function: adc_sub_0801fa5c @ 0x0801FA5C (size=260 bytes, subsystem=foc_motor)
; Note:     Calls ADC HAL helpers
; Callees:  __aeabi_memclr4, 0x0801F968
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
  0x0801fa98: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_hw_state)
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
  0x0801fb14: ebf701f8  bl       #0x800ab1a ; __aeabi_memclr4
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
; Function: foc_isr_task_cmd_latch @ 0x080228AE (size=120 bytes, subsystem=foc_motor)
; Note:     Latches g_foc_cmd to ISR context (channel-swap aware) [high]
; Callers:  TIM1_CC_IRQHandler
foc_isr_task_cmd_latch:
  0x080228ae: 10b5      push     {r4, lr}
  0x080228b0: 44f23401  movw     r1, #0x4034
  0x080228b4: 44f28400  movw     r0, #0x4084
  0x080228b8: c2f20001  movt     r1, #0x2000 ; =0x20004034 (g_foc_cmd)
  0x080228bc: c2f20000  movt     r0, #0x2000 ; =0x20004084 (g_param_store)
  0x080228c0: b1f834e0  ldrh.w   lr, [r1, #0x34]
  0x080228c4: b0f8d1c4  ldrh.w   ip, [r0, #0x4d1]
  0x080228c8: 7346      mov      r3, lr
  0x080228ca: 0a8e      ldrh     r2, [r1, #0x30]
  0x080228cc: bcf1010f  cmp.w    ip, #1
  0x080228d0: 08bf      it       eq
  0x080228d2: 1346      moveq    r3, r2
  0x080228d4: 40f6ec10  movw     r0, #0x9ec
  0x080228d8: 4c8e      ldrh     r4, [r1, #0x32]
  0x080228da: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_hw_state)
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
; Function: foc_isr_task_cmd_scale_pack @ 0x08022AF6 (size=184 bytes, subsystem=foc_motor)
; Note:     Scales Park voltages /10000, packs final g_foc_cmd [high]
; Callers:  TIM1_CC_IRQHandler
foc_isr_task_cmd_scale_pack:
  0x08022af6: f0b5      push     {r4, r5, r6, r7, lr}
  0x08022af8: 40f6ec10  movw     r0, #0x9ec
  0x08022afc: c2f20000  movt     r0, #0x2000 ; =0x200009EC (g_hw_state)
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
  0x08022b28: c2f20001  movt     r1, #0x2000 ; =0x20004084 (g_param_store)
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
  0x08022b68: c2f20005  movt     r5, #0x2000 ; =0x20004034 (g_foc_cmd)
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
