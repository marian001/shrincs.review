	.file	"probe_eg.c"
	.section	.text
	.global	__muldi3
	.align 4
	.type	p521_fe_mul_inner, @function
p521_fe_mul_inner:
	l.addi	r1, r1, -144
	l.sw	120(r1), r24
	l.sw	124(r1), r26
	l.movhi	r24, hi(536805376)
	l.movhi	r26, hi(33488896)
	l.sw	100(r1), r14
	l.sw	104(r1), r16
	l.sw	108(r1), r18
	l.sw	116(r1), r22
	l.sw	128(r1), r28
	l.sw	136(r1), r2
	l.sw	112(r1), r20
	l.sw	132(r1), r30
	l.sw	140(r1), r9
	l.sw	4(r1), r3
	l.sw	0(r1), r4
	l.or	r14, r5, r5
	l.addi	r22, r1, 16
	l.movhi	r2, hi(0)
	l.movhi	r18, hi(0)
	l.movhi	r16, hi(0)
	l.ori	r28, r0, 21
	l.ori	r24, r24, 65520
	l.ori	r26, r26, 65535
.L2:
	l.ori	r17, r0, 2
	l.sll	r30, r2, r17
	l.add	r30, r30, r14
	l.lwz	r20, 0(r1)
.L3:
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 0(r30)
	l.jal	__muldi3
	l.lwz	r4, 0(r20)
	l.add	r19, r16, r12
	l.sfltu	r19, r16
	l.bf	.L13
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L13:
	l.add	r11, r18, r11
	l.sfne	r14, r30
	l.add	r18, r25, r11
	l.or	r16, r19, r19
	l.addi	r20, r20, 4
	l.bf	.L3
	l.addi	r30, r30, -4
	l.addi	r2, r2, 1
	l.addi	r25, r14, 80
	l.or	r20, r2, r2
	l.movhi	r30, hi(0)
	l.movhi	r16, hi(0)
.L4:
	l.sfne	r20, r28
	l.bf	.L5
	l.ori	r17, r0, 2
	l.ori	r25, r0, 4
	l.sll	r23, r16, r25
	l.and	r23, r23, r24
	l.add	r12, r23, r19
	l.sfltu	r12, r23
	l.bf	.L11
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L11:
	l.sfeq	r2, r28
	l.bf	.L6
	l.add	r19, r19, r18
	l.ori	r21, r0, 25
	l.and	r17, r12, r26
	l.ori	r23, r0, 7
	l.sw	0(r22), r17
	l.srl	r16, r16, r21
	l.sll	r17, r30, r23
	l.or	r16, r17, r16
	l.srl	r30, r30, r21
	l.ori	r17, r0, 28
	l.srl	r17, r16, r17
	l.sll	r23, r19, r23
	l.sll	r30, r30, r25
	l.srl	r12, r12, r21
	l.or	r30, r17, r30
	l.or	r12, r23, r12
	l.sll	r17, r16, r25
	l.add	r16, r17, r12
	l.sfltu	r16, r17
	l.srl	r19, r19, r21
	l.bf	.L10
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L10:
	l.add	r30, r30, r19
	l.add	r18, r17, r30
	l.j	.L2
	l.add	r22, r22, r25
.L5:
	l.sll	r27, r20, r17
	l.movhi	r5, hi(0)
	l.lwz	r17, 0(r1)
	l.movhi	r3, hi(0)
	l.add	r27, r17, r27
	l.lwz	r4, 0(r27)
	l.sw	12(r1), r19
	l.sw	8(r1), r25
	l.jal	__muldi3
	l.lwz	r6, 0(r25)
	l.add	r12, r16, r12
	l.sfltu	r12, r16
	l.bf	.L12
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L12:
	l.add	r11, r30, r11
	l.lwz	r25, 8(r1)
	l.add	r30, r27, r11
	l.or	r16, r12, r12
	l.addi	r20, r20, 1
	l.addi	r25, r25, -4
	l.j	.L4
	l.lwz	r19, 12(r1)
.L6:
	l.movhi	r17, hi(2031616)
	l.ori	r17, r17, 65535
	l.and	r17, r12, r17
	l.ori	r21, r0, 21
	l.sw	96(r1), r17
	l.ori	r17, r0, 11
	l.sll	r17, r19, r17
	l.srl	r12, r12, r21
	l.or	r12, r17, r12
	l.lwz	r17, 16(r1)
	l.add	r12, r17, r12
	l.sfltu	r12, r17
	l.srl	r19, r19, r21
	l.bf	.L9
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L9:
	l.add	r17, r17, r19
	l.movhi	r19, hi(33488896)
	l.ori	r19, r19, 65535
	l.and	r19, r12, r19
	l.sw	16(r1), r19
	l.ori	r19, r0, 7
	l.sll	r17, r17, r19
	l.ori	r19, r0, 25
	l.srl	r12, r12, r19
	l.or	r12, r17, r12
	l.addi	r4, r1, 16
	l.lwz	r17, 20(r1)
	l.ori	r5, r0, 84
	l.add	r17, r17, r12
	l.sw	20(r1), r17
	l.jal	memcpy
	l.lwz	r3, 4(r1)
	l.lwz	r9, 140(r1)
	l.lwz	r14, 100(r1)
	l.lwz	r16, 104(r1)
	l.lwz	r18, 108(r1)
	l.lwz	r20, 112(r1)
	l.lwz	r22, 116(r1)
	l.lwz	r24, 120(r1)
	l.lwz	r26, 124(r1)
	l.lwz	r28, 128(r1)
	l.lwz	r30, 132(r1)
	l.lwz	r2, 136(r1)
	l.jr	r9
	l.addi	r1, r1, 144
	.size	p521_fe_mul_inner, .-p521_fe_mul_inner
	.align 4
	.type	p521_fe_sqr_inner, @function
p521_fe_sqr_inner:
	l.movhi	r19, hi(536805376)
	l.addi	r1, r1, -148
	l.ori	r17, r19, 65520
	l.movhi	r19, hi(33488896)
	l.sw	4(r1), r17
	l.ori	r17, r19, 65535
	l.sw	104(r1), r14
	l.sw	108(r1), r16
	l.sw	116(r1), r20
	l.sw	120(r1), r22
	l.sw	128(r1), r26
	l.sw	136(r1), r30
	l.sw	112(r1), r18
	l.sw	124(r1), r24
	l.sw	132(r1), r28
	l.sw	140(r1), r2
	l.sw	144(r1), r9
	l.sw	0(r1), r3
	l.or	r20, r4, r4
	l.movhi	r26, hi(0)
	l.movhi	r22, hi(0)
	l.movhi	r30, hi(0)
	l.movhi	r16, hi(0)
	l.ori	r14, r0, 21
	l.sw	8(r1), r17
