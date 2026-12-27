	.file	"probe_eg.c"
	.section	.text
	.global	__muldi3
	.align 4
	.type	p521_fe_mul_inner, @function
p521_fe_mul_inner:
	l.addi	r1, r1, -152
	l.sw	108(r1), r14
	l.movhi	r14, hi(536805376)
	l.ori	r17, r14, 65520
	l.sw	12(r1), r17
	l.movhi	r17, hi(33488896)
	l.addi	r19, r4, 4
	l.ori	r17, r17, 65535
	l.sw	112(r1), r16
	l.sw	116(r1), r18
	l.sw	120(r1), r20
	l.sw	124(r1), r22
	l.sw	136(r1), r28
	l.sw	144(r1), r2
	l.sw	128(r1), r24
	l.sw	132(r1), r26
	l.sw	140(r1), r30
	l.sw	148(r1), r9
	l.sw	8(r1), r4
	l.or	r18, r5, r5
	l.sw	20(r1), r3
	l.addi	r28, r1, 24
	l.sw	0(r1), r19
	l.or	r22, r5, r5
	l.sw	4(r1), r0
	l.movhi	r16, hi(0)
	l.movhi	r2, hi(0)
	l.addi	r20, r4, 84
	l.sw	16(r1), r17
.L2:
	l.or	r30, r22, r22
	l.lwz	r14, 8(r1)
.L3:
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 0(r30)
	l.jal	__muldi3
	l.lwz	r4, 0(r14)
	l.add	r24, r2, r12
	l.sfltu	r24, r2
	l.bf	.L15
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L15:
	l.add	r11, r16, r11
	l.sfne	r18, r30
	l.add	r16, r23, r11
	l.or	r2, r24, r24
	l.addi	r14, r14, 4
	l.bf	.L3
	l.addi	r30, r30, -4
	l.lwz	r17, 4(r1)
	l.ori	r19, r0, 21
	l.addi	r17, r17, 1
	l.sfeq	r17, r19
	l.bf	.L4
	l.sw	4(r1), r17
	l.addi	r26, r18, 80
	l.movhi	r30, hi(0)
	l.movhi	r14, hi(0)
	l.lwz	r2, 0(r1)
.L5:
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 0(r26)
	l.jal	__muldi3
	l.lwz	r4, 0(r2)
	l.add	r12, r14, r12
	l.sfltu	r12, r14
	l.bf	.L14
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L14:
	l.addi	r2, r2, 4
	l.add	r11, r30, r11
	l.sfne	r20, r2
	l.add	r30, r21, r11
	l.or	r14, r12, r12
	l.bf	.L5
	l.addi	r26, r26, -4
	l.ori	r29, r0, 4
	l.sll	r19, r12, r29
	l.lwz	r17, 12(r1)
	l.and	r19, r19, r17
	l.add	r17, r19, r24
	l.sfltu	r17, r19
	l.bf	.L11
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L11:
	l.ori	r25, r0, 25
	l.ori	r23, r0, 7
	l.add	r27, r27, r16
	l.sll	r19, r30, r23
	l.srl	r21, r14, r25
	l.sll	r31, r27, r23
	l.or	r21, r19, r21
	l.srl	r23, r17, r25
	l.or	r13, r29, r29
	l.or	r23, r31, r23
	l.sll	r29, r21, r29
	l.srl	r19, r30, r25
	l.add	r23, r29, r23
	l.ori	r31, r0, 28
	l.srl	r21, r21, r31
	l.sll	r19, r19, r13
	l.sfltu	r23, r29
	l.or	r19, r21, r19
	l.srl	r27, r27, r25
	l.lwz	r21, 16(r1)
	l.ori	r16, r0, 1
	l.bf	.L12
	l.and	r17, r17, r21
	l.movhi	r16, hi(0)
.L12:
	l.sw	0(r28), r17
	l.add	r19, r19, r27
	l.lwz	r17, 0(r1)
	l.add	r17, r17, r13
	l.add	r16, r16, r19
	l.or	r2, r23, r23
	l.add	r28, r28, r13
	l.sw	0(r1), r17
	l.j	.L2
	l.add	r22, r22, r13
.L4:
	l.ori	r17, r0, 11
	l.ori	r21, r0, 21
	l.sll	r19, r16, r17
	l.srl	r17, r24, r21
	l.or	r17, r19, r17
	l.lwz	r19, 24(r1)
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.srl	r16, r16, r21
	l.bf	.L13
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L13:
	l.add	r19, r19, r16
	l.ori	r21, r0, 7
	l.sll	r19, r19, r21
	l.ori	r21, r0, 25
	l.srl	r21, r17, r21
	l.or	r21, r19, r21
	l.movhi	r19, hi(2031616)
	l.ori	r19, r19, 65535
	l.and	r23, r2, r19
	l.movhi	r19, hi(33488896)
	l.ori	r19, r19, 65535
	l.and	r17, r17, r19
	l.addi	r4, r1, 24
	l.lwz	r19, 28(r1)
	l.ori	r5, r0, 84
	l.add	r19, r19, r21
	l.sw	104(r1), r23
	l.sw	24(r1), r17
	l.sw	28(r1), r19
	l.jal	memcpy
	l.lwz	r3, 20(r1)
	l.lwz	r9, 148(r1)
	l.lwz	r14, 108(r1)
	l.lwz	r16, 112(r1)
	l.lwz	r18, 116(r1)
	l.lwz	r20, 120(r1)
	l.lwz	r22, 124(r1)
	l.lwz	r24, 128(r1)
	l.lwz	r26, 132(r1)
	l.lwz	r28, 136(r1)
	l.lwz	r30, 140(r1)
	l.lwz	r2, 144(r1)
	l.jr	r9
	l.addi	r1, r1, 152
	.size	p521_fe_mul_inner, .-p521_fe_mul_inner
	.align 4
	.type	p521_fe_sqr_inner, @function
p521_fe_sqr_inner:
	l.addi	r1, r1, -160
	l.addi	r17, r1, 32
	l.sw	12(r1), r17
	l.addi	r17, r4, 84
	l.sw	16(r1), r17
	l.movhi	r17, hi(536805376)
	l.ori	r17, r17, 65520
	l.sw	24(r1), r17
	l.movhi	r17, hi(33488896)
	l.ori	r17, r17, 65535
	l.sw	120(r1), r16
	l.sw	124(r1), r18
	l.sw	140(r1), r26
	l.sw	144(r1), r28
	l.sw	152(r1), r2
	l.sw	116(r1), r14
	l.sw	128(r1), r20
	l.sw	132(r1), r22
	l.sw	136(r1), r24
	l.sw	148(r1), r30
	l.sw	156(r1), r9
	l.or	r28, r4, r4
	l.sw	28(r1), r3
	l.or	r26, r4, r4
	l.movhi	r18, hi(0)
	l.movhi	r16, hi(0)
	l.movhi	r2, hi(0)
	l.sw	20(r1), r17
.L29:
	l.addi	r17, r18, 21
	l.ori	r19, r0, 1
	l.sw	8(r1), r17
	l.sra	r22, r18, r19
	l.sra	r24, r17, r19
	l.movhi	r17, hi(0)
	l.sfeq	r22, r17
	l.bf	.L54
	l.add	r14, r18, r19
	l.ori	r17, r0, 2
	l.sll	r17, r22, r17
	l.sw	0(r1), r17
	l.add	r20, r28, r17
	l.or	r22, r26, r26
	l.or	r30, r28, r28
.L20:
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 0(r22)
	l.jal	__muldi3
	l.lwz	r4, 0(r30)
	l.add	r17, r12, r12
	l.sfltu	r17, r12
	l.bf	.L50
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L50:
	l.ori	r21, r0, 1
	l.add	r17, r2, r17
	l.sll	r11, r11, r21
	l.sfltu	r17, r2
	l.bf	.L51
	l.add	r19, r19, r11
	l.movhi	r21, hi(0)
