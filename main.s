	.arch armv8-a
	.file	"main.cc"
	.text
	.align	2
	.p2align 4,,11
	.global	_Z15generate_matrixPfS_i
	.type	_Z15generate_matrixPfS_i, %function
_Z15generate_matrixPfS_i:
.LFB6377:
	.cfi_startproc
	cmp	w2, 0
	ble	.L10
	stp	x29, x30, [sp, -128]!
	.cfi_def_cfa_offset 128
	.cfi_offset 29, -128
	.cfi_offset 30, -120
	mov	x29, sp
	stp	x27, x28, [sp, 80]
	.cfi_offset 27, -48
	.cfi_offset 28, -40
	sxtw	x27, w2
	stp	x25, x26, [sp, 64]
	.cfi_offset 25, -64
	.cfi_offset 26, -56
	add	x26, x27, 1
	mov	x25, x1
	stp	x19, x20, [sp, 16]
	.cfi_offset 19, -112
	.cfi_offset 20, -104
	mov	w19, w2
	mov	w20, 0
	stp	x21, x22, [sp, 32]
	.cfi_offset 21, -96
	.cfi_offset 22, -88
	mov	w22, 34079
	movk	w22, 0x51eb, lsl 16
	stp	x23, x24, [sp, 48]
	.cfi_offset 23, -80
	.cfi_offset 24, -72
	mov	x23, x0
	mov	x24, x0
	mov	x0, 4636737291354636288
	mov	w21, 100
	stp	d8, d9, [sp, 96]
	.cfi_offset 72, -32
	.cfi_offset 73, -24
	fmov	d9, x0
	lsl	x0, x26, 2
	mov	x26, 0
	str	x0, [sp, 120]
	.p2align 3,,7
.L8:
	movi	v8.2s, #0
	mov	w28, 0
	.p2align 3,,7
.L6:
	cmp	w28, w26
	beq	.L3
	bl	rand
	smull	x1, w0, w22
	add	w3, w28, w20
	add	w28, w28, 1
	asr	x1, x1, 37
	sub	w1, w1, w0, asr 31
	msub	w0, w1, w21, w0
	scvtf	d0, w0
	fdiv	d0, d0, d9
	fcvt	s0, d0
	fabs	s1, s0
	str	s0, [x23, w3, sxtw 2]
	fadd	s8, s8, s1
	cmp	w28, w19
	bne	.L6
.L4:
	fmov	s0, 1.0e+0
	add	w20, w20, w19
	fadd	s8, s8, s0
	str	s8, [x24]
	bl	rand
	ldr	x1, [sp, 120]
	add	x24, x24, x1
	smull	x1, w0, w22
	asr	x1, x1, 37
	sub	w1, w1, w0, asr 31
	msub	w0, w1, w21, w0
	scvtf	s0, w0
	str	s0, [x25, x26, lsl 2]
	add	x26, x26, 1
	cmp	x26, x27
	bne	.L8
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	ldp	d8, d9, [sp, 96]
	ldp	x29, x30, [sp], 128
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 27
	.cfi_restore 28
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 72
	.cfi_restore 73
	.cfi_def_cfa_offset 0
	ret
	.p2align 2,,3
.L3:
	.cfi_restore_state
	add	w28, w28, 1
	cmp	w19, w28
	bne	.L6
	b	.L4
.L10:
	.cfi_def_cfa_offset 0
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 23
	.cfi_restore 24
	.cfi_restore 25
	.cfi_restore 26
	.cfi_restore 27
	.cfi_restore 28
	.cfi_restore 29
	.cfi_restore 30
	.cfi_restore 72
	.cfi_restore 73
	ret
	.cfi_endproc
.LFE6377:
	.size	_Z15generate_matrixPfS_i, .-_Z15generate_matrixPfS_i
	.align	2
	.p2align 4,,11
	.global	_Z20gauss_only_elim_simdPfS_S_i
	.type	_Z20gauss_only_elim_simdPfS_S_i, %function