.L25:
	l.ori	r17, r0, 1
	l.addi	r28, r22, 21
	l.sra	r27, r22, r17
	l.add	r24, r22, r17
	l.sra	r18, r28, r17
	l.add	r25, r20, r26
	l.movhi	r2, hi(0)
.L16:
	l.ori	r17, r0, 2
	l.sfne	r2, r27
	l.bf	.L17
	l.sll	r19, r2, r17
	l.andi	r22, r22, 1
	l.movhi	r17, hi(0)
	l.add	r19, r20, r19
	l.sfne	r22, r17
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.bf	.L18
	l.lwz	r6, 0(r19)
	l.jal	__muldi3
	l.or	r4, r6, r6
	l.add	r16, r12, r16
	l.sfltu	r16, r12
	l.bf	.L36
	l.ori	r22, r0, 1
	l.movhi	r22, hi(0)
.L36:
	l.add	r11, r11, r30
	l.add	r22, r22, r11
.L19:
	l.addi	r27, r20, 80
	l.or	r25, r24, r24
	l.movhi	r30, hi(0)
	l.movhi	r2, hi(0)
.L20:
	l.sflts	r25, r18
	l.bf	.L21
	l.ori	r17, r0, 2
	l.sfeq	r24, r14
	l.bf	.L22
	l.andi	r28, r28, 1
	l.movhi	r17, hi(0)
	l.sfne	r28, r17
	l.bf	.L23
	l.ori	r17, r0, 2
	l.sll	r18, r18, r17
	l.add	r18, r20, r18
	l.lwz	r6, 0(r18)
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.or	r4, r6, r6
	l.add	r12, r2, r12
	l.sfltu	r12, r2
	l.bf	.L31
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L31:
	l.add	r11, r30, r11
	l.add	r30, r17, r11
	l.or	r2, r12, r12
.L22:
	l.ori	r27, r0, 4
	l.sll	r21, r2, r27
	l.lwz	r17, 4(r1)
	l.and	r21, r21, r17
	l.add	r16, r21, r16
	l.sfltu	r16, r21
	l.bf	.L28
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L28:
	l.sfeq	r24, r14
	l.bf	.L24
	l.add	r21, r21, r22
	l.addi	r17, r26, 20
	l.add	r23, r17, r1
	l.lwz	r17, 8(r1)
	l.and	r25, r16, r17
	l.sw	0(r23), r25
	l.ori	r29, r0, 7
	l.ori	r25, r0, 25
	l.sll	r23, r30, r29
	l.srl	r17, r2, r25
	l.or	r17, r23, r17
	l.srl	r19, r30, r25
	l.ori	r23, r0, 28
	l.srl	r23, r17, r23
	l.sll	r19, r19, r27
	l.or	r19, r23, r19
	l.srl	r16, r16, r25
	l.sll	r23, r21, r29
	l.sll	r17, r17, r27
	l.or	r16, r23, r16
	l.add	r16, r17, r16
	l.sfltu	r16, r17
	l.srl	r21, r21, r25
	l.bf	.L27
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L27:
	l.add	r19, r19, r21
	l.add	r30, r17, r19
	l.add	r26, r26, r27
	l.j	.L25
	l.or	r22, r24, r24
.L17:
	l.add	r19, r20, r19
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r4, 0(r19)
	l.sw	16(r1), r27
	l.sw	12(r1), r25
	l.jal	__muldi3
	l.lwz	r6, 0(r25)
	l.add	r19, r12, r12
	l.sfltu	r19, r12
	l.bf	.L37
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L37:
	l.ori	r17, r0, 1
	l.add	r19, r16, r19
	l.sll	r11, r11, r17
	l.sfltu	r19, r16
	l.add	r21, r21, r11
	l.bf	.L38
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L38:
	l.add	r21, r30, r21
	l.lwz	r25, 12(r1)
	l.add	r30, r29, r21
	l.or	r16, r19, r19
	l.add	r2, r2, r17
	l.addi	r25, r25, -4
	l.j	.L16
	l.lwz	r27, 16(r1)
.L18:
	l.jal	__muldi3
	l.lwz	r4, 4(r19)
	l.add	r21, r12, r12
	l.sfltu	r21, r12
	l.bf	.L34
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L34:
	l.ori	r17, r0, 1
	l.add	r16, r21, r16
	l.sll	r11, r11, r17
	l.sfltu	r16, r21
	l.add	r19, r19, r11
	l.bf	.L35
	l.ori	r22, r0, 1
	l.movhi	r22, hi(0)
.L35:
	l.add	r19, r19, r30
	l.j	.L19
	l.add	r22, r22, r19
.L21:
	l.sll	r21, r25, r17
	l.add	r21, r20, r21
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r4, 0(r21)
	l.sw	16(r1), r25
	l.sw	12(r1), r27
	l.jal	__muldi3
	l.lwz	r6, 0(r27)
	l.add	r21, r12, r12
	l.sfltu	r21, r12
	l.bf	.L32
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L32:
	l.ori	r17, r0, 1
	l.add	r21, r2, r21
	l.sll	r11, r11, r17
	l.sfltu	r21, r2
	l.bf	.L33
	l.add	r23, r23, r11
	l.movhi	r17, hi(0)
.L33:
	l.add	r23, r30, r23
	l.lwz	r25, 16(r1)
	l.lwz	r27, 12(r1)
	l.add	r30, r17, r23
	l.or	r2, r21, r21
	l.addi	r25, r25, 1
	l.j	.L20
	l.addi	r27, r27, -4
.L23:
	l.ori	r17, r0, 20
	l.sfeq	r18, r17
	l.bf	.L22
	l.ori	r17, r0, 2
	l.sll	r18, r18, r17
	l.add	r18, r20, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 0(r18)
	l.jal	__muldi3
	l.lwz	r4, 4(r18)
	l.add	r21, r12, r12
	l.sfltu	r21, r12
	l.bf	.L29
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L29:
	l.ori	r17, r0, 1
	l.add	r21, r2, r21
	l.sll	r11, r11, r17
	l.sfltu	r21, r2
	l.bf	.L30
	l.add	r23, r23, r11
	l.movhi	r17, hi(0)
.L30:
	l.add	r23, r30, r23
	l.add	r30, r17, r23
	l.j	.L22
	l.or	r2, r21, r21