.L51:
	l.addi	r30, r30, 4
	l.add	r19, r16, r19
	l.sfne	r20, r30
	l.add	r16, r21, r19
	l.or	r2, r17, r17
	l.bf	.L20
	l.addi	r22, r22, -4
.L19:
	l.lwz	r17, 0(r1)
	l.movhi	r19, hi(0)
	l.add	r22, r28, r17
	l.andi	r17, r18, 1
	l.sfne	r17, r19
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.bf	.L21
	l.lwz	r6, 0(r22)
	l.jal	__muldi3
	l.or	r4, r6, r6
	l.add	r21, r12, r2
	l.sfltu	r21, r12
	l.bf	.L49
	l.ori	r20, r0, 1
	l.movhi	r20, hi(0)
.L49:
	l.add	r11, r11, r16
	l.add	r17, r20, r11
	l.sw	0(r1), r17
	l.sfges	r14, r24
	l.bf	.L23
	l.sw	4(r1), r21
.L55:
	l.ori	r17, r0, 2
	l.sub	r18, r18, r24
	l.sll	r18, r18, r17
	l.addi	r26, r26, 4
	l.lwz	r17, 16(r1)
	l.or	r20, r26, r26
	l.addi	r16, r28, 80
	l.add	r18, r18, r17
	l.movhi	r2, hi(0)
	l.movhi	r22, hi(0)
.L24:
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 0(r16)
	l.jal	__muldi3
	l.lwz	r4, 0(r20)
	l.add	r17, r12, r12
	l.sfltu	r17, r12
	l.bf	.L45
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L45:
	l.add	r17, r22, r17
	l.ori	r21, r0, 1
	l.sll	r11, r11, r21
	l.sfltu	r17, r22
	l.add	r19, r19, r11
	l.bf	.L46
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L46:
	l.addi	r16, r16, -4
	l.add	r19, r2, r19
	l.sfne	r16, r18
	l.add	r2, r27, r19
	l.or	r22, r17, r17
	l.bf	.L24
	l.addi	r20, r20, 4
.L25:
	l.lwz	r17, 8(r1)
	l.andi	r30, r17, 1
	l.movhi	r17, hi(0)
	l.sfne	r30, r17
	l.bf	.L26
	l.ori	r17, r0, 2
	l.sll	r24, r24, r17
	l.add	r24, r28, r24
	l.lwz	r6, 0(r24)
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.or	r4, r6, r6
	l.add	r12, r22, r12
	l.ori	r17, r0, 4
	l.sll	r19, r12, r17
	l.sfltu	r12, r22
	l.lwz	r17, 24(r1)
	l.and	r19, r19, r17
	l.or	r22, r12, r12
	l.lwz	r17, 4(r1)
	l.ori	r21, r0, 1
	l.bf	.L42
	l.add	r17, r19, r17
	l.movhi	r21, hi(0)
.L42:
	l.sfltu	r17, r19
	l.add	r11, r2, r11
	l.bf	.L43
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L43:
	l.add	r2, r21, r11
	l.lwz	r21, 0(r1)
	l.add	r19, r19, r21
.L27:
	l.ori	r29, r0, 25
	l.ori	r23, r0, 7
	l.sll	r21, r2, r23
	l.srl	r22, r22, r29
	l.sll	r27, r19, r23
	l.or	r22, r21, r22
	l.ori	r31, r0, 4
	l.srl	r21, r17, r29
	l.sll	r25, r22, r31
	l.or	r21, r27, r21
	l.add	r21, r25, r21
	l.srl	r23, r2, r29
	l.ori	r27, r0, 28
	l.srl	r22, r22, r27
	l.sll	r23, r23, r31
	l.sfltu	r21, r25
	l.or	r23, r22, r23
	l.lwz	r25, 20(r1)
	l.srl	r19, r19, r29
	l.and	r17, r17, r25
	l.bf	.L37
	l.ori	r16, r0, 1
	l.movhi	r16, hi(0)
.L37:
	l.add	r23, r23, r19
	l.lwz	r19, 12(r1)
	l.sw	0(r19), r17
	l.add	r17, r19, r31
	l.add	r16, r16, r23
	l.or	r2, r21, r21
	l.sw	12(r1), r17
	l.j	.L29
	l.or	r18, r14, r14
.L21:
	l.jal	__muldi3
	l.lwz	r4, 4(r22)
	l.add	r19, r12, r12
	l.sfltu	r19, r12
	l.bf	.L47
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L47:
	l.add	r21, r19, r2
	l.ori	r23, r0, 1
	l.sll	r11, r11, r23
	l.sfltu	r21, r19
	l.add	r17, r17, r11
	l.bf	.L48
	l.ori	r20, r0, 1
	l.movhi	r20, hi(0)
.L48:
	l.add	r17, r17, r16
	l.add	r17, r20, r17
	l.sw	0(r1), r17
	l.sfges	r14, r24
	l.bnf	.L55
	l.sw	4(r1), r21
.L23:
	l.ori	r21, r0, 21
	l.sfne	r14, r21
	l.bf	.L30
	l.ori	r17, r0, 11
	l.lwz	r23, 0(r1)
	l.lwz	r25, 4(r1)
	l.sll	r19, r23, r17
	l.srl	r17, r25, r21
	l.or	r17, r19, r17
	l.lwz	r19, 32(r1)
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.srl	r20, r23, r21
	l.bf	.L44
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L44:
	l.add	r19, r19, r20
	l.ori	r21, r0, 7
	l.sll	r19, r19, r21
	l.ori	r21, r0, 25
	l.srl	r21, r17, r21
	l.or	r21, r19, r21
	l.movhi	r19, hi(2031616)
	l.ori	r19, r19, 65535
	l.and	r16, r25, r19
	l.movhi	r19, hi(33488896)
	l.ori	r19, r19, 65535
	l.and	r17, r17, r19
	l.addi	r4, r1, 32
	l.lwz	r19, 36(r1)
	l.ori	r5, r0, 84
	l.add	r19, r19, r21
	l.sw	112(r1), r16
	l.sw	32(r1), r17
	l.sw	36(r1), r19
	l.jal	memcpy
	l.lwz	r3, 28(r1)
	l.lwz	r9, 156(r1)
	l.lwz	r14, 116(r1)
	l.lwz	r16, 120(r1)
	l.lwz	r18, 124(r1)
	l.lwz	r20, 128(r1)
	l.lwz	r22, 132(r1)
	l.lwz	r24, 136(r1)
	l.lwz	r26, 140(r1)
	l.lwz	r28, 144(r1)
	l.lwz	r30, 148(r1)
	l.lwz	r2, 152(r1)
	l.jr	r9
	l.addi	r1, r1, 160
.L26:
	l.ori	r17, r0, 20
	l.sfne	r24, r17
	l.bnf	.L56
	l.ori	r17, r0, 2
	l.sll	r24, r24, r17
	l.add	r24, r28, r24
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 0(r24)
	l.jal	__muldi3
	l.lwz	r4, 4(r24)
	l.add	r17, r12, r12
	l.sfltu	r17, r12
	l.ori	r19, r0, 1
	l.bf	.L38
	l.add	r17, r22, r17
	l.movhi	r19, hi(0)
.L38:
	l.sfltu	r17, r22
	l.or	r22, r17, r17
	l.ori	r17, r0, 4
	l.sll	r21, r22, r17
	l.ori	r23, r0, 1
	l.lwz	r17, 24(r1)
	l.and	r21, r21, r17
	l.sll	r11, r11, r23
	l.lwz	r17, 4(r1)
	l.ori	r25, r0, 1
	l.bf	.L39
	l.add	r17, r21, r17
	l.movhi	r25, hi(0)