_Z20gauss_only_elim_simdPfS_S_i:
.LFB6378:
	.cfi_startproc
	stp	x29, x30, [sp, -144]!
	.cfi_def_cfa_offset 144
	.cfi_offset 29, -144
	.cfi_offset 30, -136
	mov	x6, x0
	sub	w0, w3, #1
	mov	x29, sp
	str	w0, [sp, 132]
	mov	x9, x1
	mov	x10, x2
	cmp	w3, 0
	ble	.L15
	stp	x27, x28, [sp, 80]
	.cfi_offset 28, -56
	.cfi_offset 27, -64
	mov	x28, 1
	ldr	s1, [x6]
	cmp	w3, 1
	beq	.L16
	sxtw	x28, w3
	stp	x19, x20, [sp, 16]
	.cfi_offset 20, -120
	.cfi_offset 19, -128
	mov	x20, 1
	add	x0, x28, x20
	sub	w27, w3, #5
	stp	x21, x22, [sp, 32]
	.cfi_offset 22, -104
	.cfi_offset 21, -112
	mov	w16, 4
	lsl	x0, x0, 2
	sub	x19, x0, #4
	stp	x23, x24, [sp, 48]
	.cfi_offset 24, -88
	.cfi_offset 23, -96
	neg	x21, x28, lsl 2
	stp	x25, x26, [sp, 64]
	.cfi_offset 26, -72
	.cfi_offset 25, -80
	mov	w22, w20
	add	x25, x6, 4
	stp	xzr, x28, [sp, 104]
	mov	w12, 0
	mov	x13, 0
	str	x0, [sp, 120]
	mov	w0, 5
	str	w0, [sp, 128]
	fmov	s4, 1.0e+0
	str	x2, [sp, 136]
	subs	w2, w3, w20
	csinc	w2, w2, wzr, gt
	cmn	w27, #3
	ccmp	w3, w20, 4, cc
	ble	.L33
	.p2align 3,,7
.L41:
	lsr	w1, w2, 2
	mov	x0, x25
	dup	v2.4s, v1.s[0]
	add	x1, x25, x1, uxtw 4
	.p2align 3,,7
.L19:
	ldr	q0, [x0]
	fdiv	v0.4s, v0.4s, v2.4s
	str	q0, [x0], 16
	cmp	x0, x1
	bne	.L19
	and	w1, w2, -4
	add	w0, w1, w22
	cmp	w1, w2
	beq	.L20
.L18:
	add	w2, w0, w12
	add	w1, w0, 1
	sxtw	x2, w2
	ldr	s0, [x6, x2, lsl 2]
	fdiv	s0, s0, s1
	str	s0, [x6, x2, lsl 2]
	cmp	w3, w1
	ble	.L20
	add	w1, w1, w12
	add	w0, w0, 2
	sxtw	x1, w1
	ldr	s0, [x6, x1, lsl 2]
	fdiv	s0, s0, s1
	str	s0, [x6, x1, lsl 2]
	cmp	w0, w3
	bge	.L20
	add	w0, w0, w12
	sxtw	x0, w0
	ldr	s0, [x6, x0, lsl 2]
	fdiv	s0, s0, s1
	str	s0, [x6, x0, lsl 2]
.L20:
	str	s4, [x25, -4]
	and	w14, w27, -4
	ldr	s0, [x9, x13, lsl 2]
	cmp	w3, w16
	ldr	w0, [sp, 128]
	add	w30, w12, w3
	mov	w8, w30
	add	x7, x19, x25
	fdiv	s1, s0, s1
	add	w14, w14, w0
	ldp	x0, x1, [sp, 104]
	csel	w17, w14, w22, gt
	add	w15, w17, 1
	add	w18, w17, 2
	add	w23, w17, 3
	add	w24, w18, w12
	add	w26, w23, w12
	add	w11, w17, w12
	mov	x5, x20
	sub	x10, x13, x20
	sub	x4, x0, x1
	add	w0, w15, w12
	add	x24, x6, x24, sxtw 2
	add	x26, x6, x26, sxtw 2
	add	x11, x6, x11, sxtw 2
	add	x12, x6, x0, sxtw 2
	lsl	x4, x4, 2
	str	s1, [x9, x13, lsl 2]
	.p2align 3,,7
.L24:
	ldr	s3, [x7, x10, lsl 2]
	dup	v2.4s, v3.s[0]
	cmp	w3, w16
	ble	.L21
	mov	x0, x7
	mov	w2, w22
	.p2align 3,,7
.L22:
	ldr	q1, [x0, x4]
	add	w1, w2, 7
	ldr	q0, [x0]
	add	w2, w2, 4
	fmls	v0.4s, v2.4s, v1.4s
	str	q0, [x0], 16
	cmp	w3, w1
	bgt	.L22
	cmp	w3, w14
	ble	.L26
.L21:
	add	w0, w8, w17
	ldr	s1, [x11]
	sxtw	x0, w0
	ldr	s0, [x6, x0, lsl 2]
	fmsub	s0, s1, s3, s0
	str	s0, [x6, x0, lsl 2]
	cmp	w3, w15
	ble	.L26
	add	w0, w8, w15
	ldr	s1, [x12]
	sxtw	x0, w0
	ldr	s0, [x6, x0, lsl 2]
	fmsub	s0, s3, s1, s0
	str	s0, [x6, x0, lsl 2]
	cmp	w3, w18
	ble	.L26
	add	w0, w8, w18
	ldr	s1, [x24]
	sxtw	x0, w0
	ldr	s0, [x6, x0, lsl 2]
	fmsub	s0, s3, s1, s0
	str	s0, [x6, x0, lsl 2]
	cmp	w3, w23
	ble	.L26
	add	w0, w8, w23
	ldr	s1, [x26]
	sxtw	x0, w0
	ldr	s0, [x6, x0, lsl 2]
	fmsub	s0, s1, s3, s0
	str	s0, [x6, x0, lsl 2]