.L24:
	l.movhi	r17, hi(2031616)
	l.ori	r17, r17, 65535
	l.and	r17, r16, r17
	l.ori	r19, r0, 21
	l.sw	100(r1), r17
	l.ori	r17, r0, 11
	l.sll	r17, r21, r17
	l.srl	r16, r16, r19
	l.or	r16, r17, r16
	l.lwz	r17, 20(r1)
	l.add	r16, r17, r16
	l.sfltu	r16, r17
	l.srl	r21, r21, r19
	l.bf	.L26
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L26:
	l.movhi	r19, hi(33488896)
	l.ori	r19, r19, 65535
	l.and	r19, r16, r19
	l.sw	20(r1), r19
	l.add	r17, r17, r21
	l.ori	r19, r0, 7
	l.sll	r17, r17, r19
	l.ori	r19, r0, 25
	l.srl	r16, r16, r19
	l.or	r16, r17, r16
	l.addi	r4, r1, 20
	l.lwz	r17, 24(r1)
	l.ori	r5, r0, 84
	l.add	r17, r17, r16
	l.sw	24(r1), r17
	l.jal	memcpy
	l.lwz	r3, 0(r1)
	l.lwz	r9, 144(r1)
	l.lwz	r14, 104(r1)
	l.lwz	r16, 108(r1)
	l.lwz	r18, 112(r1)
	l.lwz	r20, 116(r1)
	l.lwz	r22, 120(r1)
	l.lwz	r24, 124(r1)
	l.lwz	r26, 128(r1)
	l.lwz	r28, 132(r1)
	l.lwz	r30, 136(r1)
	l.lwz	r2, 140(r1)
	l.jr	r9
	l.addi	r1, r1, 148
	.size	p521_fe_sqr_inner, .-p521_fe_sqr_inner
	.align 4
	.type	p521_fe_impl_negate_unchecked, @function
p521_fe_impl_negate_unchecked:
	l.addi	r5, r5, 1
	l.ori	r17, r0, 26
	l.add	r19, r5, r5
	l.sll	r5, r5, r17
	l.sub	r5, r5, r19
	l.movhi	r17, hi(0)
	l.ori	r23, r0, 80
.L41:
	l.add	r21, r4, r17
	l.add	r25, r3, r17
	l.lwz	r21, 0(r21)
	l.addi	r17, r17, 4
	l.sub	r21, r5, r21
	l.sfne	r17, r23
	l.bf	.L41
	l.sw	0(r25), r21
	l.ori	r17, r0, 21
	l.sll	r17, r19, r17
	l.sub	r17, r17, r19
	l.lwz	r19, 80(r4)
	l.sub	r17, r17, r19
	l.jr	r9
	l.sw	80(r3), r17
	.size	p521_fe_impl_negate_unchecked, .-p521_fe_impl_negate_unchecked
	.align 4
	.type	p521_fe_impl_sub_unchecked, @function
p521_fe_impl_sub_unchecked:
	l.addi	r6, r6, 1
	l.ori	r17, r0, 26
	l.add	r21, r6, r6
	l.sll	r6, r6, r17
	l.sub	r6, r6, r21
	l.movhi	r17, hi(0)
	l.ori	r23, r0, 80
.L44:
	l.add	r19, r4, r17
	l.add	r27, r5, r17
	l.lwz	r19, 0(r19)
	l.add	r19, r6, r19
	l.add	r25, r3, r17
	l.lwz	r27, 0(r27)
	l.addi	r17, r17, 4
	l.sub	r19, r19, r27
	l.sfne	r17, r23
	l.bf	.L44
	l.sw	0(r25), r19
	l.lwz	r19, 80(r5)
	l.lwz	r17, 80(r4)
	l.sub	r17, r17, r19
	l.ori	r19, r0, 21
	l.sll	r19, r21, r19
	l.sub	r19, r19, r21
	l.add	r17, r17, r19
	l.jr	r9
	l.sw	80(r3), r17
	.size	p521_fe_impl_sub_unchecked, .-p521_fe_impl_sub_unchecked
	.align 4
	.type	p521_fe_impl_mul_int_unchecked, @function
p521_fe_impl_mul_int_unchecked:
	l.addi	r19, r3, 84
.L47:
	l.lwz	r17, 0(r3)
	l.mul	r17, r17, r4
	l.sw	0(r3), r17
	l.addi	r3, r3, 4
	l.sfne	r3, r19
	l.bf	.L47
	 l.nop

	l.jr	r9
	 l.nop

	.size	p521_fe_impl_mul_int_unchecked, .-p521_fe_impl_mul_int_unchecked
	.align 4
	.type	p521_fe_impl_add, @function
p521_fe_impl_add:
	l.movhi	r17, hi(0)
	l.ori	r23, r0, 84
.L50:
	l.add	r21, r3, r17
	l.add	r25, r4, r17
	l.lwz	r19, 0(r21)
	l.lwz	r25, 0(r25)
	l.addi	r17, r17, 4
	l.add	r19, r19, r25
	l.sfne	r17, r23
	l.bf	.L50
	l.sw	0(r21), r19
	l.jr	r9
	 l.nop

	.size	p521_fe_impl_add, .-p521_fe_impl_add
	.align 4
	.type	p521_fe_impl_cmov, @function
p521_fe_impl_cmov:
	l.addi	r1, r1, -4
	l.sw	0(r1), r5
	l.lwz	r17, 0(r1)
	l.ori	r27, r0, 84
	l.addi	r29, r17, -1
	l.sub	r21, r0, r17
	l.movhi	r17, hi(0)
.L53:
	l.add	r25, r3, r17
	l.add	r19, r4, r17
	l.lwz	r19, 0(r19)
	l.lwz	r23, 0(r25)
	l.and	r19, r21, r19
	l.and	r23, r29, r23
	l.or	r19, r19, r23
	l.addi	r17, r17, 4
	l.sfne	r17, r27
	l.bf	.L53
	l.sw	0(r25), r19
	l.jr	r9
	l.addi	r1, r1, 4
	.size	p521_fe_impl_cmov, .-p521_fe_impl_cmov
	.global	__ashldi3
	.align 4
	.type	p521_fe_impl_from_storage, @function
p521_fe_impl_from_storage:
	l.addi	r1, r1, -44
	l.sw	28(r1), r28
	l.movhi	r28, hi(33488896)
	l.sw	0(r1), r14
	l.sw	4(r1), r16
	l.sw	8(r1), r18
	l.sw	12(r1), r20
	l.sw	16(r1), r22
	l.sw	20(r1), r24
	l.sw	24(r1), r26
	l.sw	32(r1), r30
	l.sw	36(r1), r2
	l.sw	40(r1), r9
	l.or	r22, r3, r3
	l.or	r20, r4, r4
	l.or	r26, r3, r3
	l.addi	r30, r3, 80
	l.movhi	r17, hi(0)
	l.movhi	r18, hi(0)
	l.movhi	r24, hi(0)
	l.movhi	r16, hi(0)
	l.ori	r14, r0, 24
	l.ori	r28, r28, 65535
.L58:
	l.sfgts	r18, r14
	l.bf	.L62
	l.and	r19, r16, r28
	l.ori	r19, r0, 2
	l.addi	r2, r17, 1
	l.sll	r17, r17, r19
	l.add	r17, r20, r17
	l.or	r5, r18, r18
	l.movhi	r3, hi(0)
	l.jal	__ashldi3
	l.lwz	r4, 0(r17)
	l.or	r24, r24, r11
	l.or	r16, r16, r12
	l.addi	r18, r18, 32
	l.or	r17, r2, r2
	l.and	r19, r16, r28