.L39:
	l.add	r19, r19, r11
	l.sfltu	r17, r21
	l.add	r21, r2, r19
	l.bf	.L40
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L40:
	l.add	r2, r25, r21
.L53:
	l.lwz	r21, 0(r1)
	l.j	.L27
	l.add	r19, r19, r21
.L56:
	l.ori	r17, r0, 4
	l.sll	r19, r22, r17
	l.lwz	r17, 24(r1)
	l.and	r19, r19, r17
	l.lwz	r17, 4(r1)
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L53
	l.ori	r19, r0, 1
	l.j	.L53
	l.movhi	r19, hi(0)
.L54:
	l.j	.L19
	l.sw	0(r1), r0
.L30:
	l.movhi	r2, hi(0)
	l.movhi	r22, hi(0)
	l.j	.L25
	l.addi	r26, r26, 4
	.size	p521_fe_sqr_inner, .-p521_fe_sqr_inner
	.align 4
	.type	p521_fe_impl_from_storage, @function
p521_fe_impl_from_storage:
	l.movhi	r15, hi(33488896)
	l.or	r27, r3, r3
	l.addi	r8, r3, 80
	l.movhi	r29, hi(0)
	l.movhi	r17, hi(0)
	l.movhi	r25, hi(0)
	l.movhi	r19, hi(0)
	l.ori	r11, r0, 24
	l.ori	r12, r0, 31
	l.ori	r15, r15, 65535
.L59:
	l.ori	r21, r0, 2
	l.sll	r21, r29, r21
	l.sfgts	r17, r11
	l.addi	r23, r17, -32
	l.add	r21, r4, r21
	l.bf	.L58
	l.sub	r13, r12, r17
	l.movhi	r31, hi(0)
	l.sfges	r23, r31
	l.ori	r31, r0, 1
	l.lwz	r21, 0(r21)
	l.srl	r31, r21, r31
	l.sll	r23, r21, r23
	l.srl	r31, r31, r13
	l.bnf	.L65
	l.sll	r21, r21, r17
.L63:
	l.bnf	.L64
	 l.nop

	l.movhi	r21, hi(0)
.L64:
	l.or	r19, r19, r21
	l.or	r25, r25, r23
	l.addi	r17, r17, 32
	l.addi	r29, r29, 1
.L58:
	l.and	r21, r19, r15
	l.sw	0(r27), r21
	l.ori	r23, r0, 25
	l.addi	r27, r27, 4
	l.ori	r21, r0, 7
	l.sll	r21, r25, r21
	l.srl	r19, r19, r23
	l.sfne	r27, r8
	l.or	r19, r21, r19
	l.srl	r25, r25, r23
	l.bf	.L59
	l.addi	r17, r17, -25
	l.ori	r21, r0, 16
	l.sfgts	r29, r21
	l.bf	.L60
	l.ori	r21, r0, 2
	l.sll	r29, r29, r21
	l.add	r4, r4, r29
	l.lwz	r21, 0(r4)
	l.addi	r23, r17, -32
	l.sll	r17, r21, r17
	l.movhi	r21, hi(0)
	l.sfges	r23, r21
	l.bnf	.L62
	 l.nop

	l.movhi	r17, hi(0)
.L62:
	l.or	r19, r19, r17
.L60:
	l.movhi	r17, hi(2031616)
	l.ori	r17, r17, 65535
	l.and	r19, r19, r17
	l.jr	r9
	l.sw	80(r3), r19
.L65:
	l.j	.L63
	l.or	r23, r31, r31
	.size	p521_fe_impl_from_storage, .-p521_fe_impl_from_storage
	.align 4
	.type	p521_fe_impl_half, @function
p521_fe_impl_half:
	l.addi	r1, r1, -88
	l.lwz	r31, 0(r3)
	l.movhi	r25, hi(33488896)
	l.andi	r31, r31, 1
	l.or	r13, r3, r3
	l.sub	r31, r0, r31
	l.or	r3, r1, r1
	l.ori	r25, r25, 65535
	l.sw	84(r1), r9
	l.and	r25, r31, r25
	l.or	r23, r13, r13
	l.addi	r27, r1, 80
	l.or	r17, r3, r3
	l.or	r21, r13, r13
.L67:
	l.lwz	r19, 0(r21)
	l.add	r19, r19, r25
	l.sw	0(r17), r19
	l.addi	r17, r17, 4
	l.sfne	r17, r27
	l.bf	.L67
	l.addi	r21, r21, 4
	l.movhi	r17, hi(2031616)
	l.ori	r17, r17, 65535
	l.and	r31, r31, r17
	l.lwz	r17, 80(r13)
	l.add	r31, r31, r17
	l.sw	80(r1), r31
	l.addi	r19, r1, 4
	l.addi	r29, r3, 84
	l.movhi	r27, hi(16777216)
	l.lwz	r21, 0(r1)
.L68:
	l.ori	r17, r0, 1
	l.srl	r25, r21, r17
	l.ori	r17, r0, 24
	l.lwz	r21, 0(r19)
	l.sll	r17, r21, r17
	l.and	r17, r17, r27
	l.add	r17, r17, r25
	l.addi	r19, r19, 4
	l.sw	0(r23), r17
	l.sfne	r19, r29
	l.bf	.L68
	l.addi	r23, r23, 4
	l.ori	r17, r0, 1
	l.srl	r31, r31, r17
	l.sw	80(r13), r31
	l.ori	r5, r0, 84
	l.jal	memset
	l.movhi	r4, hi(0)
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
	l.sw	88(r1), r18
	l.sw	92(r1), r20
	l.sw	96(r1), r22
	l.sw	100(r1), r9
	l.jal	memcpy
	l.or	r3, r1, r1
	l.ori	r17, r0, 21
	l.movhi	r21, hi(2031616)
	l.lwz	r19, 80(r1)
	l.ori	r21, r21, 65535
	l.srl	r17, r19, r17
	l.movhi	r16, hi(33488896)
	l.and	r19, r19, r21
	l.ori	r16, r16, 65535
	l.lwz	r21, 0(r1)
	l.add	r17, r17, r21
	l.sw	80(r1), r19
	l.or	r3, r11, r11
	l.sw	0(r1), r17
	l.addi	r19, r1, 4
	l.addi	r25, r1, 84
	l.movhi	r18, hi(0)
	l.or	r20, r16, r16