.L26:
	str	wzr, [x7, x10, lsl 2]
	add	w8, w8, w3
	add	x7, x7, x19
	add	x4, x4, x21
	ldr	s1, [x9, x13, lsl 2]
	ldr	s0, [x9, x5, lsl 2]
	fmsub	s0, s1, s3, s0
	str	s0, [x9, x5, lsl 2]
	add	x5, x5, 1
	cmp	w3, w5
	bgt	.L24
	ldr	w0, [sp, 128]
	add	x20, x20, 1
	add	x13, x13, 1
	sub	w27, w27, #1
	add	w0, w0, 1
	str	w0, [sp, 128]
	ldr	x0, [sp, 104]
	add	w16, w16, 1
	ldr	s1, [x25, x28, lsl 2]
	add	x0, x0, x28
	str	x0, [sp, 104]
	ldr	x0, [sp, 112]
	add	x0, x0, x28
	str	x0, [sp, 112]
	ldr	x0, [sp, 120]
	add	x25, x25, x0
	cmp	w3, w20
	ble	.L39
	subs	w2, w3, w20
	mov	w12, w30
	csinc	w2, w2, wzr, gt
	cmn	w27, #3
	ccmp	w3, w20, 4, cc
	mov	w22, w20
	bgt	.L41
.L33:
	mov	w0, w20
	b	.L18
.L39:
	ldp	x19, x20, [sp, 16]
	.cfi_restore 20
	.cfi_restore 19
	ldp	x21, x22, [sp, 32]
	.cfi_restore 22
	.cfi_restore 21
	ldp	x23, x24, [sp, 48]
	.cfi_restore 24
	.cfi_restore 23
	ldp	x25, x26, [sp, 64]
	.cfi_restore 26
	.cfi_restore 25
	ldr	x10, [sp, 136]
.L16:
	fmov	s0, 1.0e+0
	ldr	w1, [sp, 132]
	uxtw	x0, w1
	sxtw	x1, w1
	madd	x0, x28, x0, x0
	ldp	x27, x28, [sp, 80]
	.cfi_restore 28
	.cfi_restore 27
	str	s0, [x6, x0, lsl 2]
	ldr	s0, [x9, x1, lsl 2]
	fdiv	s0, s0, s1
	str	s0, [x9, x1, lsl 2]
.L27:
	ldr	w0, [sp, 132]
	mov	w4, w3
	mul	w5, w0, w3
	.p2align 3,,7
.L30:
	ldr	s0, [x9, x1, lsl 2]
	sxtw	x0, w4
	add	x2, x6, x5, sxtw 2
	str	s0, [x10, x1, lsl 2]
	cmp	w3, w4
	ble	.L31
	.p2align 3,,7
.L32:
	ldr	s2, [x2, x0, lsl 2]
	ldr	s1, [x10, x0, lsl 2]
	add	x0, x0, 1
	fmsub	s0, s2, s1, s0
	str	s0, [x10, x1, lsl 2]
	cmp	w3, w0
	bgt	.L32
.L31:
	sub	x1, x1, #1
	sub	w4, w4, #1
	sub	w5, w5, w3
	tbz	w1, #31, .L30
.L14:
	ldp	x29, x30, [sp], 144
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_def_cfa_offset 0
	ret
.L15:
	.cfi_restore_state
	sub	w0, w3, #1
	tbnz	w0, #31, .L14
	ldrsw	x1, [sp, 132]
	b	.L27
	.cfi_endproc
.LFE6378:
	.size	_Z20gauss_only_elim_simdPfS_S_i, .-_Z20gauss_only_elim_simdPfS_S_i
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align	3
.LC0:
	.string	"only elim simd time: "
	.align	3
.LC1:
	.string	" us"
	.section	.text.startup,"ax",@progbits
	.align	2
	.p2align 4,,11
	.global	main
	.type	main, %function