.L62:
	l.sw	0(r26), r19
	l.ori	r21, r0, 25
	l.ori	r19, r0, 7
	l.addi	r26, r26, 4
	l.sll	r19, r24, r19
	l.srl	r16, r16, r21
	l.sfne	r26, r30
	l.or	r16, r19, r16
	l.srl	r24, r24, r21
	l.bf	.L58
	l.addi	r18, r18, -25
	l.ori	r19, r0, 16
	l.sfgts	r17, r19
	l.bf	.L59
	l.ori	r19, r0, 2
	l.sll	r17, r17, r19
	l.add	r20, r20, r17
	l.or	r5, r18, r18
	l.movhi	r3, hi(0)
	l.jal	__ashldi3
	l.lwz	r4, 0(r20)
	l.or	r16, r16, r12
.L59:
	l.movhi	r17, hi(2031616)
	l.ori	r17, r17, 65535
	l.and	r16, r16, r17
	l.sw	80(r22), r16
	l.lwz	r14, 0(r1)
	l.lwz	r16, 4(r1)
	l.lwz	r18, 8(r1)
	l.lwz	r20, 12(r1)
	l.lwz	r22, 16(r1)
	l.lwz	r24, 20(r1)
	l.lwz	r26, 24(r1)
	l.lwz	r28, 28(r1)
	l.lwz	r30, 32(r1)
	l.lwz	r2, 36(r1)
	l.lwz	r9, 40(r1)
	l.jr	r9
	l.addi	r1, r1, 44
	.size	p521_fe_impl_from_storage, .-p521_fe_impl_from_storage
	.align 4
	.type	p521_fe_storage_cmov, @function
p521_fe_storage_cmov:
	l.addi	r1, r1, -4
	l.sw	0(r1), r5
	l.lwz	r17, 0(r1)
	l.ori	r27, r0, 68
	l.addi	r29, r17, -1
	l.sub	r21, r0, r17
	l.movhi	r17, hi(0)
.L64:
	l.add	r25, r3, r17
	l.add	r19, r4, r17
	l.lwz	r19, 0(r19)
	l.lwz	r23, 0(r25)
	l.and	r19, r21, r19
	l.and	r23, r29, r23
	l.or	r19, r19, r23
	l.addi	r17, r17, 4
	l.sfne	r17, r27
	l.bf	.L64
	l.sw	0(r25), r19
	l.jr	r9
	l.addi	r1, r1, 4
	.size	p521_fe_storage_cmov, .-p521_fe_storage_cmov
	.align 4
	.type	secp256k1_memzero_explicit, @function
secp256k1_memzero_explicit:
	l.addi	r1, r1, -8
	l.or	r5, r4, r4
	l.movhi	r4, hi(0)
	l.sw	0(r1), r16
	l.sw	4(r1), r9
	l.jal	memset
	l.or	r16, r3, r3
	l.lwz	r16, 0(r1)
	l.lwz	r9, 4(r1)
	l.jr	r9
	l.addi	r1, r1, 8
	.size	secp256k1_memzero_explicit, .-secp256k1_memzero_explicit
	.align 4
	.type	p521_fe_impl_half, @function
p521_fe_impl_half:
	l.addi	r1, r1, -88
	l.movhi	r21, hi(33488896)
	l.lwz	r17, 0(r3)
	l.andi	r17, r17, 1
	l.sub	r17, r0, r17
	l.ori	r21, r21, 65535
	l.sw	84(r1), r9
	l.and	r21, r17, r21
	l.movhi	r19, hi(0)
	l.ori	r25, r0, 80
.L70:
	l.add	r23, r3, r19
	l.add	r27, r1, r19
	l.lwz	r23, 0(r23)
	l.addi	r19, r19, 4
	l.add	r23, r23, r21
	l.sfne	r19, r25
	l.bf	.L70
	l.sw	0(r27), r23
	l.movhi	r19, hi(2031616)
	l.ori	r19, r19, 65535
	l.and	r17, r17, r19
	l.lwz	r19, 80(r3)
	l.add	r17, r17, r19
	l.sw	80(r1), r17
	l.or	r23, r1, r1
	l.movhi	r21, hi(0)
	l.movhi	r31, hi(16777216)
	l.ori	r27, r0, 80
.L71:
	l.ori	r25, r0, 24
	l.lwz	r19, 4(r23)
	l.ori	r13, r0, 1
	l.sll	r19, r19, r25
	l.and	r19, r19, r31
	l.lwz	r25, 0(r23)
	l.srl	r25, r25, r13
	l.add	r29, r3, r21
	l.add	r19, r19, r25
	l.addi	r21, r21, 4
	l.sw	0(r29), r19
	l.sfne	r21, r27
	l.bf	.L71
	l.addi	r23, r23, 4
	l.srl	r17, r17, r13
	l.sw	80(r3), r17
	l.ori	r4, r0, 84
	l.jal	secp256k1_memzero_explicit
	l.or	r3, r1, r1
	l.lwz	r9, 84(r1)
	l.jr	r9
	l.addi	r1, r1, 88
	.size	p521_fe_impl_half, .-p521_fe_impl_half
	.align 4
	.type	p521_fe_impl_normalizes_to_zero, @function
p521_fe_impl_normalizes_to_zero:
	l.addi	r1, r1, -104
	l.or	r4, r3, r3
	l.ori	r5, r0, 84
	l.sw	84(r1), r16
	l.sw	92(r1), r20
	l.sw	96(r1), r22
	l.sw	88(r1), r18
	l.sw	100(r1), r9
	l.jal	memcpy
	l.or	r3, r1, r1
	l.movhi	r17, hi(2031616)
	l.ori	r17, r17, 65535
	l.lwz	r19, 80(r1)
	l.and	r17, r19, r17
	l.sw	80(r1), r17
	l.ori	r17, r0, 21
	l.srl	r19, r19, r17
	l.movhi	r16, hi(33488896)
	l.lwz	r17, 0(r1)
	l.ori	r16, r16, 65535
	l.add	r17, r17, r19
	l.sw	0(r1), r17
	l.ori	r21, r0, 20
	l.or	r17, r1, r1
	l.movhi	r20, hi(0)
	l.or	r22, r16, r16