.L73:
	l.ori	r21, r0, 25
	l.srl	r23, r17, r21
	l.and	r21, r17, r20
	l.lwz	r17, 0(r19)
	l.add	r17, r23, r17
	l.sw	0(r19), r17
	l.sw	-4(r19), r21
	l.addi	r19, r19, 4
	l.sfne	r19, r25
	l.or	r18, r18, r21
	l.bf	.L73
	l.and	r16, r16, r21
	l.ori	r5, r0, 84
	l.movhi	r4, hi(0)
	l.jal	memset
	l.lwz	r22, 80(r1)
	l.sfeq	r16, r20
	l.bf	.L75
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L75:
	l.movhi	r19, hi(2031616)
	l.ori	r19, r19, 65535
	l.sfeq	r22, r19
	l.or	r18, r22, r18
	l.bf	.L76
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L76:
	l.movhi	r21, hi(0)
	l.sfeq	r18, r21
	l.and	r17, r17, r19
	l.bf	.L77
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L77:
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
	l.addi	r1, r1, -1260
	l.sw	1228(r1), r20
	l.addi	r20, r4, 168
	l.sw	1220(r1), r16
	l.sw	1224(r1), r18
	l.sw	8(r1), r4
	l.or	r18, r4, r4
	l.or	r16, r3, r3
	l.or	r4, r20, r20
	l.addi	r3, r1, 40
	l.sw	1256(r1), r9
	l.sw	1232(r1), r22
	l.sw	1236(r1), r24
	l.sw	1240(r1), r26
	l.or	r24, r5, r5
	l.sw	1244(r1), r28
	l.sw	1248(r1), r30
	l.sw	12(r1), r5
	l.addi	r22, r1, 208
	l.sw	1216(r1), r14
	l.sw	1252(r1), r2
	l.jal	p521_fe_sqr_inner
	l.sw	4(r1), r20
	l.ori	r5, r0, 84
	l.or	r4, r18, r18
	l.jal	memcpy
	l.or	r3, r22, r22
	l.addi	r5, r1, 40
	l.or	r4, r24, r24
	l.jal	p521_fe_mul_inner
	l.addi	r3, r1, 292
	l.ori	r5, r0, 84
	l.add	r4, r18, r5
	l.jal	memcpy
	l.addi	r3, r1, 376
	l.addi	r17, r24, 84
	l.or	r4, r17, r17
	l.addi	r5, r1, 40
	l.addi	r3, r1, 460
	l.jal	p521_fe_mul_inner
	l.sw	0(r1), r17
	l.addi	r4, r1, 460
	l.or	r3, r4, r4
	l.jal	p521_fe_mul_inner
	l.or	r5, r20, r20
	l.ori	r5, r0, 84
	l.or	r4, r22, r22
	l.jal	memcpy
	l.addi	r3, r1, 544
	l.addi	r30, r1, 544
	l.addi	r26, r1, 292
	l.addi	r28, r1, 628
	l.or	r21, r26, r26
	l.or	r17, r30, r30
.L80:
	l.lwz	r19, 0(r17)
	l.lwz	r23, 0(r21)
	l.add	r19, r19, r23
	l.sw	0(r17), r19
	l.addi	r17, r17, 4
	l.sfne	r28, r17
	l.bf	.L80
	l.addi	r21, r21, 4
	l.ori	r5, r0, 84
	l.addi	r4, r1, 376
	l.jal	memcpy
	l.addi	r3, r1, 712
	l.addi	r14, r1, 712
	l.addi	r21, r1, 460
	l.addi	r24, r1, 796
	l.or	r17, r14, r14
.L81:
	l.lwz	r19, 0(r17)
	l.lwz	r25, 0(r21)
	l.add	r19, r19, r25
	l.sw	0(r17), r19
	l.addi	r17, r17, 4
	l.sfne	r24, r17
	l.bf	.L81
	l.addi	r21, r21, 4
	l.addi	r4, r1, 544
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 964
	l.addi	r2, r1, 1048
	l.movhi	r29, hi(134152192)
	l.or	r18, r2, r2
	l.addi	r25, r1, 372
	l.or	r19, r2, r2
	l.ori	r29, r29, 65532
.L82:
	l.lwz	r17, 0(r26)
	l.addi	r26, r26, 4
	l.sub	r17, r29, r17
	l.sw	0(r19), r17
	l.sfne	r26, r25
	l.bf	.L82
	l.addi	r19, r19, 4
	l.movhi	r17, hi(8323072)
	l.ori	r17, r17, 65532
	l.lwz	r19, 372(r1)
	l.or	r5, r2, r2
	l.sub	r17, r17, r19
	l.or	r4, r22, r22
	l.or	r3, r28, r28
	l.sw	1128(r1), r17
	l.jal	p521_fe_mul_inner
	l.addi	r20, r1, 964
	l.or	r29, r28, r28
	l.or	r17, r20, r20
.L83:
	l.lwz	r19, 0(r17)
	l.lwz	r31, 0(r29)
	l.add	r19, r19, r31
	l.sw	0(r17), r19
	l.addi	r17, r17, 4
	l.sfne	r2, r17
	l.bf	.L83
	l.addi	r29, r29, 4
	l.addi	r4, r1, 40
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 124
	l.addi	r31, r1, 124
	l.or	r17, r31, r31
.L84:
	l.lwz	r29, 0(r17)
	l.add	r19, r29, r29
	l.add	r19, r19, r29
	l.sw	0(r17), r19
	l.addi	r17, r17, 4
	l.sfne	r17, r22
	l.bf	.L84
	l.movhi	r13, hi(268369920)
	l.addi	r17, r1, 964
	l.addi	r15, r1, 1044
	l.or	r19, r17, r17
	l.ori	r13, r13, 65528
.L85:
	l.lwz	r17, 0(r19)
	l.add	r17, r17, r13
	l.lwz	r29, 0(r31)
	l.sub	r17, r17, r29
	l.sw	0(r19), r17
	l.addi	r19, r19, 4
	l.sfne	r19, r15
	l.bf	.L85
	l.addi	r31, r31, 4
	l.movhi	r19, hi(16711680)
	l.ori	r19, r19, 65528
	l.lwz	r17, 1044(r1)
	l.add	r17, r17, r19
	l.addi	r3, r1, 712
	l.lwz	r19, 204(r1)
	l.sub	r17, r17, r19
	l.jal	p521_fe_impl_normalizes_to_zero
	l.sw	1044(r1), r17
	l.ori	r5, r0, 84
	l.addi	r4, r1, 376
	l.addi	r3, r1, 1132
	l.jal	memcpy
	l.or	r26, r11, r11
	l.addi	r19, r1, 1132
	l.addi	r13, r1, 1216
	l.or	r17, r19, r19
.L86:
	l.lwz	r29, 0(r17)
	l.add	r29, r29, r29
	l.sw	0(r17), r29
	l.addi	r17, r17, 4
	l.sfne	r17, r13
	l.bf	.L86
	l.or	r27, r22, r22
	l.addi	r31, r2, 84
	l.or	r17, r2, r2
.L87:
	l.lwz	r29, 0(r17)
	l.lwz	r15, 0(r27)
	l.add	r29, r29, r15
	l.sw	0(r17), r29
	l.addi	r17, r17, 4
	l.sfne	r17, r31
	l.bf	.L87
	l.addi	r27, r27, 4
	l.movhi	r17, hi(0)
	l.sfeq	r26, r17
	l.bf	.L120
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L120:
	l.sw	20(r1), r12
	l.lwz	r29, 20(r1)
	l.addi	r15, r29, -1
	l.sub	r29, r0, r29
.L88:
	l.lwz	r17, 0(r19)
	l.lwz	r27, 0(r20)
	l.and	r17, r15, r17
	l.and	r27, r29, r27
	l.or	r17, r17, r27
	l.sw	0(r19), r17
	l.addi	r19, r19, 4
	l.sfne	r19, r13
	l.bf	.L88
	l.addi	r20, r20, 4
	l.sw	16(r1), r12
	l.lwz	r27, 16(r1)
	l.addi	r25, r1, 712
	l.addi	r29, r27, -1
	l.sub	r27, r0, r27
.L89:
	l.lwz	r17, 0(r18)
	l.lwz	r19, 0(r25)
	l.and	r17, r29, r17
	l.and	r19, r27, r19
	l.or	r17, r17, r19
	l.sw	0(r18), r17
	l.addi	r18, r18, 4
	l.sfne	r18, r31
	l.bf	.L89
	l.addi	r25, r25, 4
	l.or	r4, r2, r2
	l.jal	p521_fe_sqr_inner
	l.or	r3, r24, r24
	l.addi	r27, r1, 880
	l.movhi	r31, hi(402587648)
	l.or	r20, r27, r27
	l.addi	r17, r1, 544
	l.addi	r18, r1, 624
	l.or	r29, r27, r27
	l.ori	r31, r31, 65524