main:
.LFB6379:
	.cfi_startproc
	stp	x29, x30, [sp, -64]!
	.cfi_def_cfa_offset 64
	.cfi_offset 29, -64
	.cfi_offset 30, -56
	mov	x1, 4194304
	mov	x0, 16
	mov	x29, sp
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	str	x23, [sp, 48]
	str	d8, [sp, 56]
	.cfi_offset 19, -48
	.cfi_offset 20, -40
	.cfi_offset 21, -32
	.cfi_offset 22, -24
	.cfi_offset 23, -16
	.cfi_offset 72, -8
	bl	aligned_alloc
	mov	x1, 4096
	mov	x20, x0
	mov	x0, 16
	bl	aligned_alloc
	mov	x1, 4096
	mov	x19, x0
	mov	x0, 16
	bl	aligned_alloc
	mov	x1, x19
	mov	x22, x0
	mov	x0, x20
	mov	w2, 1024
	bl	_Z15generate_matrixPfS_i
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	mov	x21, x0
	mov	x2, x22
	mov	x1, x19
	mov	x0, x20
	mov	w3, 1024
	bl	_Z20gauss_only_elim_simdPfS_S_i
	bl	_ZNSt6chrono3_V212system_clock3nowEv
	sub	x3, x0, x21
	mov	x0, 70368744177664
	adrp	x21, _ZSt4cout
	scvtf	d8, x3
	movk	x0, 0x408f, lsl 48
	fmov	d0, x0
	add	x21, x21, :lo12:_ZSt4cout
	mov	x2, 21
	mov	x0, x21
	adrp	x1, .LC0
	add	x1, x1, :lo12:.LC0
	fdiv	d8, d8, d0
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	fmov	d0, d8
	mov	x0, x21
	bl	_ZNSo9_M_insertIdEERSoT_
	mov	x21, x0
	adrp	x1, .LC1
	mov	x2, 3
	add	x1, x1, :lo12:.LC1
	bl	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_l
	ldr	x0, [x21]
	ldr	x0, [x0, -24]
	add	x0, x21, x0
	ldr	x23, [x0, 240]
	cbz	x23, .L47
	ldrb	w0, [x23, 56]
	cbz	w0, .L44
	ldrb	w1, [x23, 67]
.L45:
	mov	x0, x21
	bl	_ZNSo3putEc
	bl	_ZNSo5flushEv
	mov	x0, x20
	bl	free
	mov	x0, x19
	bl	free
	mov	x0, x22
	bl	free
	mov	w0, 0
	ldr	d8, [sp, 56]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldr	x23, [sp, 48]
	ldp	x29, x30, [sp], 64
	.cfi_remember_state
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 23
	.cfi_restore 21
	.cfi_restore 22
	.cfi_restore 19
	.cfi_restore 20
	.cfi_restore 72
	.cfi_def_cfa_offset 0
	ret
.L44:
	.cfi_restore_state
	mov	x0, x23
	bl	_ZNKSt5ctypeIcE13_M_widen_initEv
	ldr	x2, [x23]
	mov	w1, 10
	mov	x0, x23
	ldr	x2, [x2, 48]
	blr	x2
	and	w1, w0, 255
	b	.L45
.L47:
	bl	_ZSt16__throw_bad_castv
	.cfi_endproc
.LFE6379:
	.size	main, .-main
	.align	2
	.p2align 4,,11
	.type	_GLOBAL__sub_I__Z15generate_matrixPfS_i, %function
_GLOBAL__sub_I__Z15generate_matrixPfS_i:
.LFB6914:
	.cfi_startproc
	stp	x29, x30, [sp, -32]!
	.cfi_def_cfa_offset 32
	.cfi_offset 29, -32
	.cfi_offset 30, -24
	mov	x29, sp
	str	x19, [sp, 16]
	.cfi_offset 19, -16
	adrp	x19, .LANCHOR0
	add	x19, x19, :lo12:.LANCHOR0
	mov	x0, x19
	bl	_ZNSt8ios_base4InitC1Ev
	mov	x1, x19
	adrp	x2, __dso_handle
	ldr	x19, [sp, 16]
	add	x2, x2, :lo12:__dso_handle
	ldp	x29, x30, [sp], 32
	.cfi_restore 30
	.cfi_restore 29
	.cfi_restore 19
	.cfi_def_cfa_offset 0
	adrp	x0, _ZNSt8ios_base4InitD1Ev
	add	x0, x0, :lo12:_ZNSt8ios_base4InitD1Ev
	b	__cxa_atexit
	.cfi_endproc
.LFE6914:
	.size	_GLOBAL__sub_I__Z15generate_matrixPfS_i, .-_GLOBAL__sub_I__Z15generate_matrixPfS_i
	.section	.init_array,"aw"
	.align	3
	.xword	_GLOBAL__sub_I__Z15generate_matrixPfS_i
	.bss
	.align	3
	.set	.LANCHOR0,. + 0
	.type	_ZStL8__ioinit, %object
	.size	_ZStL8__ioinit, 1
_ZStL8__ioinit:
	.zero	1
	.hidden	__dso_handle
	.ident	"GCC: (GNU) 10.3.1"
	.section	.note.GNU-stack,"",@progbits