.L76:
	l.ori	r23, r0, 25
	l.lwz	r19, 0(r17)
	l.srl	r25, r19, r23
	l.and	r19, r19, r22
	l.lwz	r23, 4(r17)
	l.sw	0(r17), r19
	l.add	r23, r23, r25
	l.or	r20, r20, r19
	l.and	r16, r16, r19
	l.addi	r21, r21, -1
	l.movhi	r19, hi(0)
	l.sw	4(r17), r23
	l.sfne	r21, r19
	l.bf	.L76
	l.addi	r17, r17, 4
	l.ori	r4, r0, 84
	l.or	r3, r1, r1
	l.jal	secp256k1_memzero_explicit
	l.lwz	r18, 80(r1)
	l.sfeq	r16, r22
	l.bf	.L78
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L78:
	l.movhi	r19, hi(2031616)
	l.ori	r19, r19, 65535
	l.sfeq	r18, r19
	l.bf	.L79
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L79:
	l.and	r17, r17, r19
	l.or	r18, r18, r20
	l.movhi	r19, hi(0)
	l.sfeq	r18, r19
	l.bf	.L80
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L80:
	l.or	r11, r11, r17
	l.lwz	r16, 84(r1)
	l.lwz	r18, 88(r1)
	l.lwz	r20, 92(r1)
	l.lwz	r22, 96(r1)
	l.lwz	r9, 100(r1)
	l.jr	r9
	l.addi	r1, r1, 104
	.size	p521_fe_impl_normalizes_to_zero, .-p521_fe_impl_normalizes_to_zero
	.align 4
	.type	p521_gej_impl_add_ge, @function
p521_gej_impl_add_ge:
	l.addi	r1, r1, -1212
	l.sw	1196(r1), r26
	l.addi	r26, r4, 168
	l.sw	1176(r1), r16
	l.sw	1180(r1), r18
	l.or	r16, r3, r3
	l.or	r18, r4, r4
	l.or	r3, r1, r1
	l.or	r4, r26, r26
	l.sw	1208(r1), r9
	l.sw	1184(r1), r20
	l.sw	1188(r1), r22
	l.ori	r20, r0, 84
	l.or	r22, r5, r5
	l.sw	1192(r1), r24
	l.sw	1200(r1), r28
	l.jal	p521_fe_sqr_inner
	l.sw	1204(r1), r30
	l.or	r5, r20, r20
	l.or	r4, r18, r18
	l.jal	memcpy
	l.addi	r3, r1, 168
	l.or	r5, r1, r1
	l.or	r4, r22, r22
	l.jal	p521_fe_mul_inner
	l.addi	r3, r1, 252
	l.or	r5, r20, r20
	l.add	r4, r18, r20
	l.jal	memcpy
	l.addi	r3, r1, 336
	l.add	r28, r22, r20
	l.or	r5, r1, r1
	l.or	r4, r28, r28
	l.jal	p521_fe_mul_inner
	l.addi	r3, r1, 420
	l.addi	r4, r1, 420
	l.or	r3, r4, r4
	l.jal	p521_fe_mul_inner
	l.or	r5, r26, r26
	l.or	r5, r20, r20
	l.addi	r4, r1, 168
	l.jal	memcpy
	l.addi	r3, r1, 504
	l.addi	r4, r1, 252
	l.jal	p521_fe_impl_add
	l.addi	r3, r1, 504
	l.or	r5, r20, r20
	l.addi	r4, r1, 336
	l.jal	memcpy
	l.addi	r3, r1, 672
	l.addi	r4, r1, 420
	l.jal	p521_fe_impl_add
	l.addi	r3, r1, 672
	l.addi	r4, r1, 504
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 924
	l.ori	r5, r0, 1
	l.addi	r4, r1, 252
	l.jal	p521_fe_impl_negate_unchecked
	l.addi	r3, r1, 1008
	l.addi	r5, r1, 1008
	l.addi	r4, r1, 168
	l.jal	p521_fe_mul_inner
	l.addi	r3, r1, 588
	l.addi	r4, r1, 588
	l.jal	p521_fe_impl_add
	l.addi	r3, r1, 924
	l.or	r4, r1, r1
	l.jal	p521_fe_sqr_inner
	l.add	r3, r1, r20
	l.ori	r4, r0, 3
	l.jal	p521_fe_impl_mul_int_unchecked
	l.add	r3, r1, r20
	l.addi	r4, r1, 924
	l.ori	r6, r0, 3
	l.or	r3, r4, r4
	l.jal	p521_fe_impl_sub_unchecked
	l.add	r5, r1, r20
	l.jal	p521_fe_impl_normalizes_to_zero
	l.addi	r3, r1, 672
	l.or	r5, r20, r20
	l.addi	r4, r1, 336
	l.addi	r3, r1, 1092
	l.jal	memcpy
	l.or	r24, r11, r11
	l.ori	r4, r0, 2
	l.jal	p521_fe_impl_mul_int_unchecked
	l.addi	r3, r1, 1092
	l.addi	r4, r1, 168
	l.jal	p521_fe_impl_add
	l.addi	r3, r1, 1008
	l.movhi	r17, hi(0)
	l.sfeq	r24, r17
	l.bf	.L83
	l.ori	r30, r0, 1
	l.movhi	r30, hi(0)
.L83:
	l.or	r5, r30, r30
	l.addi	r4, r1, 924
	l.jal	p521_fe_impl_cmov
	l.addi	r3, r1, 1092
	l.or	r5, r30, r30
	l.addi	r4, r1, 672
	l.jal	p521_fe_impl_cmov
	l.addi	r3, r1, 1008
	l.addi	r4, r1, 1008
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 756
	l.addi	r4, r1, 504
	l.addi	r3, r1, 840
	l.jal	p521_fe_impl_negate_unchecked
	l.ori	r5, r0, 5
	l.addi	r4, r1, 840
	l.addi	r5, r1, 756
	l.jal	p521_fe_mul_inner
	l.or	r3, r4, r4
	l.addi	r4, r1, 756
	l.jal	p521_fe_sqr_inner
	l.or	r3, r4, r4
	l.or	r5, r24, r24
	l.addi	r4, r1, 672
	l.jal	p521_fe_impl_cmov
	l.addi	r3, r1, 756
	l.addi	r4, r1, 1092
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 504
	l.addi	r24, r16, 168
	l.addi	r5, r1, 1008
	l.or	r4, r26, r26
	l.jal	p521_fe_mul_inner
	l.or	r3, r24, r24
	l.addi	r4, r1, 840
	l.jal	p521_fe_impl_add
	l.addi	r3, r1, 504
	l.or	r5, r20, r20
	l.addi	r4, r1, 504
	l.jal	memcpy
	l.or	r3, r16, r16
	l.addi	r3, r1, 504
	l.jal	p521_fe_impl_mul_int_unchecked
	l.ori	r4, r0, 2
	l.addi	r4, r1, 840
	l.jal	p521_fe_impl_add
	l.addi	r3, r1, 504
	l.addi	r4, r1, 504
	l.addi	r5, r1, 1092
	l.jal	p521_fe_mul_inner
	l.or	r3, r4, r4
	l.addi	r4, r1, 756
	l.jal	p521_fe_impl_add
	l.addi	r3, r1, 504
	l.add	r20, r16, r20
	l.addi	r4, r1, 504
	l.ori	r5, r0, 6
	l.jal	p521_fe_impl_negate_unchecked
	l.or	r3, r20, r20
	l.jal	p521_fe_impl_half
	l.or	r3, r20, r20
	l.or	r4, r22, r22
	l.lwz	r18, 252(r18)
	l.or	r3, r16, r16
	l.jal	p521_fe_impl_cmov
	l.or	r5, r18, r18
	l.or	r5, r18, r18
	l.or	r4, r28, r28
	l.jal	p521_fe_impl_cmov
	l.or	r3, r20, r20
	l.movhi	r4, ha(.LANCHOR0)
	l.or	r5, r18, r18
	l.or	r3, r24, r24
	l.jal	p521_fe_impl_cmov
	l.addi	r4, r4, lo(.LANCHOR0)
	l.jal	p521_fe_impl_normalizes_to_zero
	l.or	r3, r24, r24
	l.sw	252(r16), r11
	l.lwz	r18, 1180(r1)
	l.lwz	r16, 1176(r1)
	l.lwz	r20, 1184(r1)
	l.lwz	r22, 1188(r1)
	l.lwz	r24, 1192(r1)
	l.lwz	r26, 1196(r1)
	l.lwz	r28, 1200(r1)
	l.lwz	r30, 1204(r1)
	l.lwz	r9, 1208(r1)
	l.jr	r9
	l.addi	r1, r1, 1212
	.size	p521_gej_impl_add_ge, .-p521_gej_impl_add_ge
	.global	__lshrdi3
	.align 4
	.type	p521_ecmult_gen, @function