.L90:
	l.lwz	r19, 0(r17)
	l.addi	r17, r17, 4
	l.sub	r19, r31, r19
	l.sw	0(r29), r19
	l.sfne	r17, r18
	l.bf	.L90
	l.addi	r29, r29, 4
	l.movhi	r17, hi(25100288)
	l.ori	r17, r17, 65524
	l.or	r4, r27, r27
	l.or	r3, r27, r27
	l.lwz	r19, 624(r1)
	l.or	r5, r24, r24
	l.sub	r17, r17, r19
	l.jal	p521_fe_mul_inner
	l.sw	960(r1), r17
	l.or	r4, r24, r24
	l.jal	p521_fe_sqr_inner
	l.or	r3, r24, r24
	l.sw	24(r1), r26
	l.lwz	r31, 24(r1)
	l.or	r19, r24, r24
	l.addi	r13, r31, -1
	l.addi	r27, r1, 880
	l.sub	r31, r0, r31
.L91:
	l.lwz	r17, 0(r19)
	l.lwz	r29, 0(r14)
	l.and	r17, r13, r17
	l.and	r29, r31, r29
	l.or	r17, r17, r29
	l.sw	0(r19), r17
	l.addi	r19, r19, 4
	l.sfne	r27, r19
	l.bf	.L91
	l.addi	r14, r14, 4
	l.addi	r4, r1, 1132
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 544
	l.addi	r26, r16, 168
	l.or	r5, r2, r2
	l.or	r3, r26, r26
	l.jal	p521_fe_mul_inner
	l.lwz	r4, 4(r1)
	l.addi	r27, r1, 880
	l.or	r19, r27, r27
	l.addi	r17, r1, 544
.L92:
	l.lwz	r27, 0(r17)
	l.lwz	r29, 0(r19)
	l.add	r27, r27, r29
	l.sw	0(r17), r27
	l.addi	r17, r17, 4
	l.sfne	r28, r17
	l.bf	.L92
	l.addi	r19, r19, 4
	l.ori	r5, r0, 84
	l.addi	r4, r1, 544
	l.jal	memcpy
	l.or	r3, r16, r16
	l.addi	r17, r1, 544
.L93:
	l.lwz	r19, 0(r17)
	l.add	r19, r19, r19
	l.sw	0(r17), r19
	l.addi	r17, r17, 4
	l.sfne	r28, r17
	l.bf	.L93
	 l.nop

	l.addi	r17, r1, 544
.L94:
	l.lwz	r19, 0(r17)
	l.lwz	r27, 0(r20)
	l.add	r19, r19, r27
	l.sw	0(r17), r19
	l.addi	r17, r17, 4
	l.sfne	r28, r17
	l.bf	.L94
	l.addi	r20, r20, 4
	l.addi	r4, r1, 544
	l.addi	r5, r1, 1132
	l.jal	p521_fe_mul_inner
	l.or	r3, r4, r4
	l.addi	r17, r1, 544
.L95:
	l.lwz	r19, 0(r17)
	l.lwz	r25, 0(r24)
	l.add	r19, r19, r25
	l.sw	0(r17), r19
	l.addi	r17, r17, 4
	l.sfne	r28, r17
	l.bf	.L95
	l.addi	r24, r24, 4
	l.addi	r28, r16, 84
	l.movhi	r23, hi(469696512)
	l.or	r24, r28, r28
	l.or	r19, r28, r28
	l.ori	r23, r23, 65522
.L96:
	l.lwz	r17, 0(r30)
	l.addi	r30, r30, 4
	l.sub	r17, r23, r17
	l.sw	0(r19), r17
	l.sfne	r30, r18
	l.bf	.L96
	l.addi	r19, r19, 4
	l.movhi	r17, hi(29294592)
	l.ori	r17, r17, 65522
	l.lwz	r19, 624(r1)
	l.sub	r17, r17, r19
	l.sw	164(r16), r17
	l.jal	p521_fe_impl_half
	l.or	r3, r28, r28
	l.lwz	r17, 8(r1)
	l.lwz	r27, 252(r17)
	l.sw	36(r1), r27
	l.lwz	r23, 36(r1)
	l.or	r19, r16, r16
	l.addi	r25, r23, -1
	l.sub	r23, r0, r23
	l.lwz	r20, 12(r1)
.L97:
	l.lwz	r17, 0(r19)
	l.lwz	r21, 0(r20)
	l.and	r17, r25, r17
	l.and	r21, r23, r21
	l.or	r17, r17, r21
	l.sw	0(r19), r17
	l.addi	r19, r19, 4
	l.sfne	r28, r19
	l.bf	.L97
	l.addi	r20, r20, 4
	l.sw	32(r1), r27
	l.lwz	r21, 32(r1)
	l.addi	r23, r21, -1
	l.sub	r21, r0, r21
	l.lwz	r18, 0(r1)
.L98:
	l.lwz	r17, 0(r24)
	l.lwz	r19, 0(r18)
	l.and	r17, r23, r17
	l.and	r19, r21, r19
	l.or	r17, r17, r19
	l.sw	0(r24), r17
	l.addi	r24, r24, 4
	l.sfne	r26, r24
	l.bf	.L98
	l.addi	r18, r18, 4
	l.movhi	r19, ha(.LANCHOR0)
	l.sw	28(r1), r27
	l.addi	r19, r19, lo(.LANCHOR0)
	l.lwz	r25, 28(r1)
	l.or	r21, r26, r26
	l.addi	r29, r25, -1
	l.addi	r27, r19, 84
	l.sub	r25, r0, r25
.L99:
	l.lwz	r23, 0(r19)
	l.lwz	r17, 0(r21)
	l.and	r23, r25, r23
	l.and	r17, r29, r17
	l.or	r17, r17, r23
	l.addi	r19, r19, 4
	l.sw	0(r21), r17
	l.sfne	r27, r19
	l.bf	.L99
	l.addi	r21, r21, 4
	l.jal	p521_fe_impl_normalizes_to_zero
	l.or	r3, r26, r26
	l.sw	252(r16), r11
	l.lwz	r14, 1216(r1)
	l.lwz	r16, 1220(r1)
	l.lwz	r18, 1224(r1)
	l.lwz	r20, 1228(r1)
	l.lwz	r22, 1232(r1)
	l.lwz	r24, 1236(r1)
	l.lwz	r26, 1240(r1)
	l.lwz	r28, 1244(r1)
	l.lwz	r30, 1248(r1)
	l.lwz	r2, 1252(r1)
	l.lwz	r9, 1256(r1)
	l.jr	r9
	l.addi	r1, r1, 1260
	.size	p521_gej_impl_add_ge, .-p521_gej_impl_add_ge
	.align 4
	.type	p521_ecmult_gen, @function
p521_ecmult_gen:
	l.addi	r1, r1, -1220
	l.sw	1212(r1), r2
	l.addi	r2, r1, 868
	l.or	r19, r3, r3
	l.sw	1180(r1), r16
	l.sw	1184(r1), r18
	l.or	r3, r2, r2
	l.or	r18, r5, r5
	l.or	r16, r4, r4
	l.ori	r5, r0, 136
	l.movhi	r4, hi(0)
	l.sw	20(r1), r19
	l.sw	1188(r1), r20
	l.sw	1200(r1), r26
	l.or	r20, r19, r19
	l.sw	1216(r1), r9
	l.sw	1176(r1), r14
	l.sw	1192(r1), r22
	l.sw	1196(r1), r24
	l.sw	1204(r1), r28
	l.jal	memset
	l.sw	1208(r1), r30
	l.ori	r5, r0, 68
	l.movhi	r4, hi(0)
	l.jal	memset
	l.addi	r3, r1, 56
	l.addi	r27, r1, 1004
	l.or	r23, r20, r20
	l.or	r17, r18, r18
	l.addi	r26, r20, 72
	l.or	r31, r27, r27
	l.movhi	r19, hi(0)