p521_ecmult_gen:
	l.addi	r1, r1, -1196
	l.sw	1156(r1), r16
	l.sw	1160(r1), r18
	l.sw	1164(r1), r20
	l.or	r16, r4, r4
	l.or	r20, r3, r3
	l.movhi	r4, hi(0)
	l.addi	r3, r1, 844
	l.or	r18, r5, r5
	l.ori	r5, r0, 136
	l.sw	1192(r1), r9
	l.sw	1152(r1), r14
	l.sw	1168(r1), r22
	l.sw	1172(r1), r24
	l.sw	1176(r1), r26
	l.sw	1180(r1), r28
	l.sw	1184(r1), r30
	l.jal	memset
	l.sw	1188(r1), r2
	l.ori	r5, r0, 68
	l.movhi	r4, hi(0)
	l.jal	memset
	l.addi	r3, r1, 32
	l.movhi	r17, hi(0)
	l.movhi	r19, hi(0)
	l.ori	r29, r0, 72
.L87:
	l.add	r21, r20, r17
	l.add	r25, r18, r17
	l.lwz	r27, 0(r21)
	l.lwz	r23, 0(r25)
	l.lwz	r21, 4(r21)
	l.lwz	r25, 4(r25)
	l.add	r25, r21, r25
	l.sfltu	r25, r21
	l.bf	.L120
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L120:
	l.add	r21, r25, r19
	l.sfltu	r21, r25
	l.bf	.L121
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L121:
	l.add	r23, r27, r23
	l.sfltu	r23, r27
	l.add	r19, r19, r31
	l.bf	.L122
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L122:
	l.add	r19, r23, r19
	l.sfltu	r19, r23
	l.bf	.L123
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L123:
	l.addi	r23, r1, 980
	l.add	r23, r23, r17
	l.addi	r17, r17, 8
	l.sw	0(r23), r19
	l.sw	4(r23), r21
	l.sfne	r17, r29
	l.bf	.L87
	l.add	r19, r27, r25
	l.movhi	r25, ha(.LANCHOR0)
	l.addi	r25, r25, lo(.LANCHOR0)
	l.movhi	r23, hi(0)
	l.movhi	r17, hi(0)
	l.addi	r25, r25, 84
	l.ori	r31, r0, 72
.L88:
	l.addi	r19, r1, 980
	l.add	r19, r19, r23
	l.lwz	r29, 0(r19)
	l.lwz	r19, 4(r19)
	l.sub	r17, r19, r17
	l.add	r27, r25, r23
	l.sfgtu	r17, r19
	l.lwz	r21, 0(r27)
	l.ori	r19, r0, 1
	l.bf	.L116
	l.lwz	r27, 4(r27)
	l.movhi	r19, hi(0)
.L116:
	l.sub	r27, r17, r27
	l.sfgtu	r27, r17
	l.sub	r19, r0, r19
	l.bf	.L117
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L117:
	l.sub	r19, r19, r17
	l.sub	r17, r29, r21
	l.ori	r27, r0, 31
	l.sfgtu	r17, r29
	l.sra	r19, r19, r27
	l.bf	.L118
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L118:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L119
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L119:
	l.sub	r19, r19, r21
	l.addi	r23, r23, 8
	l.add	r17, r17, r19
	l.sfne	r23, r31
	l.bf	.L88
	l.srl	r17, r17, r27
	l.xori	r17, r17, 1
	l.sw	28(r1), r17
	l.movhi	r17, hi(0)
	l.lwz	r29, 28(r1)
	l.sfne	r29, r17
	l.sra	r31, r29, r27
	l.sub	r11, r0, r29
	l.bf	.L115
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L115:
	l.sub	r13, r0, r31
	l.sub	r13, r13, r17
	l.movhi	r4, hi(0)
	l.movhi	r17, hi(0)
	l.addi	r15, r29, -1
	l.addi	r31, r31, -1
	l.ori	r12, r0, 72
.L89:
	l.addi	r19, r1, 980
	l.add	r19, r19, r4
	l.lwz	r27, 4(r19)
	l.sub	r17, r27, r17
	l.lwz	r8, 0(r19)
	l.sfgtu	r17, r27
	l.add	r19, r25, r4
	l.lwz	r23, 0(r19)
	l.lwz	r21, 4(r19)
	l.bf	.L110
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L110:
	l.sub	r21, r17, r21
	l.sfgtu	r21, r17
	l.sub	r19, r0, r19
	l.bf	.L111
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L111:
	l.sub	r19, r19, r17
	l.sub	r17, r8, r23
	l.sfgtu	r17, r8
	l.bf	.L112
	l.ori	r7, r0, 1
	l.movhi	r7, hi(0)
.L112:
	l.ori	r6, r0, 31
	l.sra	r19, r19, r6
	l.add	r23, r17, r19
	l.sfltu	r23, r17
	l.bf	.L113
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L113:
	l.sub	r19, r19, r7
	l.add	r17, r17, r19
	l.sfltu	r15, r29
	l.addi	r19, r1, 100
	l.add	r7, r19, r4
	l.srl	r17, r17, r6
	l.and	r23, r23, r13
	l.and	r21, r21, r11
	l.bf	.L114
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L114:
	l.add	r19, r19, r31
	l.and	r19, r19, r8
	l.and	r27, r15, r27
	l.or	r23, r23, r19
	l.or	r21, r21, r27
	l.addi	r4, r4, 8
	l.sw	0(r7), r23
	l.sfne	r4, r12
	l.bf	.L89
	l.sw	4(r7), r21
	l.jal	secp256k1_memzero_explicit
	l.addi	r3, r1, 980
	l.addi	r22, r1, 32
	l.movhi	r18, hi(0)
	l.ori	r24, r0, 544
.L90:
	l.ori	r17, r0, 6
	l.srl	r17, r18, r17
	l.ori	r19, r0, 3
	l.sll	r17, r17, r19
	l.addi	r17, r17, 1128
	l.addi	r19, r1, 24
	l.add	r17, r17, r19
	l.andi	r5, r18, 63
	l.lwz	r3, -1052(r17)
	l.addi	r18, r18, 32
	l.jal	__lshrdi3
	l.lwz	r4, -1048(r17)
	l.sw	0(r22), r12
	l.sfne	r18, r24
	l.bf	.L90
	l.addi	r22, r22, 4
	l.ori	r4, r0, 72
	l.jal	secp256k1_memzero_explicit
	l.addi	r3, r1, 100
	l.movhi	r17, ha(p521_ecmult_gen_prec_table)
	l.addi	r17, r17, lo(p521_ecmult_gen_prec_table)
	l.movhi	r28, hi(2031616)
	l.sw	0(r1), r17
	l.movhi	r30, hi(33488896)
	l.ori	r17, r28, 65535
	l.ori	r2, r0, 1
	l.ori	r24, r0, 7
	l.sw	4(r1), r17
	l.ori	r30, r30, 65535
.L100:
	l.or	r14, r24, r24
	l.movhi	r26, hi(0)
	l.ori	r28, r0, 1
.L91:
	l.or	r27, r14, r14
	l.movhi	r23, hi(0)
	l.movhi	r19, hi(0)
	l.ori	r29, r0, 6
.L92:
	l.ori	r17, r0, 5
	l.srl	r17, r27, r17
	l.ori	r21, r0, 2
	l.sll	r17, r17, r21
	l.addi	r17, r17, 1128
	l.addi	r21, r1, 24
	l.add	r17, r17, r21
	l.andi	r21, r27, 31
	l.lwz	r17, -1120(r17)
	l.srl	r31, r17, r21
	l.sub	r21, r0, r21
	l.andi	r21, r21, 31
	l.sll	r17, r17, r21
	l.sll	r21, r28, r23
	l.xori	r21, r21, -1
	l.or	r17, r17, r31
	l.sll	r17, r17, r23
	l.sw	24(r1), r21
	l.addi	r23, r23, 1
	l.lwz	r21, 24(r1)
	l.sfne	r23, r29
	l.and	r19, r19, r21
	l.xor	r19, r17, r19
	l.bf	.L92
	l.addi	r27, r27, 8
	l.ori	r17, r0, 5
	l.srl	r18, r19, r17
	l.andi	r18, r18, 1
	l.sub	r22, r0, r18
	l.xor	r22, r22, r19
	l.lwz	r17, 0(r1)
	l.andi	r19, r22, 31
	l.addi	r14, r14, 48
	l.add	r22, r26, r17
	l.ori	r21, r0, 32
	l.movhi	r17, hi(0)
.L93:
	l.sw	20(r1), r21
	l.sfeq	r19, r17
	l.sw	16(r1), r17
	l.sw	12(r1), r19
	l.bf	.L109
	l.ori	r5, r0, 1
	l.movhi	r5, hi(0)
.L109:
	l.or	r4, r22, r22
	l.addi	r3, r1, 844
	l.jal	p521_fe_storage_cmov
	l.sw	8(r1), r5
	l.addi	r4, r22, 68
	l.addi	r3, r1, 912
	l.jal	p521_fe_storage_cmov
	l.lwz	r5, 8(r1)
	l.lwz	r17, 16(r1)
	l.addi	r17, r17, 1
	l.lwz	r21, 20(r1)
	l.sfne	r17, r21
	l.addi	r22, r22, 136
	l.bf	.L93
	l.lwz	r19, 12(r1)
	l.addi	r4, r1, 844
	l.jal	p521_fe_impl_from_storage
	l.addi	r3, r1, 980
	l.addi	r4, r1, 912
	l.jal	p521_fe_impl_from_storage
	l.addi	r3, r1, 1064
	l.or	r5, r28, r28
	l.addi	r4, r1, 1064
	l.addi	r3, r1, 172
	l.jal	p521_fe_impl_negate_unchecked
	l.sw	1148(r1), r0
	l.or	r5, r18, r18
	l.addi	r4, r1, 172
	l.jal	p521_fe_impl_cmov
	l.addi	r3, r1, 1064
	l.movhi	r17, hi(0)
	l.sfeq	r2, r17
	l.bf	.L94
	l.addi	r5, r1, 980
	l.ori	r5, r0, 84
	l.addi	r4, r1, 980
	l.or	r3, r16, r16
	l.sw	252(r16), r0
	l.jal	memcpy
	l.addi	r18, r16, 84
	l.ori	r5, r0, 84
	l.addi	r4, r1, 1064
	l.jal	memcpy
	l.or	r3, r18, r18
	l.ori	r5, r0, 80
	l.movhi	r4, hi(0)
	l.addi	r3, r16, 172
	l.jal	memset
	l.sw	168(r16), r28
	l.addi	r22, r20, 244
	l.or	r4, r22, r22
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 760
	l.addi	r5, r1, 760
	l.or	r4, r16, r16
	l.jal	p521_fe_mul_inner
	l.or	r3, r16, r16
	l.addi	r5, r1, 760
	l.or	r4, r18, r18
	l.jal	p521_fe_mul_inner
	l.or	r3, r18, r18
	l.or	r5, r22, r22
	l.or	r4, r18, r18
	l.jal	p521_fe_mul_inner
	l.or	r3, r18, r18
	l.addi	r4, r16, 168
	l.or	r5, r22, r22
	l.jal	p521_fe_mul_inner
	l.or	r3, r4, r4
	l.addi	r26, r26, 4352