.L123:
	l.lwz	r29, 4(r23)
	l.lwz	r21, 4(r17)
	l.add	r21, r29, r21
	l.sfltu	r21, r29
	l.add	r25, r21, r19
	l.bf	.L181
	l.ori	r13, r0, 1
	l.movhi	r13, hi(0)
.L181:
	l.sfltu	r25, r21
	l.bf	.L182
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L182:
	l.lwz	r29, 0(r23)
	l.lwz	r21, 0(r17)
	l.add	r21, r29, r21
	l.add	r19, r19, r13
	l.sfltu	r21, r29
	l.add	r19, r21, r19
	l.bf	.L183
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L183:
	l.sfltu	r19, r21
	l.bf	.L184
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L184:
	l.addi	r23, r23, 8
	l.sw	0(r31), r19
	l.sw	4(r31), r25
	l.sfne	r26, r23
	l.add	r19, r21, r29
	l.addi	r17, r17, 8
	l.bf	.L123
	l.addi	r31, r31, 8
	l.movhi	r21, ha(.LANCHOR0)
	l.addi	r21, r21, lo(.LANCHOR0)
	l.addi	r17, r1, 1004
	l.addi	r21, r21, 84
	l.or	r23, r17, r17
	l.addi	r29, r1, 1076
	l.or	r31, r21, r21
	l.movhi	r17, hi(0)
.L124:
	l.lwz	r25, 4(r23)
	l.sub	r19, r25, r17
	l.sfgtu	r19, r25
	l.ori	r17, r0, 1
	l.lwz	r25, 4(r31)
	l.bf	.L177
	l.sub	r25, r19, r25
	l.movhi	r17, hi(0)
.L177:
	l.sfgtu	r25, r19
	l.bf	.L178
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L178:
	l.sub	r17, r0, r17
	l.lwz	r25, 0(r23)
	l.sub	r17, r17, r19
	l.ori	r13, r0, 31
	l.lwz	r19, 0(r31)
	l.sub	r19, r25, r19
	l.sfgtu	r19, r25
	l.sra	r17, r17, r13
	l.add	r19, r17, r19
	l.bf	.L179
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L179:
	l.sfltu	r19, r17
	l.bf	.L180
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L180:
	l.sub	r17, r17, r25
	l.addi	r23, r23, 8
	l.add	r17, r19, r17
	l.sfne	r23, r29
	l.srl	r17, r17, r13
	l.bf	.L124
	l.addi	r31, r31, 8
	l.xori	r17, r17, 1
	l.sw	40(r1), r17
	l.movhi	r17, hi(0)
	l.lwz	r31, 40(r1)
	l.sfne	r31, r17
	l.sra	r12, r31, r13
	l.bf	.L190
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
	l.sfne	r31, r17
.L190:
	l.sub	r11, r0, r12
	l.bnf	.L176
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L176:
	l.addi	r18, r1, 124
	l.sub	r8, r0, r31
	l.sub	r12, r12, r17
	l.sub	r11, r11, r19
	l.addi	r31, r31, -1
	l.or	r15, r18, r18
	l.movhi	r17, hi(0)
.L125:
	l.lwz	r13, 4(r27)
	l.sub	r19, r13, r17
	l.sfgtu	r19, r13
	l.lwz	r23, 4(r21)
	l.ori	r17, r0, 1
	l.bf	.L171
	l.sub	r23, r19, r23
	l.movhi	r17, hi(0)
.L171:
	l.sfgtu	r23, r19
	l.bf	.L172
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L172:
	l.sub	r17, r0, r17
	l.sub	r17, r17, r19
	l.lwz	r7, 0(r27)
	l.ori	r5, r0, 31
	l.lwz	r19, 0(r21)
	l.sub	r19, r7, r19
	l.sra	r17, r17, r5
	l.sfgtu	r19, r7
	l.add	r25, r19, r17
	l.bf	.L173
	l.ori	r6, r0, 1
	l.movhi	r6, hi(0)
.L173:
	l.sfltu	r25, r19
	l.bf	.L174
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L174:
	l.sub	r17, r17, r6
	l.and	r25, r25, r11
	l.and	r23, r23, r8
	l.and	r7, r7, r12
	l.and	r13, r13, r31
	l.add	r17, r19, r17
	l.or	r25, r25, r7
	l.or	r19, r23, r13
	l.addi	r27, r27, 8
	l.sw	0(r15), r25
	l.sw	4(r15), r19
	l.sfne	r27, r29
	l.srl	r17, r17, r5
	l.addi	r21, r21, 8
	l.bf	.L125
	l.addi	r15, r15, 8
	l.ori	r5, r0, 72
	l.movhi	r4, hi(0)
	l.jal	memset
	l.addi	r3, r1, 1004
	l.addi	r17, r1, 1004
	l.movhi	r21, hi(0)
	l.addi	r19, r1, 56
	l.ori	r13, r0, 31
	l.ori	r17, r0, 6
.L188:
	l.srl	r17, r21, r17
	l.ori	r23, r0, 3
	l.sll	r17, r17, r23
	l.addi	r17, r17, 1140
	l.addi	r23, r1, 36
	l.andi	r27, r21, 63
	l.add	r17, r17, r23
	l.ori	r25, r0, 1
	l.lwz	r23, -1052(r17)
	l.sub	r31, r13, r27
	l.sll	r25, r23, r25
	l.sll	r25, r25, r31
	l.lwz	r17, -1048(r17)
	l.srl	r17, r17, r27
	l.addi	r29, r27, -32
	l.or	r17, r25, r17
	l.movhi	r25, hi(0)
	l.sfges	r29, r25
	l.srl	r23, r23, r29
	l.bnf	.L169
	l.addi	r21, r21, 32
	l.or	r17, r23, r23
.L169:
	l.sw	0(r19), r17
	l.addi	r19, r19, 4
	l.sfne	r18, r19
	l.bf	.L188
	l.ori	r17, r0, 6
	l.ori	r5, r0, 72
	l.movhi	r4, hi(0)
	l.jal	memset
	l.or	r3, r18, r18
	l.ori	r17, r0, 7
	l.sw	4(r1), r17
	l.movhi	r17, ha(p521_ecmult_gen_prec_table)
	l.addi	r17, r17, lo(p521_ecmult_gen_prec_table)
	l.sw	24(r1), r17
	l.movhi	r17, hi(8323072)
	l.movhi	r27, hi(134152192)
	l.ori	r17, r17, 65532
	l.ori	r22, r0, 1
	l.addi	r20, r1, 936
	l.addi	r14, r1, 276
	l.ori	r30, r27, 65532
	l.sw	8(r1), r17
	l.or	r24, r16, r16
	l.sw	28(r1), r26
.L148:
	l.movhi	r26, hi(0)
	l.addi	r28, r2, 136
	l.lwz	r16, 4(r1)
.L127:
	l.or	r25, r16, r16
	l.movhi	r21, hi(0)
	l.movhi	r19, hi(0)
	l.ori	r13, r0, 1
	l.ori	r31, r0, 6
.L128:
	l.ori	r17, r0, 5
	l.srl	r17, r25, r17
	l.ori	r27, r0, 2
	l.andi	r23, r25, 31
	l.sll	r17, r17, r27
	l.sub	r29, r0, r23
	l.addi	r17, r17, 1140
	l.addi	r15, r1, 36
	l.add	r17, r17, r15
	l.andi	r29, r29, 31
	l.sll	r27, r13, r21
	l.lwz	r17, -1120(r17)
	l.srl	r23, r17, r23
	l.sll	r17, r17, r29
	l.or	r17, r17, r23
	l.xori	r27, r27, -1
	l.sll	r17, r17, r21
	l.sw	36(r1), r27
	l.addi	r21, r21, 1
	l.lwz	r23, 36(r1)
	l.sfne	r21, r31
	l.and	r19, r23, r19
	l.xor	r19, r17, r19
	l.bf	.L128
	l.addi	r25, r25, 8
	l.ori	r17, r0, 5
	l.srl	r18, r19, r17
	l.andi	r18, r18, 1
	l.sub	r29, r0, r18
	l.xor	r29, r29, r19
	l.lwz	r17, 24(r1)
	l.addi	r16, r16, 48
	l.andi	r29, r29, 31
	l.add	r27, r17, r26
	l.movhi	r21, hi(0)
	l.ori	r31, r0, 32