.L125:
	l.ori	r17, r0, 47872
	l.sfeq	r26, r17
	l.bnf	.L91
	l.movhi	r2, hi(0)
	l.addi	r24, r24, -1
	l.xori	r17, r0, -1
	l.sfeq	r24, r17
	l.bf	.L97
	l.addi	r18, r16, 168
	l.or	r4, r18, r18
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 256
	l.addi	r22, r16, 84
	l.or	r4, r22, r22
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 340
	l.addi	r5, r1, 340
	l.or	r4, r16, r16
	l.jal	p521_fe_mul_inner
	l.addi	r3, r1, 424
	l.ori	r6, r0, 1
	l.addi	r5, r1, 256
	l.or	r4, r16, r16
	l.jal	p521_fe_impl_sub_unchecked
	l.addi	r3, r1, 592
	l.ori	r5, r0, 84
	l.or	r4, r16, r16
	l.jal	memcpy
	l.addi	r3, r1, 676
	l.addi	r4, r1, 256
	l.jal	p521_fe_impl_add
	l.addi	r3, r1, 676
	l.addi	r5, r1, 676
	l.addi	r4, r1, 592
	l.jal	p521_fe_mul_inner
	l.addi	r3, r1, 508
	l.ori	r4, r0, 3
	l.jal	p521_fe_impl_mul_int_unchecked
	l.addi	r3, r1, 508
	l.jal	p521_fe_impl_half
	l.addi	r3, r1, 508
	l.ori	r5, r0, 84
	l.or	r4, r22, r22
	l.jal	memcpy
	l.addi	r3, r1, 592
	l.or	r4, r18, r18
	l.jal	p521_fe_impl_add
	l.addi	r3, r1, 592
	l.addi	r4, r1, 592
	l.jal	p521_fe_sqr_inner
	l.or	r3, r18, r18
	l.ori	r5, r0, 84
	l.addi	r4, r1, 340
	l.jal	memcpy
	l.addi	r3, r1, 676
	l.addi	r4, r1, 256
	l.jal	p521_fe_impl_add
	l.addi	r3, r1, 676
	l.ori	r6, r0, 2
	l.addi	r5, r1, 676
	l.or	r4, r18, r18
	l.jal	p521_fe_impl_sub_unchecked
	l.or	r3, r18, r18
	l.jal	p521_fe_impl_half
	l.or	r3, r18, r18
	l.ori	r5, r0, 84
	l.or	r4, r18, r18
	l.jal	memcpy
	l.addi	r3, r1, 760
	l.lwz	r17, 840(r1)
	l.lwz	r19, 4(r1)
	l.and	r19, r17, r19
	l.sw	840(r1), r19
	l.ori	r19, r0, 21
	l.srl	r17, r17, r19
	l.lwz	r19, 760(r1)
	l.add	r17, r19, r17
	l.sw	760(r1), r17
	l.movhi	r21, hi(0)
	l.addi	r17, r1, 760
	l.ori	r25, r0, 20
.L98:
	l.ori	r23, r0, 25
	l.lwz	r19, 0(r17)
	l.srl	r27, r19, r23
	l.addi	r21, r21, 1
	l.lwz	r23, 4(r17)
	l.and	r19, r19, r30
	l.add	r23, r23, r27
	l.sw	4(r17), r23
	l.sw	0(r17), r19
	l.sfne	r21, r25
	l.bf	.L98
	l.addi	r17, r17, 4
	l.ori	r5, r0, 84
	l.addi	r4, r1, 760
	l.jal	memcpy
	l.or	r3, r18, r18
	l.ori	r4, r0, 84
	l.jal	secp256k1_memzero_explicit
	l.addi	r3, r1, 760
	l.addi	r4, r1, 508
	l.jal	p521_fe_sqr_inner
	l.or	r3, r16, r16
	l.movhi	r23, hi(201261056)
	l.movhi	r17, hi(0)
	l.ori	r23, r23, 65530
	l.ori	r27, r0, 80
.L99:
	l.addi	r21, r1, 424
	l.add	r25, r16, r17
	l.add	r21, r21, r17
	l.lwz	r19, 0(r25)
	l.lwz	r21, 0(r21)
	l.add	r19, r19, r23
	l.add	r21, r21, r21
	l.sub	r19, r19, r21
	l.addi	r17, r17, 4
	l.sfne	r17, r27
	l.bf	.L99
	l.sw	0(r25), r19
	l.lwz	r17, 504(r1)
	l.add	r19, r17, r17
	l.movhi	r17, hi(12517376)
	l.ori	r17, r17, 65530
	l.sub	r17, r17, r19
	l.lwz	r19, 80(r16)
	l.add	r17, r19, r17
	l.sw	80(r16), r17
	l.ori	r6, r0, 4
	l.or	r5, r16, r16
	l.addi	r4, r1, 424
	l.jal	p521_fe_impl_sub_unchecked
	l.addi	r3, r1, 592
	l.addi	r5, r1, 592
	l.addi	r4, r1, 508
	l.jal	p521_fe_mul_inner
	l.or	r3, r22, r22
	l.addi	r4, r1, 340
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 676
	l.ori	r6, r0, 1
	l.addi	r5, r1, 676
	l.or	r4, r22, r22
	l.jal	p521_fe_impl_sub_unchecked
	l.or	r3, r22, r22
	l.j	.L100
	l.movhi	r2, hi(0)
.L94:
	l.or	r4, r16, r16
	l.jal	p521_gej_impl_add_ge
	l.or	r3, r16, r16
	l.j	.L125
	l.addi	r26, r26, 4352
.L97:
	l.addi	r5, r20, 72
	l.or	r4, r16, r16
	l.jal	p521_gej_impl_add_ge
	l.or	r3, r16, r16
	l.addi	r3, r1, 32
	l.jal	secp256k1_memzero_explicit
	l.ori	r4, r0, 68
	l.addi	r3, r1, 844
	l.jal	secp256k1_memzero_explicit
	l.ori	r4, r0, 136
	l.addi	r3, r1, 980
	l.jal	secp256k1_memzero_explicit
	l.ori	r4, r0, 172
	l.addi	r3, r1, 172
	l.jal	secp256k1_memzero_explicit
	l.ori	r4, r0, 84
	l.lwz	r9, 1192(r1)
	l.lwz	r14, 1152(r1)
	l.lwz	r16, 1156(r1)
	l.lwz	r18, 1160(r1)
	l.lwz	r20, 1164(r1)
	l.lwz	r22, 1168(r1)
	l.lwz	r24, 1172(r1)
	l.lwz	r26, 1176(r1)
	l.lwz	r28, 1180(r1)
	l.lwz	r30, 1184(r1)
	l.lwz	r2, 1188(r1)
	l.jr	r9
	l.addi	r1, r1, 1196
	.size	p521_ecmult_gen, .-p521_ecmult_gen
	.align 4
	.global	w1625_eg
	.type	w1625_eg, @function
w1625_eg:
	l.j	p521_ecmult_gen
	 l.nop

	.size	w1625_eg, .-w1625_eg
	.section	.rodata
	.align 4
	.set	.LANCHOR0,. + 0
	.type	p521_fe_one, @object
	.size	p521_fe_one, 84
p521_fe_one:
	.long	1
	.zero	80
	.type	p521_sc_n, @object
	.size	p521_sc_n, 72
p521_sc_n:
	.long	-1150306530
	.long	-1858575351
	.long	1001769400
	.long	-1986246738
	.long	2144076104
	.long	-150362672
	.long	1367771011
	.long	-1087400341
	.long	-1
	.long	-6
	.long	-1
	.long	-1
	.long	-1
	.long	-1
	.long	-1
	.long	-1
	.long	0
	.long	511
	.hidden	p521_ecmult_gen_prec_table
	.ident	"GCC: (GCC 13.2.0-6ubuntu1 Debian 1.0.6) 13.2.0"