.L131:
	l.sfeq	r29, r21
	l.bf	.L170
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L170:
	l.sw	48(r1), r23
	l.lwz	r13, 48(r1)
	l.or	r25, r27, r27
	l.addi	r15, r13, -1
	l.or	r19, r2, r2
	l.sub	r13, r0, r13
.L129:
	l.lwz	r17, 0(r19)
	l.lwz	r12, 0(r25)
	l.and	r17, r15, r17
	l.and	r12, r13, r12
	l.or	r17, r17, r12
	l.sw	0(r19), r17
	l.addi	r19, r19, 4
	l.sfne	r20, r19
	l.bf	.L129
	l.addi	r25, r25, 4
	l.sw	44(r1), r23
	l.lwz	r13, 44(r1)
	l.or	r19, r20, r20
	l.addi	r15, r13, -1
	l.or	r25, r27, r27
	l.sub	r13, r0, r13
.L130:
	l.lwz	r17, 0(r19)
	l.lwz	r23, 68(r25)
	l.and	r17, r15, r17
	l.and	r23, r13, r23
	l.or	r17, r17, r23
	l.sw	0(r19), r17
	l.addi	r19, r19, 4
	l.sfne	r28, r19
	l.bf	.L130
	l.addi	r25, r25, 4
	l.addi	r21, r21, 1
	l.sfne	r21, r31
	l.bf	.L131
	l.addi	r27, r27, 136
	l.or	r4, r2, r2
	l.jal	p521_fe_impl_from_storage
	l.addi	r3, r1, 1004
	l.or	r4, r20, r20
	l.jal	p521_fe_impl_from_storage
	l.addi	r3, r1, 1088
	l.addi	r21, r1, 1088
	l.addi	r19, r1, 196
	l.sw	1172(r1), r0
	l.or	r17, r19, r19
	l.or	r25, r21, r21
.L132:
	l.lwz	r23, 0(r25)
	l.sub	r23, r30, r23
	l.sw	0(r17), r23
	l.addi	r17, r17, 4
	l.sfne	r14, r17
	l.bf	.L132
	l.addi	r25, r25, 4
	l.sw	52(r1), r18
	l.lwz	r17, 1168(r1)
	l.lwz	r23, 8(r1)
	l.sub	r17, r23, r17
	l.lwz	r25, 52(r1)
	l.sw	276(r1), r17
	l.addi	r29, r25, -1
	l.addi	r27, r1, 280
	l.sub	r25, r0, r25
.L133:
	l.lwz	r17, 0(r21)
	l.lwz	r23, 0(r19)
	l.and	r17, r29, r17
	l.and	r23, r25, r23
	l.or	r17, r17, r23
	l.addi	r19, r19, 4
	l.sw	0(r21), r17
	l.sfne	r27, r19
	l.bf	.L133
	l.addi	r21, r21, 4
	l.movhi	r17, hi(0)
	l.sfeq	r22, r17
	l.bnf	.L186
	l.addi	r4, r1, 1004
	l.addi	r5, r1, 1004
	l.or	r4, r24, r24
	l.jal	p521_gej_impl_add_ge
	l.or	r3, r24, r24
	l.addi	r26, r26, 4352
.L187:
	l.ori	r17, r0, 47872
	l.sfeq	r26, r17
	l.bnf	.L127
	l.movhi	r22, hi(0)
	l.lwz	r17, 4(r1)
	l.xori	r19, r0, -1
	l.addi	r17, r17, -1
	l.sfeq	r17, r19
	l.bf	.L137
	l.sw	4(r1), r17
	l.addi	r17, r24, 168
	l.or	r4, r17, r17
	l.addi	r3, r1, 280
	l.jal	p521_fe_sqr_inner
	l.sw	0(r1), r17
	l.addi	r17, r24, 84
	l.or	r4, r17, r17
	l.addi	r3, r1, 364
	l.jal	p521_fe_sqr_inner
	l.sw	12(r1), r17
	l.addi	r5, r1, 364
	l.or	r4, r24, r24
	l.jal	p521_fe_mul_inner
	l.addi	r3, r1, 448
	l.addi	r16, r1, 616
	l.addi	r26, r1, 280
	l.or	r28, r24, r24
	l.sw	16(r1), r16
	l.addi	r29, r1, 360
	l.or	r25, r16, r16
	l.or	r19, r26, r26
	l.or	r21, r24, r24
.L138:
	l.lwz	r17, 0(r21)
	l.add	r17, r17, r30
	l.lwz	r23, 0(r19)
	l.addi	r19, r19, 4
	l.sub	r17, r17, r23
	l.sw	0(r25), r17
	l.sfne	r29, r19
	l.addi	r21, r21, 4
	l.bf	.L138
	l.addi	r25, r25, 4
	l.lwz	r19, 8(r1)
	l.lwz	r17, 360(r1)
	l.sub	r17, r19, r17
	l.ori	r5, r0, 84
	l.lwz	r19, 80(r24)
	l.or	r4, r24, r24
	l.add	r17, r17, r19
	l.addi	r3, r1, 700
	l.sw	696(r1), r17
	l.jal	memcpy
	l.addi	r18, r1, 700
	l.addi	r22, r1, 784
	l.addi	r17, r1, 280
	l.or	r19, r18, r18
.L139:
	l.lwz	r21, 0(r19)
	l.lwz	r23, 0(r17)
	l.add	r21, r21, r23
	l.sw	0(r19), r21
	l.addi	r19, r19, 4
	l.sfne	r22, r19
	l.bf	.L139
	l.addi	r17, r17, 4
	l.addi	r5, r1, 700
	l.or	r4, r16, r16
	l.jal	p521_fe_mul_inner
	l.addi	r3, r1, 532
	l.addi	r17, r1, 532
.L140:
	l.lwz	r21, 0(r17)
	l.add	r19, r21, r21
	l.add	r19, r19, r21
	l.sw	0(r17), r19
	l.addi	r17, r17, 4
	l.sfne	r16, r17
	l.bf	.L140
	 l.nop

	l.jal	p521_fe_impl_half
	l.addi	r3, r1, 532
	l.ori	r5, r0, 84
	l.or	r3, r16, r16
	l.jal	memcpy
	l.lwz	r4, 12(r1)
	l.lwz	r25, 0(r1)
	l.addi	r29, r1, 700
	l.or	r21, r25, r25
	l.or	r17, r16, r16
.L141:
	l.lwz	r19, 0(r17)
	l.lwz	r23, 0(r25)
	l.add	r19, r19, r23
	l.sw	0(r17), r19
	l.addi	r17, r17, 4
	l.sfne	r29, r17
	l.bf	.L141
	l.addi	r25, r25, 4
	l.or	r4, r16, r16
	l.sw	32(r1), r21
	l.jal	p521_fe_sqr_inner
	l.lwz	r3, 0(r1)
	l.ori	r5, r0, 84
	l.addi	r4, r1, 364
	l.jal	memcpy
	l.addi	r3, r1, 700
	l.addi	r17, r1, 700
	l.lwz	r21, 32(r1)
.L142:
	l.lwz	r19, 0(r17)
	l.lwz	r23, 0(r26)
	l.add	r19, r19, r23
	l.sw	0(r17), r19
	l.addi	r17, r17, 4
	l.sfne	r22, r17
	l.bf	.L142
	l.addi	r26, r26, 4
	l.movhi	r23, hi(201261056)
	l.addi	r19, r1, 700
	l.ori	r23, r23, 65530
.L143:
	l.lwz	r17, 0(r21)
	l.add	r17, r17, r23
	l.lwz	r25, 0(r19)
	l.sub	r17, r17, r25
	l.sw	0(r21), r17
	l.addi	r19, r19, 4
	l.addi	r17, r1, 780
	l.sfne	r17, r19
	l.bf	.L143
	l.addi	r21, r21, 4
	l.movhi	r17, hi(12517376)
	l.ori	r17, r17, 65530
	l.lwz	r19, 780(r1)
	l.sub	r17, r17, r19
	l.lwz	r19, 248(r24)
	l.add	r17, r19, r17
	l.sw	248(r24), r17
	l.lwz	r26, 0(r1)
	l.jal	p521_fe_impl_half
	l.or	r3, r26, r26
	l.ori	r5, r0, 84
	l.or	r4, r26, r26
	l.jal	memcpy
	l.or	r3, r22, r22
	l.ori	r17, r0, 21
	l.movhi	r21, hi(2031616)
	l.lwz	r19, 864(r1)
	l.ori	r21, r21, 65535
	l.srl	r17, r19, r17
	l.movhi	r23, hi(33488896)
	l.and	r19, r19, r21
	l.lwz	r21, 784(r1)
	l.add	r17, r17, r21
	l.sw	864(r1), r19
	l.sw	784(r1), r17
	l.addi	r21, r1, 788
	l.ori	r23, r23, 65535
	l.ori	r19, r0, 25
.L189:
	l.srl	r27, r17, r19
	l.lwz	r25, 0(r21)
	l.and	r19, r17, r23
	l.add	r17, r27, r25
	l.sw	0(r21), r17
	l.sw	-4(r21), r19
	l.addi	r21, r21, 4
	l.sfne	r2, r21
	l.bf	.L189
	l.ori	r19, r0, 25
	l.or	r4, r22, r22
	l.ori	r5, r0, 84
	l.jal	memcpy
	l.lwz	r3, 0(r1)
	l.ori	r5, r0, 84
	l.movhi	r4, hi(0)
	l.jal	memset
	l.or	r3, r22, r22
	l.addi	r4, r1, 532
	l.jal	p521_fe_sqr_inner
	l.or	r3, r24, r24
	l.addi	r17, r1, 448
	l.movhi	r29, hi(201261056)
	l.addi	r27, r1, 528
	l.or	r25, r17, r17
	l.or	r23, r24, r24
	l.ori	r29, r29, 65530
.L145:
	l.lwz	r19, 0(r23)
	l.lwz	r21, 0(r25)
	l.add	r19, r19, r29
	l.add	r21, r21, r21
	l.sub	r19, r19, r21
	l.addi	r25, r25, 4
	l.sw	0(r23), r19
	l.sfne	r27, r25
	l.bf	.L145
	l.addi	r23, r23, 4
	l.movhi	r19, hi(12517376)
	l.ori	r19, r19, 65530
	l.lwz	r23, 80(r24)
	l.lwz	r21, 528(r1)
	l.add	r23, r23, r19
	l.add	r29, r21, r21
	l.sub	r19, r23, r29
	l.movhi	r25, hi(335478784)
	l.sw	80(r24), r19
	l.ori	r25, r25, 65526
	l.lwz	r31, 16(r1)
.L146:
	l.lwz	r19, 0(r17)
	l.add	r19, r19, r25
	l.lwz	r13, 0(r28)
	l.addi	r17, r17, 4
	l.sub	r19, r19, r13
	l.sw	0(r31), r19
	l.sfne	r27, r17
	l.addi	r28, r28, 4
	l.bf	.L146
	l.addi	r31, r31, 4
	l.movhi	r17, hi(20905984)
	l.ori	r17, r17, 65526
	l.add	r17, r21, r17
	l.add	r17, r17, r29
	l.sub	r17, r17, r23
	l.or	r5, r16, r16
	l.addi	r4, r1, 532
	l.lwz	r16, 12(r1)
	l.or	r3, r16, r16
	l.jal	p521_fe_mul_inner
	l.sw	696(r1), r17
	l.addi	r4, r1, 364
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 700
	l.or	r17, r16, r16
.L147:
	l.lwz	r19, 0(r17)
	l.add	r19, r19, r30
	l.lwz	r21, 0(r18)
	l.sub	r19, r19, r21
	l.sw	0(r17), r19
	l.addi	r18, r18, 4
	l.addi	r19, r1, 780
	l.sfne	r18, r19
	l.bf	.L147
	l.addi	r17, r17, 4
	l.lwz	r17, 8(r1)
	l.lwz	r19, 780(r1)
	l.sub	r19, r17, r19
	l.lwz	r17, 164(r24)
	l.add	r17, r17, r19
	l.sw	164(r24), r17
	l.j	.L148
	l.movhi	r22, hi(0)
.L186:
	l.or	r3, r24, r24
	l.sw	252(r24), r0
	l.jal	memcpy
	l.ori	r5, r0, 84
	l.addi	r18, r24, 84
	l.addi	r4, r1, 1088
	l.or	r3, r18, r18
	l.jal	memcpy
	l.ori	r5, r0, 84
	l.ori	r17, r0, 1
	l.sw	168(r24), r17
	l.ori	r5, r0, 80
	l.addi	r3, r24, 172
	l.jal	memset
	l.movhi	r4, hi(0)
	l.lwz	r17, 20(r1)
	l.addi	r22, r17, 244
	l.or	r4, r22, r22
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 784
	l.addi	r5, r1, 784
	l.or	r4, r24, r24
	l.jal	p521_fe_mul_inner
	l.or	r3, r24, r24
	l.addi	r5, r1, 784
	l.or	r4, r18, r18
	l.jal	p521_fe_mul_inner
	l.or	r3, r18, r18
	l.or	r5, r22, r22
	l.or	r4, r18, r18
	l.jal	p521_fe_mul_inner
	l.or	r3, r18, r18
	l.addi	r4, r24, 168
	l.or	r5, r22, r22
	l.jal	p521_fe_mul_inner
	l.or	r3, r4, r4
	l.j	.L187
	l.addi	r26, r26, 4352
.L137:
	l.or	r4, r24, r24
	l.or	r3, r24, r24
	l.lwz	r26, 28(r1)
	l.jal	p521_gej_impl_add_ge
	l.or	r5, r26, r26
	l.ori	r5, r0, 68
	l.movhi	r4, hi(0)
	l.jal	memset
	l.addi	r3, r1, 56
	l.addi	r17, r1, 56
	l.ori	r5, r0, 136
	l.movhi	r4, hi(0)
	l.jal	memset
	l.or	r3, r2, r2
	l.ori	r5, r0, 172
	l.movhi	r4, hi(0)
	l.jal	memset
	l.addi	r3, r1, 1004
	l.addi	r17, r1, 1004
	l.ori	r5, r0, 84
	l.movhi	r4, hi(0)
	l.jal	memset
	l.addi	r3, r1, 196
	l.addi	r17, r1, 196
	l.lwz	r14, 1176(r1)
	l.lwz	r16, 1180(r1)
	l.lwz	r18, 1184(r1)
	l.lwz	r20, 1188(r1)
	l.lwz	r22, 1192(r1)
	l.lwz	r24, 1196(r1)
	l.lwz	r26, 1200(r1)
	l.lwz	r28, 1204(r1)
	l.lwz	r30, 1208(r1)
	l.lwz	r2, 1212(r1)
	l.lwz	r9, 1216(r1)
	l.jr	r9
	l.addi	r1, r1, 1220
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
