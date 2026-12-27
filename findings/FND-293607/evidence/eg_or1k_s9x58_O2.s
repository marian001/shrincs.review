	.file	"probe_eg.c"
	.section	.text
	.global	__muldi3
	.align 4
	.type	secp256k1_u128_accum_mul, @function
secp256k1_u128_accum_mul:
	l.addi	r1, r1, -40
	l.sw	12(r1), r20
	l.or	r20, r5, r5
	l.sw	4(r1), r16
	l.sw	16(r1), r22
	l.sw	24(r1), r26
	l.or	r22, r6, r6
	l.or	r26, r4, r4
	l.or	r6, r7, r7
	l.or	r4, r20, r20
	l.movhi	r5, hi(0)
	l.or	r16, r3, r3
	l.movhi	r3, hi(0)
	l.sw	36(r1), r9
	l.sw	8(r1), r18
	l.sw	20(r1), r24
	l.or	r18, r7, r7
	l.sw	28(r1), r28
	l.sw	32(r1), r30
	l.jal	__muldi3
	l.sw	0(r1), r14
	l.or	r4, r20, r20
	l.movhi	r5, hi(0)
	l.or	r6, r22, r22
	l.movhi	r3, hi(0)
	l.or	r30, r11, r11
	l.jal	__muldi3
	l.or	r24, r12, r12
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.or	r6, r26, r26
	l.movhi	r3, hi(0)
	l.or	r20, r12, r12
	l.jal	__muldi3
	l.or	r28, r11, r11
	l.add	r17, r20, r30
	l.sfltu	r17, r30
	l.add	r18, r17, r12
	l.bf	.L5
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L5:
	l.sfltu	r18, r17
	l.lwz	r14, 4(r16)
	l.ori	r17, r0, 1
	l.bf	.L6
	l.add	r14, r14, r24
	l.movhi	r17, hi(0)
.L6:
	l.sfltu	r14, r24
	l.ori	r30, r0, 1
	l.bf	.L7
	l.lwz	r19, 0(r16)
	l.movhi	r30, hi(0)
.L7:
	l.add	r19, r18, r19
	l.add	r30, r30, r19
	l.or	r4, r22, r22
	l.sw	0(r16), r30
	l.sw	4(r16), r14
	l.movhi	r5, hi(0)
	l.or	r6, r26, r26
	l.movhi	r3, hi(0)
	l.add	r20, r17, r21
	l.jal	__muldi3
	l.or	r22, r11, r11
	l.lwz	r21, 12(r16)
	l.add	r21, r12, r21
	l.add	r17, r21, r28
	l.sfltu	r21, r12
	l.add	r19, r17, r22
	l.bf	.L8
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L8:
	l.lwz	r23, 8(r16)
	l.sfltu	r17, r21
	l.add	r11, r11, r23
	l.bf	.L9
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L9:
	l.sfltu	r19, r17
	l.add	r25, r25, r11
	l.add	r17, r19, r20
	l.bf	.L10
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L10:
	l.add	r23, r23, r25
	l.sfltu	r17, r19
	l.add	r19, r21, r23
	l.bf	.L11
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L11:
	l.sfgtu	r18, r30
	l.add	r21, r21, r19
	l.bf	.L2
	l.ori	r19, r0, 1
	l.sfne	r18, r30
	l.bnf	.L15
	l.sfgtu	r24, r14
	l.movhi	r19, hi(0)
.L2:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L4
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L4:
	l.add	r17, r17, r21
	l.sw	8(r16), r17
	l.sw	12(r16), r19
	l.lwz	r14, 0(r1)
	l.lwz	r16, 4(r1)
	l.lwz	r18, 8(r1)
	l.lwz	r20, 12(r1)
	l.lwz	r22, 16(r1)
	l.lwz	r24, 20(r1)
	l.lwz	r26, 24(r1)
	l.lwz	r28, 28(r1)
	l.lwz	r30, 32(r1)
	l.lwz	r9, 36(r1)
	l.jr	r9
	l.addi	r1, r1, 40
.L15:
	l.bf	.L2
	 l.nop

	l.j	.L2
	l.movhi	r19, hi(0)
	.size	secp256k1_u128_accum_mul, .-secp256k1_u128_accum_mul
	.align 4
	.type	p521_fe_impl_normalizes_to_zero, @function
p521_fe_impl_normalizes_to_zero:
	l.addi	r1, r1, -12
	l.ori	r17, r0, 25
	l.lwz	r12, 64(r3)
	l.srl	r17, r12, r17
	l.lwz	r19, 4(r3)
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.sw	0(r1), r16
	l.sw	4(r1), r18
	l.sw	8(r1), r9
	l.bf	.L17
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L17:
	l.lwz	r21, 0(r3)
	l.ori	r18, r0, 26
	l.add	r17, r17, r21
	l.srl	r21, r17, r18
	l.lwz	r23, 12(r3)
	l.add	r23, r21, r23
	l.sfltu	r23, r21
	l.bf	.L18
	l.ori	r16, r0, 1
	l.movhi	r16, hi(0)
.L18:
	l.lwz	r21, 8(r3)
	l.add	r16, r16, r21
	l.srl	r21, r16, r18
	l.lwz	r4, 20(r3)
	l.add	r4, r21, r4
	l.sfltu	r4, r21
	l.bf	.L19
	l.ori	r9, r0, 1
	l.movhi	r9, hi(0)
.L19:
	l.lwz	r21, 16(r3)
	l.add	r9, r9, r21
	l.srl	r21, r9, r18
	l.lwz	r6, 28(r3)
	l.add	r6, r21, r6
	l.sfltu	r6, r21
	l.bf	.L20
	l.ori	r5, r0, 1
	l.movhi	r5, hi(0)
.L20:
	l.lwz	r21, 24(r3)
	l.add	r5, r5, r21
	l.srl	r21, r5, r18
	l.lwz	r8, 36(r3)
	l.add	r8, r21, r8
	l.sfltu	r8, r21
	l.bf	.L21
	l.ori	r7, r0, 1
	l.movhi	r7, hi(0)
.L21:
	l.lwz	r21, 32(r3)
	l.add	r7, r7, r21
	l.srl	r21, r7, r18
	l.lwz	r15, 44(r3)
	l.add	r15, r21, r15
	l.sfltu	r15, r21
	l.bf	.L22
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L22:
	l.lwz	r21, 40(r3)
	l.add	r11, r11, r21
	l.srl	r21, r11, r18
	l.lwz	r29, 52(r3)
	l.add	r29, r21, r29
	l.sfltu	r29, r21
	l.bf	.L23
	l.ori	r13, r0, 1
	l.movhi	r13, hi(0)
.L23:
	l.lwz	r21, 48(r3)
	l.add	r13, r13, r21
	l.srl	r21, r13, r18
	l.lwz	r25, 60(r3)
	l.add	r25, r21, r25
	l.sfltu	r25, r21
	l.bf	.L24
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L24:
	l.lwz	r21, 56(r3)
	l.add	r27, r27, r21
	l.and	r21, r17, r27
	l.and	r31, r19, r25
	l.and	r21, r21, r16
	l.or	r17, r17, r16
	l.and	r31, r31, r23
	l.and	r21, r21, r9
	l.or	r17, r17, r9
	l.or	r23, r19, r23
	l.and	r31, r31, r4
	l.and	r19, r21, r5
	l.srl	r16, r27, r18
	l.or	r17, r17, r5
	l.or	r21, r23, r4
	l.and	r19, r19, r7
	l.and	r23, r31, r6
	l.or	r17, r17, r7
	l.lwz	r7, 68(r3)
	l.add	r7, r16, r7
	l.or	r21, r21, r6
	l.and	r19, r19, r11
	l.and	r23, r23, r8
	l.movhi	r6, hi(67043328)
	l.movhi	r31, hi(33488896)
	l.sfltu	r7, r16
	l.or	r17, r17, r11
	l.ori	r6, r6, 65535
	l.ori	r31, r31, 65535
	l.or	r21, r21, r8
	l.and	r23, r23, r15
	l.and	r19, r19, r13
	l.bf	.L25
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L25:
	l.or	r21, r21, r15
	l.and	r23, r23, r29
	l.and	r19, r19, r6
	l.and	r12, r12, r31
	l.xori	r23, r23, -1
	l.or	r17, r17, r13
	l.or	r21, r21, r29
	l.xor	r19, r19, r6
	l.add	r12, r11, r12
	l.or	r21, r21, r25
	l.or	r19, r19, r23
	l.or	r17, r17, r27
	l.movhi	r25, hi(0)
	l.and	r17, r17, r6
	l.xor	r31, r12, r31
	l.xori	r23, r7, -1
	l.sfeq	r19, r25
	l.or	r12, r12, r17
	l.or	r31, r31, r23
	l.or	r7, r7, r21
	l.bf	.L26
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L26:
	l.sfeq	r31, r25
	l.or	r12, r12, r7
	l.bf	.L27
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L27:
	l.sfeq	r12, r25
	l.and	r17, r17, r19
	l.bf	.L28
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L28:
	l.or	r11, r11, r17
	l.lwz	r16, 0(r1)
	l.lwz	r18, 4(r1)
	l.lwz	r9, 8(r1)
	l.jr	r9
	l.addi	r1, r1, 12
	.size	p521_fe_impl_normalizes_to_zero, .-p521_fe_impl_normalizes_to_zero
	.align 4
	.type	p521_fe_unpack_words, @function
p521_fe_unpack_words:
	l.movhi	r17, hi(67043328)
	l.ori	r17, r17, 65535
	l.lwz	r19, 0(r4)
	l.and	r19, r19, r17
	l.lwz	r21, 4(r4)
	l.ori	r27, r0, 26
	l.sw	0(r3), r19
	l.sw	4(r3), r21
	l.ori	r29, r0, 6
	l.lwz	r23, 12(r4)
	l.lwz	r19, 8(r4)
	l.srl	r25, r23, r27
	l.sll	r19, r19, r29
	l.lwz	r21, 0(r4)
	l.sll	r23, r23, r29
	l.or	r19, r25, r19
	l.srl	r21, r21, r27
	l.or	r21, r21, r23
	l.and	r19, r19, r17
	l.sw	8(r3), r19
	l.sw	12(r3), r21
	l.ori	r27, r0, 20
	l.ori	r29, r0, 12
	l.lwz	r23, 20(r4)
	l.lwz	r19, 16(r4)
	l.srl	r25, r23, r27
	l.sll	r19, r19, r29
	l.lwz	r21, 8(r4)
	l.sll	r23, r23, r29
	l.or	r19, r25, r19
	l.srl	r21, r21, r27
	l.or	r21, r21, r23
	l.and	r19, r19, r17
	l.sw	16(r3), r19
	l.sw	20(r3), r21
	l.ori	r27, r0, 14
	l.ori	r29, r0, 18
	l.lwz	r23, 28(r4)
	l.lwz	r19, 24(r4)
	l.srl	r25, r23, r27
	l.sll	r19, r19, r29
	l.lwz	r21, 16(r4)
	l.sll	r23, r23, r29
	l.or	r19, r25, r19
	l.srl	r21, r21, r27
	l.or	r21, r21, r23
	l.and	r19, r19, r17
	l.sw	24(r3), r19
	l.sw	28(r3), r21
	l.ori	r27, r0, 8
	l.ori	r29, r0, 24
	l.lwz	r23, 36(r4)
	l.lwz	r19, 32(r4)
	l.srl	r25, r23, r27
	l.sll	r19, r19, r29
	l.lwz	r21, 24(r4)
	l.sll	r23, r23, r29
	l.or	r19, r25, r19
	l.srl	r21, r21, r27
	l.or	r21, r21, r23
	l.and	r19, r19, r17
	l.sw	32(r3), r19
	l.sw	36(r3), r21
	l.ori	r27, r0, 2
	l.ori	r29, r0, 30
	l.lwz	r23, 44(r4)
	l.lwz	r19, 40(r4)
	l.srl	r25, r23, r27
	l.sll	r19, r19, r29
	l.lwz	r21, 32(r4)
	l.sll	r23, r23, r29
	l.or	r19, r25, r19
	l.srl	r21, r21, r27
	l.or	r21, r21, r23
	l.and	r19, r19, r17
	l.sw	44(r3), r21
	l.sw	40(r3), r19
	l.ori	r27, r0, 28
	l.ori	r29, r0, 4
	l.lwz	r23, 40(r4)
	l.lwz	r25, 52(r4)
	l.srl	r21, r23, r27
	l.sll	r25, r25, r29
	l.sll	r23, r23, r29
	l.or	r21, r21, r25
	l.lwz	r19, 44(r4)
	l.srl	r19, r19, r27
	l.or	r19, r23, r19
	l.and	r21, r21, r17
	l.sw	48(r3), r21
	l.ori	r27, r0, 22
	l.sw	52(r3), r19
	l.ori	r29, r0, 10
	l.lwz	r23, 48(r4)
	l.lwz	r25, 60(r4)
	l.srl	r21, r23, r27
	l.sll	r25, r25, r29
	l.lwz	r19, 52(r4)
	l.or	r21, r21, r25
	l.sll	r23, r23, r29
	l.srl	r19, r19, r27
	l.or	r19, r23, r19
	l.and	r17, r21, r17
	l.sw	56(r3), r17
	l.sw	60(r3), r19
	l.ori	r25, r0, 16
	l.lwz	r17, 68(r4)
	l.movhi	r23, hi(33488896)
	l.sll	r17, r17, r25
	l.lwz	r19, 56(r4)
	l.lhz	r21, 60(r4)
	l.and	r17, r17, r23
	l.sll	r23, r19, r25
	l.srl	r19, r19, r25
	l.or	r21, r23, r21
	l.or	r17, r17, r19
	l.sw	64(r3), r17
	l.jr	r9
	l.sw	68(r3), r21
	.size	p521_fe_unpack_words, .-p521_fe_unpack_words
	.align 4
	.type	p521_fe_impl_half, @function
p521_fe_impl_half:
	l.addi	r1, r1, -72
	l.sw	64(r1), r2
	l.lwz	r27, 4(r3)
	l.movhi	r2, hi(0)
	l.andi	r25, r27, 1
	l.sw	28(r1), r14
	l.sw	32(r1), r16
	l.sw	36(r1), r18
	l.sw	40(r1), r20
	l.sw	44(r1), r22
	l.sw	48(r1), r24
	l.sw	52(r1), r26
	l.sw	56(r1), r28
	l.sw	60(r1), r30
	l.sw	68(r1), r9
	l.sfne	r2, r25
	l.lwz	r19, 12(r3)
	l.ori	r5, r0, 1
	l.sub	r8, r19, r25
	l.bf	.L33
	l.lwz	r17, 20(r3)
	l.movhi	r5, hi(0)
.L33:
	l.sfltu	r8, r19
	l.sub	r11, r17, r25
	l.ori	r30, r0, 1
	l.bf	.L34
	l.lwz	r19, 28(r3)
	l.movhi	r30, hi(0)
.L34:
	l.sfltu	r11, r17
	l.sub	r12, r19, r25
	l.ori	r26, r0, 1
	l.bf	.L35
	l.lwz	r17, 36(r3)
	l.movhi	r26, hi(0)
.L35:
	l.sfltu	r12, r19
	l.sub	r15, r17, r25
	l.ori	r23, r0, 1
	l.bf	.L36
	l.lwz	r19, 44(r3)
	l.movhi	r23, hi(0)
.L36:
	l.sfltu	r15, r17
	l.sub	r13, r19, r25
	l.ori	r21, r0, 1
	l.bf	.L37
	l.lwz	r17, 52(r3)
	l.movhi	r21, hi(0)
.L37:
	l.sfltu	r13, r19
	l.sub	r31, r17, r25
	l.ori	r19, r0, 1
	l.bf	.L38
	l.lwz	r6, 60(r3)
	l.movhi	r19, hi(0)
.L38:
	l.sfltu	r31, r17
	l.sub	r29, r6, r25
	l.sub	r7, r2, r25
	l.bf	.L39
	l.ori	r4, r0, 1
	l.movhi	r4, hi(0)
.L39:
	l.sfltu	r29, r6
	l.lwz	r17, 68(r3)
	l.sub	r2, r2, r5
	l.sub	r17, r17, r25
	l.bf	.L40
	l.ori	r6, r0, 1
	l.movhi	r6, hi(0)
.L40:
	l.movhi	r16, hi(67043328)
	l.sfltu	r17, r7
	l.ori	r16, r16, 65535
	l.add	r5, r27, r7
	l.and	r16, r2, r16
	l.bf	.L41
	l.ori	r7, r0, 1
	l.movhi	r7, hi(0)
.L41:
	l.movhi	r25, hi(33488896)
	l.ori	r25, r25, 65535
	l.sfltu	r5, r27
	l.and	r2, r2, r25
	l.lwz	r9, 8(r3)
	l.lwz	r14, 16(r3)
	l.lwz	r28, 24(r3)
	l.lwz	r24, 32(r3)
	l.lwz	r22, 40(r3)
	l.lwz	r20, 48(r3)
	l.add	r9, r9, r16
	l.add	r14, r14, r16
	l.add	r28, r28, r16
	l.add	r24, r24, r16
	l.add	r22, r22, r16
	l.add	r20, r20, r16
	l.ori	r25, r0, 1
	l.bf	.L42
	l.lwz	r18, 0(r3)
	l.movhi	r25, hi(0)
.L42:
	l.add	r18, r18, r16
	l.add	r25, r25, r18
	l.lwz	r18, 64(r3)
	l.add	r2, r2, r18
	l.add	r30, r30, r9
	l.add	r7, r7, r2
	l.lwz	r9, 56(r3)
	l.ori	r2, r0, 31
	l.add	r9, r9, r16
	l.add	r6, r6, r9
	l.sll	r9, r25, r2
	l.sll	r2, r30, r2
	l.sw	4(r1), r2
	l.add	r26, r26, r14
	l.ori	r2, r0, 31
	l.sll	r2, r26, r2
	l.sw	8(r1), r2
	l.add	r23, r23, r28
	l.ori	r2, r0, 31
	l.sll	r2, r23, r2
	l.sw	12(r1), r2
	l.add	r21, r21, r24
	l.ori	r2, r0, 31
	l.sll	r2, r21, r2
	l.sw	16(r1), r2
	l.add	r19, r19, r22
	l.ori	r2, r0, 31
	l.sll	r2, r19, r2
	l.sw	20(r1), r2
	l.add	r4, r4, r20
	l.ori	r2, r0, 31
	l.ori	r16, r0, 25
	l.sll	r2, r4, r2
	l.movhi	r27, hi(33554432)
	l.sw	0(r1), r9
	l.sw	24(r1), r2
	l.ori	r9, r0, 1
	l.sll	r18, r31, r16
	l.ori	r2, r0, 25
	l.sll	r22, r8, r16
	l.sll	r14, r11, r16
	l.sll	r28, r12, r16
	l.sll	r24, r15, r16
	l.sll	r20, r13, r16
	l.srl	r30, r30, r9
	l.srl	r26, r26, r9
	l.and	r18, r18, r27
	l.srl	r4, r4, r9
	l.sll	r16, r29, r16
	l.srl	r5, r5, r9
	l.srl	r25, r25, r9
	l.srl	r8, r8, r9
	l.srl	r11, r11, r9
	l.srl	r12, r12, r9
	l.srl	r23, r23, r9
	l.srl	r15, r15, r9
	l.srl	r21, r21, r9
	l.srl	r13, r13, r9
	l.srl	r19, r19, r9
	l.srl	r31, r31, r9
	l.sll	r9, r17, r2
	l.and	r22, r22, r27
	l.and	r14, r14, r27
	l.and	r28, r28, r27
	l.and	r24, r24, r27
	l.and	r20, r20, r27
	l.and	r16, r16, r27
	l.add	r19, r18, r19
	l.and	r9, r9, r27
	l.ori	r18, r0, 1
	l.ori	r27, r0, 31
	l.add	r16, r16, r4
	l.add	r25, r25, r22
	l.sll	r4, r6, r27
	l.lwz	r22, 4(r1)
	l.add	r21, r20, r21
	l.srl	r29, r29, r18
	l.lwz	r20, 20(r1)
	l.srl	r6, r6, r18
	l.lwz	r2, 0(r1)
	l.or	r8, r22, r8
	l.or	r5, r2, r5
	l.add	r22, r14, r30
	l.add	r23, r24, r23
	l.add	r14, r28, r26
	l.lwz	r30, 8(r1)
	l.lwz	r26, 12(r1)
	l.lwz	r24, 16(r1)
	l.or	r11, r30, r11
	l.or	r12, r26, r12
	l.or	r15, r24, r15
	l.or	r13, r20, r13
	l.sll	r27, r7, r27
	l.lwz	r20, 24(r1)
	l.srl	r17, r17, r18
	l.or	r31, r20, r31
	l.add	r9, r9, r6
	l.or	r29, r4, r29
	l.sw	8(r3), r22
	l.sw	16(r3), r14
	l.sw	48(r3), r16
	l.srl	r7, r7, r18
	l.sw	56(r3), r9
	l.sw	0(r3), r25
	l.sw	4(r3), r5
	l.sw	12(r3), r8
	l.sw	20(r3), r11
	l.sw	24(r3), r23
	l.sw	28(r3), r12
	l.sw	32(r3), r21
	l.sw	36(r3), r15
	l.sw	40(r3), r19
	l.sw	44(r3), r13
	l.sw	52(r3), r31
	l.or	r17, r17, r27
	l.sw	60(r3), r29
	l.sw	68(r3), r17
	l.sw	64(r3), r7
	l.lwz	r14, 28(r1)
	l.lwz	r16, 32(r1)
	l.lwz	r18, 36(r1)
	l.lwz	r20, 40(r1)
	l.lwz	r22, 44(r1)
	l.lwz	r24, 48(r1)
	l.lwz	r26, 52(r1)
	l.lwz	r28, 56(r1)
	l.lwz	r30, 60(r1)
	l.lwz	r2, 64(r1)
	l.lwz	r9, 68(r1)
	l.jr	r9
	l.addi	r1, r1, 72
	.size	p521_fe_impl_half, .-p521_fe_impl_half
	.align 4
	.type	p521_fe_sqr_inner, @function
p521_fe_sqr_inner:
	l.addi	r1, r1, -336
	l.or	r13, r4, r4
	l.lwz	r4, 4(r4)
	l.add	r19, r4, r4
	l.sw	56(r1), r19
	l.sfltu	r19, r4
	l.lwz	r17, 12(r13)
	l.add	r19, r17, r17
	l.sw	328(r1), r2
	l.sw	292(r1), r14
	l.sw	296(r1), r16
	l.sw	300(r1), r18
	l.sw	304(r1), r20
	l.sw	308(r1), r22
	l.sw	312(r1), r24
	l.sw	316(r1), r26
	l.sw	320(r1), r28
	l.sw	324(r1), r30
	l.sw	332(r1), r9
	l.sw	84(r1), r19
	l.ori	r2, r0, 1
	l.bf	.L463
	l.lwz	r21, 20(r13)
	l.movhi	r2, hi(0)
.L463:
	l.add	r25, r21, r21
	l.sw	112(r1), r25
	l.sfltu	r19, r17
	l.ori	r30, r0, 1
	l.bf	.L464
	l.lwz	r23, 28(r13)
	l.movhi	r30, hi(0)
.L464:
	l.add	r27, r23, r23
	l.sw	168(r1), r27
	l.sfltu	r25, r21
	l.ori	r26, r0, 1
	l.bf	.L465
	l.lwz	r19, 44(r13)
	l.movhi	r26, hi(0)
.L465:
	l.add	r25, r19, r19
	l.sw	204(r1), r25
	l.sfltu	r27, r23
	l.ori	r22, r0, 1
	l.bf	.L466
	l.lwz	r5, 52(r13)
	l.movhi	r22, hi(0)
.L466:
	l.add	r27, r5, r5
	l.sw	208(r1), r27
	l.sfltu	r25, r19
	l.ori	r18, r0, 1
	l.bf	.L467
	l.lwz	r14, 60(r13)
	l.movhi	r18, hi(0)
.L467:
	l.add	r25, r14, r14
	l.sw	212(r1), r25
	l.sfltu	r27, r5
	l.bf	.L468
	l.ori	r7, r0, 1
	l.movhi	r7, hi(0)
.L468:
	l.sfltu	r25, r14
	l.lwz	r24, 68(r13)
	l.add	r25, r24, r24
	l.sw	216(r1), r25
	l.bf	.L469
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L469:
	l.sfltu	r25, r24
	l.lwz	r25, 36(r13)
	l.lwz	r15, 24(r13)
	l.lwz	r28, 8(r13)
	l.lwz	r29, 16(r13)
	l.lwz	r27, 56(r13)
	l.sw	36(r1), r24
	l.sw	64(r1), r25
	l.sw	32(r1), r15
	l.lwz	r25, 48(r13)
	l.sw	96(r1), r28
	l.sw	60(r1), r29
	l.sw	12(r1), r25
	l.sw	4(r1), r27
	l.add	r20, r15, r15
	l.lwz	r6, 40(r13)
	l.or	r9, r3, r3
	l.add	r31, r28, r28
	l.add	r24, r29, r29
	l.add	r16, r6, r6
	l.add	r8, r25, r25
	l.add	r12, r27, r27
	l.bf	.L470
	l.ori	r15, r0, 1
	l.movhi	r15, hi(0)
.L470:
	l.ori	r3, r0, 30
	l.srl	r29, r17, r3
	l.srl	r27, r21, r3
	l.sw	116(r1), r17
	l.sw	100(r1), r21
	l.ori	r17, r0, 2
	l.lwz	r21, 60(r1)
	l.sll	r25, r21, r17
	l.lwz	r21, 32(r1)
	l.sw	76(r1), r25
	l.sw	88(r1), r23
	l.srl	r25, r23, r3
	l.sll	r23, r21, r17
	l.lwz	r21, 64(r1)
	l.sw	48(r1), r23
	l.sw	72(r1), r19
	l.srl	r23, r21, r3
	l.srl	r21, r19, r3
	l.or	r19, r6, r6
	l.sll	r28, r28, r17
	l.sw	20(r1), r6
	l.or	r6, r17, r17
	l.sll	r17, r19, r17
	l.sw	52(r1), r17
	l.srl	r19, r5, r3
	l.or	r17, r3, r3
	l.lwz	r3, 12(r1)
	l.sll	r3, r3, r6
	l.sw	68(r1), r5
	l.sw	80(r1), r3
	l.lwz	r3, 4(r1)
	l.sll	r5, r3, r6
	l.sw	44(r1), r14
	l.srl	r17, r14, r17
	l.sw	108(r1), r5
	l.lwz	r5, 0(r13)
	l.add	r14, r5, r5
	l.add	r2, r2, r14
	l.sw	8(r1), r2
	l.add	r2, r30, r31
	l.lwz	r3, 32(r13)
	l.add	r8, r7, r8
	l.sll	r6, r3, r6
	l.add	r16, r18, r16
	l.sw	16(r1), r2
	l.add	r20, r22, r20
	l.add	r2, r26, r24
	l.sw	148(r1), r4
	l.sw	128(r1), r9
	l.lwz	r13, 64(r13)
	l.sw	24(r1), r3
	l.sw	156(r1), r5
	l.sw	28(r1), r6
	l.sw	0(r1), r13
	l.sw	92(r1), r20
	l.sw	132(r1), r16
	l.sw	136(r1), r8
	l.sw	40(r1), r2
	l.add	r8, r11, r12
	l.sw	140(r1), r8
	l.add	r13, r13, r13
	l.lwz	r11, 28(r1)
	l.lwz	r12, 52(r1)
	l.lwz	r31, 116(r1)
	l.or	r28, r29, r28
	l.ori	r29, r0, 2
	l.add	r8, r15, r13
	l.or	r23, r23, r11
	l.sll	r16, r31, r29
	l.or	r11, r21, r12
	l.lwz	r15, 76(r1)
	l.lwz	r21, 108(r1)
	l.or	r15, r27, r15
	l.or	r17, r17, r21
	l.or	r27, r29, r29
	l.lwz	r31, 100(r1)
	l.lwz	r12, 80(r1)
	l.sll	r20, r31, r29
	l.or	r12, r19, r12
	l.lwz	r29, 88(r1)
	l.or	r6, r4, r4
	l.sll	r18, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	52(r1), r11
	l.sw	80(r1), r12
	l.sw	108(r1), r17
	l.lwz	r31, 48(r1)
	l.lwz	r29, 64(r1)
	l.or	r31, r25, r31
	l.sll	r29, r29, r27
	l.lwz	r26, 72(r1)
	l.lwz	r30, 68(r1)
	l.sll	r11, r26, r27
	l.sll	r12, r30, r27
	l.lwz	r14, 44(r1)
	l.sll	r17, r14, r27
	l.sw	196(r1), r17
	l.sw	144(r1), r8
	l.sw	76(r1), r15
	l.sw	160(r1), r20
	l.sw	48(r1), r31
	l.sw	120(r1), r18
	l.sw	28(r1), r23
	l.sw	104(r1), r29
	l.sw	124(r1), r11
	l.jal	__muldi3
	l.sw	164(r1), r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.or	r20, r12, r12
	l.lwz	r6, 156(r1)
	l.jal	__muldi3
	l.lwz	r4, 148(r1)
	l.add	r17, r12, r12
	l.sfltu	r17, r12
	l.add	r18, r17, r18
	l.bf	.L471
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L471:
	l.sfltu	r18, r17
	l.bf	.L472
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L472:
	l.add	r17, r17, r19
	l.or	r4, r16, r16
	l.lwz	r24, 36(r1)
	l.movhi	r5, hi(0)
	l.or	r6, r24, r24
	l.movhi	r3, hi(0)
	l.sw	180(r1), r17
	l.jal	__muldi3
	l.sw	252(r1), r11
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r22, r11, r11
	l.lwz	r6, 0(r1)
	l.or	r2, r12, r12
	l.jal	__muldi3
	l.sw	260(r1), r12
	l.or	r4, r24, r24
	l.movhi	r5, hi(0)
	l.or	r6, r28, r28
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.jal	__muldi3
	l.sw	200(r1), r11
	l.add	r17, r16, r22
	l.sfltu	r17, r22
	l.add	r24, r17, r12
	l.bf	.L473
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L473:
	l.sfltu	r24, r17
	l.add	r7, r2, r20
	l.bf	.L474
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L474:
	l.sfltu	r7, r20
	l.sw	152(r1), r7
	l.bf	.L475
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L475:
	l.add	r18, r18, r24
	l.add	r21, r17, r19
	l.lwz	r20, 160(r1)
	l.add	r17, r2, r18
	l.or	r4, r20, r20
	l.movhi	r5, hi(0)
	l.or	r6, r14, r14
	l.movhi	r3, hi(0)
	l.sw	184(r1), r21
	l.sw	148(r1), r17
	l.jal	__muldi3
	l.sw	220(r1), r11
	l.or	r4, r20, r20
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 4(r1)
	l.or	r20, r12, r12
	l.jal	__muldi3
	l.sw	264(r1), r12
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r4, r14, r14
	l.add	r16, r16, r18
	l.sw	224(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 76(r1)
	l.sfltu	r16, r18
	l.add	r22, r16, r12
	l.bf	.L476
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L476:
	l.sfltu	r22, r16
	l.lwz	r7, 152(r1)
	l.ori	r21, r0, 1
	l.bf	.L477
	l.add	r2, r7, r20
	l.movhi	r21, hi(0)
.L477:
	l.sfltu	r2, r7
	l.sw	256(r1), r7
	l.bf	.L478
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L478:
	l.add	r27, r21, r19
	l.lwz	r17, 148(r1)
	l.add	r17, r17, r22
	l.or	r6, r30, r30
	l.lwz	r18, 120(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r18, r18
	l.movhi	r3, hi(0)
	l.sw	188(r1), r27
	l.add	r27, r14, r17
	l.sw	152(r1), r27
	l.jal	__muldi3
	l.sw	248(r1), r11
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r30, r30
	l.or	r18, r11, r11
	l.lwz	r6, 12(r1)
	l.or	r30, r12, r12
	l.jal	__muldi3
	l.sw	268(r1), r12
	l.or	r4, r16, r16
	l.or	r21, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	244(r1), r21
	l.jal	__muldi3
	l.lwz	r6, 48(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L479
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L479:
	l.sfltu	r20, r16
	l.add	r14, r2, r30
	l.bf	.L480
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L480:
	l.sfltu	r14, r2
	l.bf	.L481
	l.ori	r30, r0, 1
	l.movhi	r30, hi(0)
.L481:
	l.lwz	r25, 152(r1)
	l.or	r6, r26, r26
	l.add	r17, r25, r20
	l.lwz	r18, 104(r1)
	l.add	r25, r29, r27
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	192(r1), r25
	l.add	r30, r30, r17
	l.jal	__muldi3
	l.sw	240(r1), r11
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r26, r26
	l.lwz	r6, 20(r1)
	l.or	r26, r11, r11
	l.jal	__muldi3
	l.sw	176(r1), r12
	l.or	r4, r16, r16
	l.or	r17, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r26
	l.sw	236(r1), r17
	l.jal	__muldi3
	l.lwz	r6, 28(r1)
	l.sfltu	r16, r26
	l.add	r18, r16, r12
	l.bf	.L482
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L482:
	l.lwz	r19, 176(r1)
	l.add	r19, r14, r19
	l.sw	172(r1), r19
	l.sfltu	r18, r16
	l.bf	.L483
	l.ori	r26, r0, 1
	l.movhi	r26, hi(0)
.L483:
	l.sfltu	r19, r14
	l.bf	.L484
	l.ori	r16, r0, 1
	l.movhi	r16, hi(0)
.L484:
	l.add	r27, r30, r18
	l.or	r6, r28, r28
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r27
	l.add	r26, r26, r29
	l.lwz	r4, 0(r1)
	l.jal	__muldi3
	l.or	r28, r11, r11
	l.or	r29, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	232(r1), r29
	l.sw	228(r1), r12
	l.lwz	r6, 76(r1)
	l.jal	__muldi3
	l.lwz	r4, 4(r1)
	l.lwz	r13, 228(r1)
	l.add	r27, r13, r12
	l.sfltu	r27, r13
	l.sw	228(r1), r27
	l.bf	.L485
	l.ori	r13, r0, 1
	l.movhi	r13, hi(0)
.L485:
	l.lwz	r29, 232(r1)
	l.add	r29, r29, r11
	l.add	r13, r13, r29
	l.lwz	r6, 156(r1)
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r4, r6, r6
	l.jal	__muldi3
	l.sw	156(r1), r13
	l.lwz	r27, 228(r1)
	l.add	r31, r27, r12
	l.sfltu	r31, r27
	l.sw	228(r1), r31
	l.bf	.L486
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L486:
	l.lwz	r13, 156(r1)
	l.add	r13, r13, r11
	l.add	r29, r29, r13
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	156(r1), r29
	l.lwz	r6, 48(r1)
	l.jal	__muldi3
	l.lwz	r4, 12(r1)
	l.lwz	r31, 228(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	228(r1), r27
	l.bf	.L487
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L487:
	l.lwz	r29, 156(r1)
	l.add	r11, r29, r11
	l.add	r29, r31, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	156(r1), r29
	l.lwz	r6, 28(r1)
	l.jal	__muldi3
	l.lwz	r4, 20(r1)
	l.lwz	r27, 228(r1)
	l.add	r12, r27, r12
	l.lwz	r29, 200(r1)
	l.sfltu	r12, r27
	l.add	r31, r12, r29
	l.ori	r27, r0, 1
	l.lwz	r29, 220(r1)
	l.bf	.L488
	l.add	r6, r31, r29
	l.movhi	r27, hi(0)
.L488:
	l.sfltu	r31, r12
	l.lwz	r29, 156(r1)
	l.lwz	r13, 224(r1)
	l.add	r29, r29, r11
	l.add	r13, r6, r13
	l.bf	.L489
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L489:
	l.sfltu	r6, r31
	l.add	r11, r27, r29
	l.lwz	r23, 248(r1)
	l.ori	r31, r0, 1
	l.bf	.L490
	l.add	r27, r13, r23
	l.movhi	r31, hi(0)
.L490:
	l.sfltu	r13, r6
	l.lwz	r21, 244(r1)
	l.add	r23, r12, r11
	l.add	r21, r27, r21
	l.bf	.L491
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L491:
	l.sfltu	r27, r13
	l.add	r31, r31, r23
	l.lwz	r19, 240(r1)
	l.ori	r23, r0, 1
	l.bf	.L492
	l.add	r19, r21, r19
	l.movhi	r23, hi(0)
.L492:
	l.sfltu	r21, r27
	l.lwz	r17, 236(r1)
	l.add	r29, r29, r31
	l.add	r17, r19, r17
	l.bf	.L493
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L493:
	l.sfltu	r19, r21
	l.add	r23, r23, r29
	l.add	r28, r17, r28
	l.bf	.L494
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L494:
	l.sfltu	r17, r19
	l.add	r27, r27, r23
	l.bf	.L495
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L495:
	l.sfltu	r28, r17
	l.lwz	r25, 252(r1)
	l.add	r23, r25, r25
	l.add	r21, r21, r27
	l.ori	r17, r0, 1
	l.bf	.L496
	l.add	r27, r28, r23
	l.movhi	r17, hi(0)
.L496:
	l.sfltu	r23, r25
	l.add	r19, r19, r21
	l.lwz	r23, 180(r1)
	l.ori	r25, r0, 1
	l.bf	.L497
	l.add	r21, r27, r23
	l.movhi	r25, hi(0)
.L497:
	l.sfltu	r27, r28
	l.add	r17, r17, r19
	l.ori	r23, r0, 1
	l.lwz	r19, 184(r1)
	l.bf	.L498
	l.add	r19, r21, r19
	l.movhi	r23, hi(0)
.L498:
	l.sfltu	r21, r27
	l.lwz	r27, 188(r1)
	l.add	r17, r17, r25
	l.add	r25, r19, r27
	l.bf	.L499
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L499:
	l.add	r17, r23, r17
	l.sfltu	r19, r21
	l.lwz	r23, 192(r1)
	l.add	r21, r25, r23
	l.bf	.L500
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L500:
	l.sfltu	r25, r19
	l.add	r17, r27, r17
	l.bf	.L501
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L501:
	l.sfltu	r21, r25
	l.add	r23, r23, r17
	l.add	r26, r21, r26
	l.bf	.L502
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L502:
	l.add	r19, r19, r23
	l.sfltu	r26, r21
	l.add	r17, r17, r19
	l.bf	.L503
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L503:
	l.lwz	r21, 148(r1)
	l.sfgtu	r24, r21
	l.add	r19, r19, r17
	l.bf	.L46
	l.ori	r17, r0, 1
	l.sfne	r24, r21
	l.bnf	.L506
	l.lwz	r7, 256(r1)
	l.movhi	r17, hi(0)
.L46:
	l.add	r17, r26, r17
	l.sfltu	r17, r26
	l.bf	.L462
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L462:
	l.lwz	r23, 152(r1)
	l.sfgtu	r22, r23
	l.add	r21, r21, r19
	l.bf	.L48
	l.ori	r19, r0, 1
	l.sfne	r22, r23
	l.bnf	.L507
	 l.nop

	l.movhi	r19, hi(0)
.L48:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L461
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L461:
	l.sfgtu	r20, r30
	l.add	r23, r23, r21
	l.bf	.L50
	l.ori	r17, r0, 1
	l.sfne	r20, r30
	l.bnf	.L508
	 l.nop

	l.movhi	r17, hi(0)
.L50:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L460
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L460:
	l.sfgtu	r18, r16
	l.add	r21, r21, r23
	l.bf	.L52
	l.ori	r19, r0, 1
	l.sfne	r18, r16
	l.bnf	.L509
	l.lwz	r25, 172(r1)
	l.movhi	r19, hi(0)
.L52:
	l.add	r20, r17, r19
.L559:
	l.sfltu	r20, r17
	l.bf	.L424
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L424:
	l.add	r24, r17, r21
	l.movhi	r17, hi(67043328)
	l.ori	r17, r17, 65535
	l.and	r17, r16, r17
	l.lwz	r26, 116(r1)
	l.lwz	r18, 56(r1)
	l.or	r6, r26, r26
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.sw	200(r1), r17
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r22, r11, r11
	l.lwz	r6, 96(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	276(r1), r12
	l.or	r4, r26, r26
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r12, r12
	l.sw	220(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 8(r1)
	l.add	r17, r18, r22
	l.ori	r25, r0, 6
	l.ori	r19, r0, 26
	l.sll	r21, r20, r25
	l.srl	r16, r16, r19
	l.sfltu	r17, r22
	l.add	r26, r17, r12
	l.or	r21, r21, r16
	l.bf	.L425
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L425:
	l.sfltu	r26, r17
	l.sw	156(r1), r24
	l.sll	r17, r24, r25
	l.srl	r19, r20, r19
	l.add	r7, r21, r28
	l.bf	.L426
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L426:
	l.sfltu	r7, r21
	l.sw	148(r1), r7
	l.or	r17, r19, r17
	l.bf	.L427
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L427:
	l.add	r17, r17, r26
	l.add	r23, r25, r23
	l.lwz	r18, 160(r1)
	l.lwz	r16, 36(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r20, r19, r17
	l.sw	160(r1), r23
	l.jal	__muldi3
	l.sw	224(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 0(r1)
	l.or	r22, r12, r12
	l.jal	__muldi3
	l.sw	280(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	228(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 76(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r24, r17, r12
	l.bf	.L428
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L428:
	l.sfltu	r24, r17
	l.lwz	r7, 148(r1)
	l.ori	r21, r0, 1
	l.bf	.L429
	l.add	r8, r7, r22
	l.movhi	r21, hi(0)
.L429:
	l.sfltu	r8, r7
	l.sw	272(r1), r7
	l.sw	148(r1), r8
	l.bf	.L430
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L430:
	l.add	r17, r20, r24
	l.add	r27, r21, r19
	l.add	r28, r2, r17
	l.lwz	r18, 120(r1)
	l.lwz	r16, 44(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	180(r1), r27
	l.sw	176(r1), r20
	l.sw	232(r1), r11
	l.jal	__muldi3
	l.sw	184(r1), r28
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 4(r1)
	l.or	r30, r12, r12
	l.jal	__muldi3
	l.sw	284(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	236(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 48(r1)
	l.sfltu	r16, r18
	l.add	r22, r16, r12
	l.bf	.L431
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L431:
	l.sfltu	r22, r16
	l.lwz	r8, 148(r1)
	l.ori	r21, r0, 1
	l.bf	.L432
	l.add	r2, r8, r30
	l.movhi	r21, hi(0)
.L432:
	l.sfltu	r2, r8
	l.sw	268(r1), r8
	l.bf	.L433
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L433:
	l.add	r17, r28, r22
	l.add	r29, r21, r19
	l.add	r28, r14, r17
	l.lwz	r18, 104(r1)
	l.lwz	r16, 68(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	188(r1), r29
	l.sw	240(r1), r11
	l.jal	__muldi3
	l.sw	192(r1), r28
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 12(r1)
	l.or	r30, r12, r12
	l.jal	__muldi3
	l.sw	288(r1), r12
	l.or	r4, r16, r16
	l.or	r25, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	264(r1), r25
	l.jal	__muldi3
	l.lwz	r6, 28(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L434
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L434:
	l.sfltu	r20, r16
	l.add	r14, r2, r30
	l.bf	.L435
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L435:
	l.sfltu	r14, r2
	l.bf	.L436
	l.ori	r30, r0, 1
	l.movhi	r30, hi(0)
.L436:
	l.add	r19, r28, r20
	l.add	r17, r17, r21
	l.lwz	r18, 204(r1)
	l.lwz	r16, 72(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	256(r1), r17
	l.add	r30, r30, r19
	l.jal	__muldi3
	l.sw	260(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r28, r11, r11
	l.lwz	r4, 20(r1)
	l.jal	__muldi3
	l.sw	152(r1), r12
	l.or	r4, r16, r16
	l.or	r21, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r28
	l.sw	252(r1), r21
	l.jal	__muldi3
	l.lwz	r6, 132(r1)
	l.sfltu	r16, r28
	l.add	r18, r16, r12
	l.bf	.L437
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L437:
	l.lwz	r25, 152(r1)
	l.add	r25, r14, r25
	l.sw	148(r1), r25
	l.sfltu	r18, r16
	l.bf	.L438
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L438:
	l.sfltu	r25, r14
	l.bf	.L439
	l.ori	r16, r0, 1
	l.movhi	r16, hi(0)
.L439:
	l.add	r27, r30, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r28, r28, r29
	l.add	r16, r16, r27
	l.lwz	r6, 8(r1)
	l.lwz	r4, 96(r1)
	l.jal	__muldi3
	l.sw	248(r1), r11
	l.or	r31, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 76(r1)
	l.sw	244(r1), r31
	l.sw	76(r1), r12
	l.jal	__muldi3
	l.lwz	r4, 0(r1)
	l.lwz	r27, 76(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	204(r1), r29
	l.bf	.L440
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L440:
	l.lwz	r31, 244(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	76(r1), r27
	l.lwz	r6, 48(r1)
	l.jal	__muldi3
	l.lwz	r4, 4(r1)
	l.lwz	r29, 204(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	204(r1), r31
	l.bf	.L441
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L441:
	l.lwz	r27, 76(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	76(r1), r29
	l.lwz	r6, 28(r1)
	l.jal	__muldi3
	l.lwz	r4, 12(r1)
	l.lwz	r31, 204(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	204(r1), r27
	l.bf	.L442
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L442:
	l.lwz	r29, 76(r1)
	l.add	r11, r29, r11
	l.add	r29, r31, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 132(r1)
	l.sw	76(r1), r29
	l.jal	__muldi3
	l.lwz	r4, 20(r1)
	l.lwz	r27, 204(r1)
	l.add	r12, r27, r12
	l.lwz	r31, 220(r1)
	l.sfltu	r12, r27
	l.add	r6, r12, r31
	l.ori	r27, r0, 1
	l.lwz	r31, 224(r1)
	l.bf	.L443
	l.add	r31, r6, r31
	l.movhi	r27, hi(0)
.L443:
	l.sfltu	r6, r12
	l.lwz	r29, 76(r1)
	l.lwz	r15, 228(r1)
	l.add	r29, r29, r11
	l.add	r12, r31, r15
	l.bf	.L444
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L444:
	l.sfltu	r31, r6
	l.add	r29, r27, r29
	l.lwz	r15, 232(r1)
	l.ori	r6, r0, 1
	l.bf	.L445
	l.add	r27, r12, r15
	l.movhi	r6, hi(0)
.L445:
	l.sfltu	r12, r31
	l.lwz	r31, 236(r1)
	l.add	r11, r11, r29
	l.add	r29, r27, r31
	l.bf	.L446
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L446:
	l.sfltu	r27, r12
	l.add	r6, r6, r11
	l.lwz	r15, 240(r1)
	l.ori	r11, r0, 1
	l.bf	.L447
	l.add	r12, r29, r15
	l.movhi	r11, hi(0)
.L447:
	l.sfltu	r29, r27
	l.lwz	r25, 264(r1)
	l.add	r31, r31, r6
	l.add	r25, r12, r25
	l.bf	.L448
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L448:
	l.sfltu	r12, r29
	l.add	r11, r11, r31
	l.lwz	r23, 260(r1)
	l.ori	r31, r0, 1
	l.bf	.L449
	l.add	r29, r25, r23
	l.movhi	r31, hi(0)
.L449:
	l.sfltu	r25, r12
	l.add	r23, r27, r11
	l.lwz	r21, 252(r1)
	l.ori	r27, r0, 1
	l.bf	.L450
	l.add	r21, r29, r21
	l.movhi	r27, hi(0)
.L450:
	l.sfltu	r29, r25
	l.add	r31, r31, r23
	l.lwz	r19, 248(r1)
	l.ori	r23, r0, 1
	l.bf	.L451
	l.add	r19, r21, r19
	l.movhi	r23, hi(0)
.L451:
	l.sfltu	r21, r29
	l.add	r27, r27, r31
	l.lwz	r25, 160(r1)
	l.ori	r31, r0, 1
	l.bf	.L452
	l.add	r25, r19, r25
	l.movhi	r31, hi(0)
.L452:
	l.sfltu	r19, r21
	l.add	r23, r23, r27
	l.ori	r29, r0, 1
	l.lwz	r27, 180(r1)
	l.bf	.L453
	l.add	r27, r25, r27
	l.movhi	r29, hi(0)
.L453:
	l.sfltu	r25, r19
	l.add	r31, r31, r23
	l.lwz	r13, 188(r1)
	l.ori	r23, r0, 1
	l.bf	.L454
	l.add	r21, r27, r13
	l.movhi	r23, hi(0)
.L454:
	l.sfltu	r27, r25
	l.lwz	r17, 256(r1)
	l.add	r29, r29, r31
	l.add	r19, r21, r17
	l.bf	.L455
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L455:
	l.sfltu	r21, r27
	l.add	r17, r23, r29
	l.add	r28, r19, r28
	l.bf	.L456
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L456:
	l.add	r25, r25, r17
	l.sfltu	r19, r21
	l.ori	r17, r0, 26
	l.lwz	r21, 156(r1)
	l.srl	r17, r21, r17
	l.bf	.L457
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L457:
	l.sfltu	r28, r19
	l.add	r23, r23, r25
	l.add	r17, r28, r17
	l.bf	.L458
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L458:
	l.add	r21, r21, r23
	l.sfltu	r17, r28
	l.add	r19, r19, r21
	l.bf	.L459
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L459:
	l.lwz	r23, 176(r1)
	l.sfgtu	r26, r23
	l.add	r21, r21, r19
	l.lwz	r8, 268(r1)
	l.bf	.L54
	l.ori	r19, r0, 1
	l.sfne	r26, r23
	l.bnf	.L510
	l.lwz	r7, 272(r1)
	l.movhi	r19, hi(0)
.L54:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L423
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L423:
	l.add	r23, r23, r21
	l.lwz	r21, 184(r1)
	l.sfgtu	r24, r21
	l.bf	.L56
	l.ori	r17, r0, 1
	l.sfne	r24, r21
	l.bnf	.L511
	 l.nop

	l.movhi	r17, hi(0)
.L56:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L422
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L422:
	l.add	r21, r21, r23
	l.lwz	r23, 192(r1)
	l.sfgtu	r22, r23
	l.bf	.L58
	l.ori	r19, r0, 1
	l.sfne	r22, r23
	l.bnf	.L512
	 l.nop

	l.movhi	r19, hi(0)
.L58:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L421
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L421:
	l.sfgtu	r20, r30
	l.add	r23, r23, r21
	l.bf	.L60
	l.ori	r17, r0, 1
	l.sfne	r20, r30
	l.bnf	.L513
	 l.nop

	l.movhi	r17, hi(0)
.L60:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L420
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L420:
	l.sfgtu	r18, r16
	l.add	r21, r21, r23
	l.bf	.L62
	l.ori	r19, r0, 1
	l.sfne	r18, r16
	l.bnf	.L514
	l.lwz	r25, 148(r1)
	l.movhi	r19, hi(0)
.L62:
	l.add	r20, r17, r19
.L558:
	l.sfltu	r20, r17
	l.bf	.L384
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L384:
	l.add	r26, r17, r21
	l.movhi	r17, hi(67043328)
	l.ori	r17, r17, 65535
	l.and	r17, r16, r17
	l.lwz	r24, 100(r1)
	l.lwz	r18, 56(r1)
	l.or	r6, r24, r24
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.sw	188(r1), r17
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r22, r11, r11
	l.lwz	r6, 60(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	264(r1), r12
	l.or	r6, r24, r24
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r12, r12
	l.sw	192(r1), r11
	l.jal	__muldi3
	l.lwz	r4, 8(r1)
	l.add	r17, r18, r22
	l.ori	r25, r0, 6
	l.ori	r19, r0, 26
	l.sll	r21, r20, r25
	l.srl	r16, r16, r19
	l.sfltu	r17, r22
	l.add	r24, r17, r12
	l.or	r21, r21, r16
	l.bf	.L385
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L385:
	l.sfltu	r24, r17
	l.sw	132(r1), r26
	l.sll	r17, r26, r25
	l.srl	r19, r20, r19
	l.add	r7, r21, r28
	l.bf	.L386
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L386:
	l.sfltu	r7, r21
	l.sw	76(r1), r7
	l.or	r17, r19, r17
	l.bf	.L387
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L387:
	l.add	r17, r17, r24
	l.lwz	r16, 116(r1)
	l.add	r23, r25, r23
	l.or	r6, r16, r16
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r18, r19, r17
	l.sw	152(r1), r23
	l.jal	__muldi3
	l.sw	204(r1), r11
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r22, r11, r11
	l.or	r16, r12, r12
	l.sw	268(r1), r12
	l.jal	__muldi3
	l.lwz	r6, 96(r1)
	l.add	r17, r12, r12
	l.sfltu	r17, r12
	l.add	r22, r17, r22
	l.bf	.L388
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L388:
	l.sfltu	r22, r17
	l.lwz	r7, 76(r1)
	l.ori	r23, r0, 1
	l.bf	.L389
	l.add	r8, r7, r16
	l.movhi	r23, hi(0)
.L389:
	l.sfltu	r8, r7
	l.sw	260(r1), r7
	l.sw	76(r1), r8
	l.bf	.L390
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L390:
	l.add	r17, r18, r22
	l.add	r28, r19, r17
	l.add	r25, r23, r21
	l.lwz	r20, 120(r1)
	l.lwz	r16, 36(r1)
	l.or	r6, r20, r20
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	160(r1), r25
	l.sw	156(r1), r18
	l.sw	256(r1), r11
	l.jal	__muldi3
	l.sw	176(r1), r28
	l.or	r6, r20, r20
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 0(r1)
	l.or	r30, r12, r12
	l.jal	__muldi3
	l.sw	272(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	220(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 48(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L391
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L391:
	l.sfltu	r20, r16
	l.lwz	r8, 76(r1)
	l.ori	r21, r0, 1
	l.bf	.L392
	l.add	r15, r8, r30
	l.movhi	r21, hi(0)
.L392:
	l.sfltu	r15, r8
	l.sw	252(r1), r8
	l.sw	76(r1), r15
	l.bf	.L393
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L393:
	l.add	r17, r28, r20
	l.add	r29, r21, r19
	l.add	r30, r2, r17
	l.lwz	r28, 104(r1)
	l.lwz	r16, 44(r1)
	l.or	r6, r28, r28
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	180(r1), r29
	l.sw	248(r1), r11
	l.jal	__muldi3
	l.sw	184(r1), r30
	l.or	r6, r28, r28
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r26, r11, r11
	l.lwz	r4, 4(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	276(r1), r12
	l.or	r4, r16, r16
	l.or	r21, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r26
	l.sw	244(r1), r21
	l.jal	__muldi3
	l.lwz	r6, 28(r1)
	l.sfltu	r16, r26
	l.add	r18, r16, r12
	l.bf	.L394
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L394:
	l.sfltu	r18, r16
	l.lwz	r15, 76(r1)
	l.add	r2, r15, r28
	l.bf	.L395
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L395:
	l.sfltu	r2, r15
	l.sw	240(r1), r15
	l.bf	.L396
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L396:
	l.add	r17, r30, r18
	l.lwz	r16, 68(r1)
	l.lwz	r30, 124(r1)
	l.or	r4, r16, r16
	l.or	r6, r30, r30
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r28, r28, r27
	l.add	r14, r14, r17
	l.jal	__muldi3
	l.sw	236(r1), r11
	l.or	r6, r30, r30
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r30, r11, r11
	l.lwz	r4, 12(r1)
	l.jal	__muldi3
	l.sw	120(r1), r12
	l.or	r4, r16, r16
	l.or	r17, r11, r11
	l.or	r26, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r30
	l.sw	232(r1), r17
	l.jal	__muldi3
	l.lwz	r6, 52(r1)
	l.sfltu	r26, r30
	l.add	r16, r26, r12
	l.bf	.L397
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L397:
	l.lwz	r25, 120(r1)
	l.add	r25, r2, r25
	l.sfltu	r16, r26
	l.sw	116(r1), r25
	l.bf	.L398
	l.ori	r26, r0, 1
	l.movhi	r26, hi(0)
.L398:
	l.sfltu	r25, r2
	l.bf	.L399
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L399:
	l.add	r27, r14, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r31
	l.add	r31, r29, r27
	l.sw	76(r1), r31
	l.lwz	r6, 60(r1)
	l.lwz	r4, 8(r1)
	l.jal	__muldi3
	l.or	r30, r11, r11
	l.or	r31, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 48(r1)
	l.sw	228(r1), r31
	l.sw	48(r1), r12
	l.jal	__muldi3
	l.lwz	r4, 0(r1)
	l.lwz	r27, 48(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	224(r1), r29
	l.bf	.L400
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L400:
	l.lwz	r31, 228(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.lwz	r6, 96(r1)
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r4, r6, r6
	l.jal	__muldi3
	l.sw	48(r1), r27
	l.lwz	r29, 224(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	96(r1), r31
	l.bf	.L401
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L401:
	l.lwz	r27, 48(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	48(r1), r29
	l.lwz	r6, 28(r1)
	l.jal	__muldi3
	l.lwz	r4, 4(r1)
	l.lwz	r31, 96(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	96(r1), r27
	l.bf	.L402
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L402:
	l.lwz	r29, 48(r1)
	l.add	r11, r29, r11
	l.add	r29, r31, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 52(r1)
	l.sw	48(r1), r29
	l.jal	__muldi3
	l.lwz	r4, 12(r1)
	l.lwz	r27, 96(r1)
	l.add	r12, r27, r12
	l.lwz	r31, 192(r1)
	l.sfltu	r12, r27
	l.add	r6, r12, r31
	l.ori	r27, r0, 1
	l.lwz	r31, 204(r1)
	l.bf	.L403
	l.add	r31, r6, r31
	l.movhi	r27, hi(0)
.L403:
	l.sfltu	r6, r12
	l.lwz	r29, 48(r1)
	l.lwz	r13, 220(r1)
	l.add	r29, r29, r11
	l.add	r12, r31, r13
	l.bf	.L404
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L404:
	l.sfltu	r31, r6
	l.add	r29, r27, r29
	l.lwz	r23, 248(r1)
	l.ori	r27, r0, 1
	l.bf	.L405
	l.add	r23, r12, r23
	l.movhi	r27, hi(0)
.L405:
	l.sfltu	r12, r31
	l.add	r11, r11, r29
	l.lwz	r21, 244(r1)
	l.ori	r31, r0, 1
	l.bf	.L406
	l.add	r29, r23, r21
	l.movhi	r31, hi(0)
.L406:
	l.lwz	r19, 236(r1)
	l.sfltu	r23, r12
	l.add	r21, r27, r11
	l.add	r27, r29, r19
	l.bf	.L407
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L407:
	l.sfltu	r29, r23
	l.add	r31, r31, r21
	l.lwz	r17, 232(r1)
	l.ori	r21, r0, 1
	l.bf	.L408
	l.add	r17, r27, r17
	l.movhi	r21, hi(0)
.L408:
	l.sfltu	r27, r29
	l.add	r23, r19, r31
	l.add	r30, r17, r30
	l.bf	.L409
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L409:
	l.sfltu	r17, r27
	l.add	r21, r21, r23
	l.bf	.L410
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L410:
	l.sfltu	r30, r17
	l.lwz	r25, 256(r1)
	l.add	r27, r25, r25
	l.add	r19, r19, r21
	l.ori	r17, r0, 1
	l.bf	.L411
	l.add	r21, r30, r27
	l.movhi	r17, hi(0)
.L411:
	l.sfltu	r27, r25
	l.lwz	r25, 160(r1)
	l.add	r23, r23, r19
	l.add	r19, r21, r25
	l.bf	.L412
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L412:
	l.lwz	r27, 152(r1)
	l.sfltu	r21, r30
	l.add	r17, r17, r23
	l.add	r23, r19, r27
	l.bf	.L413
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L413:
	l.sfltu	r19, r21
	l.add	r17, r17, r25
	l.lwz	r29, 180(r1)
	l.ori	r25, r0, 1
	l.bf	.L414
	l.add	r21, r23, r29
	l.movhi	r25, hi(0)
.L414:
	l.sfltu	r23, r19
	l.add	r17, r27, r17
	l.add	r28, r21, r28
	l.bf	.L415
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L415:
	l.sfltu	r21, r23
	l.add	r17, r25, r17
	l.add	r26, r28, r26
	l.bf	.L416
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L416:
	l.add	r19, r19, r17
	l.sfltu	r28, r21
	l.ori	r17, r0, 26
	l.lwz	r21, 132(r1)
	l.srl	r17, r21, r17
	l.bf	.L417
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L417:
	l.sfltu	r26, r28
	l.add	r23, r23, r19
	l.add	r17, r26, r17
	l.bf	.L418
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L418:
	l.add	r21, r21, r23
	l.sfltu	r17, r26
	l.add	r19, r19, r21
	l.bf	.L419
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L419:
	l.lwz	r23, 156(r1)
	l.sfgtu	r24, r23
	l.add	r21, r21, r19
	l.lwz	r15, 240(r1)
	l.ori	r19, r0, 1
	l.bf	.L64
	l.lwz	r8, 252(r1)
	l.sfne	r24, r23
	l.bnf	.L515
	l.lwz	r7, 260(r1)
	l.movhi	r19, hi(0)
.L64:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L383
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L383:
	l.add	r23, r23, r21
	l.lwz	r21, 176(r1)
	l.sfgtu	r22, r21
	l.bf	.L66
	l.ori	r17, r0, 1
	l.sfne	r22, r21
	l.bnf	.L516
	 l.nop

	l.movhi	r17, hi(0)
.L66:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L382
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L382:
	l.add	r21, r21, r23
	l.lwz	r23, 184(r1)
	l.sfgtu	r20, r23
	l.bf	.L68
	l.ori	r19, r0, 1
	l.sfne	r20, r23
	l.bnf	.L517
	 l.nop

	l.movhi	r19, hi(0)
.L68:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L381
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L381:
	l.sfgtu	r18, r14
	l.add	r23, r23, r21
	l.bf	.L70
	l.ori	r17, r0, 1
	l.sfne	r18, r14
	l.bnf	.L518
	 l.nop

	l.movhi	r17, hi(0)
.L70:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L380
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L380:
	l.add	r21, r21, r23
	l.lwz	r23, 76(r1)
	l.sfgtu	r16, r23
	l.bf	.L72
	l.ori	r19, r0, 1
	l.sfne	r16, r23
	l.bnf	.L519
	l.lwz	r25, 116(r1)
	l.movhi	r19, hi(0)
.L72:
	l.add	r20, r17, r19
.L553:
	l.sfltu	r20, r17
	l.bf	.L344
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L344:
	l.lwz	r24, 88(r1)
	l.lwz	r16, 56(r1)
	l.or	r6, r24, r24
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.add	r22, r17, r21
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 32(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	260(r1), r12
	l.or	r6, r24, r24
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	184(r1), r11
	l.jal	__muldi3
	l.lwz	r4, 8(r1)
	l.add	r17, r16, r18
	l.ori	r27, r0, 6
	l.ori	r25, r0, 26
	l.sll	r21, r20, r27
	l.lwz	r19, 76(r1)
	l.sfltu	r17, r18
	l.srl	r19, r19, r25
	l.add	r24, r17, r12
	l.or	r21, r21, r19
	l.bf	.L345
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L345:
	l.sfltu	r24, r17
	l.sw	132(r1), r22
	l.srl	r19, r20, r25
	l.sll	r17, r22, r27
	l.add	r7, r21, r26
	l.bf	.L346
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L346:
	l.sfltu	r7, r21
	l.sw	48(r1), r7
	l.or	r17, r19, r17
	l.bf	.L347
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L347:
	l.add	r17, r17, r24
	l.add	r21, r25, r23
	l.lwz	r18, 84(r1)
	l.lwz	r16, 100(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r20, r19, r17
	l.sw	152(r1), r21
	l.jal	__muldi3
	l.sw	192(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 60(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	264(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	204(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 16(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r22, r17, r12
	l.bf	.L348
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L348:
	l.sfltu	r22, r17
	l.lwz	r7, 48(r1)
	l.ori	r21, r0, 1
	l.bf	.L349
	l.add	r8, r7, r26
	l.movhi	r21, hi(0)
.L349:
	l.sfltu	r8, r7
	l.sw	256(r1), r7
	l.sw	48(r1), r8
	l.bf	.L350
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L350:
	l.add	r17, r20, r22
	l.add	r27, r21, r19
	l.add	r26, r2, r17
	l.lwz	r18, 104(r1)
	l.lwz	r16, 36(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	160(r1), r27
	l.sw	156(r1), r20
	l.sw	220(r1), r11
	l.jal	__muldi3
	l.sw	176(r1), r26
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 0(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	268(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	224(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 28(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L351
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L351:
	l.sfltu	r20, r16
	l.lwz	r8, 48(r1)
	l.ori	r21, r0, 1
	l.bf	.L352
	l.add	r2, r8, r28
	l.movhi	r21, hi(0)
.L352:
	l.sfltu	r2, r8
	l.sw	252(r1), r8
	l.bf	.L353
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L353:
	l.add	r17, r26, r20
	l.add	r31, r21, r19
	l.lwz	r18, 124(r1)
	l.add	r19, r14, r17
	l.or	r6, r18, r18
	l.lwz	r16, 44(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.sw	96(r1), r19
	l.sw	180(r1), r31
	l.jal	__muldi3
	l.sw	248(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r26, r11, r11
	l.lwz	r4, 4(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	272(r1), r12
	l.or	r4, r16, r16
	l.or	r23, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r26
	l.sw	244(r1), r23
	l.jal	__muldi3
	l.lwz	r6, 52(r1)
	l.sfltu	r16, r26
	l.add	r18, r16, r12
	l.bf	.L354
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L354:
	l.sfltu	r18, r16
	l.add	r14, r2, r28
	l.bf	.L355
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L355:
	l.sfltu	r14, r2
	l.bf	.L356
	l.ori	r30, r0, 1
	l.movhi	r30, hi(0)
.L356:
	l.lwz	r21, 96(r1)
	l.lwz	r16, 208(r1)
	l.add	r17, r21, r18
	l.or	r6, r16, r16
	l.lwz	r26, 68(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r26, r26
	l.movhi	r3, hi(0)
	l.add	r28, r28, r19
	l.add	r30, r30, r17
	l.jal	__muldi3
	l.sw	240(r1), r11
	l.or	r6, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r11, r11
	l.lwz	r4, 12(r1)
	l.jal	__muldi3
	l.sw	120(r1), r12
	l.or	r4, r26, r26
	l.or	r19, r11, r11
	l.or	r26, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r16
	l.sw	236(r1), r19
	l.jal	__muldi3
	l.lwz	r6, 136(r1)
	l.sfltu	r26, r16
	l.ori	r31, r0, 1
	l.bf	.L357
	l.add	r16, r26, r12
	l.movhi	r31, hi(0)
.L357:
	l.lwz	r19, 120(r1)
	l.add	r19, r14, r19
	l.sfltu	r16, r26
	l.sw	104(r1), r19
	l.bf	.L358
	l.ori	r26, r0, 1
	l.movhi	r26, hi(0)
.L358:
	l.sfltu	r19, r14
	l.bf	.L359
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L359:
	l.add	r27, r30, r16
	l.add	r13, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r31
	l.sw	48(r1), r13
	l.lwz	r6, 32(r1)
	l.lwz	r4, 8(r1)
	l.jal	__muldi3
	l.sw	232(r1), r11
	l.or	r31, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	228(r1), r31
	l.sw	208(r1), r12
	l.lwz	r6, 16(r1)
	l.jal	__muldi3
	l.lwz	r4, 60(r1)
	l.lwz	r27, 208(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	208(r1), r29
	l.bf	.L360
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L360:
	l.lwz	r31, 228(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 28(r1)
	l.lwz	r4, 0(r1)
	l.jal	__muldi3
	l.sw	28(r1), r27
	l.lwz	r29, 208(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	208(r1), r31
	l.bf	.L361
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L361:
	l.lwz	r27, 28(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	28(r1), r29
	l.lwz	r6, 52(r1)
	l.jal	__muldi3
	l.lwz	r4, 4(r1)
	l.lwz	r31, 208(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	208(r1), r27
	l.bf	.L362
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L362:
	l.lwz	r29, 28(r1)
	l.add	r11, r29, r11
	l.add	r29, r31, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	28(r1), r29
	l.lwz	r6, 136(r1)
	l.jal	__muldi3
	l.lwz	r4, 12(r1)
	l.lwz	r27, 208(r1)
	l.add	r12, r27, r12
	l.lwz	r13, 184(r1)
	l.sfltu	r12, r27
	l.add	r5, r12, r13
	l.ori	r31, r0, 1
	l.lwz	r13, 192(r1)
	l.bf	.L363
	l.add	r27, r5, r13
	l.movhi	r31, hi(0)
.L363:
	l.sfltu	r5, r12
	l.lwz	r29, 28(r1)
	l.lwz	r13, 204(r1)
	l.add	r29, r29, r11
	l.add	r12, r27, r13
	l.bf	.L364
	l.ori	r6, r0, 1
	l.movhi	r6, hi(0)
.L364:
	l.sfltu	r27, r5
	l.add	r29, r31, r29
	l.lwz	r13, 220(r1)
	l.ori	r11, r0, 1
	l.bf	.L365
	l.add	r31, r12, r13
	l.movhi	r11, hi(0)
.L365:
	l.sfltu	r12, r27
	l.add	r6, r6, r29
	l.lwz	r13, 224(r1)
	l.ori	r29, r0, 1
	l.bf	.L366
	l.add	r27, r31, r13
	l.movhi	r29, hi(0)
.L366:
	l.sfltu	r31, r12
	l.lwz	r25, 248(r1)
	l.add	r11, r11, r6
	l.add	r25, r27, r25
	l.bf	.L367
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L367:
	l.sfltu	r27, r31
	l.lwz	r23, 244(r1)
	l.add	r29, r29, r11
	l.add	r23, r25, r23
	l.bf	.L368
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L368:
	l.sfltu	r25, r27
	l.add	r12, r12, r29
	l.lwz	r21, 240(r1)
	l.ori	r29, r0, 1
	l.bf	.L369
	l.add	r27, r23, r21
	l.movhi	r29, hi(0)
.L369:
	l.lwz	r19, 236(r1)
	l.sfltu	r23, r25
	l.add	r21, r31, r12
	l.add	r25, r27, r19
	l.bf	.L370
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L370:
	l.sfltu	r27, r23
	l.add	r29, r29, r21
	l.lwz	r17, 232(r1)
	l.ori	r21, r0, 1
	l.bf	.L371
	l.add	r17, r25, r17
	l.movhi	r21, hi(0)
.L371:
	l.add	r23, r19, r29
	l.sfltu	r25, r27
	l.lwz	r19, 152(r1)
	l.add	r27, r17, r19
	l.bf	.L372
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L372:
	l.sfltu	r17, r25
	l.add	r21, r21, r23
	l.lwz	r29, 160(r1)
	l.ori	r25, r0, 1
	l.bf	.L373
	l.add	r23, r27, r29
	l.movhi	r25, hi(0)
.L373:
	l.sfltu	r27, r17
	l.add	r19, r19, r21
	l.lwz	r31, 180(r1)
	l.ori	r21, r0, 1
	l.bf	.L374
	l.add	r17, r23, r31
	l.movhi	r21, hi(0)
.L374:
	l.sfltu	r23, r27
	l.add	r25, r25, r19
	l.add	r28, r17, r28
	l.bf	.L375
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L375:
	l.sfltu	r17, r23
	l.add	r21, r21, r25
	l.add	r26, r28, r26
	l.bf	.L376
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L376:
	l.sfltu	r28, r17
	l.ori	r25, r0, 26
	l.add	r19, r19, r21
	l.lwz	r17, 132(r1)
	l.ori	r21, r0, 1
	l.bf	.L377
	l.srl	r17, r17, r25
	l.movhi	r21, hi(0)
.L377:
	l.sfltu	r26, r28
	l.add	r23, r23, r19
	l.add	r17, r26, r17
	l.bf	.L378
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L378:
	l.add	r21, r21, r23
	l.sfltu	r17, r26
	l.add	r19, r19, r21
	l.bf	.L379
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L379:
	l.lwz	r23, 156(r1)
	l.sfgtu	r24, r23
	l.add	r21, r21, r19
	l.lwz	r8, 252(r1)
	l.bf	.L74
	l.ori	r19, r0, 1
	l.sfne	r24, r23
	l.bnf	.L520
	l.lwz	r7, 256(r1)
	l.movhi	r19, hi(0)
.L74:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L343
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L343:
	l.add	r23, r23, r21
	l.lwz	r21, 176(r1)
	l.sfgtu	r22, r21
	l.bf	.L76
	l.ori	r17, r0, 1
	l.sfne	r22, r21
	l.bnf	.L521
	 l.nop

	l.movhi	r17, hi(0)
.L76:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L342
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L342:
	l.add	r21, r21, r23
	l.lwz	r23, 96(r1)
	l.sfgtu	r20, r23
	l.bf	.L78
	l.ori	r19, r0, 1
	l.sfne	r20, r23
	l.bnf	.L522
	 l.nop

	l.movhi	r19, hi(0)
.L78:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L341
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L341:
	l.sfgtu	r18, r30
	l.add	r23, r23, r21
	l.bf	.L80
	l.ori	r17, r0, 1
	l.sfne	r18, r30
	l.bnf	.L523
	 l.nop

	l.movhi	r17, hi(0)
.L80:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L340
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L340:
	l.add	r21, r21, r23
	l.lwz	r23, 48(r1)
	l.sfgtu	r16, r23
	l.bf	.L82
	l.ori	r19, r0, 1
	l.sfne	r16, r23
	l.bnf	.L524
	l.lwz	r25, 104(r1)
	l.movhi	r19, hi(0)
.L82:
	l.add	r20, r17, r19
.L552:
	l.sfltu	r20, r17
	l.bf	.L304
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L304:
	l.lwz	r24, 64(r1)
	l.lwz	r16, 56(r1)
	l.or	r6, r24, r24
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.add	r22, r17, r21
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 24(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	252(r1), r12
	l.or	r6, r24, r24
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	176(r1), r11
	l.jal	__muldi3
	l.lwz	r4, 8(r1)
	l.add	r17, r16, r18
	l.ori	r27, r0, 6
	l.ori	r25, r0, 26
	l.sll	r21, r20, r27
	l.lwz	r19, 48(r1)
	l.sfltu	r17, r18
	l.srl	r19, r19, r25
	l.add	r24, r17, r12
	l.or	r21, r21, r19
	l.bf	.L305
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L305:
	l.sfltu	r24, r17
	l.sw	132(r1), r22
	l.srl	r19, r20, r25
	l.sll	r17, r22, r27
	l.add	r7, r21, r26
	l.bf	.L306
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L306:
	l.sfltu	r7, r21
	l.sw	28(r1), r7
	l.or	r17, r19, r17
	l.bf	.L307
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L307:
	l.add	r17, r17, r24
	l.add	r21, r25, r23
	l.lwz	r18, 84(r1)
	l.lwz	r16, 88(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r20, r19, r17
	l.sw	136(r1), r21
	l.jal	__muldi3
	l.sw	180(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 32(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	256(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	184(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 16(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r22, r17, r12
	l.bf	.L308
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L308:
	l.sfltu	r22, r17
	l.lwz	r7, 28(r1)
	l.ori	r21, r0, 1
	l.bf	.L309
	l.add	r8, r7, r26
	l.movhi	r21, hi(0)
.L309:
	l.sfltu	r8, r7
	l.sw	248(r1), r7
	l.sw	28(r1), r8
	l.bf	.L310
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L310:
	l.add	r17, r20, r22
	l.add	r19, r21, r19
	l.add	r18, r2, r17
	l.lwz	r16, 100(r1)
	l.movhi	r5, hi(0)
	l.or	r6, r16, r16
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.sw	156(r1), r19
	l.sw	152(r1), r20
	l.sw	192(r1), r11
	l.jal	__muldi3
	l.sw	160(r1), r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r20, r11, r11
	l.or	r16, r12, r12
	l.sw	260(r1), r12
	l.jal	__muldi3
	l.lwz	r6, 60(r1)
	l.add	r17, r12, r12
	l.sfltu	r17, r12
	l.add	r20, r17, r20
	l.bf	.L311
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L311:
	l.sfltu	r20, r17
	l.lwz	r8, 28(r1)
	l.ori	r21, r0, 1
	l.bf	.L312
	l.add	r2, r8, r16
	l.movhi	r21, hi(0)
.L312:
	l.sfltu	r2, r8
	l.sw	244(r1), r8
	l.bf	.L313
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L313:
	l.add	r17, r18, r20
	l.add	r29, r21, r19
	l.lwz	r18, 124(r1)
	l.add	r19, r14, r17
	l.or	r6, r18, r18
	l.lwz	r16, 36(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.sw	96(r1), r19
	l.sw	124(r1), r29
	l.jal	__muldi3
	l.sw	240(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r26, r11, r11
	l.lwz	r4, 0(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	264(r1), r12
	l.or	r4, r16, r16
	l.or	r23, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r26
	l.sw	236(r1), r23
	l.jal	__muldi3
	l.lwz	r6, 52(r1)
	l.sfltu	r16, r26
	l.add	r18, r16, r12
	l.bf	.L314
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L314:
	l.sfltu	r18, r16
	l.add	r14, r2, r28
	l.bf	.L315
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L315:
	l.sfltu	r14, r2
	l.bf	.L316
	l.ori	r30, r0, 1
	l.movhi	r30, hi(0)
.L316:
	l.lwz	r21, 96(r1)
	l.lwz	r16, 164(r1)
	l.add	r17, r21, r18
	l.or	r6, r16, r16
	l.lwz	r26, 44(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r26, r26
	l.movhi	r3, hi(0)
	l.add	r28, r28, r19
	l.add	r30, r30, r17
	l.jal	__muldi3
	l.sw	232(r1), r11
	l.or	r6, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r11, r11
	l.lwz	r4, 4(r1)
	l.jal	__muldi3
	l.sw	120(r1), r12
	l.or	r4, r26, r26
	l.or	r19, r11, r11
	l.or	r26, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r16
	l.sw	228(r1), r19
	l.jal	__muldi3
	l.lwz	r6, 80(r1)
	l.sfltu	r26, r16
	l.ori	r31, r0, 1
	l.bf	.L317
	l.add	r16, r26, r12
	l.movhi	r31, hi(0)
.L317:
	l.lwz	r19, 120(r1)
	l.add	r19, r14, r19
	l.sfltu	r16, r26
	l.sw	100(r1), r19
	l.bf	.L318
	l.ori	r26, r0, 1
	l.movhi	r26, hi(0)
.L318:
	l.sfltu	r19, r14
	l.bf	.L319
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L319:
	l.add	r27, r30, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r31
	l.add	r31, r29, r27
	l.sw	28(r1), r31
	l.lwz	r6, 24(r1)
	l.lwz	r4, 8(r1)
	l.jal	__muldi3
	l.sw	224(r1), r11
	l.or	r31, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	220(r1), r31
	l.sw	204(r1), r12
	l.lwz	r6, 16(r1)
	l.jal	__muldi3
	l.lwz	r4, 32(r1)
	l.lwz	r27, 204(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	208(r1), r29
	l.bf	.L320
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L320:
	l.lwz	r31, 220(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.lwz	r6, 60(r1)
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r4, r6, r6
	l.jal	__muldi3
	l.sw	204(r1), r27
	l.lwz	r29, 208(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	60(r1), r31
	l.bf	.L321
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L321:
	l.lwz	r27, 204(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 52(r1)
	l.lwz	r4, 0(r1)
	l.jal	__muldi3
	l.sw	52(r1), r29
	l.lwz	r31, 60(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	60(r1), r27
	l.bf	.L322
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L322:
	l.lwz	r29, 52(r1)
	l.add	r11, r29, r11
	l.add	r29, r31, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 80(r1)
	l.sw	52(r1), r29
	l.jal	__muldi3
	l.lwz	r4, 4(r1)
	l.lwz	r27, 60(r1)
	l.lwz	r31, 176(r1)
	l.add	r12, r27, r12
	l.add	r5, r12, r31
	l.sfltu	r12, r27
	l.lwz	r31, 180(r1)
	l.add	r6, r5, r31
	l.bf	.L323
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L323:
	l.sfltu	r5, r12
	l.lwz	r29, 52(r1)
	l.lwz	r13, 184(r1)
	l.add	r29, r29, r11
	l.add	r27, r6, r13
	l.bf	.L324
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L324:
	l.sfltu	r6, r5
	l.add	r29, r31, r29
	l.ori	r12, r0, 1
	l.lwz	r31, 192(r1)
	l.bf	.L325
	l.add	r31, r27, r31
	l.movhi	r12, hi(0)
.L325:
	l.sfltu	r27, r6
	l.add	r11, r11, r29
	l.lwz	r23, 236(r1)
	l.ori	r29, r0, 1
	l.bf	.L326
	l.add	r23, r31, r23
	l.movhi	r29, hi(0)
.L326:
	l.sfltu	r31, r27
	l.lwz	r21, 232(r1)
	l.add	r12, r12, r11
	l.add	r21, r23, r21
	l.bf	.L327
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L327:
	l.sfltu	r23, r31
	l.lwz	r19, 228(r1)
	l.add	r29, r29, r12
	l.add	r19, r21, r19
	l.bf	.L328
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L328:
	l.lwz	r17, 224(r1)
	l.sfltu	r21, r23
	l.add	r27, r27, r29
	l.add	r23, r19, r17
	l.bf	.L329
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L329:
	l.sfltu	r19, r21
	l.add	r31, r31, r27
	l.bf	.L330
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L330:
	l.sfltu	r23, r19
	l.lwz	r25, 240(r1)
	l.add	r29, r25, r25
	l.add	r19, r17, r31
	l.add	r21, r23, r29
	l.bf	.L331
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L331:
	l.sfltu	r29, r25
	l.add	r27, r27, r19
	l.lwz	r29, 124(r1)
	l.ori	r25, r0, 1
	l.bf	.L332
	l.add	r19, r21, r29
	l.movhi	r25, hi(0)
.L332:
	l.add	r17, r17, r27
	l.sfltu	r21, r23
	l.lwz	r27, 136(r1)
	l.add	r23, r19, r27
	l.bf	.L333
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L333:
	l.sfltu	r19, r21
	l.add	r17, r17, r25
	l.lwz	r21, 156(r1)
	l.ori	r25, r0, 1
	l.bf	.L334
	l.add	r21, r23, r21
	l.movhi	r25, hi(0)
.L334:
	l.sfltu	r23, r19
	l.add	r17, r27, r17
	l.add	r28, r21, r28
	l.bf	.L335
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L335:
	l.sfltu	r21, r23
	l.add	r17, r25, r17
	l.add	r26, r28, r26
	l.bf	.L336
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L336:
	l.sfltu	r28, r21
	l.ori	r25, r0, 26
	l.add	r19, r19, r17
	l.ori	r21, r0, 1
	l.lwz	r17, 132(r1)
	l.bf	.L337
	l.srl	r17, r17, r25
	l.movhi	r21, hi(0)
.L337:
	l.sfltu	r26, r28
	l.add	r23, r23, r19
	l.add	r17, r26, r17
	l.bf	.L338
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L338:
	l.add	r21, r21, r23
	l.sfltu	r17, r26
	l.add	r19, r19, r21
	l.bf	.L339
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L339:
	l.lwz	r23, 152(r1)
	l.sfgtu	r24, r23
	l.add	r21, r21, r19
	l.lwz	r8, 244(r1)
	l.bf	.L84
	l.ori	r19, r0, 1
	l.sfne	r24, r23
	l.bnf	.L525
	l.lwz	r7, 248(r1)
	l.movhi	r19, hi(0)
.L84:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L303
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L303:
	l.add	r23, r23, r21
	l.lwz	r21, 160(r1)
	l.sfgtu	r22, r21
	l.bf	.L86
	l.ori	r17, r0, 1
	l.sfne	r22, r21
	l.bnf	.L526
	 l.nop

	l.movhi	r17, hi(0)
.L86:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L302
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L302:
	l.add	r21, r21, r23
	l.lwz	r23, 96(r1)
	l.sfgtu	r20, r23
	l.bf	.L88
	l.ori	r19, r0, 1
	l.sfne	r20, r23
	l.bnf	.L527
	 l.nop

	l.movhi	r19, hi(0)
.L88:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L301
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L301:
	l.sfgtu	r18, r30
	l.add	r23, r23, r21
	l.bf	.L90
	l.ori	r17, r0, 1
	l.sfne	r18, r30
	l.bnf	.L528
	 l.nop

	l.movhi	r17, hi(0)
.L90:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L300
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L300:
	l.add	r21, r21, r23
	l.lwz	r23, 28(r1)
	l.sfgtu	r16, r23
	l.bf	.L92
	l.ori	r19, r0, 1
	l.sfne	r16, r23
	l.bnf	.L529
	l.lwz	r25, 100(r1)
	l.movhi	r19, hi(0)
.L92:
	l.add	r20, r17, r19
.L554:
	l.sfltu	r20, r17
	l.bf	.L264
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L264:
	l.lwz	r18, 56(r1)
	l.lwz	r16, 72(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.add	r22, r17, r21
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 20(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	244(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	176(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 8(r1)
	l.add	r17, r16, r18
	l.ori	r27, r0, 6
	l.ori	r25, r0, 26
	l.sll	r21, r20, r27
	l.lwz	r19, 28(r1)
	l.sfltu	r17, r18
	l.srl	r19, r19, r25
	l.add	r24, r17, r12
	l.or	r21, r21, r19
	l.bf	.L265
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L265:
	l.sfltu	r24, r17
	l.sw	124(r1), r22
	l.srl	r19, r20, r25
	l.sll	r17, r22, r27
	l.add	r7, r21, r26
	l.bf	.L266
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L266:
	l.sfltu	r7, r21
	l.sw	52(r1), r7
	l.or	r17, r19, r17
	l.bf	.L267
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L267:
	l.add	r17, r17, r24
	l.add	r21, r25, r23
	l.lwz	r16, 84(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.lwz	r28, 64(r1)
	l.or	r6, r28, r28
	l.add	r20, r19, r17
	l.sw	132(r1), r21
	l.jal	__muldi3
	l.sw	180(r1), r11
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 24(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	248(r1), r12
	l.movhi	r5, hi(0)
	l.or	r6, r28, r28
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	184(r1), r11
	l.jal	__muldi3
	l.lwz	r4, 16(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r22, r17, r12
	l.bf	.L268
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L268:
	l.sfltu	r22, r17
	l.lwz	r7, 52(r1)
	l.ori	r21, r0, 1
	l.bf	.L269
	l.add	r8, r7, r26
	l.movhi	r21, hi(0)
.L269:
	l.sfltu	r8, r7
	l.sw	240(r1), r7
	l.sw	52(r1), r8
	l.bf	.L270
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L270:
	l.add	r17, r20, r22
	l.add	r27, r21, r19
	l.add	r26, r2, r17
	l.lwz	r18, 112(r1)
	l.lwz	r16, 88(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	152(r1), r27
	l.sw	136(r1), r20
	l.sw	192(r1), r11
	l.jal	__muldi3
	l.sw	156(r1), r26
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 32(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	252(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	204(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 40(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L271
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L271:
	l.sfltu	r20, r16
	l.lwz	r8, 52(r1)
	l.ori	r21, r0, 1
	l.bf	.L272
	l.add	r2, r8, r28
	l.movhi	r21, hi(0)
.L272:
	l.sfltu	r2, r8
	l.sw	236(r1), r8
	l.bf	.L273
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L273:
	l.add	r17, r26, r20
	l.add	r31, r21, r19
	l.lwz	r18, 164(r1)
	l.add	r19, r14, r17
	l.or	r6, r18, r18
	l.lwz	r16, 36(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.sw	60(r1), r19
	l.sw	160(r1), r31
	l.jal	__muldi3
	l.sw	232(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r26, r11, r11
	l.lwz	r4, 0(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	256(r1), r12
	l.or	r4, r16, r16
	l.or	r23, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r26
	l.sw	228(r1), r23
	l.jal	__muldi3
	l.lwz	r6, 80(r1)
	l.sfltu	r16, r26
	l.add	r18, r16, r12
	l.bf	.L274
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L274:
	l.sfltu	r18, r16
	l.add	r14, r2, r28
	l.bf	.L275
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L275:
	l.sfltu	r14, r2
	l.bf	.L276
	l.ori	r30, r0, 1
	l.movhi	r30, hi(0)
.L276:
	l.lwz	r21, 60(r1)
	l.lwz	r16, 212(r1)
	l.add	r17, r21, r18
	l.or	r6, r16, r16
	l.lwz	r26, 44(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r26, r26
	l.movhi	r3, hi(0)
	l.add	r28, r28, r19
	l.add	r30, r30, r17
	l.jal	__muldi3
	l.sw	224(r1), r11
	l.or	r6, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r11, r11
	l.lwz	r4, 4(r1)
	l.jal	__muldi3
	l.sw	120(r1), r12
	l.or	r4, r26, r26
	l.or	r19, r11, r11
	l.or	r26, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r16
	l.sw	220(r1), r19
	l.jal	__muldi3
	l.lwz	r6, 140(r1)
	l.sfltu	r26, r16
	l.ori	r31, r0, 1
	l.bf	.L277
	l.add	r16, r26, r12
	l.movhi	r31, hi(0)
.L277:
	l.lwz	r19, 120(r1)
	l.add	r19, r14, r19
	l.sfltu	r16, r26
	l.sw	96(r1), r19
	l.bf	.L278
	l.ori	r26, r0, 1
	l.movhi	r26, hi(0)
.L278:
	l.sfltu	r19, r14
	l.bf	.L279
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L279:
	l.add	r27, r30, r16
	l.add	r13, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r31
	l.sw	52(r1), r13
	l.lwz	r6, 8(r1)
	l.lwz	r4, 20(r1)
	l.jal	__muldi3
	l.sw	212(r1), r11
	l.or	r31, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	208(r1), r31
	l.sw	164(r1), r12
	l.lwz	r6, 24(r1)
	l.jal	__muldi3
	l.lwz	r4, 16(r1)
	l.lwz	r27, 164(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	164(r1), r29
	l.bf	.L280
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L280:
	l.lwz	r31, 208(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	208(r1), r27
	l.lwz	r6, 40(r1)
	l.jal	__muldi3
	l.lwz	r4, 32(r1)
	l.lwz	r29, 164(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	164(r1), r31
	l.bf	.L281
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L281:
	l.lwz	r27, 208(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 80(r1)
	l.lwz	r4, 0(r1)
	l.jal	__muldi3
	l.sw	80(r1), r29
	l.lwz	r31, 164(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	164(r1), r27
	l.bf	.L282
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L282:
	l.lwz	r29, 80(r1)
	l.add	r11, r29, r11
	l.add	r29, r31, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	80(r1), r29
	l.lwz	r6, 140(r1)
	l.jal	__muldi3
	l.lwz	r4, 4(r1)
	l.lwz	r27, 164(r1)
	l.add	r12, r27, r12
	l.lwz	r13, 176(r1)
	l.sfltu	r12, r27
	l.add	r5, r12, r13
	l.ori	r31, r0, 1
	l.lwz	r13, 180(r1)
	l.bf	.L283
	l.add	r27, r5, r13
	l.movhi	r31, hi(0)
.L283:
	l.sfltu	r5, r12
	l.lwz	r29, 80(r1)
	l.lwz	r13, 184(r1)
	l.add	r29, r29, r11
	l.add	r12, r27, r13
	l.bf	.L284
	l.ori	r6, r0, 1
	l.movhi	r6, hi(0)
.L284:
	l.sfltu	r27, r5
	l.add	r29, r31, r29
	l.lwz	r13, 192(r1)
	l.ori	r11, r0, 1
	l.bf	.L285
	l.add	r31, r12, r13
	l.movhi	r11, hi(0)
.L285:
	l.sfltu	r12, r27
	l.add	r6, r6, r29
	l.lwz	r13, 204(r1)
	l.ori	r29, r0, 1
	l.bf	.L286
	l.add	r27, r31, r13
	l.movhi	r29, hi(0)
.L286:
	l.sfltu	r31, r12
	l.lwz	r25, 232(r1)
	l.add	r11, r11, r6
	l.add	r25, r27, r25
	l.bf	.L287
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L287:
	l.sfltu	r27, r31
	l.lwz	r23, 228(r1)
	l.add	r29, r29, r11
	l.add	r23, r25, r23
	l.bf	.L288
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L288:
	l.sfltu	r25, r27
	l.add	r12, r12, r29
	l.lwz	r21, 224(r1)
	l.ori	r29, r0, 1
	l.bf	.L289
	l.add	r27, r23, r21
	l.movhi	r29, hi(0)
.L289:
	l.lwz	r19, 220(r1)
	l.sfltu	r23, r25
	l.add	r21, r31, r12
	l.add	r25, r27, r19
	l.bf	.L290
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L290:
	l.sfltu	r27, r23
	l.add	r29, r29, r21
	l.lwz	r17, 212(r1)
	l.ori	r21, r0, 1
	l.bf	.L291
	l.add	r17, r25, r17
	l.movhi	r21, hi(0)
.L291:
	l.add	r23, r19, r29
	l.sfltu	r25, r27
	l.lwz	r19, 132(r1)
	l.add	r27, r17, r19
	l.bf	.L292
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L292:
	l.sfltu	r17, r25
	l.add	r21, r21, r23
	l.lwz	r29, 152(r1)
	l.ori	r25, r0, 1
	l.bf	.L293
	l.add	r23, r27, r29
	l.movhi	r25, hi(0)
.L293:
	l.sfltu	r27, r17
	l.add	r19, r19, r21
	l.lwz	r31, 160(r1)
	l.ori	r21, r0, 1
	l.bf	.L294
	l.add	r17, r23, r31
	l.movhi	r21, hi(0)
.L294:
	l.sfltu	r23, r27
	l.add	r25, r25, r19
	l.add	r28, r17, r28
	l.bf	.L295
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L295:
	l.sfltu	r17, r23
	l.add	r21, r21, r25
	l.add	r26, r28, r26
	l.bf	.L296
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L296:
	l.sfltu	r28, r17
	l.ori	r25, r0, 26
	l.add	r19, r19, r21
	l.lwz	r17, 124(r1)
	l.ori	r21, r0, 1
	l.bf	.L297
	l.srl	r17, r17, r25
	l.movhi	r21, hi(0)
.L297:
	l.sfltu	r26, r28
	l.add	r23, r23, r19
	l.add	r17, r26, r17
	l.bf	.L298
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L298:
	l.add	r21, r21, r23
	l.sfltu	r17, r26
	l.add	r19, r19, r21
	l.bf	.L299
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L299:
	l.lwz	r23, 136(r1)
	l.sfgtu	r24, r23
	l.add	r21, r21, r19
	l.lwz	r8, 236(r1)
	l.bf	.L94
	l.ori	r19, r0, 1
	l.sfne	r24, r23
	l.bnf	.L530
	l.lwz	r7, 240(r1)
	l.movhi	r19, hi(0)
.L94:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L263
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L263:
	l.add	r23, r23, r21
	l.lwz	r21, 156(r1)
	l.sfgtu	r22, r21
	l.bf	.L96
	l.ori	r17, r0, 1
	l.sfne	r22, r21
	l.bnf	.L531
	 l.nop

	l.movhi	r17, hi(0)
.L96:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L262
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L262:
	l.add	r21, r21, r23
	l.lwz	r23, 60(r1)
	l.sfgtu	r20, r23
	l.bf	.L98
	l.ori	r19, r0, 1
	l.sfne	r20, r23
	l.bnf	.L532
	 l.nop

	l.movhi	r19, hi(0)
.L98:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L261
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L261:
	l.sfgtu	r18, r30
	l.add	r23, r23, r21
	l.bf	.L100
	l.ori	r17, r0, 1
	l.sfne	r18, r30
	l.bnf	.L533
	 l.nop

	l.movhi	r17, hi(0)
.L100:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L260
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L260:
	l.add	r21, r21, r23
	l.lwz	r23, 52(r1)
	l.sfgtu	r16, r23
	l.bf	.L102
	l.ori	r19, r0, 1
	l.sfne	r16, r23
	l.bnf	.L534
	l.lwz	r25, 96(r1)
	l.movhi	r19, hi(0)
.L102:
	l.add	r20, r17, r19
.L556:
	l.sfltu	r20, r17
	l.bf	.L224
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L224:
	l.lwz	r18, 56(r1)
	l.lwz	r16, 68(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.add	r22, r17, r21
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 12(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	232(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	160(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 8(r1)
	l.add	r17, r16, r18
	l.ori	r27, r0, 6
	l.ori	r25, r0, 26
	l.sll	r21, r20, r27
	l.lwz	r19, 52(r1)
	l.sfltu	r17, r18
	l.srl	r19, r19, r25
	l.add	r24, r17, r12
	l.or	r21, r21, r19
	l.bf	.L225
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L225:
	l.sfltu	r24, r17
	l.sw	120(r1), r22
	l.srl	r19, r20, r25
	l.sll	r17, r22, r27
	l.add	r7, r21, r26
	l.bf	.L226
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L226:
	l.sfltu	r7, r21
	l.sw	60(r1), r7
	l.or	r17, r19, r17
	l.bf	.L227
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L227:
	l.add	r17, r17, r24
	l.add	r19, r25, r23
	l.lwz	r18, 84(r1)
	l.lwz	r16, 72(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	124(r1), r19
	l.add	r20, r2, r17
	l.jal	__muldi3
	l.sw	164(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 20(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	236(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	176(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 16(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r22, r17, r12
	l.bf	.L228
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L228:
	l.sfltu	r22, r17
	l.lwz	r7, 60(r1)
	l.ori	r21, r0, 1
	l.bf	.L229
	l.add	r2, r7, r26
	l.movhi	r21, hi(0)
.L229:
	l.sfltu	r2, r7
	l.sw	228(r1), r7
	l.bf	.L230
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L230:
	l.add	r17, r20, r22
	l.add	r29, r21, r19
	l.add	r26, r14, r17
	l.lwz	r18, 112(r1)
	l.lwz	r16, 64(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	136(r1), r29
	l.sw	132(r1), r20
	l.sw	180(r1), r11
	l.jal	__muldi3
	l.sw	140(r1), r26
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 24(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	240(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	184(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 40(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L231
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L231:
	l.sfltu	r20, r16
	l.add	r14, r2, r28
	l.bf	.L232
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L232:
	l.sfltu	r14, r2
	l.bf	.L233
	l.ori	r30, r0, 1
	l.movhi	r30, hi(0)
.L233:
	l.add	r17, r26, r20
	l.add	r31, r21, r19
	l.add	r26, r30, r17
	l.lwz	r16, 88(r1)
	l.movhi	r5, hi(0)
	l.or	r6, r16, r16
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.sw	152(r1), r31
	l.sw	224(r1), r11
	l.jal	__muldi3
	l.sw	156(r1), r26
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.or	r16, r12, r12
	l.sw	244(r1), r12
	l.jal	__muldi3
	l.lwz	r6, 32(r1)
	l.add	r17, r12, r12
	l.sfltu	r17, r12
	l.add	r18, r17, r18
	l.bf	.L234
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L234:
	l.sfltu	r18, r17
	l.add	r30, r14, r16
	l.bf	.L235
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L235:
	l.sfltu	r30, r14
	l.bf	.L236
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L236:
	l.add	r19, r26, r18
	l.add	r17, r17, r21
	l.lwz	r16, 196(r1)
	l.lwz	r26, 36(r1)
	l.or	r6, r16, r16
	l.or	r4, r26, r26
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	212(r1), r17
	l.add	r28, r28, r19
	l.jal	__muldi3
	l.sw	220(r1), r11
	l.or	r6, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r11, r11
	l.lwz	r4, 0(r1)
	l.jal	__muldi3
	l.sw	80(r1), r12
	l.or	r4, r26, r26
	l.or	r21, r11, r11
	l.or	r26, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r16
	l.sw	208(r1), r21
	l.jal	__muldi3
	l.lwz	r6, 108(r1)
	l.sfltu	r26, r16
	l.ori	r31, r0, 1
	l.bf	.L237
	l.add	r16, r26, r12
	l.movhi	r31, hi(0)
.L237:
	l.lwz	r19, 80(r1)
	l.add	r19, r30, r19
	l.sfltu	r16, r26
	l.sw	88(r1), r19
	l.bf	.L238
	l.ori	r26, r0, 1
	l.movhi	r26, hi(0)
.L238:
	l.sfltu	r19, r30
	l.bf	.L239
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L239:
	l.add	r27, r28, r16
	l.add	r13, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r31
	l.sw	60(r1), r13
	l.lwz	r6, 8(r1)
	l.lwz	r4, 12(r1)
	l.jal	__muldi3
	l.sw	204(r1), r11
	l.or	r31, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	196(r1), r31
	l.sw	192(r1), r12
	l.lwz	r6, 16(r1)
	l.jal	__muldi3
	l.lwz	r4, 20(r1)
	l.lwz	r27, 192(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	192(r1), r29
	l.bf	.L240
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L240:
	l.lwz	r31, 196(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.lwz	r6, 32(r1)
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r4, r6, r6
	l.jal	__muldi3
	l.sw	32(r1), r27
	l.lwz	r29, 192(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	192(r1), r31
	l.bf	.L241
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L241:
	l.lwz	r27, 32(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	32(r1), r29
	l.lwz	r6, 40(r1)
	l.jal	__muldi3
	l.lwz	r4, 24(r1)
	l.lwz	r31, 192(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	192(r1), r27
	l.bf	.L242
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L242:
	l.lwz	r29, 32(r1)
	l.add	r11, r29, r11
	l.add	r29, r31, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	32(r1), r29
	l.lwz	r6, 108(r1)
	l.jal	__muldi3
	l.lwz	r4, 0(r1)
	l.lwz	r27, 192(r1)
	l.add	r12, r27, r12
	l.lwz	r13, 160(r1)
	l.sfltu	r12, r27
	l.add	r5, r12, r13
	l.ori	r31, r0, 1
	l.lwz	r13, 164(r1)
	l.bf	.L243
	l.add	r27, r5, r13
	l.movhi	r31, hi(0)
.L243:
	l.sfltu	r5, r12
	l.lwz	r29, 32(r1)
	l.lwz	r13, 176(r1)
	l.add	r29, r29, r11
	l.add	r12, r27, r13
	l.bf	.L244
	l.ori	r6, r0, 1
	l.movhi	r6, hi(0)
.L244:
	l.sfltu	r27, r5
	l.add	r29, r31, r29
	l.lwz	r13, 180(r1)
	l.ori	r11, r0, 1
	l.bf	.L245
	l.add	r31, r12, r13
	l.movhi	r11, hi(0)
.L245:
	l.sfltu	r12, r27
	l.add	r6, r6, r29
	l.lwz	r13, 184(r1)
	l.ori	r29, r0, 1
	l.bf	.L246
	l.add	r27, r31, r13
	l.movhi	r29, hi(0)
.L246:
	l.sfltu	r31, r12
	l.lwz	r23, 224(r1)
	l.add	r11, r11, r6
	l.add	r23, r27, r23
	l.bf	.L247
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L247:
	l.sfltu	r27, r31
	l.lwz	r21, 208(r1)
	l.add	r29, r29, r11
	l.add	r21, r23, r21
	l.bf	.L248
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L248:
	l.sfltu	r23, r27
	l.add	r12, r12, r29
	l.lwz	r19, 204(r1)
	l.ori	r29, r0, 1
	l.bf	.L249
	l.add	r27, r21, r19
	l.movhi	r29, hi(0)
.L249:
	l.sfltu	r21, r23
	l.add	r19, r31, r12
	l.bf	.L250
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L250:
	l.sfltu	r27, r21
	l.lwz	r25, 220(r1)
	l.add	r31, r25, r25
	l.add	r29, r29, r19
	l.add	r21, r27, r31
	l.bf	.L251
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L251:
	l.lwz	r17, 212(r1)
	l.sfltu	r31, r25
	l.add	r23, r23, r29
	l.add	r25, r21, r17
	l.bf	.L252
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L252:
	l.sfltu	r21, r27
	l.lwz	r27, 124(r1)
	l.add	r19, r19, r23
	l.add	r23, r25, r27
	l.bf	.L253
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L253:
	l.sfltu	r25, r21
	l.add	r19, r19, r17
	l.lwz	r29, 136(r1)
	l.ori	r17, r0, 1
	l.bf	.L254
	l.add	r21, r23, r29
	l.movhi	r17, hi(0)
.L254:
	l.sfltu	r23, r25
	l.add	r27, r27, r19
	l.lwz	r31, 152(r1)
	l.ori	r25, r0, 1
	l.bf	.L255
	l.add	r19, r21, r31
	l.movhi	r25, hi(0)
.L255:
	l.sfltu	r21, r23
	l.add	r17, r17, r27
	l.add	r26, r19, r26
	l.bf	.L256
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L256:
	l.add	r25, r25, r17
	l.sfltu	r19, r21
	l.ori	r17, r0, 26
	l.lwz	r21, 120(r1)
	l.srl	r17, r21, r17
	l.bf	.L257
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L257:
	l.sfltu	r26, r19
	l.add	r23, r23, r25
	l.add	r17, r26, r17
	l.bf	.L258
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L258:
	l.add	r21, r21, r23
	l.sfltu	r17, r26
	l.add	r19, r19, r21
	l.bf	.L259
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L259:
	l.lwz	r23, 132(r1)
	l.sfgtu	r24, r23
	l.add	r21, r21, r19
	l.bf	.L104
	l.ori	r19, r0, 1
	l.sfne	r24, r23
	l.bnf	.L535
	l.lwz	r7, 228(r1)
	l.movhi	r19, hi(0)
.L104:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L223
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L223:
	l.add	r23, r23, r21
	l.lwz	r21, 140(r1)
	l.sfgtu	r22, r21
	l.bf	.L106
	l.ori	r17, r0, 1
	l.sfne	r22, r21
	l.bnf	.L536
	 l.nop

	l.movhi	r17, hi(0)
.L106:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L222
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L222:
	l.add	r21, r21, r23
	l.lwz	r23, 156(r1)
	l.sfgtu	r20, r23
	l.bf	.L108
	l.ori	r19, r0, 1
	l.sfne	r20, r23
	l.bnf	.L537
	 l.nop

	l.movhi	r19, hi(0)
.L108:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L221
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L221:
	l.sfgtu	r18, r28
	l.add	r23, r23, r21
	l.bf	.L110
	l.ori	r17, r0, 1
	l.sfne	r18, r28
	l.bnf	.L538
	 l.nop

	l.movhi	r17, hi(0)
.L110:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L220
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L220:
	l.add	r21, r21, r23
	l.lwz	r23, 60(r1)
	l.sfgtu	r16, r23
	l.bf	.L112
	l.ori	r19, r0, 1
	l.sfne	r16, r23
	l.bnf	.L539
	l.lwz	r25, 88(r1)
	l.movhi	r19, hi(0)
.L112:
	l.add	r20, r17, r19
.L555:
	l.sfltu	r20, r17
	l.bf	.L184
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L184:
	l.lwz	r18, 56(r1)
	l.lwz	r16, 44(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.add	r22, r17, r21
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 4(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	236(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	160(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 8(r1)
	l.add	r17, r16, r18
	l.ori	r27, r0, 6
	l.ori	r25, r0, 26
	l.sll	r21, r20, r27
	l.lwz	r19, 60(r1)
	l.sfltu	r17, r18
	l.srl	r19, r19, r25
	l.add	r24, r17, r12
	l.or	r21, r21, r19
	l.bf	.L185
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L185:
	l.sfltu	r24, r17
	l.sw	124(r1), r22
	l.srl	r19, r20, r25
	l.sll	r17, r22, r27
	l.add	r7, r21, r26
	l.bf	.L186
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L186:
	l.sfltu	r7, r21
	l.sw	32(r1), r7
	l.or	r17, r19, r17
	l.bf	.L187
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L187:
	l.add	r17, r17, r24
	l.add	r21, r25, r23
	l.lwz	r18, 84(r1)
	l.lwz	r16, 68(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r20, r19, r17
	l.sw	132(r1), r21
	l.jal	__muldi3
	l.sw	164(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 12(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	240(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	176(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 16(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r22, r17, r12
	l.bf	.L188
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L188:
	l.sfltu	r22, r17
	l.lwz	r7, 32(r1)
	l.ori	r21, r0, 1
	l.bf	.L189
	l.add	r8, r7, r26
	l.movhi	r21, hi(0)
.L189:
	l.sfltu	r8, r7
	l.sw	232(r1), r7
	l.sw	32(r1), r8
	l.bf	.L190
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L190:
	l.add	r17, r20, r22
	l.add	r27, r21, r19
	l.add	r26, r2, r17
	l.lwz	r18, 112(r1)
	l.lwz	r16, 72(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	140(r1), r27
	l.sw	136(r1), r20
	l.sw	180(r1), r11
	l.jal	__muldi3
	l.sw	152(r1), r26
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 20(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	244(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	184(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 40(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L191
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L191:
	l.sfltu	r20, r16
	l.lwz	r8, 32(r1)
	l.ori	r21, r0, 1
	l.bf	.L192
	l.add	r2, r8, r28
	l.movhi	r21, hi(0)
.L192:
	l.sfltu	r2, r8
	l.sw	228(r1), r8
	l.bf	.L193
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L193:
	l.add	r17, r26, r20
	l.add	r31, r21, r19
	l.lwz	r18, 168(r1)
	l.add	r19, r14, r17
	l.or	r6, r18, r18
	l.lwz	r16, 64(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.sw	80(r1), r19
	l.sw	156(r1), r31
	l.jal	__muldi3
	l.sw	224(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r26, r11, r11
	l.lwz	r4, 24(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	248(r1), r12
	l.or	r4, r16, r16
	l.or	r23, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r26
	l.sw	220(r1), r23
	l.jal	__muldi3
	l.lwz	r6, 92(r1)
	l.sfltu	r16, r26
	l.add	r18, r16, r12
	l.bf	.L194
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L194:
	l.sfltu	r18, r16
	l.add	r14, r2, r28
	l.bf	.L195
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L195:
	l.sfltu	r14, r2
	l.bf	.L196
	l.ori	r30, r0, 1
	l.movhi	r30, hi(0)
.L196:
	l.lwz	r21, 80(r1)
	l.lwz	r16, 216(r1)
	l.add	r17, r21, r18
	l.or	r6, r16, r16
	l.lwz	r26, 36(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r26, r26
	l.movhi	r3, hi(0)
	l.add	r28, r28, r19
	l.add	r30, r30, r17
	l.jal	__muldi3
	l.sw	212(r1), r11
	l.or	r6, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r11, r11
	l.lwz	r4, 0(r1)
	l.jal	__muldi3
	l.sw	120(r1), r12
	l.or	r4, r26, r26
	l.or	r19, r11, r11
	l.or	r26, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r16
	l.sw	208(r1), r19
	l.jal	__muldi3
	l.lwz	r6, 144(r1)
	l.sfltu	r26, r16
	l.ori	r31, r0, 1
	l.bf	.L197
	l.add	r16, r26, r12
	l.movhi	r31, hi(0)
.L197:
	l.lwz	r19, 120(r1)
	l.add	r19, r14, r19
	l.sfltu	r16, r26
	l.sw	108(r1), r19
	l.bf	.L198
	l.ori	r26, r0, 1
	l.movhi	r26, hi(0)
.L198:
	l.sfltu	r19, r14
	l.bf	.L199
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L199:
	l.add	r27, r30, r16
	l.add	r13, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r31
	l.sw	32(r1), r13
	l.lwz	r6, 8(r1)
	l.lwz	r4, 4(r1)
	l.jal	__muldi3
	l.sw	204(r1), r11
	l.or	r31, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	196(r1), r31
	l.sw	192(r1), r12
	l.lwz	r6, 16(r1)
	l.jal	__muldi3
	l.lwz	r4, 12(r1)
	l.lwz	r27, 192(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	192(r1), r29
	l.bf	.L200
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L200:
	l.lwz	r31, 196(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	196(r1), r27
	l.lwz	r6, 40(r1)
	l.jal	__muldi3
	l.lwz	r4, 20(r1)
	l.lwz	r29, 192(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	192(r1), r31
	l.bf	.L201
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L201:
	l.lwz	r27, 196(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	196(r1), r29
	l.lwz	r6, 92(r1)
	l.jal	__muldi3
	l.lwz	r4, 24(r1)
	l.lwz	r31, 192(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	192(r1), r27
	l.bf	.L202
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L202:
	l.lwz	r29, 196(r1)
	l.add	r11, r29, r11
	l.add	r29, r31, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 144(r1)
	l.lwz	r4, 0(r1)
	l.jal	__muldi3
	l.sw	144(r1), r29
	l.lwz	r27, 192(r1)
	l.add	r12, r27, r12
	l.lwz	r13, 160(r1)
	l.sfltu	r12, r27
	l.add	r5, r12, r13
	l.ori	r31, r0, 1
	l.lwz	r13, 164(r1)
	l.bf	.L203
	l.add	r27, r5, r13
	l.movhi	r31, hi(0)
.L203:
	l.sfltu	r5, r12
	l.lwz	r29, 144(r1)
	l.lwz	r13, 176(r1)
	l.add	r29, r29, r11
	l.add	r12, r27, r13
	l.bf	.L204
	l.ori	r6, r0, 1
	l.movhi	r6, hi(0)
.L204:
	l.sfltu	r27, r5
	l.add	r29, r31, r29
	l.lwz	r13, 180(r1)
	l.ori	r11, r0, 1
	l.bf	.L205
	l.add	r31, r12, r13
	l.movhi	r11, hi(0)
.L205:
	l.sfltu	r12, r27
	l.add	r6, r6, r29
	l.lwz	r13, 184(r1)
	l.ori	r29, r0, 1
	l.bf	.L206
	l.add	r27, r31, r13
	l.movhi	r29, hi(0)
.L206:
	l.sfltu	r31, r12
	l.lwz	r25, 224(r1)
	l.add	r11, r11, r6
	l.add	r25, r27, r25
	l.bf	.L207
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L207:
	l.sfltu	r27, r31
	l.lwz	r23, 220(r1)
	l.add	r29, r29, r11
	l.add	r23, r25, r23
	l.bf	.L208
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L208:
	l.sfltu	r25, r27
	l.add	r12, r12, r29
	l.lwz	r21, 212(r1)
	l.ori	r29, r0, 1
	l.bf	.L209
	l.add	r27, r23, r21
	l.movhi	r29, hi(0)
.L209:
	l.lwz	r19, 208(r1)
	l.sfltu	r23, r25
	l.add	r21, r31, r12
	l.add	r25, r27, r19
	l.bf	.L210
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L210:
	l.sfltu	r27, r23
	l.add	r29, r29, r21
	l.lwz	r17, 204(r1)
	l.ori	r21, r0, 1
	l.bf	.L211
	l.add	r17, r25, r17
	l.movhi	r21, hi(0)
.L211:
	l.add	r23, r19, r29
	l.sfltu	r25, r27
	l.lwz	r19, 132(r1)
	l.add	r27, r17, r19
	l.bf	.L212
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L212:
	l.sfltu	r17, r25
	l.add	r21, r21, r23
	l.lwz	r29, 140(r1)
	l.ori	r25, r0, 1
	l.bf	.L213
	l.add	r23, r27, r29
	l.movhi	r25, hi(0)
.L213:
	l.sfltu	r27, r17
	l.add	r19, r19, r21
	l.lwz	r31, 156(r1)
	l.ori	r21, r0, 1
	l.bf	.L214
	l.add	r17, r23, r31
	l.movhi	r21, hi(0)
.L214:
	l.sfltu	r23, r27
	l.add	r25, r25, r19
	l.add	r28, r17, r28
	l.bf	.L215
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L215:
	l.sfltu	r17, r23
	l.add	r21, r21, r25
	l.add	r26, r28, r26
	l.bf	.L216
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L216:
	l.sfltu	r28, r17
	l.ori	r25, r0, 26
	l.add	r19, r19, r21
	l.lwz	r17, 124(r1)
	l.ori	r21, r0, 1
	l.bf	.L217
	l.srl	r17, r17, r25
	l.movhi	r21, hi(0)
.L217:
	l.sfltu	r26, r28
	l.add	r23, r23, r19
	l.add	r17, r26, r17
	l.bf	.L218
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L218:
	l.add	r21, r21, r23
	l.sfltu	r17, r26
	l.add	r19, r19, r21
	l.bf	.L219
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L219:
	l.lwz	r23, 136(r1)
	l.sfgtu	r24, r23
	l.add	r21, r21, r19
	l.lwz	r8, 228(r1)
	l.bf	.L114
	l.ori	r19, r0, 1
	l.sfne	r24, r23
	l.bnf	.L540
	l.lwz	r7, 232(r1)
	l.movhi	r19, hi(0)
.L114:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L183
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L183:
	l.add	r23, r23, r21
	l.lwz	r21, 152(r1)
	l.sfgtu	r22, r21
	l.bf	.L116
	l.ori	r17, r0, 1
	l.sfne	r22, r21
	l.bnf	.L541
	 l.nop

	l.movhi	r17, hi(0)
.L116:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L182
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L182:
	l.add	r21, r21, r23
	l.lwz	r23, 80(r1)
	l.sfgtu	r20, r23
	l.bf	.L118
	l.ori	r19, r0, 1
	l.sfne	r20, r23
	l.bnf	.L542
	 l.nop

	l.movhi	r19, hi(0)
.L118:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L181
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L181:
	l.sfgtu	r18, r30
	l.add	r23, r23, r21
	l.bf	.L120
	l.ori	r17, r0, 1
	l.sfne	r18, r30
	l.bnf	.L543
	 l.nop

	l.movhi	r17, hi(0)
.L120:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L180
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L180:
	l.add	r21, r21, r23
	l.lwz	r23, 32(r1)
	l.sfgtu	r16, r23
	l.bf	.L122
	l.ori	r19, r0, 1
	l.sfne	r16, r23
	l.bnf	.L544
	l.lwz	r25, 108(r1)
	l.movhi	r19, hi(0)
.L122:
	l.add	r20, r17, r19
.L557:
	l.sfltu	r20, r17
	l.bf	.L144
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L144:
	l.lwz	r18, 56(r1)
	l.lwz	r16, 36(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.add	r22, r17, r21
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 0(r1)
	l.or	r24, r12, r12
	l.jal	__muldi3
	l.sw	180(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	120(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 8(r1)
	l.add	r17, r16, r18
	l.ori	r27, r0, 6
	l.ori	r25, r0, 26
	l.sll	r21, r20, r27
	l.lwz	r19, 32(r1)
	l.sfltu	r17, r18
	l.srl	r19, r19, r25
	l.add	r26, r17, r12
	l.or	r21, r21, r19
	l.bf	.L145
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L145:
	l.sfltu	r26, r17
	l.sw	56(r1), r22
	l.srl	r19, r20, r25
	l.sll	r17, r22, r27
	l.add	r8, r21, r24
	l.bf	.L146
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L146:
	l.sfltu	r8, r21
	l.sw	36(r1), r8
	l.or	r17, r19, r17
	l.bf	.L147
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L147:
	l.add	r17, r17, r26
	l.add	r23, r25, r23
	l.lwz	r16, 44(r1)
	l.lwz	r18, 84(r1)
	l.or	r4, r16, r16
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r20, r19, r17
	l.sw	44(r1), r23
	l.jal	__muldi3
	l.sw	124(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 4(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	184(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	132(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 16(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r24, r17, r12
	l.bf	.L148
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L148:
	l.sfltu	r24, r17
	l.lwz	r8, 36(r1)
	l.ori	r21, r0, 1
	l.bf	.L149
	l.add	r15, r8, r28
	l.movhi	r21, hi(0)
.L149:
	l.sfltu	r15, r8
	l.sw	176(r1), r8
	l.sw	36(r1), r15
	l.bf	.L150
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L150:
	l.add	r17, r20, r24
	l.add	r19, r21, r19
	l.add	r28, r2, r17
	l.lwz	r16, 112(r1)
	l.lwz	r18, 68(r1)
	l.or	r6, r16, r16
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	68(r1), r19
	l.sw	80(r1), r20
	l.sw	112(r1), r11
	l.jal	__muldi3
	l.sw	84(r1), r28
	l.or	r6, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r11, r11
	l.lwz	r4, 12(r1)
	l.or	r30, r12, r12
	l.jal	__muldi3
	l.sw	192(r1), r12
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.or	r18, r12, r12
	l.movhi	r3, hi(0)
	l.add	r18, r18, r16
	l.sw	136(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 40(r1)
	l.sfltu	r18, r16
	l.add	r22, r18, r12
	l.bf	.L151
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L151:
	l.sfltu	r22, r18
	l.lwz	r15, 36(r1)
	l.ori	r21, r0, 1
	l.bf	.L152
	l.add	r2, r15, r30
	l.movhi	r21, hi(0)
.L152:
	l.sfltu	r2, r15
	l.sw	164(r1), r15
	l.bf	.L153
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L153:
	l.add	r17, r28, r22
	l.add	r31, r21, r19
	l.lwz	r18, 168(r1)
	l.add	r19, r14, r17
	l.lwz	r16, 72(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	72(r1), r31
	l.sw	36(r1), r19
	l.jal	__muldi3
	l.sw	140(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 20(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	168(r1), r12
	l.or	r4, r16, r16
	l.or	r21, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	160(r1), r21
	l.jal	__muldi3
	l.lwz	r6, 92(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L154
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L154:
	l.sfltu	r20, r16
	l.add	r14, r2, r28
	l.bf	.L155
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L155:
	l.sfltu	r14, r2
	l.bf	.L156
	l.ori	r30, r0, 1
	l.movhi	r30, hi(0)
.L156:
	l.lwz	r16, 64(r1)
	l.lwz	r19, 36(r1)
	l.or	r6, r16, r16
	l.add	r17, r19, r20
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r30, r30, r17
	l.add	r28, r28, r23
	l.jal	__muldi3
	l.sw	156(r1), r11
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.or	r16, r12, r12
	l.sw	196(r1), r12
	l.jal	__muldi3
	l.lwz	r6, 24(r1)
	l.add	r17, r12, r12
	l.sfltu	r17, r12
	l.add	r18, r17, r18
	l.bf	.L157
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L157:
	l.sfltu	r18, r17
	l.add	r7, r14, r16
	l.bf	.L158
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L158:
	l.sfltu	r7, r14
	l.sw	152(r1), r7
	l.bf	.L159
	l.ori	r16, r0, 1
	l.movhi	r16, hi(0)
.L159:
	l.add	r25, r30, r18
	l.add	r17, r17, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r25
	l.lwz	r6, 8(r1)
	l.lwz	r4, 0(r1)
	l.sw	64(r1), r17
	l.jal	__muldi3
	l.sw	144(r1), r11
	l.or	r29, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r4, 4(r1)
	l.sw	8(r1), r29
	l.sw	0(r1), r12
	l.jal	__muldi3
	l.lwz	r6, 16(r1)
	l.lwz	r25, 0(r1)
	l.add	r27, r25, r12
	l.sfltu	r27, r25
	l.sw	4(r1), r27
	l.bf	.L160
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L160:
	l.lwz	r29, 8(r1)
	l.add	r29, r29, r11
	l.add	r25, r25, r29
	l.lwz	r6, 24(r1)
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r4, r6, r6
	l.jal	__muldi3
	l.sw	0(r1), r25
	l.lwz	r27, 4(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	4(r1), r29
	l.bf	.L161
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L161:
	l.lwz	r25, 0(r1)
	l.add	r25, r25, r11
	l.add	r27, r27, r25
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	0(r1), r27
	l.lwz	r6, 40(r1)
	l.jal	__muldi3
	l.lwz	r4, 12(r1)
	l.lwz	r29, 4(r1)
	l.add	r25, r29, r12
	l.sfltu	r25, r29
	l.sw	4(r1), r25
	l.bf	.L162
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L162:
	l.lwz	r27, 0(r1)
	l.add	r11, r27, r11
	l.add	r27, r29, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 92(r1)
	l.sw	0(r1), r27
	l.jal	__muldi3
	l.lwz	r4, 20(r1)
	l.lwz	r25, 4(r1)
	l.add	r12, r25, r12
	l.lwz	r13, 120(r1)
	l.sfltu	r12, r25
	l.add	r6, r12, r13
	l.ori	r29, r0, 1
	l.lwz	r13, 124(r1)
	l.bf	.L163
	l.add	r25, r6, r13
	l.movhi	r29, hi(0)
.L163:
	l.sfltu	r6, r12
	l.lwz	r27, 0(r1)
	l.lwz	r13, 132(r1)
	l.add	r27, r27, r11
	l.add	r12, r25, r13
	l.bf	.L164
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L164:
	l.sfltu	r25, r6
	l.add	r27, r29, r27
	l.lwz	r13, 112(r1)
	l.ori	r6, r0, 1
	l.bf	.L165
	l.add	r29, r12, r13
	l.movhi	r6, hi(0)
.L165:
	l.sfltu	r12, r25
	l.add	r11, r11, r27
	l.lwz	r13, 136(r1)
	l.ori	r27, r0, 1
	l.bf	.L166
	l.add	r25, r29, r13
	l.movhi	r27, hi(0)
.L166:
	l.sfltu	r29, r12
	l.add	r6, r6, r11
	l.lwz	r13, 140(r1)
	l.ori	r11, r0, 1
	l.bf	.L167
	l.add	r12, r25, r13
	l.movhi	r11, hi(0)
.L167:
	l.sfltu	r25, r29
	l.lwz	r21, 160(r1)
	l.add	r27, r27, r6
	l.add	r21, r12, r21
	l.bf	.L168
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L168:
	l.sfltu	r12, r25
	l.add	r11, r11, r27
	l.lwz	r19, 156(r1)
	l.ori	r25, r0, 1
	l.bf	.L169
	l.add	r27, r21, r19
	l.movhi	r25, hi(0)
.L169:
	l.sfltu	r21, r12
	l.add	r19, r29, r11
	l.bf	.L170
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L170:
	l.sfltu	r27, r21
	l.lwz	r23, 144(r1)
	l.add	r12, r23, r23
	l.add	r25, r25, r19
	l.add	r21, r27, r12
	l.bf	.L171
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L171:
	l.lwz	r17, 64(r1)
	l.sfltu	r12, r23
	l.add	r29, r29, r25
	l.add	r25, r21, r17
	l.bf	.L172
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L172:
	l.sfltu	r21, r27
	l.lwz	r27, 44(r1)
	l.add	r19, r19, r29
	l.add	r23, r25, r27
	l.bf	.L173
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L173:
	l.sfltu	r25, r21
	l.add	r19, r19, r17
	l.lwz	r29, 68(r1)
	l.ori	r17, r0, 1
	l.bf	.L174
	l.add	r21, r23, r29
	l.movhi	r17, hi(0)
.L174:
	l.sfltu	r23, r25
	l.add	r27, r27, r19
	l.lwz	r31, 72(r1)
	l.ori	r25, r0, 1
	l.bf	.L175
	l.add	r19, r21, r31
	l.movhi	r25, hi(0)
.L175:
	l.sfltu	r21, r23
	l.add	r17, r17, r27
	l.add	r28, r19, r28
	l.bf	.L176
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L176:
	l.add	r25, r25, r17
	l.sfltu	r19, r21
	l.ori	r17, r0, 26
	l.lwz	r21, 56(r1)
	l.srl	r17, r21, r17
	l.bf	.L177
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L177:
	l.sfltu	r28, r19
	l.add	r23, r23, r25
	l.add	r17, r28, r17
	l.bf	.L178
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L178:
	l.add	r21, r21, r23
	l.sfltu	r17, r28
	l.add	r19, r19, r21
	l.bf	.L179
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L179:
	l.lwz	r23, 80(r1)
	l.sfgtu	r26, r23
	l.add	r21, r21, r19
	l.lwz	r7, 152(r1)
	l.ori	r19, r0, 1
	l.bf	.L124
	l.lwz	r15, 164(r1)
	l.sfne	r26, r23
	l.bnf	.L545
	l.lwz	r8, 176(r1)
	l.movhi	r19, hi(0)
.L124:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L143
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L143:
	l.add	r23, r23, r21
	l.lwz	r21, 84(r1)
	l.sfgtu	r24, r21
	l.bf	.L126
	l.ori	r17, r0, 1
	l.sfne	r24, r21
	l.bnf	.L546
	 l.nop

	l.movhi	r17, hi(0)
.L126:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L142
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L142:
	l.add	r21, r21, r23
	l.lwz	r23, 36(r1)
	l.sfgtu	r22, r23
	l.bf	.L128
	l.ori	r19, r0, 1
	l.sfne	r22, r23
	l.bnf	.L547
	 l.nop

	l.movhi	r19, hi(0)
.L128:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L141
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L141:
	l.sfgtu	r20, r30
	l.add	r23, r23, r21
	l.bf	.L130
	l.ori	r17, r0, 1
	l.sfne	r20, r30
	l.bnf	.L548
	 l.nop

	l.movhi	r17, hi(0)
.L130:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L140
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L140:
	l.sfgtu	r18, r16
	l.add	r21, r21, r23
	l.bf	.L132
	l.ori	r19, r0, 1
	l.sfne	r18, r16
	l.bnf	.L549
	l.lwz	r23, 196(r1)
	l.movhi	r19, hi(0)
.L132:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L138
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L138:
	l.ori	r27, r0, 7
	l.ori	r29, r0, 25
	l.sll	r23, r19, r27
	l.srl	r25, r16, r29
	l.or	r23, r23, r25
	l.add	r17, r17, r21
	l.lwz	r21, 172(r1)
	l.add	r25, r23, r21
	l.srl	r19, r19, r29
	l.sll	r21, r17, r27
	l.sfltu	r25, r23
	l.or	r21, r19, r21
	l.bf	.L139
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L139:
	l.lwz	r27, 200(r1)
	l.add	r21, r21, r27
	l.add	r19, r19, r21
	l.movhi	r21, hi(67043328)
	l.ori	r21, r21, 65535
	l.and	r21, r19, r21
	l.lwz	r23, 128(r1)
	l.sfgtu	r27, r19
	l.sw	0(r23), r21
	l.sw	4(r23), r25
	l.bf	.L134
	l.ori	r23, r0, 1
	l.sfne	r27, r19
	l.bnf	.L550
	l.lwz	r21, 172(r1)
	l.movhi	r23, hi(0)
.L134:
	l.ori	r21, r0, 25
.L551:
	l.srl	r17, r17, r21
	l.add	r17, r23, r17
	l.ori	r25, r0, 6
	l.ori	r27, r0, 26
	l.srl	r19, r19, r27
	l.sll	r21, r17, r25
	l.sfltu	r17, r23
	l.or	r17, r21, r19
	l.bf	.L136
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L136:
	l.lwz	r21, 148(r1)
	l.add	r31, r17, r21
	l.sfltu	r31, r17
	l.movhi	r17, hi(67043328)
	l.sll	r19, r19, r25
	l.ori	r17, r17, 65535
	l.bf	.L137
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L137:
	l.lwz	r21, 188(r1)
	l.add	r19, r19, r21
	l.add	r29, r29, r19
	l.lwz	r19, 76(r1)
	l.and	r27, r19, r17
	l.lwz	r19, 48(r1)
	l.and	r25, r19, r17
	l.lwz	r19, 28(r1)
	l.lwz	r13, 32(r1)
	l.and	r23, r19, r17
	l.lwz	r19, 52(r1)
	l.and	r21, r19, r17
	l.lwz	r19, 60(r1)
	l.and	r19, r19, r17
	l.and	r17, r13, r17
	l.movhi	r13, hi(33488896)
	l.ori	r13, r13, 65535
	l.and	r16, r16, r13
	l.lwz	r14, 292(r1)
	l.lwz	r13, 128(r1)
	l.sw	8(r13), r29
	l.sw	24(r13), r25
	l.lwz	r29, 116(r1)
	l.lwz	r25, 104(r1)
	l.sw	32(r13), r23
	l.sw	40(r13), r21
	l.lwz	r23, 100(r1)
	l.lwz	r21, 96(r1)
	l.sw	48(r13), r19
	l.sw	56(r13), r17
	l.lwz	r19, 88(r1)
	l.lwz	r17, 108(r1)
	l.sw	64(r13), r16
	l.sw	12(r13), r31
	l.lwz	r16, 296(r1)
	l.sw	16(r13), r27
	l.sw	20(r13), r29
	l.sw	28(r13), r25
	l.sw	36(r13), r23
	l.sw	44(r13), r21
	l.sw	52(r13), r19
	l.sw	60(r13), r17
	l.sw	68(r13), r7
	l.lwz	r18, 300(r1)
	l.lwz	r20, 304(r1)
	l.lwz	r22, 308(r1)
	l.lwz	r24, 312(r1)
	l.lwz	r26, 316(r1)
	l.lwz	r28, 320(r1)
	l.lwz	r30, 324(r1)
	l.lwz	r2, 328(r1)
	l.lwz	r9, 332(r1)
	l.jr	r9
	l.addi	r1, r1, 336
.L550:
	l.sfgtu	r21, r25
	l.bf	.L551
	l.ori	r21, r0, 25
	l.j	.L551
	l.movhi	r23, hi(0)
.L522:
	l.lwz	r23, 268(r1)
	l.sfgtu	r23, r2
	l.bf	.L78
	 l.nop

	l.j	.L78
	l.movhi	r19, hi(0)
.L523:
	l.lwz	r21, 272(r1)
	l.sfgtu	r21, r14
	l.bf	.L80
	 l.nop

	l.j	.L80
	l.movhi	r17, hi(0)
.L524:
	l.lwz	r23, 120(r1)
	l.sfgtu	r23, r25
	l.bf	.L552
	l.add	r20, r17, r19
	l.j	.L82
	l.movhi	r19, hi(0)
.L525:
	l.lwz	r23, 252(r1)
	l.sfgtu	r23, r7
	l.bf	.L84
	 l.nop

	l.j	.L84
	l.movhi	r19, hi(0)
.L518:
	l.lwz	r21, 276(r1)
	l.sfgtu	r21, r2
	l.bf	.L70
	 l.nop

	l.j	.L70
	l.movhi	r17, hi(0)
.L519:
	l.lwz	r23, 120(r1)
	l.sfgtu	r23, r25
	l.bf	.L553
	l.add	r20, r17, r19
	l.j	.L72
	l.movhi	r19, hi(0)
.L520:
	l.lwz	r23, 260(r1)
	l.sfgtu	r23, r7
	l.bf	.L74
	 l.nop

	l.j	.L74
	l.movhi	r19, hi(0)
.L521:
	l.lwz	r21, 264(r1)
	l.sfgtu	r21, r8
	l.bf	.L76
	 l.nop

	l.j	.L76
	l.movhi	r17, hi(0)
.L530:
	l.lwz	r23, 244(r1)
	l.sfgtu	r23, r7
	l.bf	.L94
	 l.nop

	l.j	.L94
	l.movhi	r19, hi(0)
.L531:
	l.lwz	r21, 248(r1)
	l.sfgtu	r21, r8
	l.bf	.L96
	 l.nop

	l.j	.L96
	l.movhi	r17, hi(0)
.L532:
	l.lwz	r23, 252(r1)
	l.sfgtu	r23, r2
	l.bf	.L98
	 l.nop

	l.j	.L98
	l.movhi	r19, hi(0)
.L533:
	l.lwz	r21, 256(r1)
	l.sfgtu	r21, r14
	l.bf	.L100
	 l.nop

	l.j	.L100
	l.movhi	r17, hi(0)
.L526:
	l.lwz	r21, 256(r1)
	l.sfgtu	r21, r8
	l.bf	.L86
	 l.nop

	l.j	.L86
	l.movhi	r17, hi(0)
.L527:
	l.lwz	r23, 260(r1)
	l.sfgtu	r23, r2
	l.bf	.L88
	 l.nop

	l.j	.L88
	l.movhi	r19, hi(0)
.L528:
	l.lwz	r21, 264(r1)
	l.sfgtu	r21, r14
	l.bf	.L90
	 l.nop

	l.j	.L90
	l.movhi	r17, hi(0)
.L529:
	l.lwz	r23, 120(r1)
	l.sfgtu	r23, r25
	l.bf	.L554
	l.add	r20, r17, r19
	l.j	.L92
	l.movhi	r19, hi(0)
.L538:
	l.lwz	r21, 244(r1)
	l.sfgtu	r21, r30
	l.bf	.L110
	 l.nop

	l.j	.L110
	l.movhi	r17, hi(0)
.L539:
	l.lwz	r23, 80(r1)
	l.sfgtu	r23, r25
	l.bf	.L555
	l.add	r20, r17, r19
	l.j	.L112
	l.movhi	r19, hi(0)
.L540:
	l.lwz	r23, 236(r1)
	l.sfgtu	r23, r7
	l.bf	.L114
	 l.nop

	l.j	.L114
	l.movhi	r19, hi(0)
.L541:
	l.lwz	r21, 240(r1)
	l.sfgtu	r21, r8
	l.bf	.L116
	 l.nop

	l.j	.L116
	l.movhi	r17, hi(0)
.L534:
	l.lwz	r23, 120(r1)
	l.sfgtu	r23, r25
	l.bf	.L556
	l.add	r20, r17, r19
	l.j	.L102
	l.movhi	r19, hi(0)
.L535:
	l.lwz	r23, 232(r1)
	l.sfgtu	r23, r7
	l.bf	.L104
	 l.nop

	l.j	.L104
	l.movhi	r19, hi(0)
.L536:
	l.lwz	r21, 236(r1)
	l.sfgtu	r21, r2
	l.bf	.L106
	 l.nop

	l.j	.L106
	l.movhi	r17, hi(0)
.L537:
	l.lwz	r23, 240(r1)
	l.sfgtu	r23, r14
	l.bf	.L108
	 l.nop

	l.j	.L108
	l.movhi	r19, hi(0)
.L546:
	l.lwz	r21, 184(r1)
	l.sfgtu	r21, r15
	l.bf	.L126
	 l.nop

	l.j	.L126
	l.movhi	r17, hi(0)
.L547:
	l.lwz	r23, 192(r1)
	l.sfgtu	r23, r2
	l.bf	.L128
	 l.nop

	l.j	.L128
	l.movhi	r19, hi(0)
.L548:
	l.lwz	r21, 168(r1)
	l.sfgtu	r21, r14
	l.bf	.L130
	 l.nop

	l.j	.L130
	l.movhi	r17, hi(0)
.L549:
	l.sfgtu	r23, r7
	l.bf	.L132
	 l.nop

	l.j	.L132
	l.movhi	r19, hi(0)
.L542:
	l.lwz	r23, 244(r1)
	l.sfgtu	r23, r2
	l.bf	.L118
	 l.nop

	l.j	.L118
	l.movhi	r19, hi(0)
.L543:
	l.lwz	r21, 248(r1)
	l.sfgtu	r21, r14
	l.bf	.L120
	 l.nop

	l.j	.L120
	l.movhi	r17, hi(0)
.L544:
	l.lwz	r23, 120(r1)
	l.sfgtu	r23, r25
	l.bf	.L557
	l.add	r20, r17, r19
	l.j	.L122
	l.movhi	r19, hi(0)
.L545:
	l.lwz	r23, 180(r1)
	l.sfgtu	r23, r8
	l.bf	.L124
	 l.nop

	l.j	.L124
	l.movhi	r19, hi(0)
.L514:
	l.lwz	r23, 152(r1)
	l.sfgtu	r23, r25
	l.bf	.L558
	l.add	r20, r17, r19
	l.j	.L62
	l.movhi	r19, hi(0)
.L515:
	l.lwz	r23, 264(r1)
	l.sfgtu	r23, r7
	l.bf	.L64
	 l.nop

	l.j	.L64
	l.movhi	r19, hi(0)
.L516:
	l.lwz	r21, 268(r1)
	l.sfgtu	r21, r8
	l.bf	.L66
	 l.nop

	l.j	.L66
	l.movhi	r17, hi(0)
.L517:
	l.lwz	r23, 272(r1)
	l.sfgtu	r23, r15
	l.bf	.L68
	 l.nop

	l.j	.L68
	l.movhi	r19, hi(0)
.L510:
	l.lwz	r23, 276(r1)
	l.sfgtu	r23, r7
	l.bf	.L54
	 l.nop

	l.j	.L54
	l.movhi	r19, hi(0)
.L511:
	l.lwz	r21, 280(r1)
	l.sfgtu	r21, r8
	l.bf	.L56
	 l.nop

	l.j	.L56
	l.movhi	r17, hi(0)
.L512:
	l.lwz	r23, 284(r1)
	l.sfgtu	r23, r2
	l.bf	.L58
	 l.nop

	l.j	.L58
	l.movhi	r19, hi(0)
.L513:
	l.lwz	r21, 288(r1)
	l.sfgtu	r21, r14
	l.bf	.L60
	 l.nop

	l.j	.L60
	l.movhi	r17, hi(0)
.L506:
	l.lwz	r21, 260(r1)
	l.sfgtu	r21, r7
	l.bf	.L46
	 l.nop

	l.j	.L46
	l.movhi	r17, hi(0)
.L507:
	l.lwz	r23, 264(r1)
	l.sfgtu	r23, r2
	l.bf	.L48
	 l.nop

	l.j	.L48
	l.movhi	r19, hi(0)
.L508:
	l.lwz	r21, 268(r1)
	l.sfgtu	r21, r14
	l.bf	.L50
	 l.nop

	l.j	.L50
	l.movhi	r17, hi(0)
.L509:
	l.lwz	r23, 176(r1)
	l.sfgtu	r23, r25
	l.bf	.L559
	l.add	r20, r17, r19
	l.j	.L52
	l.movhi	r19, hi(0)
	.size	p521_fe_sqr_inner, .-p521_fe_sqr_inner
	.align 4
	.type	p521_fe_mul_inner, @function
p521_fe_mul_inner:
	l.addi	r1, r1, -496
	l.lwz	r17, 12(r4)
	l.lwz	r19, 20(r4)
	l.sw	456(r1), r16
	l.sw	480(r1), r28
	l.add	r16, r17, r17
	l.add	r28, r19, r19
	l.sw	468(r1), r22
	l.sw	476(r1), r26
	l.sw	120(r1), r17
	l.sw	124(r1), r19
	l.sfltu	r16, r17
	l.sw	452(r1), r14
	l.or	r17, r19, r19
	l.sw	460(r1), r18
	l.lwz	r19, 28(r4)
	l.sw	464(r1), r20
	l.sw	472(r1), r24
	l.sw	484(r1), r30
	l.sw	488(r1), r2
	l.sw	492(r1), r9
	l.sw	268(r1), r28
	l.sw	140(r1), r19
	l.or	r26, r4, r4
	l.bf	.L1250
	l.ori	r22, r0, 1
	l.movhi	r22, hi(0)
.L1250:
	l.add	r14, r19, r19
	l.lwz	r21, 36(r26)
	l.sw	200(r1), r14
	l.sfltu	r28, r17
	l.sw	148(r1), r21
	l.bf	.L1251
	l.ori	r18, r0, 1
	l.movhi	r18, hi(0)
.L1251:
	l.add	r2, r21, r21
	l.lwz	r23, 44(r26)
	l.sw	176(r1), r2
	l.sfltu	r14, r19
	l.sw	164(r1), r23
	l.bf	.L1252
	l.ori	r8, r0, 1
	l.movhi	r8, hi(0)
.L1252:
	l.lwz	r25, 52(r26)
	l.sfltu	r2, r21
	l.sw	168(r1), r25
	l.add	r17, r23, r23
	l.bf	.L1253
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L1253:
	l.lwz	r27, 60(r26)
	l.sw	156(r1), r17
	l.sfltu	r17, r23
	l.sw	192(r1), r27
	l.add	r19, r25, r25
	l.bf	.L1254
	l.ori	r13, r0, 1
	l.movhi	r13, hi(0)
.L1254:
	l.lwz	r31, 68(r26)
	l.sw	144(r1), r19
	l.sfltu	r19, r25
	l.sw	272(r1), r31
	l.add	r21, r27, r27
	l.bf	.L1255
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1255:
	l.sw	132(r1), r21
	l.sfltu	r21, r27
	l.add	r23, r31, r31
	l.or	r17, r5, r5
	l.bf	.L1256
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1256:
	l.lwz	r27, 8(r26)
	l.lwz	r15, 24(r26)
	l.lwz	r11, 64(r26)
	l.sfltu	r23, r31
	l.lwz	r5, 32(r26)
	l.lwz	r31, 16(r26)
	l.lwz	r4, 40(r26)
	l.lwz	r9, 56(r26)
	l.sw	64(r1), r23
	l.or	r24, r3, r3
	l.sw	40(r1), r27
	l.lwz	r3, 48(r26)
	l.sw	52(r1), r31
	l.sw	60(r1), r15
	l.sw	196(r1), r11
	l.lwz	r30, 4(r26)
	l.sw	68(r1), r5
	l.sw	116(r1), r30
	l.sw	128(r1), r4
	l.sw	152(r1), r3
	l.sw	172(r1), r9
	l.or	r19, r11, r11
	l.add	r20, r27, r27
	l.add	r7, r31, r31
	l.add	r11, r15, r15
	l.add	r31, r4, r4
	l.add	r15, r5, r5
	l.add	r27, r3, r3
	l.add	r23, r9, r9
	l.ori	r21, r0, 1
	l.bf	.L1257
	l.lwz	r6, 4(r17)
	l.movhi	r21, hi(0)
.L1257:
	l.lwz	r9, 0(r17)
	l.sw	12(r1), r9
	l.lwz	r9, 8(r17)
	l.sw	0(r1), r9
	l.lwz	r9, 12(r17)
	l.sw	72(r1), r9
	l.lwz	r9, 16(r17)
	l.sw	16(r1), r9
	l.lwz	r9, 20(r17)
	l.sw	84(r1), r9
	l.lwz	r9, 24(r17)
	l.sw	4(r1), r9
	l.lwz	r9, 28(r17)
	l.sw	88(r1), r9
	l.lwz	r9, 32(r17)
	l.sw	8(r1), r9
	l.lwz	r9, 36(r17)
	l.sw	92(r1), r9
	l.lwz	r9, 40(r17)
	l.sw	20(r1), r9
	l.lwz	r9, 44(r17)
	l.add	r7, r18, r7
	l.add	r20, r22, r20
	l.sw	96(r1), r9
	l.lwz	r9, 48(r17)
	l.add	r19, r19, r19
	l.sw	160(r1), r7
	l.sw	80(r1), r6
	l.add	r11, r8, r11
	l.sw	24(r1), r9
	l.sw	180(r1), r24
	l.lwz	r9, 52(r17)
	l.sw	184(r1), r20
	l.sw	100(r1), r9
	l.add	r15, r12, r15
	l.add	r31, r13, r31
	l.add	r27, r29, r27
	l.lwz	r24, 56(r17)
	l.add	r29, r21, r19
	l.add	r25, r25, r23
	l.lwz	r26, 0(r26)
	l.movhi	r5, hi(0)
	l.sw	136(r1), r11
	l.movhi	r3, hi(0)
	l.lwz	r13, 60(r17)
	l.lwz	r12, 64(r17)
	l.lwz	r8, 68(r17)
	l.or	r4, r30, r30
	l.sw	112(r1), r15
	l.sw	76(r1), r31
	l.sw	56(r1), r27
	l.sw	48(r1), r25
	l.sw	36(r1), r29
	l.sw	104(r1), r13
	l.sw	108(r1), r8
	l.jal	__muldi3
	l.sw	28(r1), r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r4, r30, r30
	l.or	r22, r11, r11
	l.lwz	r6, 12(r1)
	l.jal	__muldi3
	l.or	r20, r12, r12
	l.or	r21, r11, r11
	l.movhi	r5, hi(0)
	l.or	r6, r26, r26
	l.movhi	r3, hi(0)
	l.or	r18, r12, r12
	l.sw	32(r1), r26
	l.sw	328(r1), r21
	l.jal	__muldi3
	l.lwz	r4, 80(r1)
	l.add	r17, r18, r22
	l.sfltu	r17, r22
	l.add	r18, r17, r12
	l.bf	.L1258
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1258:
	l.sfltu	r18, r17
	l.bf	.L1259
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1259:
	l.add	r8, r17, r19
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r26, 108(r1)
	l.or	r6, r26, r26
	l.sw	212(r1), r8
	l.jal	__muldi3
	l.sw	264(r1), r11
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r22, r11, r11
	l.lwz	r6, 28(r1)
	l.or	r30, r12, r12
	l.jal	__muldi3
	l.sw	376(r1), r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r4, r26, r26
	l.or	r16, r12, r12
	l.sw	276(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 184(r1)
	l.add	r19, r16, r22
	l.sfltu	r19, r22
	l.add	r17, r19, r12
	l.bf	.L1260
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1260:
	l.add	r22, r30, r20
	l.sw	368(r1), r22
	l.sfltu	r17, r19
	l.bf	.L1261
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1261:
	l.sfltu	r22, r20
	l.bf	.L1262
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1262:
	l.add	r13, r25, r23
	l.add	r18, r18, r17
	l.lwz	r30, 104(r1)
	l.movhi	r5, hi(0)
	l.or	r6, r30, r30
	l.movhi	r3, hi(0)
	l.or	r4, r28, r28
	l.sw	216(r1), r13
	l.add	r13, r19, r18
	l.sw	364(r1), r17
	l.or	r26, r13, r13
	l.jal	__muldi3
	l.sw	280(r1), r11
	l.or	r6, r24, r24
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r4, r28, r28
	l.or	r16, r11, r11
	l.sw	44(r1), r24
	l.sw	380(r1), r12
	l.jal	__muldi3
	l.or	r24, r12, r12
	l.or	r4, r30, r30
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r12, r12
	l.sw	284(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 160(r1)
	l.add	r19, r18, r16
	l.sfltu	r19, r16
	l.add	r30, r19, r12
	l.bf	.L1263
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1263:
	l.add	r20, r22, r24
	l.sw	372(r1), r20
	l.sfltu	r30, r19
	l.bf	.L1264
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1264:
	l.sfltu	r20, r22
	l.bf	.L1265
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1265:
	l.add	r19, r26, r30
	l.add	r12, r27, r25
	l.add	r13, r23, r19
	l.lwz	r28, 100(r1)
	l.movhi	r5, hi(0)
	l.or	r6, r28, r28
	l.movhi	r3, hi(0)
	l.or	r4, r14, r14
	l.or	r22, r13, r13
	l.sw	228(r1), r13
	l.sw	220(r1), r26
	l.sw	288(r1), r11
	l.jal	__muldi3
	l.sw	224(r1), r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r4, r14, r14
	l.or	r18, r11, r11
	l.lwz	r6, 24(r1)
	l.or	r24, r12, r12
	l.jal	__muldi3
	l.sw	384(r1), r12
	l.or	r4, r28, r28
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	292(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 136(r1)
	l.sfltu	r16, r18
	l.add	r28, r16, r12
	l.bf	.L1266
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1266:
	l.sfltu	r28, r16
	l.add	r13, r20, r24
	l.bf	.L1267
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1267:
	l.sfltu	r13, r20
	l.sw	188(r1), r13
	l.bf	.L1268
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1268:
	l.add	r19, r22, r28
	l.add	r18, r27, r25
	l.add	r13, r23, r19
	l.or	r4, r2, r2
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r14, 96(r1)
	l.or	r6, r14, r14
	l.or	r22, r13, r13
	l.sw	236(r1), r13
	l.sw	232(r1), r18
	l.jal	__muldi3
	l.sw	296(r1), r11
	l.or	r4, r2, r2
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 20(r1)
	l.or	r2, r12, r12
	l.jal	__muldi3
	l.sw	388(r1), r12
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r4, r14, r14
	l.add	r16, r16, r18
	l.sw	300(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 112(r1)
	l.sfltu	r16, r18
	l.add	r26, r16, r12
	l.bf	.L1269
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1269:
	l.sfltu	r26, r16
	l.lwz	r13, 188(r1)
	l.ori	r27, r0, 1
	l.bf	.L1270
	l.add	r7, r13, r2
	l.movhi	r27, hi(0)
.L1270:
	l.sfltu	r7, r13
	l.sw	360(r1), r13
	l.sw	188(r1), r7
	l.bf	.L1271
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1271:
	l.add	r14, r27, r25
	l.add	r19, r22, r26
	l.lwz	r24, 92(r1)
	l.lwz	r16, 156(r1)
	l.or	r6, r24, r24
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	240(r1), r14
	l.add	r14, r23, r19
	l.sw	304(r1), r11
	l.jal	__muldi3
	l.sw	244(r1), r14
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 8(r1)
	l.or	r2, r12, r12
	l.jal	__muldi3
	l.sw	392(r1), r12
	l.or	r4, r24, r24
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	308(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 76(r1)
	l.sfltu	r16, r18
	l.add	r24, r16, r12
	l.bf	.L1272
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1272:
	l.sfltu	r24, r16
	l.lwz	r7, 188(r1)
	l.ori	r27, r0, 1
	l.bf	.L1273
	l.add	r8, r7, r2
	l.movhi	r27, hi(0)
.L1273:
	l.sfltu	r8, r7
	l.sw	356(r1), r7
	l.sw	188(r1), r8
	l.bf	.L1274
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1274:
	l.add	r19, r14, r24
	l.add	r2, r27, r25
	l.add	r14, r23, r19
	l.lwz	r22, 88(r1)
	l.lwz	r16, 144(r1)
	l.or	r6, r22, r22
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	248(r1), r2
	l.sw	312(r1), r11
	l.jal	__muldi3
	l.sw	252(r1), r14
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 4(r1)
	l.or	r2, r12, r12
	l.jal	__muldi3
	l.sw	396(r1), r12
	l.or	r4, r22, r22
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	316(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 56(r1)
	l.sfltu	r16, r18
	l.add	r22, r16, r12
	l.bf	.L1275
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1275:
	l.sfltu	r22, r16
	l.lwz	r8, 188(r1)
	l.ori	r25, r0, 1
	l.bf	.L1276
	l.add	r15, r8, r2
	l.movhi	r25, hi(0)
.L1276:
	l.sfltu	r15, r8
	l.sw	352(r1), r8
	l.sw	204(r1), r15
	l.bf	.L1277
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L1277:
	l.add	r19, r14, r22
	l.add	r21, r25, r23
	l.add	r17, r2, r19
	l.lwz	r20, 84(r1)
	l.lwz	r16, 132(r1)
	l.or	r6, r20, r20
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	256(r1), r21
	l.sw	188(r1), r17
	l.jal	__muldi3
	l.sw	320(r1), r11
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 16(r1)
	l.or	r14, r12, r12
	l.jal	__muldi3
	l.sw	400(r1), r12
	l.or	r4, r20, r20
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	324(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 48(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L1278
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1278:
	l.sfltu	r20, r16
	l.lwz	r15, 204(r1)
	l.ori	r27, r0, 1
	l.bf	.L1279
	l.add	r2, r15, r14
	l.movhi	r27, hi(0)
.L1279:
	l.sfltu	r2, r15
	l.sw	348(r1), r15
	l.bf	.L1280
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L1280:
	l.add	r23, r27, r23
	l.lwz	r17, 188(r1)
	l.lwz	r16, 64(r1)
	l.add	r19, r17, r20
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	260(r1), r23
	l.add	r14, r14, r19
	l.lwz	r6, 72(r1)
	l.jal	__muldi3
	l.sw	344(r1), r11
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 0(r1)
	l.jal	__muldi3
	l.sw	208(r1), r12
	l.or	r23, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	340(r1), r23
	l.lwz	r6, 36(r1)
	l.jal	__muldi3
	l.lwz	r4, 72(r1)
	l.sfltu	r16, r18
	l.ori	r31, r0, 1
	l.bf	.L1281
	l.add	r18, r16, r12
	l.movhi	r31, hi(0)
.L1281:
	l.lwz	r17, 208(r1)
	l.add	r17, r2, r17
	l.sw	204(r1), r17
	l.sfltu	r18, r16
	l.bf	.L1282
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1282:
	l.sfltu	r17, r2
	l.lwz	r29, 264(r1)
	l.lwz	r21, 328(r1)
	l.ori	r16, r0, 1
	l.bf	.L1283
	l.add	r27, r29, r21
	l.movhi	r16, hi(0)
.L1283:
	l.add	r19, r19, r31
	l.add	r29, r14, r18
	l.sw	332(r1), r19
	l.sfltu	r27, r21
	l.sw	328(r1), r27
	l.sw	336(r1), r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r29
	l.ori	r19, r0, 1
	l.lwz	r6, 32(r1)
	l.bf	.L1284
	l.lwz	r4, 12(r1)
	l.movhi	r19, hi(0)
.L1284:
	l.jal	__muldi3
	l.sw	264(r1), r19
	l.lwz	r27, 328(r1)
	l.add	r31, r27, r12
	l.sfltu	r31, r27
	l.sw	328(r1), r31
	l.bf	.L1285
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1285:
	l.lwz	r19, 264(r1)
	l.add	r11, r19, r11
	l.add	r29, r29, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 184(r1)
	l.lwz	r4, 28(r1)
	l.jal	__muldi3
	l.sw	184(r1), r29
	l.lwz	r31, 328(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	264(r1), r27
	l.bf	.L1286
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1286:
	l.lwz	r29, 184(r1)
	l.add	r29, r29, r11
	l.add	r31, r31, r29
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	184(r1), r31
	l.lwz	r6, 160(r1)
	l.jal	__muldi3
	l.lwz	r4, 44(r1)
	l.lwz	r27, 264(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	264(r1), r29
	l.bf	.L1287
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1287:
	l.lwz	r31, 184(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	184(r1), r27
	l.lwz	r6, 136(r1)
	l.jal	__muldi3
	l.lwz	r4, 24(r1)
	l.lwz	r29, 264(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	264(r1), r31
	l.bf	.L1288
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1288:
	l.lwz	r27, 184(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	184(r1), r29
	l.lwz	r6, 112(r1)
	l.jal	__muldi3
	l.lwz	r4, 20(r1)
	l.lwz	r31, 264(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	264(r1), r27
	l.bf	.L1289
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1289:
	l.lwz	r29, 184(r1)
	l.add	r29, r29, r11
	l.add	r31, r31, r29
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	184(r1), r31
	l.lwz	r6, 76(r1)
	l.jal	__muldi3
	l.lwz	r4, 8(r1)
	l.lwz	r27, 264(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	264(r1), r29
	l.bf	.L1290
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1290:
	l.lwz	r31, 184(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	184(r1), r27
	l.lwz	r6, 56(r1)
	l.jal	__muldi3
	l.lwz	r4, 4(r1)
	l.lwz	r29, 264(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	264(r1), r31
	l.bf	.L1291
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1291:
	l.lwz	r27, 184(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	184(r1), r29
	l.lwz	r6, 48(r1)
	l.jal	__muldi3
	l.lwz	r4, 16(r1)
	l.lwz	r31, 264(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	264(r1), r27
	l.bf	.L1292
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1292:
	l.lwz	r29, 184(r1)
	l.add	r11, r29, r11
	l.add	r29, r31, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 36(r1)
	l.sw	184(r1), r29
	l.jal	__muldi3
	l.lwz	r4, 0(r1)
	l.lwz	r27, 264(r1)
	l.add	r12, r27, r12
	l.lwz	r19, 276(r1)
	l.sfltu	r12, r27
	l.add	r5, r12, r19
	l.ori	r31, r0, 1
	l.lwz	r19, 280(r1)
	l.bf	.L1293
	l.add	r6, r5, r19
	l.movhi	r31, hi(0)
.L1293:
	l.sfltu	r5, r12
	l.lwz	r29, 184(r1)
	l.lwz	r19, 284(r1)
	l.add	r29, r29, r11
	l.add	r27, r6, r19
	l.bf	.L1294
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L1294:
	l.sfltu	r6, r5
	l.add	r29, r31, r29
	l.lwz	r19, 288(r1)
	l.ori	r12, r0, 1
	l.bf	.L1295
	l.add	r31, r27, r19
	l.movhi	r12, hi(0)
.L1295:
	l.sfltu	r27, r6
	l.add	r11, r11, r29
	l.lwz	r19, 292(r1)
	l.ori	r6, r0, 1
	l.bf	.L1296
	l.add	r29, r31, r19
	l.movhi	r6, hi(0)
.L1296:
	l.sfltu	r31, r27
	l.add	r12, r12, r11
	l.lwz	r19, 296(r1)
	l.ori	r11, r0, 1
	l.bf	.L1297
	l.add	r27, r29, r19
	l.movhi	r11, hi(0)
.L1297:
	l.sfltu	r29, r31
	l.add	r6, r6, r12
	l.lwz	r19, 300(r1)
	l.ori	r12, r0, 1
	l.bf	.L1298
	l.add	r31, r27, r19
	l.movhi	r12, hi(0)
.L1298:
	l.sfltu	r27, r29
	l.add	r11, r11, r6
	l.lwz	r19, 304(r1)
	l.ori	r6, r0, 1
	l.bf	.L1299
	l.add	r29, r31, r19
	l.movhi	r6, hi(0)
.L1299:
	l.sfltu	r31, r27
	l.add	r12, r12, r11
	l.lwz	r19, 308(r1)
	l.ori	r11, r0, 1
	l.bf	.L1300
	l.add	r27, r29, r19
	l.movhi	r11, hi(0)
.L1300:
	l.sfltu	r29, r31
	l.add	r6, r6, r12
	l.lwz	r19, 312(r1)
	l.ori	r12, r0, 1
	l.bf	.L1301
	l.add	r31, r27, r19
	l.movhi	r12, hi(0)
.L1301:
	l.sfltu	r27, r29
	l.add	r11, r11, r6
	l.lwz	r19, 316(r1)
	l.ori	r6, r0, 1
	l.bf	.L1302
	l.add	r29, r31, r19
	l.movhi	r6, hi(0)
.L1302:
	l.sfltu	r31, r27
	l.add	r12, r12, r11
	l.lwz	r19, 320(r1)
	l.ori	r11, r0, 1
	l.bf	.L1303
	l.add	r27, r29, r19
	l.movhi	r11, hi(0)
.L1303:
	l.sfltu	r29, r31
	l.add	r6, r6, r12
	l.lwz	r19, 324(r1)
	l.ori	r12, r0, 1
	l.bf	.L1304
	l.add	r31, r27, r19
	l.movhi	r12, hi(0)
.L1304:
	l.sfltu	r27, r29
	l.lwz	r25, 344(r1)
	l.add	r11, r11, r6
	l.add	r25, r31, r25
	l.bf	.L1305
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1305:
	l.sfltu	r31, r27
	l.lwz	r23, 340(r1)
	l.add	r12, r12, r11
	l.add	r23, r25, r23
	l.bf	.L1306
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1306:
	l.sfltu	r25, r31
	l.lwz	r21, 336(r1)
	l.add	r29, r29, r12
	l.add	r21, r23, r21
	l.bf	.L1307
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1307:
	l.sfltu	r23, r25
	l.add	r27, r27, r29
	l.lwz	r8, 212(r1)
	l.ori	r12, r0, 1
	l.bf	.L1308
	l.add	r29, r21, r8
	l.movhi	r12, hi(0)
.L1308:
	l.sfltu	r21, r23
	l.add	r31, r31, r27
	l.lwz	r13, 216(r1)
	l.ori	r27, r0, 1
	l.bf	.L1309
	l.add	r25, r29, r13
	l.movhi	r27, hi(0)
.L1309:
	l.sfltu	r29, r21
	l.add	r12, r12, r31
	l.lwz	r17, 224(r1)
	l.ori	r31, r0, 1
	l.bf	.L1310
	l.add	r23, r25, r17
	l.movhi	r31, hi(0)
.L1310:
	l.sfltu	r25, r29
	l.lwz	r17, 232(r1)
	l.add	r27, r27, r12
	l.add	r21, r23, r17
	l.bf	.L1311
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1311:
	l.sfltu	r23, r25
	l.add	r31, r31, r27
	l.lwz	r17, 240(r1)
	l.ori	r27, r0, 1
	l.bf	.L1312
	l.add	r25, r21, r17
	l.movhi	r27, hi(0)
.L1312:
	l.sfltu	r21, r23
	l.add	r29, r29, r31
	l.lwz	r17, 248(r1)
	l.ori	r31, r0, 1
	l.bf	.L1313
	l.add	r23, r25, r17
	l.movhi	r31, hi(0)
.L1313:
	l.sfltu	r25, r21
	l.add	r27, r27, r29
	l.lwz	r21, 256(r1)
	l.ori	r29, r0, 1
	l.bf	.L1314
	l.add	r21, r23, r21
	l.movhi	r29, hi(0)
.L1314:
	l.sfltu	r23, r25
	l.add	r31, r31, r27
	l.lwz	r17, 260(r1)
	l.ori	r27, r0, 1
	l.bf	.L1315
	l.add	r25, r21, r17
	l.movhi	r27, hi(0)
.L1315:
	l.sfltu	r21, r23
	l.add	r29, r29, r31
	l.bf	.L1316
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1316:
	l.sfltu	r25, r21
	l.lwz	r19, 332(r1)
	l.add	r27, r27, r29
	l.add	r19, r25, r19
	l.bf	.L1317
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1317:
	l.add	r23, r23, r27
	l.sfltu	r19, r25
	l.add	r21, r21, r23
	l.bf	.L1318
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1318:
	l.lwz	r25, 220(r1)
	l.lwz	r17, 364(r1)
	l.sfgtu	r17, r25
	l.add	r23, r23, r21
	l.lwz	r15, 348(r1)
	l.ori	r21, r0, 1
	l.lwz	r8, 352(r1)
	l.lwz	r7, 356(r1)
	l.bf	.L561
	l.lwz	r13, 360(r1)
	l.sfne	r17, r25
	l.bnf	.L1321
	l.lwz	r17, 376(r1)
	l.movhi	r21, hi(0)
.L561:
	l.add	r17, r19, r21
.L1405:
	l.sfltu	r17, r19
	l.bf	.L1249
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1249:
	l.add	r21, r21, r23
	l.lwz	r23, 228(r1)
	l.sfgtu	r30, r23
	l.bf	.L563
	l.ori	r19, r0, 1
	l.sfne	r30, r23
	l.bnf	.L1322
	 l.nop

	l.movhi	r19, hi(0)
.L563:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L1248
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1248:
	l.add	r23, r23, r21
	l.lwz	r21, 236(r1)
	l.sfgtu	r28, r21
	l.bf	.L565
	l.ori	r17, r0, 1
	l.sfne	r28, r21
	l.bnf	.L1323
	 l.nop

	l.movhi	r17, hi(0)
.L565:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L1247
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1247:
	l.add	r21, r21, r23
	l.lwz	r23, 244(r1)
	l.sfgtu	r26, r23
	l.bf	.L567
	l.ori	r19, r0, 1
	l.sfne	r26, r23
	l.bnf	.L1324
	 l.nop

	l.movhi	r19, hi(0)
.L567:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L1246
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1246:
	l.add	r23, r23, r21
	l.lwz	r21, 252(r1)
	l.sfgtu	r24, r21
	l.bf	.L569
	l.ori	r17, r0, 1
	l.sfne	r24, r21
	l.bnf	.L1325
	 l.nop

	l.movhi	r17, hi(0)
.L569:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L1245
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1245:
	l.add	r21, r21, r23
	l.lwz	r23, 188(r1)
	l.sfgtu	r22, r23
	l.bf	.L571
	l.ori	r19, r0, 1
	l.sfne	r22, r23
	l.bnf	.L1326
	 l.nop

	l.movhi	r19, hi(0)
.L571:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L1244
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1244:
	l.sfgtu	r20, r14
	l.add	r23, r23, r21
	l.bf	.L573
	l.ori	r17, r0, 1
	l.sfne	r20, r14
	l.bnf	.L1327
	 l.nop

	l.movhi	r17, hi(0)
.L573:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L1243
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1243:
	l.sfgtu	r18, r16
	l.add	r21, r21, r23
	l.bf	.L575
	l.ori	r19, r0, 1
	l.sfne	r18, r16
	l.bnf	.L1328
	l.lwz	r25, 204(r1)
	l.movhi	r19, hi(0)
.L575:
	l.add	r20, r17, r19
.L1404:
	l.sfltu	r20, r17
	l.bf	.L1207
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1207:
	l.add	r26, r17, r21
	l.movhi	r17, hi(67043328)
	l.ori	r17, r17, 65535
	l.and	r17, r16, r17
	l.lwz	r24, 72(r1)
	l.lwz	r18, 116(r1)
	l.or	r6, r24, r24
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.sw	276(r1), r17
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r22, r11, r11
	l.lwz	r6, 0(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	300(r1), r12
	l.or	r6, r24, r24
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r12, r12
	l.sw	228(r1), r11
	l.jal	__muldi3
	l.lwz	r4, 32(r1)
	l.add	r17, r18, r22
	l.ori	r25, r0, 6
	l.ori	r19, r0, 26
	l.sll	r21, r20, r25
	l.srl	r16, r16, r19
	l.sfltu	r17, r22
	l.add	r24, r17, r12
	l.or	r21, r21, r16
	l.bf	.L1208
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1208:
	l.sfltu	r24, r17
	l.sw	184(r1), r26
	l.sll	r17, r26, r25
	l.srl	r19, r20, r19
	l.add	r8, r21, r28
	l.bf	.L1209
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1209:
	l.sfltu	r8, r21
	l.sw	208(r1), r8
	l.or	r17, r19, r17
	l.bf	.L1210
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1210:
	l.add	r17, r17, r24
	l.add	r23, r25, r23
	l.lwz	r18, 120(r1)
	l.lwz	r16, 80(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r20, r19, r17
	l.sw	188(r1), r23
	l.jal	__muldi3
	l.sw	232(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 12(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	304(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	236(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 40(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r22, r17, r12
	l.bf	.L1211
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1211:
	l.sfltu	r22, r17
	l.lwz	r8, 208(r1)
	l.ori	r23, r0, 1
	l.bf	.L1212
	l.add	r15, r8, r28
	l.movhi	r23, hi(0)
.L1212:
	l.sfltu	r15, r8
	l.sw	296(r1), r8
	l.sw	220(r1), r15
	l.bf	.L1213
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1213:
	l.add	r17, r20, r22
	l.add	r28, r19, r17
	l.add	r27, r23, r21
	l.lwz	r18, 268(r1)
	l.lwz	r16, 108(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	212(r1), r27
	l.sw	208(r1), r20
	l.sw	292(r1), r11
	l.jal	__muldi3
	l.sw	216(r1), r28
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 28(r1)
	l.or	r30, r12, r12
	l.jal	__muldi3
	l.sw	308(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	240(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 160(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L1214
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1214:
	l.sfltu	r20, r16
	l.lwz	r15, 220(r1)
	l.ori	r21, r0, 1
	l.bf	.L1215
	l.add	r13, r15, r30
	l.movhi	r21, hi(0)
.L1215:
	l.sfltu	r13, r15
	l.sw	288(r1), r15
	l.sw	248(r1), r13
	l.bf	.L1216
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L1216:
	l.add	r17, r28, r20
	l.add	r29, r21, r19
	l.add	r30, r2, r17
	l.lwz	r18, 200(r1)
	l.lwz	r16, 104(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	220(r1), r29
	l.sw	244(r1), r11
	l.jal	__muldi3
	l.sw	224(r1), r30
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r26, r11, r11
	l.lwz	r4, 44(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	312(r1), r12
	l.or	r4, r16, r16
	l.or	r21, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r26
	l.sw	284(r1), r21
	l.jal	__muldi3
	l.lwz	r6, 136(r1)
	l.sfltu	r16, r26
	l.add	r18, r16, r12
	l.bf	.L1217
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1217:
	l.sfltu	r18, r16
	l.lwz	r13, 248(r1)
	l.add	r2, r13, r28
	l.bf	.L1218
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L1218:
	l.sfltu	r2, r13
	l.sw	280(r1), r13
	l.bf	.L1219
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L1219:
	l.add	r17, r30, r18
	l.lwz	r16, 176(r1)
	l.lwz	r26, 100(r1)
	l.or	r6, r16, r16
	l.or	r4, r26, r26
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r28, r28, r23
	l.add	r14, r14, r17
	l.jal	__muldi3
	l.sw	268(r1), r11
	l.or	r6, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r11, r11
	l.lwz	r4, 24(r1)
	l.or	r30, r12, r12
	l.jal	__muldi3
	l.sw	316(r1), r12
	l.or	r4, r26, r26
	l.or	r17, r11, r11
	l.or	r26, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r16
	l.sw	264(r1), r17
	l.jal	__muldi3
	l.lwz	r6, 112(r1)
	l.sfltu	r26, r16
	l.ori	r23, r0, 1
	l.bf	.L1220
	l.add	r16, r26, r12
	l.movhi	r23, hi(0)
.L1220:
	l.sfltu	r16, r26
	l.add	r7, r2, r30
	l.bf	.L1221
	l.ori	r26, r0, 1
	l.movhi	r26, hi(0)
.L1221:
	l.sfltu	r7, r2
	l.bf	.L1222
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1222:
	l.add	r25, r14, r16
	l.add	r29, r29, r25
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r23
	l.sw	436(r1), r29
	l.sw	260(r1), r29
	l.sw	440(r1), r7
	l.sw	256(r1), r7
	l.lwz	r6, 0(r1)
	l.lwz	r4, 32(r1)
	l.jal	__muldi3
	l.or	r30, r11, r11
	l.movhi	r5, hi(0)
	l.or	r23, r11, r11
	l.movhi	r3, hi(0)
	l.lwz	r6, 40(r1)
	l.sw	252(r1), r23
	l.sw	248(r1), r12
	l.jal	__muldi3
	l.lwz	r4, 12(r1)
	l.lwz	r25, 248(r1)
	l.add	r12, r25, r12
	l.lwz	r31, 228(r1)
	l.sfltu	r12, r25
	l.add	r5, r12, r31
	l.ori	r6, r0, 1
	l.lwz	r31, 232(r1)
	l.bf	.L1223
	l.add	r25, r5, r31
	l.movhi	r6, hi(0)
.L1223:
	l.sfltu	r5, r12
	l.lwz	r23, 252(r1)
	l.lwz	r31, 236(r1)
	l.add	r23, r23, r11
	l.add	r12, r25, r31
	l.bf	.L1224
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L1224:
	l.sfltu	r25, r5
	l.add	r6, r6, r23
	l.bf	.L1225
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1225:
	l.lwz	r27, 292(r1)
	l.sfltu	r12, r25
	l.add	r11, r11, r6
	l.add	r25, r12, r27
	l.bf	.L1226
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1226:
	l.add	r23, r23, r11
	l.sfltu	r25, r12
	l.sw	228(r1), r25
	l.add	r27, r27, r23
	l.bf	.L1227
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1227:
	l.add	r23, r23, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 160(r1)
	l.lwz	r4, 28(r1)
	l.jal	__muldi3
	l.sw	160(r1), r23
	l.lwz	r25, 228(r1)
	l.add	r27, r25, r12
	l.sfltu	r27, r25
	l.sw	228(r1), r27
	l.bf	.L1228
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1228:
	l.lwz	r23, 160(r1)
	l.add	r23, r23, r11
	l.add	r25, r25, r23
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	160(r1), r25
	l.lwz	r6, 136(r1)
	l.jal	__muldi3
	l.lwz	r4, 44(r1)
	l.lwz	r27, 228(r1)
	l.add	r23, r27, r12
	l.sfltu	r23, r27
	l.sw	228(r1), r23
	l.bf	.L1229
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1229:
	l.lwz	r25, 160(r1)
	l.add	r11, r25, r11
	l.movhi	r5, hi(0)
	l.add	r25, r27, r11
	l.movhi	r3, hi(0)
	l.lwz	r6, 112(r1)
	l.sw	160(r1), r25
	l.jal	__muldi3
	l.lwz	r4, 24(r1)
	l.lwz	r23, 228(r1)
	l.add	r12, r23, r12
	l.lwz	r31, 240(r1)
	l.sfltu	r12, r23
	l.add	r5, r12, r31
	l.ori	r6, r0, 1
	l.lwz	r31, 244(r1)
	l.bf	.L1230
	l.add	r23, r5, r31
	l.movhi	r6, hi(0)
.L1230:
	l.sfltu	r5, r12
	l.lwz	r25, 160(r1)
	l.lwz	r21, 284(r1)
	l.add	r25, r25, r11
	l.add	r21, r23, r21
	l.bf	.L1231
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1231:
	l.sfltu	r23, r5
	l.add	r11, r6, r25
	l.lwz	r19, 268(r1)
	l.ori	r25, r0, 1
	l.bf	.L1232
	l.add	r19, r21, r19
	l.movhi	r25, hi(0)
.L1232:
	l.sfltu	r21, r23
	l.lwz	r17, 264(r1)
	l.add	r27, r27, r11
	l.add	r17, r19, r17
	l.bf	.L1233
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1233:
	l.sfltu	r19, r21
	l.add	r25, r25, r27
	l.add	r30, r17, r30
	l.bf	.L1234
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1234:
	l.sfltu	r17, r19
	l.add	r23, r23, r25
	l.ori	r27, r0, 1
	l.lwz	r25, 188(r1)
	l.bf	.L1235
	l.add	r19, r30, r25
	l.movhi	r27, hi(0)
.L1235:
	l.lwz	r25, 212(r1)
	l.sfltu	r30, r17
	l.add	r21, r21, r23
	l.add	r23, r19, r25
	l.bf	.L1236
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1236:
	l.sfltu	r19, r30
	l.add	r27, r27, r21
	l.lwz	r29, 220(r1)
	l.ori	r21, r0, 1
	l.bf	.L1237
	l.add	r17, r23, r29
	l.movhi	r21, hi(0)
.L1237:
	l.sfltu	r23, r19
	l.add	r25, r25, r27
	l.add	r28, r17, r28
	l.bf	.L1238
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1238:
	l.sfltu	r17, r23
	l.add	r21, r21, r25
	l.add	r26, r28, r26
	l.bf	.L1239
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1239:
	l.add	r19, r19, r21
	l.sfltu	r28, r17
	l.lwz	r21, 184(r1)
	l.ori	r17, r0, 26
	l.srl	r17, r21, r17
	l.bf	.L1240
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1240:
	l.sfltu	r26, r28
	l.add	r23, r23, r19
	l.add	r17, r26, r17
	l.bf	.L1241
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1241:
	l.add	r21, r21, r23
	l.sfltu	r17, r26
	l.add	r19, r19, r21
	l.bf	.L1242
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1242:
	l.lwz	r23, 208(r1)
	l.sfgtu	r24, r23
	l.add	r21, r21, r19
	l.lwz	r7, 256(r1)
	l.ori	r19, r0, 1
	l.lwz	r29, 260(r1)
	l.lwz	r13, 280(r1)
	l.bf	.L577
	l.lwz	r15, 288(r1)
	l.sfne	r24, r23
	l.bnf	.L1329
	l.lwz	r8, 296(r1)
	l.movhi	r19, hi(0)
.L577:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L1206
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1206:
	l.add	r23, r23, r21
	l.lwz	r21, 216(r1)
	l.sfgtu	r22, r21
	l.bf	.L579
	l.ori	r17, r0, 1
	l.sfne	r22, r21
	l.bnf	.L1330
	 l.nop

	l.movhi	r17, hi(0)
.L579:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L1205
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1205:
	l.add	r21, r21, r23
	l.lwz	r23, 224(r1)
	l.sfgtu	r20, r23
	l.bf	.L581
	l.ori	r19, r0, 1
	l.sfne	r20, r23
	l.bnf	.L1331
	 l.nop

	l.movhi	r19, hi(0)
.L581:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L1204
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1204:
	l.sfgtu	r18, r14
	l.add	r23, r23, r21
	l.bf	.L583
	l.ori	r17, r0, 1
	l.sfne	r18, r14
	l.bnf	.L1332
	 l.nop

	l.movhi	r17, hi(0)
.L583:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L1203
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1203:
	l.sfgtu	r16, r29
	l.add	r21, r21, r23
	l.bf	.L585
	l.ori	r19, r0, 1
	l.sfne	r16, r29
	l.bnf	.L1333
	l.lwz	r23, 316(r1)
	l.movhi	r19, hi(0)
.L585:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L1181
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1181:
	l.add	r17, r17, r21
	l.addi	r3, r1, 436
	l.sw	444(r1), r17
	l.sw	448(r1), r19
	l.lwz	r7, 96(r1)
	l.lwz	r6, 20(r1)
	l.lwz	r4, 76(r1)
	l.jal	secp256k1_u128_accum_mul
	l.lwz	r5, 156(r1)
	l.movhi	r5, hi(0)
	l.lwz	r18, 144(r1)
	l.lwz	r16, 92(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.jal	__muldi3
	l.movhi	r3, hi(0)
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 8(r1)
	l.jal	__muldi3
	l.or	r30, r12, r12
	l.or	r4, r16, r16
	l.or	r31, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	240(r1), r31
	l.jal	__muldi3
	l.lwz	r6, 56(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r22, r17, r12
	l.bf	.L1182
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1182:
	l.sfltu	r22, r17
	l.lwz	r13, 440(r1)
	l.ori	r19, r0, 1
	l.bf	.L1183
	l.add	r2, r13, r30
	l.movhi	r19, hi(0)
.L1183:
	l.sfltu	r2, r30
	l.bf	.L1184
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L1184:
	l.add	r19, r19, r21
	l.lwz	r18, 132(r1)
	l.lwz	r16, 88(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r17, 436(r1)
	l.add	r17, r22, r17
	l.add	r28, r28, r17
	l.sw	232(r1), r19
	l.jal	__muldi3
	l.sw	236(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 4(r1)
	l.or	r24, r12, r12
	l.jal	__muldi3
	l.sw	244(r1), r12
	l.or	r4, r16, r16
	l.or	r27, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	228(r1), r27
	l.jal	__muldi3
	l.lwz	r6, 48(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r20, r17, r12
	l.bf	.L1185
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1185:
	l.sfltu	r20, r17
	l.add	r14, r2, r24
	l.bf	.L1186
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1186:
	l.sfltu	r14, r2
	l.bf	.L1187
	l.ori	r26, r0, 1
	l.movhi	r26, hi(0)
.L1187:
	l.add	r17, r17, r23
	l.add	r21, r28, r20
	l.lwz	r18, 64(r1)
	l.lwz	r16, 84(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	220(r1), r17
	l.add	r26, r26, r21
	l.jal	__muldi3
	l.sw	224(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r24, r11, r11
	l.lwz	r4, 16(r1)
	l.jal	__muldi3
	l.sw	160(r1), r12
	l.or	r4, r16, r16
	l.or	r23, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r24
	l.sw	216(r1), r23
	l.jal	__muldi3
	l.lwz	r6, 36(r1)
	l.sfltu	r16, r24
	l.add	r18, r16, r12
	l.bf	.L1188
	l.ori	r8, r0, 1
	l.movhi	r8, hi(0)
.L1188:
	l.lwz	r17, 160(r1)
	l.add	r17, r14, r17
	l.sw	188(r1), r17
	l.sfltu	r18, r16
	l.bf	.L1189
	l.ori	r24, r0, 1
	l.movhi	r24, hi(0)
.L1189:
	l.sfltu	r17, r14
	l.bf	.L1190
	l.ori	r16, r0, 1
	l.movhi	r16, hi(0)
.L1190:
	l.add	r15, r26, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r24, r24, r8
	l.add	r16, r16, r15
	l.lwz	r6, 56(r1)
	l.lwz	r4, 8(r1)
	l.jal	__muldi3
	l.sw	212(r1), r11
	l.or	r15, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 48(r1)
	l.sw	208(r1), r15
	l.sw	184(r1), r12
	l.jal	__muldi3
	l.lwz	r4, 4(r1)
	l.lwz	r8, 184(r1)
	l.add	r6, r8, r12
	l.sfltu	r6, r8
	l.bf	.L1191
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L1191:
	l.lwz	r8, 448(r1)
	l.add	r8, r6, r8
	l.lwz	r15, 208(r1)
	l.sfltu	r8, r6
	l.add	r15, r15, r11
	l.sw	208(r1), r8
	l.add	r12, r12, r15
	l.bf	.L1192
	l.ori	r15, r0, 1
	l.movhi	r15, hi(0)
.L1192:
	l.lwz	r11, 444(r1)
	l.add	r12, r12, r11
	l.add	r15, r15, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	184(r1), r15
	l.lwz	r6, 36(r1)
	l.jal	__muldi3
	l.lwz	r4, 16(r1)
	l.lwz	r8, 208(r1)
	l.add	r12, r8, r12
	l.sfltu	r12, r8
	l.lwz	r31, 240(r1)
	l.add	r31, r12, r31
	l.lwz	r29, 236(r1)
	l.ori	r8, r0, 1
	l.bf	.L1193
	l.add	r29, r31, r29
	l.movhi	r8, hi(0)
.L1193:
	l.sfltu	r31, r12
	l.lwz	r15, 184(r1)
	l.lwz	r27, 228(r1)
	l.add	r15, r15, r11
	l.add	r27, r29, r27
	l.bf	.L1194
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L1194:
	l.sfltu	r29, r31
	l.lwz	r25, 224(r1)
	l.add	r11, r8, r15
	l.add	r25, r27, r25
	l.bf	.L1195
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1195:
	l.sfltu	r27, r29
	l.lwz	r23, 216(r1)
	l.add	r15, r12, r11
	l.add	r23, r25, r23
	l.bf	.L1196
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1196:
	l.sfltu	r25, r27
	l.lwz	r21, 212(r1)
	l.add	r31, r31, r15
	l.add	r21, r23, r21
	l.bf	.L1197
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1197:
	l.sfltu	r23, r25
	l.lwz	r19, 232(r1)
	l.add	r29, r29, r31
	l.add	r19, r21, r19
	l.bf	.L1198
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1198:
	l.sfltu	r21, r23
	l.lwz	r17, 220(r1)
	l.add	r27, r27, r29
	l.add	r17, r19, r17
	l.bf	.L1199
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1199:
	l.sfltu	r19, r21
	l.add	r25, r25, r27
	l.bf	.L1200
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1200:
	l.sfltu	r17, r19
	l.add	r23, r23, r25
	l.add	r24, r17, r24
	l.bf	.L1201
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1201:
	l.add	r21, r21, r23
	l.sfltu	r24, r17
	l.add	r19, r19, r21
	l.bf	.L1202
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1202:
	l.sfgtu	r22, r28
	l.add	r17, r17, r19
	l.bf	.L587
	l.ori	r19, r0, 1
	l.sfne	r22, r28
	l.bnf	.L1334
	l.sfgtu	r30, r2
	l.movhi	r19, hi(0)
.L587:
	l.add	r19, r24, r19
	l.sfltu	r19, r24
	l.bf	.L1180
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1180:
	l.sfgtu	r20, r26
	l.add	r23, r23, r17
	l.bf	.L589
	l.ori	r17, r0, 1
	l.sfne	r20, r26
	l.bnf	.L1335
	 l.nop

	l.movhi	r17, hi(0)
.L589:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L1179
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1179:
	l.sfgtu	r18, r16
	l.add	r21, r21, r23
	l.bf	.L591
	l.ori	r19, r0, 1
	l.sfne	r18, r16
	l.bnf	.L1336
	l.lwz	r25, 188(r1)
	l.movhi	r19, hi(0)
.L591:
	l.add	r20, r17, r19
.L1402:
	l.sfltu	r20, r17
	l.bf	.L1115
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1115:
	l.add	r24, r17, r21
	l.movhi	r17, hi(67043328)
	l.ori	r17, r17, 65535
	l.and	r17, r16, r17
	l.lwz	r18, 116(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r18, r18
	l.movhi	r3, hi(0)
	l.lwz	r28, 84(r1)
	l.or	r6, r28, r28
	l.jal	__muldi3
	l.sw	280(r1), r17
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r22, r11, r11
	l.lwz	r6, 16(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	404(r1), r12
	l.movhi	r5, hi(0)
	l.or	r6, r28, r28
	l.movhi	r3, hi(0)
	l.or	r18, r12, r12
	l.sw	284(r1), r11
	l.jal	__muldi3
	l.lwz	r4, 32(r1)
	l.add	r17, r18, r22
	l.ori	r25, r0, 6
	l.ori	r19, r0, 26
	l.sll	r21, r20, r25
	l.srl	r16, r16, r19
	l.sfltu	r17, r22
	l.add	r13, r17, r12
	l.or	r21, r21, r16
	l.bf	.L1116
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1116:
	l.srl	r19, r20, r19
	l.add	r20, r21, r26
	l.sfltu	r13, r17
	l.sw	212(r1), r24
	l.sw	388(r1), r20
	l.sll	r17, r24, r25
	l.bf	.L1117
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1117:
	l.sfltu	r20, r21
	l.or	r17, r19, r17
	l.bf	.L1118
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1118:
	l.add	r17, r17, r13
	l.add	r21, r25, r23
	l.lwz	r18, 120(r1)
	l.lwz	r16, 72(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	216(r1), r21
	l.add	r24, r19, r17
	l.sw	384(r1), r13
	l.jal	__muldi3
	l.sw	288(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 0(r1)
	l.or	r22, r12, r12
	l.jal	__muldi3
	l.sw	408(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	292(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 40(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r30, r17, r12
	l.bf	.L1119
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1119:
	l.add	r22, r20, r22
	l.sw	392(r1), r22
	l.sfltu	r30, r17
	l.bf	.L1120
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1120:
	l.sfltu	r22, r20
	l.bf	.L1121
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1121:
	l.add	r17, r24, r30
	l.add	r25, r23, r21
	l.add	r26, r19, r17
	l.lwz	r18, 124(r1)
	l.lwz	r16, 80(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	224(r1), r25
	l.sw	220(r1), r24
	l.sw	296(r1), r11
	l.jal	__muldi3
	l.sw	228(r1), r26
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 12(r1)
	l.or	r20, r12, r12
	l.jal	__muldi3
	l.sw	412(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	300(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 52(r1)
	l.sfltu	r16, r18
	l.add	r28, r16, r12
	l.bf	.L1122
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1122:
	l.add	r20, r22, r20
	l.sw	396(r1), r20
	l.sfltu	r28, r16
	l.bf	.L1123
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1123:
	l.sfltu	r20, r22
	l.bf	.L1124
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1124:
	l.add	r17, r26, r28
	l.add	r27, r23, r21
	l.add	r14, r19, r17
	l.lwz	r18, 200(r1)
	l.lwz	r16, 108(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	232(r1), r27
	l.sw	304(r1), r11
	l.jal	__muldi3
	l.sw	236(r1), r14
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 28(r1)
	l.or	r22, r12, r12
	l.jal	__muldi3
	l.sw	416(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	308(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 136(r1)
	l.sfltu	r16, r18
	l.add	r26, r16, r12
	l.bf	.L1125
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1125:
	l.add	r22, r20, r22
	l.sw	400(r1), r22
	l.sfltu	r26, r16
	l.bf	.L1126
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1126:
	l.sfltu	r22, r20
	l.bf	.L1127
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1127:
	l.add	r17, r14, r26
	l.add	r31, r23, r21
	l.add	r20, r19, r17
	l.lwz	r18, 176(r1)
	l.lwz	r16, 104(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	240(r1), r31
	l.sw	312(r1), r11
	l.jal	__muldi3
	l.sw	244(r1), r20
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 44(r1)
	l.or	r14, r12, r12
	l.jal	__muldi3
	l.sw	420(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	316(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 112(r1)
	l.sfltu	r16, r18
	l.add	r24, r16, r12
	l.bf	.L1128
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1128:
	l.sfltu	r24, r16
	l.add	r7, r22, r14
	l.bf	.L1129
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1129:
	l.sfltu	r7, r22
	l.sw	160(r1), r7
	l.bf	.L1130
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1130:
	l.add	r17, r20, r24
	l.add	r13, r23, r21
	l.add	r20, r19, r17
	l.lwz	r18, 156(r1)
	l.lwz	r16, 100(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	248(r1), r13
	l.sw	320(r1), r11
	l.jal	__muldi3
	l.sw	252(r1), r20
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 24(r1)
	l.or	r14, r12, r12
	l.jal	__muldi3
	l.sw	424(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	324(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 76(r1)
	l.sfltu	r16, r18
	l.add	r22, r16, r12
	l.bf	.L1131
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1131:
	l.sfltu	r22, r16
	l.lwz	r7, 160(r1)
	l.ori	r23, r0, 1
	l.bf	.L1132
	l.add	r8, r7, r14
	l.movhi	r23, hi(0)
.L1132:
	l.sfltu	r8, r7
	l.sw	380(r1), r7
	l.sw	160(r1), r8
	l.bf	.L1133
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1133:
	l.add	r17, r20, r22
	l.add	r14, r19, r17
	l.add	r15, r23, r21
	l.lwz	r18, 144(r1)
	l.lwz	r16, 96(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	256(r1), r15
	l.sw	328(r1), r11
	l.jal	__muldi3
	l.sw	260(r1), r14
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 20(r1)
	l.or	r2, r12, r12
	l.jal	__muldi3
	l.sw	428(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	332(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 56(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L1134
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1134:
	l.sfltu	r20, r16
	l.lwz	r8, 160(r1)
	l.ori	r21, r0, 1
	l.bf	.L1135
	l.add	r15, r8, r2
	l.movhi	r21, hi(0)
.L1135:
	l.sfltu	r15, r8
	l.sw	376(r1), r8
	l.sw	160(r1), r15
	l.bf	.L1136
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L1136:
	l.add	r17, r14, r20
	l.add	r12, r21, r19
	l.add	r17, r2, r17
	l.lwz	r18, 132(r1)
	l.lwz	r16, 92(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	184(r1), r17
	l.sw	336(r1), r11
	l.jal	__muldi3
	l.sw	264(r1), r12
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r14, r11, r11
	l.lwz	r4, 8(r1)
	l.or	r2, r12, r12
	l.jal	__muldi3
	l.sw	432(r1), r12
	l.or	r4, r16, r16
	l.or	r25, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r14
	l.sw	372(r1), r25
	l.jal	__muldi3
	l.lwz	r6, 48(r1)
	l.sfltu	r16, r14
	l.add	r18, r16, r12
	l.bf	.L1137
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1137:
	l.sfltu	r18, r16
	l.lwz	r15, 160(r1)
	l.ori	r21, r0, 1
	l.bf	.L1138
	l.add	r2, r15, r2
	l.movhi	r21, hi(0)
.L1138:
	l.sfltu	r2, r15
	l.sw	368(r1), r15
	l.bf	.L1139
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L1139:
	l.add	r8, r21, r19
	l.lwz	r16, 88(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.lwz	r17, 184(r1)
	l.add	r17, r17, r18
	l.sw	268(r1), r8
	l.add	r14, r14, r17
	l.lwz	r6, 64(r1)
	l.jal	__muldi3
	l.sw	364(r1), r11
	l.or	r17, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	160(r1), r17
	l.lwz	r6, 64(r1)
	l.lwz	r4, 4(r1)
	l.jal	__muldi3
	l.sw	208(r1), r12
	l.or	r4, r16, r16
	l.or	r21, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	360(r1), r21
	l.jal	__muldi3
	l.lwz	r6, 36(r1)
	l.lwz	r17, 160(r1)
	l.add	r19, r16, r17
	l.sfltu	r19, r17
	l.add	r16, r19, r12
	l.bf	.L1140
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1140:
	l.lwz	r17, 208(r1)
	l.add	r21, r2, r17
	l.sw	200(r1), r21
	l.sfltu	r16, r19
	l.bf	.L1141
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1141:
	l.sfltu	r21, r2
	l.bf	.L1142
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1142:
	l.add	r27, r14, r16
	l.add	r7, r29, r27
	l.add	r17, r17, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	352(r1), r17
	l.sw	160(r1), r7
	l.lwz	r6, 16(r1)
	l.lwz	r4, 32(r1)
	l.jal	__muldi3
	l.sw	356(r1), r11
	l.or	r29, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	348(r1), r29
	l.sw	340(r1), r12
	l.lwz	r6, 40(r1)
	l.jal	__muldi3
	l.lwz	r4, 0(r1)
	l.lwz	r31, 340(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	344(r1), r27
	l.bf	.L1143
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1143:
	l.lwz	r29, 348(r1)
	l.add	r11, r29, r11
	l.add	r29, r31, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r4, 12(r1)
	l.sw	340(r1), r29
	l.jal	__muldi3
	l.lwz	r6, 52(r1)
	l.lwz	r27, 344(r1)
	l.add	r12, r27, r12
	l.lwz	r7, 284(r1)
	l.sfltu	r12, r27
	l.add	r4, r12, r7
	l.ori	r31, r0, 1
	l.lwz	r7, 288(r1)
	l.bf	.L1144
	l.add	r5, r4, r7
	l.movhi	r31, hi(0)
.L1144:
	l.sfltu	r4, r12
	l.lwz	r29, 340(r1)
	l.lwz	r7, 292(r1)
	l.add	r29, r29, r11
	l.add	r27, r5, r7
	l.bf	.L1145
	l.ori	r6, r0, 1
	l.movhi	r6, hi(0)
.L1145:
	l.sfltu	r5, r4
	l.add	r11, r31, r29
	l.lwz	r7, 296(r1)
	l.ori	r29, r0, 1
	l.bf	.L1146
	l.add	r31, r27, r7
	l.movhi	r29, hi(0)
.L1146:
	l.sfltu	r27, r5
	l.add	r6, r6, r11
	l.lwz	r7, 300(r1)
	l.ori	r11, r0, 1
	l.bf	.L1147
	l.add	r12, r31, r7
	l.movhi	r11, hi(0)
.L1147:
	l.sfltu	r31, r27
	l.add	r29, r29, r6
	l.bf	.L1148
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1148:
	l.sfltu	r12, r31
	l.add	r11, r11, r29
	l.lwz	r7, 304(r1)
	l.ori	r31, r0, 1
	l.bf	.L1149
	l.add	r29, r12, r7
	l.movhi	r31, hi(0)
.L1149:
	l.add	r27, r27, r11
	l.sfltu	r29, r12
	l.sw	284(r1), r29
	l.add	r31, r31, r27
	l.bf	.L1150
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1150:
	l.add	r27, r27, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 136(r1)
	l.lwz	r4, 28(r1)
	l.jal	__muldi3
	l.sw	136(r1), r27
	l.lwz	r29, 284(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	284(r1), r31
	l.bf	.L1151
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1151:
	l.lwz	r27, 136(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	136(r1), r29
	l.lwz	r6, 112(r1)
	l.jal	__muldi3
	l.lwz	r4, 44(r1)
	l.lwz	r31, 284(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	284(r1), r27
	l.bf	.L1152
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1152:
	l.lwz	r29, 136(r1)
	l.add	r29, r29, r11
	l.add	r31, r31, r29
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	136(r1), r31
	l.lwz	r6, 76(r1)
	l.jal	__muldi3
	l.lwz	r4, 24(r1)
	l.lwz	r27, 284(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	284(r1), r29
	l.bf	.L1153
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1153:
	l.lwz	r31, 136(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	136(r1), r27
	l.lwz	r6, 56(r1)
	l.jal	__muldi3
	l.lwz	r4, 20(r1)
	l.lwz	r29, 284(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	284(r1), r31
	l.bf	.L1154
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1154:
	l.lwz	r27, 136(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	136(r1), r29
	l.lwz	r6, 48(r1)
	l.jal	__muldi3
	l.lwz	r4, 8(r1)
	l.lwz	r31, 284(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	284(r1), r27
	l.bf	.L1155
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1155:
	l.lwz	r29, 136(r1)
	l.add	r11, r29, r11
	l.movhi	r5, hi(0)
	l.add	r29, r31, r11
	l.movhi	r3, hi(0)
	l.lwz	r6, 36(r1)
	l.sw	136(r1), r29
	l.jal	__muldi3
	l.lwz	r4, 4(r1)
	l.lwz	r27, 284(r1)
	l.add	r12, r27, r12
	l.lwz	r7, 308(r1)
	l.sfltu	r12, r27
	l.add	r5, r12, r7
	l.ori	r6, r0, 1
	l.lwz	r7, 312(r1)
	l.bf	.L1156
	l.add	r27, r5, r7
	l.movhi	r6, hi(0)
.L1156:
	l.sfltu	r5, r12
	l.lwz	r29, 136(r1)
	l.lwz	r7, 316(r1)
	l.add	r29, r29, r11
	l.add	r31, r27, r7
	l.bf	.L1157
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L1157:
	l.sfltu	r27, r5
	l.add	r12, r6, r29
	l.lwz	r7, 320(r1)
	l.ori	r29, r0, 1
	l.bf	.L1158
	l.add	r5, r31, r7
	l.movhi	r29, hi(0)
.L1158:
	l.sfltu	r31, r27
	l.add	r11, r11, r12
	l.lwz	r7, 324(r1)
	l.ori	r12, r0, 1
	l.bf	.L1159
	l.add	r27, r5, r7
	l.movhi	r12, hi(0)
.L1159:
	l.sfltu	r5, r31
	l.lwz	r7, 328(r1)
	l.add	r29, r29, r11
	l.add	r31, r27, r7
	l.bf	.L1160
	l.ori	r6, r0, 1
	l.movhi	r6, hi(0)
.L1160:
	l.sfltu	r27, r5
	l.add	r12, r12, r29
	l.lwz	r7, 332(r1)
	l.ori	r11, r0, 1
	l.bf	.L1161
	l.add	r29, r31, r7
	l.movhi	r11, hi(0)
.L1161:
	l.sfltu	r31, r27
	l.add	r6, r6, r12
	l.lwz	r7, 336(r1)
	l.ori	r12, r0, 1
	l.bf	.L1162
	l.add	r27, r29, r7
	l.movhi	r12, hi(0)
.L1162:
	l.sfltu	r29, r31
	l.lwz	r25, 372(r1)
	l.add	r11, r11, r6
	l.add	r25, r27, r25
	l.bf	.L1163
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1163:
	l.sfltu	r27, r29
	l.lwz	r23, 364(r1)
	l.add	r12, r12, r11
	l.add	r23, r25, r23
	l.bf	.L1164
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1164:
	l.sfltu	r25, r27
	l.lwz	r21, 360(r1)
	l.add	r31, r31, r12
	l.add	r21, r23, r21
	l.bf	.L1165
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1165:
	l.sfltu	r23, r25
	l.lwz	r19, 356(r1)
	l.add	r29, r29, r31
	l.add	r19, r21, r19
	l.bf	.L1166
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1166:
	l.sfltu	r21, r23
	l.lwz	r17, 216(r1)
	l.add	r27, r27, r29
	l.add	r23, r19, r17
	l.bf	.L1167
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1167:
	l.sfltu	r19, r21
	l.add	r25, r25, r27
	l.lwz	r17, 224(r1)
	l.ori	r27, r0, 1
	l.bf	.L1168
	l.add	r21, r23, r17
	l.movhi	r27, hi(0)
.L1168:
	l.sfltu	r23, r19
	l.add	r31, r31, r25
	l.lwz	r17, 232(r1)
	l.ori	r29, r0, 1
	l.bf	.L1169
	l.add	r25, r21, r17
	l.movhi	r29, hi(0)
.L1169:
	l.sfltu	r21, r23
	l.add	r27, r27, r31
	l.ori	r23, r0, 1
	l.lwz	r31, 240(r1)
	l.bf	.L1170
	l.add	r19, r25, r31
	l.movhi	r23, hi(0)
.L1170:
	l.sfltu	r25, r21
	l.add	r29, r29, r27
	l.lwz	r13, 248(r1)
	l.ori	r27, r0, 1
	l.bf	.L1171
	l.add	r21, r19, r13
	l.movhi	r27, hi(0)
.L1171:
	l.sfltu	r19, r25
	l.add	r23, r23, r29
	l.lwz	r15, 256(r1)
	l.ori	r29, r0, 1
	l.bf	.L1172
	l.add	r25, r21, r15
	l.movhi	r29, hi(0)
.L1172:
	l.sfltu	r21, r19
	l.add	r27, r27, r23
	l.lwz	r12, 264(r1)
	l.ori	r23, r0, 1
	l.bf	.L1173
	l.add	r19, r25, r12
	l.movhi	r23, hi(0)
.L1173:
	l.sfltu	r25, r21
	l.add	r29, r29, r27
	l.lwz	r8, 268(r1)
	l.ori	r27, r0, 1
	l.bf	.L1174
	l.add	r21, r19, r8
	l.movhi	r27, hi(0)
.L1174:
	l.sfltu	r19, r25
	l.lwz	r17, 352(r1)
	l.add	r23, r23, r29
	l.add	r17, r21, r17
	l.bf	.L1175
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1175:
	l.sfltu	r21, r19
	l.ori	r19, r0, 26
	l.add	r27, r27, r23
	l.lwz	r29, 212(r1)
	l.ori	r23, r0, 1
	l.bf	.L1176
	l.srl	r19, r29, r19
	l.movhi	r23, hi(0)
.L1176:
	l.sfltu	r17, r21
	l.add	r25, r25, r27
	l.add	r19, r17, r19
	l.bf	.L1177
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1177:
	l.add	r23, r23, r25
	l.sfltu	r19, r17
	l.add	r21, r21, r23
	l.bf	.L1178
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1178:
	l.lwz	r23, 220(r1)
	l.lwz	r13, 384(r1)
	l.sfgtu	r13, r23
	l.add	r17, r17, r21
	l.lwz	r15, 368(r1)
	l.ori	r21, r0, 1
	l.lwz	r8, 376(r1)
	l.bf	.L593
	l.lwz	r7, 380(r1)
	l.sfne	r13, r23
	l.bnf	.L1337
	l.lwz	r23, 404(r1)
	l.movhi	r21, hi(0)
.L593:
	l.add	r21, r19, r21
	l.sfltu	r21, r19
	l.bf	.L1114
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1114:
	l.lwz	r23, 228(r1)
	l.sfgtu	r30, r23
	l.add	r19, r19, r17
	l.bf	.L595
	l.ori	r17, r0, 1
	l.sfne	r30, r23
	l.bnf	.L1338
	l.lwz	r23, 408(r1)
	l.movhi	r17, hi(0)
.L595:
	l.add	r17, r21, r17
	l.sfltu	r17, r21
	l.bf	.L1113
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1113:
	l.lwz	r23, 236(r1)
	l.sfgtu	r28, r23
	l.add	r21, r21, r19
	l.bf	.L597
	l.ori	r19, r0, 1
	l.sfne	r28, r23
	l.bnf	.L1339
	 l.nop

	l.movhi	r19, hi(0)
.L597:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L1112
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1112:
	l.add	r23, r23, r21
	l.lwz	r21, 244(r1)
	l.sfgtu	r26, r21
	l.bf	.L599
	l.ori	r17, r0, 1
	l.sfne	r26, r21
	l.bnf	.L1340
	 l.nop

	l.movhi	r17, hi(0)
.L599:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L1111
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1111:
	l.add	r21, r21, r23
	l.lwz	r23, 252(r1)
	l.sfgtu	r24, r23
	l.bf	.L601
	l.ori	r19, r0, 1
	l.sfne	r24, r23
	l.bnf	.L1341
	 l.nop

	l.movhi	r19, hi(0)
.L601:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L1110
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1110:
	l.add	r23, r23, r21
	l.lwz	r21, 260(r1)
	l.sfgtu	r22, r21
	l.bf	.L603
	l.ori	r17, r0, 1
	l.sfne	r22, r21
	l.bnf	.L1342
	 l.nop

	l.movhi	r17, hi(0)
.L603:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L1109
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1109:
	l.add	r21, r21, r23
	l.lwz	r23, 184(r1)
	l.sfgtu	r20, r23
	l.bf	.L605
	l.ori	r19, r0, 1
	l.sfne	r20, r23
	l.bnf	.L1343
	 l.nop

	l.movhi	r19, hi(0)
.L605:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L1108
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1108:
	l.sfgtu	r18, r14
	l.add	r23, r23, r21
	l.bf	.L607
	l.ori	r17, r0, 1
	l.sfne	r18, r14
	l.bnf	.L1344
	 l.nop

	l.movhi	r17, hi(0)
.L607:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L1107
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1107:
	l.add	r21, r21, r23
	l.lwz	r23, 160(r1)
	l.sfgtu	r16, r23
	l.bf	.L609
	l.ori	r19, r0, 1
	l.sfne	r16, r23
	l.bnf	.L1345
	l.lwz	r25, 200(r1)
	l.movhi	r19, hi(0)
.L609:
	l.add	r20, r17, r19
.L1401:
	l.sfltu	r20, r17
	l.bf	.L1043
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1043:
	l.lwz	r16, 116(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.lwz	r26, 88(r1)
	l.or	r6, r26, r26
	l.jal	__muldi3
	l.add	r22, r17, r21
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 4(r1)
	l.or	r24, r12, r12
	l.jal	__muldi3
	l.sw	404(r1), r12
	l.movhi	r5, hi(0)
	l.or	r6, r26, r26
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	284(r1), r11
	l.jal	__muldi3
	l.lwz	r4, 32(r1)
	l.add	r17, r16, r18
	l.ori	r27, r0, 6
	l.ori	r25, r0, 26
	l.sll	r21, r20, r27
	l.lwz	r19, 160(r1)
	l.sfltu	r17, r18
	l.srl	r19, r19, r25
	l.add	r13, r17, r12
	l.or	r21, r21, r19
	l.bf	.L1044
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1044:
	l.srl	r19, r20, r25
	l.add	r20, r21, r24
	l.sfltu	r13, r17
	l.sw	212(r1), r22
	l.sw	388(r1), r20
	l.sll	r17, r22, r27
	l.bf	.L1045
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1045:
	l.sfltu	r20, r21
	l.or	r17, r19, r17
	l.bf	.L1046
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1046:
	l.add	r17, r17, r13
	l.add	r21, r25, r23
	l.lwz	r18, 120(r1)
	l.lwz	r16, 84(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	216(r1), r21
	l.add	r24, r19, r17
	l.sw	384(r1), r13
	l.jal	__muldi3
	l.sw	288(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 16(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	408(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	292(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 40(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r30, r17, r12
	l.bf	.L1047
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1047:
	l.add	r22, r20, r26
	l.sw	392(r1), r22
	l.sfltu	r30, r17
	l.bf	.L1048
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1048:
	l.sfltu	r22, r20
	l.bf	.L1049
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1049:
	l.add	r17, r24, r30
	l.add	r27, r23, r21
	l.add	r26, r19, r17
	l.lwz	r18, 124(r1)
	l.lwz	r16, 72(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	224(r1), r27
	l.sw	220(r1), r24
	l.sw	296(r1), r11
	l.jal	__muldi3
	l.sw	228(r1), r26
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 0(r1)
	l.or	r20, r12, r12
	l.jal	__muldi3
	l.sw	412(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	300(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 52(r1)
	l.sfltu	r16, r18
	l.add	r28, r16, r12
	l.bf	.L1050
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1050:
	l.add	r20, r22, r20
	l.sw	396(r1), r20
	l.sfltu	r28, r16
	l.bf	.L1051
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1051:
	l.sfltu	r20, r22
	l.bf	.L1052
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1052:
	l.add	r17, r26, r28
	l.add	r31, r23, r21
	l.add	r14, r19, r17
	l.lwz	r18, 140(r1)
	l.lwz	r16, 80(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	232(r1), r31
	l.sw	304(r1), r11
	l.jal	__muldi3
	l.sw	236(r1), r14
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 12(r1)
	l.or	r2, r12, r12
	l.jal	__muldi3
	l.sw	416(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	308(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 60(r1)
	l.sfltu	r16, r18
	l.add	r26, r16, r12
	l.bf	.L1053
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1053:
	l.add	r22, r20, r2
	l.sw	400(r1), r22
	l.sfltu	r26, r16
	l.bf	.L1054
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1054:
	l.sfltu	r22, r20
	l.bf	.L1055
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1055:
	l.add	r17, r14, r26
	l.add	r13, r23, r21
	l.add	r20, r19, r17
	l.lwz	r18, 176(r1)
	l.lwz	r16, 108(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	240(r1), r13
	l.sw	312(r1), r11
	l.jal	__muldi3
	l.sw	244(r1), r20
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 28(r1)
	l.or	r14, r12, r12
	l.jal	__muldi3
	l.sw	420(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	316(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 112(r1)
	l.sfltu	r16, r18
	l.add	r24, r16, r12
	l.bf	.L1056
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1056:
	l.sfltu	r24, r16
	l.add	r7, r22, r14
	l.bf	.L1057
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1057:
	l.sfltu	r7, r22
	l.sw	136(r1), r7
	l.bf	.L1058
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1058:
	l.add	r17, r20, r24
	l.add	r15, r23, r21
	l.add	r20, r19, r17
	l.lwz	r18, 156(r1)
	l.lwz	r16, 104(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	248(r1), r15
	l.sw	320(r1), r11
	l.jal	__muldi3
	l.sw	252(r1), r20
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 44(r1)
	l.or	r14, r12, r12
	l.jal	__muldi3
	l.sw	424(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	324(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 76(r1)
	l.sfltu	r16, r18
	l.add	r22, r16, r12
	l.bf	.L1059
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1059:
	l.sfltu	r22, r16
	l.lwz	r7, 136(r1)
	l.ori	r23, r0, 1
	l.bf	.L1060
	l.add	r8, r7, r14
	l.movhi	r23, hi(0)
.L1060:
	l.sfltu	r8, r7
	l.sw	380(r1), r7
	l.sw	136(r1), r8
	l.bf	.L1061
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1061:
	l.add	r17, r20, r22
	l.add	r14, r19, r17
	l.add	r12, r23, r21
	l.lwz	r18, 144(r1)
	l.lwz	r16, 100(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	328(r1), r11
	l.sw	256(r1), r12
	l.jal	__muldi3
	l.sw	260(r1), r14
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 24(r1)
	l.or	r2, r12, r12
	l.jal	__muldi3
	l.sw	428(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	332(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 56(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L1062
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1062:
	l.sfltu	r20, r16
	l.lwz	r8, 136(r1)
	l.ori	r21, r0, 1
	l.bf	.L1063
	l.add	r15, r8, r2
	l.movhi	r21, hi(0)
.L1063:
	l.sfltu	r15, r8
	l.sw	376(r1), r8
	l.sw	136(r1), r15
	l.bf	.L1064
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L1064:
	l.add	r17, r14, r20
	l.add	r8, r21, r19
	l.add	r17, r2, r17
	l.lwz	r18, 132(r1)
	l.lwz	r16, 96(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	264(r1), r8
	l.sw	176(r1), r17
	l.jal	__muldi3
	l.sw	336(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r14, r11, r11
	l.lwz	r4, 20(r1)
	l.or	r2, r12, r12
	l.jal	__muldi3
	l.sw	432(r1), r12
	l.or	r4, r16, r16
	l.or	r25, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r14
	l.sw	372(r1), r25
	l.jal	__muldi3
	l.lwz	r6, 48(r1)
	l.sfltu	r16, r14
	l.add	r18, r16, r12
	l.bf	.L1065
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1065:
	l.sfltu	r18, r16
	l.lwz	r15, 136(r1)
	l.ori	r21, r0, 1
	l.bf	.L1066
	l.add	r2, r15, r2
	l.movhi	r21, hi(0)
.L1066:
	l.sfltu	r2, r15
	l.sw	368(r1), r15
	l.bf	.L1067
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L1067:
	l.add	r7, r21, r19
	l.lwz	r16, 92(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.lwz	r17, 176(r1)
	l.add	r17, r17, r18
	l.sw	268(r1), r7
	l.add	r14, r14, r17
	l.lwz	r6, 64(r1)
	l.jal	__muldi3
	l.sw	364(r1), r11
	l.or	r17, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	136(r1), r17
	l.lwz	r6, 64(r1)
	l.lwz	r4, 8(r1)
	l.jal	__muldi3
	l.sw	208(r1), r12
	l.or	r4, r16, r16
	l.or	r21, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	360(r1), r21
	l.jal	__muldi3
	l.lwz	r6, 36(r1)
	l.lwz	r17, 136(r1)
	l.add	r19, r16, r17
	l.sfltu	r19, r17
	l.add	r16, r19, r12
	l.bf	.L1068
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1068:
	l.lwz	r17, 208(r1)
	l.add	r21, r2, r17
	l.sw	184(r1), r21
	l.sfltu	r16, r19
	l.bf	.L1069
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1069:
	l.sfltu	r21, r2
	l.bf	.L1070
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1070:
	l.add	r27, r14, r16
	l.add	r9, r29, r27
	l.add	r17, r17, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	352(r1), r17
	l.sw	136(r1), r9
	l.lwz	r6, 4(r1)
	l.lwz	r4, 32(r1)
	l.jal	__muldi3
	l.sw	356(r1), r11
	l.or	r27, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	348(r1), r27
	l.sw	340(r1), r12
	l.lwz	r6, 40(r1)
	l.jal	__muldi3
	l.lwz	r4, 16(r1)
	l.lwz	r29, 340(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	344(r1), r31
	l.bf	.L1071
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1071:
	l.lwz	r27, 348(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	340(r1), r29
	l.lwz	r6, 52(r1)
	l.jal	__muldi3
	l.lwz	r4, 0(r1)
	l.lwz	r31, 344(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	344(r1), r27
	l.bf	.L1072
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1072:
	l.lwz	r29, 340(r1)
	l.add	r11, r29, r11
	l.movhi	r5, hi(0)
	l.add	r29, r31, r11
	l.movhi	r3, hi(0)
	l.lwz	r6, 60(r1)
	l.lwz	r4, 12(r1)
	l.jal	__muldi3
	l.sw	340(r1), r29
	l.lwz	r27, 344(r1)
	l.lwz	r5, 284(r1)
	l.add	r12, r27, r12
	l.add	r4, r12, r5
	l.sfltu	r12, r27
	l.lwz	r5, 288(r1)
	l.add	r6, r4, r5
	l.bf	.L1073
	l.ori	r5, r0, 1
	l.movhi	r5, hi(0)
.L1073:
	l.sfltu	r4, r12
	l.lwz	r29, 340(r1)
	l.lwz	r3, 292(r1)
	l.add	r29, r29, r11
	l.add	r27, r6, r3
	l.bf	.L1074
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1074:
	l.sfltu	r6, r4
	l.add	r29, r5, r29
	l.ori	r11, r0, 1
	l.lwz	r5, 296(r1)
	l.bf	.L1075
	l.add	r12, r27, r5
	l.movhi	r11, hi(0)
.L1075:
	l.sfltu	r27, r6
	l.add	r31, r31, r29
	l.lwz	r5, 300(r1)
	l.ori	r6, r0, 1
	l.bf	.L1076
	l.add	r29, r12, r5
	l.movhi	r6, hi(0)
.L1076:
	l.sfltu	r12, r27
	l.add	r11, r11, r31
	l.lwz	r5, 304(r1)
	l.ori	r31, r0, 1
	l.bf	.L1077
	l.add	r27, r29, r5
	l.movhi	r31, hi(0)
.L1077:
	l.sfltu	r29, r12
	l.add	r6, r6, r11
	l.lwz	r5, 308(r1)
	l.ori	r11, r0, 1
	l.bf	.L1078
	l.add	r12, r27, r5
	l.movhi	r11, hi(0)
.L1078:
	l.sfltu	r27, r29
	l.add	r31, r31, r6
	l.bf	.L1079
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1079:
	l.sfltu	r12, r27
	l.add	r11, r11, r31
	l.lwz	r5, 312(r1)
	l.ori	r27, r0, 1
	l.bf	.L1080
	l.add	r31, r12, r5
	l.movhi	r27, hi(0)
.L1080:
	l.add	r29, r29, r11
	l.sfltu	r31, r12
	l.sw	284(r1), r31
	l.add	r27, r27, r29
	l.bf	.L1081
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1081:
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 112(r1)
	l.lwz	r4, 28(r1)
	l.jal	__muldi3
	l.sw	112(r1), r29
	l.lwz	r31, 284(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	284(r1), r27
	l.bf	.L1082
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1082:
	l.lwz	r29, 112(r1)
	l.add	r29, r29, r11
	l.add	r31, r31, r29
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	112(r1), r31
	l.lwz	r6, 76(r1)
	l.jal	__muldi3
	l.lwz	r4, 44(r1)
	l.lwz	r27, 284(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	284(r1), r29
	l.bf	.L1083
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1083:
	l.lwz	r31, 112(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	112(r1), r27
	l.lwz	r6, 56(r1)
	l.jal	__muldi3
	l.lwz	r4, 24(r1)
	l.lwz	r29, 284(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	284(r1), r31
	l.bf	.L1084
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1084:
	l.lwz	r27, 112(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	112(r1), r29
	l.lwz	r6, 48(r1)
	l.jal	__muldi3
	l.lwz	r4, 20(r1)
	l.lwz	r31, 284(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	284(r1), r27
	l.bf	.L1085
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1085:
	l.lwz	r29, 112(r1)
	l.add	r11, r29, r11
	l.add	r29, r31, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 36(r1)
	l.sw	112(r1), r29
	l.jal	__muldi3
	l.lwz	r4, 8(r1)
	l.lwz	r27, 284(r1)
	l.add	r12, r27, r12
	l.lwz	r6, 316(r1)
	l.sfltu	r12, r27
	l.add	r6, r12, r6
	l.lwz	r5, 320(r1)
	l.ori	r31, r0, 1
	l.bf	.L1086
	l.add	r5, r6, r5
	l.movhi	r31, hi(0)
.L1086:
	l.sfltu	r6, r12
	l.lwz	r29, 112(r1)
	l.lwz	r4, 324(r1)
	l.add	r29, r29, r11
	l.add	r27, r5, r4
	l.bf	.L1087
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L1087:
	l.sfltu	r5, r6
	l.lwz	r6, 328(r1)
	l.add	r11, r31, r29
	l.add	r31, r27, r6
	l.bf	.L1088
	l.ori	r6, r0, 1
	l.movhi	r6, hi(0)
.L1088:
	l.sfltu	r27, r5
	l.add	r12, r12, r11
	l.lwz	r5, 332(r1)
	l.ori	r11, r0, 1
	l.bf	.L1089
	l.add	r29, r31, r5
	l.movhi	r11, hi(0)
.L1089:
	l.sfltu	r31, r27
	l.add	r6, r6, r12
	l.lwz	r5, 336(r1)
	l.ori	r12, r0, 1
	l.bf	.L1090
	l.add	r27, r29, r5
	l.movhi	r12, hi(0)
.L1090:
	l.sfltu	r29, r31
	l.lwz	r25, 372(r1)
	l.add	r11, r11, r6
	l.add	r25, r27, r25
	l.bf	.L1091
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1091:
	l.sfltu	r27, r29
	l.lwz	r23, 364(r1)
	l.add	r12, r12, r11
	l.add	r23, r25, r23
	l.bf	.L1092
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1092:
	l.sfltu	r25, r27
	l.lwz	r21, 360(r1)
	l.add	r31, r31, r12
	l.add	r21, r23, r21
	l.bf	.L1093
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1093:
	l.sfltu	r23, r25
	l.lwz	r19, 356(r1)
	l.add	r29, r29, r31
	l.add	r19, r21, r19
	l.bf	.L1094
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1094:
	l.sfltu	r21, r23
	l.lwz	r17, 216(r1)
	l.add	r27, r27, r29
	l.add	r23, r19, r17
	l.bf	.L1095
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1095:
	l.add	r25, r25, r27
	l.sfltu	r19, r21
	l.lwz	r27, 224(r1)
	l.add	r21, r23, r27
	l.bf	.L1096
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1096:
	l.sfltu	r23, r19
	l.add	r31, r31, r25
	l.lwz	r17, 232(r1)
	l.ori	r29, r0, 1
	l.bf	.L1097
	l.add	r25, r21, r17
	l.movhi	r29, hi(0)
.L1097:
	l.sfltu	r21, r23
	l.lwz	r13, 240(r1)
	l.add	r27, r27, r31
	l.add	r19, r25, r13
	l.bf	.L1098
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1098:
	l.sfltu	r25, r21
	l.add	r29, r29, r27
	l.lwz	r15, 248(r1)
	l.ori	r27, r0, 1
	l.bf	.L1099
	l.add	r21, r19, r15
	l.movhi	r27, hi(0)
.L1099:
	l.sfltu	r19, r25
	l.add	r23, r23, r29
	l.lwz	r12, 256(r1)
	l.ori	r29, r0, 1
	l.bf	.L1100
	l.add	r25, r21, r12
	l.movhi	r29, hi(0)
.L1100:
	l.sfltu	r21, r19
	l.add	r27, r27, r23
	l.lwz	r8, 264(r1)
	l.ori	r23, r0, 1
	l.bf	.L1101
	l.add	r19, r25, r8
	l.movhi	r23, hi(0)
.L1101:
	l.sfltu	r25, r21
	l.add	r29, r29, r27
	l.lwz	r7, 268(r1)
	l.ori	r27, r0, 1
	l.bf	.L1102
	l.add	r21, r19, r7
	l.movhi	r27, hi(0)
.L1102:
	l.sfltu	r19, r25
	l.lwz	r17, 352(r1)
	l.add	r23, r23, r29
	l.add	r17, r21, r17
	l.bf	.L1103
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1103:
	l.sfltu	r21, r19
	l.ori	r19, r0, 26
	l.add	r27, r27, r23
	l.lwz	r29, 212(r1)
	l.ori	r23, r0, 1
	l.bf	.L1104
	l.srl	r19, r29, r19
	l.movhi	r23, hi(0)
.L1104:
	l.sfltu	r17, r21
	l.add	r25, r25, r27
	l.add	r19, r17, r19
	l.bf	.L1105
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1105:
	l.add	r23, r23, r25
	l.sfltu	r19, r17
	l.add	r21, r21, r23
	l.bf	.L1106
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1106:
	l.lwz	r23, 220(r1)
	l.lwz	r13, 384(r1)
	l.sfgtu	r13, r23
	l.add	r17, r17, r21
	l.lwz	r15, 368(r1)
	l.ori	r21, r0, 1
	l.lwz	r8, 376(r1)
	l.bf	.L611
	l.lwz	r7, 380(r1)
	l.sfne	r13, r23
	l.bnf	.L1346
	l.lwz	r23, 404(r1)
	l.movhi	r21, hi(0)
.L611:
	l.add	r21, r19, r21
	l.sfltu	r21, r19
	l.bf	.L1042
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1042:
	l.lwz	r23, 228(r1)
	l.sfgtu	r30, r23
	l.add	r19, r19, r17
	l.bf	.L613
	l.ori	r17, r0, 1
	l.sfne	r30, r23
	l.bnf	.L1347
	l.lwz	r23, 408(r1)
	l.movhi	r17, hi(0)
.L613:
	l.add	r17, r21, r17
	l.sfltu	r17, r21
	l.bf	.L1041
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1041:
	l.lwz	r23, 236(r1)
	l.sfgtu	r28, r23
	l.add	r21, r21, r19
	l.bf	.L615
	l.ori	r19, r0, 1
	l.sfne	r28, r23
	l.bnf	.L1348
	 l.nop

	l.movhi	r19, hi(0)
.L615:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L1040
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1040:
	l.add	r23, r23, r21
	l.lwz	r21, 244(r1)
	l.sfgtu	r26, r21
	l.bf	.L617
	l.ori	r17, r0, 1
	l.sfne	r26, r21
	l.bnf	.L1349
	 l.nop

	l.movhi	r17, hi(0)
.L617:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L1039
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1039:
	l.add	r21, r21, r23
	l.lwz	r23, 252(r1)
	l.sfgtu	r24, r23
	l.bf	.L619
	l.ori	r19, r0, 1
	l.sfne	r24, r23
	l.bnf	.L1350
	 l.nop

	l.movhi	r19, hi(0)
.L619:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L1038
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1038:
	l.add	r23, r23, r21
	l.lwz	r21, 260(r1)
	l.sfgtu	r22, r21
	l.bf	.L621
	l.ori	r17, r0, 1
	l.sfne	r22, r21
	l.bnf	.L1351
	 l.nop

	l.movhi	r17, hi(0)
.L621:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L1037
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1037:
	l.add	r21, r21, r23
	l.lwz	r23, 176(r1)
	l.sfgtu	r20, r23
	l.bf	.L623
	l.ori	r19, r0, 1
	l.sfne	r20, r23
	l.bnf	.L1352
	 l.nop

	l.movhi	r19, hi(0)
.L623:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L1036
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1036:
	l.sfgtu	r18, r14
	l.add	r23, r23, r21
	l.bf	.L625
	l.ori	r17, r0, 1
	l.sfne	r18, r14
	l.bnf	.L1353
	 l.nop

	l.movhi	r17, hi(0)
.L625:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L1035
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1035:
	l.add	r21, r21, r23
	l.lwz	r23, 136(r1)
	l.sfgtu	r16, r23
	l.bf	.L627
	l.ori	r19, r0, 1
	l.sfne	r16, r23
	l.bnf	.L1354
	l.lwz	r25, 184(r1)
	l.movhi	r19, hi(0)
.L627:
	l.add	r20, r17, r19
.L1403:
	l.sfltu	r20, r17
	l.bf	.L971
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L971:
	l.lwz	r16, 116(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.lwz	r26, 92(r1)
	l.or	r6, r26, r26
	l.jal	__muldi3
	l.add	r22, r17, r21
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 8(r1)
	l.or	r24, r12, r12
	l.jal	__muldi3
	l.sw	404(r1), r12
	l.movhi	r5, hi(0)
	l.or	r6, r26, r26
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	284(r1), r11
	l.jal	__muldi3
	l.lwz	r4, 32(r1)
	l.add	r17, r16, r18
	l.ori	r27, r0, 6
	l.ori	r25, r0, 26
	l.sll	r21, r20, r27
	l.lwz	r19, 136(r1)
	l.sfltu	r17, r18
	l.srl	r19, r19, r25
	l.add	r13, r17, r12
	l.or	r21, r21, r19
	l.bf	.L972
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L972:
	l.srl	r19, r20, r25
	l.add	r20, r21, r24
	l.sfltu	r13, r17
	l.sw	212(r1), r22
	l.sw	388(r1), r20
	l.sll	r17, r22, r27
	l.bf	.L973
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L973:
	l.sfltu	r20, r21
	l.or	r17, r19, r17
	l.bf	.L974
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L974:
	l.add	r17, r17, r13
	l.add	r21, r25, r23
	l.lwz	r18, 120(r1)
	l.lwz	r16, 88(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	216(r1), r21
	l.add	r24, r19, r17
	l.sw	384(r1), r13
	l.jal	__muldi3
	l.sw	288(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 4(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	408(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	292(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 40(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r30, r17, r12
	l.bf	.L975
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L975:
	l.add	r22, r20, r26
	l.sw	392(r1), r22
	l.sfltu	r30, r17
	l.bf	.L976
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L976:
	l.sfltu	r22, r20
	l.bf	.L977
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L977:
	l.add	r17, r24, r30
	l.add	r27, r23, r21
	l.add	r26, r19, r17
	l.lwz	r18, 124(r1)
	l.lwz	r16, 84(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	224(r1), r27
	l.sw	220(r1), r24
	l.sw	296(r1), r11
	l.jal	__muldi3
	l.sw	228(r1), r26
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 16(r1)
	l.or	r20, r12, r12
	l.jal	__muldi3
	l.sw	412(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	300(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 52(r1)
	l.sfltu	r16, r18
	l.add	r28, r16, r12
	l.bf	.L978
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L978:
	l.add	r20, r22, r20
	l.sw	396(r1), r20
	l.sfltu	r28, r16
	l.bf	.L979
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L979:
	l.sfltu	r20, r22
	l.bf	.L980
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L980:
	l.add	r17, r26, r28
	l.add	r31, r23, r21
	l.add	r14, r19, r17
	l.lwz	r18, 140(r1)
	l.lwz	r16, 72(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	232(r1), r31
	l.sw	304(r1), r11
	l.jal	__muldi3
	l.sw	236(r1), r14
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 0(r1)
	l.or	r2, r12, r12
	l.jal	__muldi3
	l.sw	416(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	308(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 60(r1)
	l.sfltu	r16, r18
	l.add	r26, r16, r12
	l.bf	.L981
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L981:
	l.add	r22, r20, r2
	l.sw	400(r1), r22
	l.sfltu	r26, r16
	l.bf	.L982
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L982:
	l.sfltu	r22, r20
	l.bf	.L983
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L983:
	l.add	r17, r14, r26
	l.add	r13, r23, r21
	l.add	r20, r19, r17
	l.lwz	r18, 148(r1)
	l.lwz	r16, 80(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	240(r1), r13
	l.sw	312(r1), r11
	l.jal	__muldi3
	l.sw	244(r1), r20
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 12(r1)
	l.or	r14, r12, r12
	l.jal	__muldi3
	l.sw	420(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	316(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 68(r1)
	l.sfltu	r16, r18
	l.add	r24, r16, r12
	l.bf	.L984
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L984:
	l.sfltu	r24, r16
	l.add	r7, r22, r14
	l.bf	.L985
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L985:
	l.sfltu	r7, r22
	l.sw	112(r1), r7
	l.bf	.L986
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L986:
	l.add	r17, r20, r24
	l.add	r15, r23, r21
	l.add	r20, r19, r17
	l.lwz	r18, 156(r1)
	l.lwz	r16, 108(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	248(r1), r15
	l.sw	320(r1), r11
	l.jal	__muldi3
	l.sw	252(r1), r20
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 28(r1)
	l.or	r14, r12, r12
	l.jal	__muldi3
	l.sw	424(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	324(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 76(r1)
	l.sfltu	r16, r18
	l.add	r22, r16, r12
	l.bf	.L987
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L987:
	l.sfltu	r22, r16
	l.lwz	r7, 112(r1)
	l.ori	r23, r0, 1
	l.bf	.L988
	l.add	r8, r7, r14
	l.movhi	r23, hi(0)
.L988:
	l.sfltu	r8, r7
	l.sw	380(r1), r7
	l.sw	112(r1), r8
	l.bf	.L989
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L989:
	l.add	r17, r20, r22
	l.add	r14, r19, r17
	l.add	r12, r23, r21
	l.lwz	r18, 144(r1)
	l.lwz	r16, 104(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	328(r1), r11
	l.sw	256(r1), r12
	l.jal	__muldi3
	l.sw	260(r1), r14
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 44(r1)
	l.or	r2, r12, r12
	l.jal	__muldi3
	l.sw	428(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	332(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 56(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L990
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L990:
	l.sfltu	r20, r16
	l.lwz	r8, 112(r1)
	l.ori	r21, r0, 1
	l.bf	.L991
	l.add	r15, r8, r2
	l.movhi	r21, hi(0)
.L991:
	l.sfltu	r15, r8
	l.sw	376(r1), r8
	l.sw	112(r1), r15
	l.bf	.L992
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L992:
	l.add	r17, r14, r20
	l.add	r8, r21, r19
	l.add	r17, r2, r17
	l.lwz	r18, 132(r1)
	l.lwz	r16, 100(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	264(r1), r8
	l.sw	156(r1), r17
	l.jal	__muldi3
	l.sw	336(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r14, r11, r11
	l.lwz	r4, 24(r1)
	l.or	r2, r12, r12
	l.jal	__muldi3
	l.sw	432(r1), r12
	l.or	r4, r16, r16
	l.or	r25, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r14
	l.sw	372(r1), r25
	l.jal	__muldi3
	l.lwz	r6, 48(r1)
	l.sfltu	r16, r14
	l.add	r18, r16, r12
	l.bf	.L993
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L993:
	l.sfltu	r18, r16
	l.lwz	r15, 112(r1)
	l.ori	r21, r0, 1
	l.bf	.L994
	l.add	r2, r15, r2
	l.movhi	r21, hi(0)
.L994:
	l.sfltu	r2, r15
	l.sw	368(r1), r15
	l.bf	.L995
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L995:
	l.add	r7, r21, r19
	l.lwz	r16, 96(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.lwz	r17, 156(r1)
	l.add	r17, r17, r18
	l.sw	268(r1), r7
	l.add	r14, r14, r17
	l.lwz	r6, 64(r1)
	l.jal	__muldi3
	l.sw	364(r1), r11
	l.or	r17, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	112(r1), r17
	l.lwz	r6, 64(r1)
	l.lwz	r4, 20(r1)
	l.jal	__muldi3
	l.sw	208(r1), r12
	l.or	r4, r16, r16
	l.or	r21, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	360(r1), r21
	l.jal	__muldi3
	l.lwz	r6, 36(r1)
	l.lwz	r17, 112(r1)
	l.add	r19, r16, r17
	l.sfltu	r19, r17
	l.add	r16, r19, r12
	l.bf	.L996
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L996:
	l.lwz	r17, 208(r1)
	l.add	r21, r2, r17
	l.sw	176(r1), r21
	l.sfltu	r16, r19
	l.bf	.L997
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L997:
	l.sfltu	r21, r2
	l.bf	.L998
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L998:
	l.add	r27, r14, r16
	l.add	r9, r29, r27
	l.add	r17, r17, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	352(r1), r17
	l.sw	112(r1), r9
	l.lwz	r6, 8(r1)
	l.lwz	r4, 32(r1)
	l.jal	__muldi3
	l.sw	356(r1), r11
	l.or	r31, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	348(r1), r31
	l.sw	340(r1), r12
	l.lwz	r6, 40(r1)
	l.jal	__muldi3
	l.lwz	r4, 4(r1)
	l.lwz	r27, 340(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	344(r1), r29
	l.bf	.L999
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L999:
	l.lwz	r31, 348(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	340(r1), r27
	l.lwz	r6, 52(r1)
	l.jal	__muldi3
	l.lwz	r4, 16(r1)
	l.lwz	r29, 344(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	344(r1), r31
	l.bf	.L1000
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1000:
	l.lwz	r27, 340(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	340(r1), r29
	l.lwz	r6, 60(r1)
	l.jal	__muldi3
	l.lwz	r4, 0(r1)
	l.lwz	r31, 344(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	344(r1), r27
	l.bf	.L1001
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1001:
	l.lwz	r29, 340(r1)
	l.add	r11, r29, r11
	l.add	r29, r31, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 68(r1)
	l.sw	340(r1), r29
	l.jal	__muldi3
	l.lwz	r4, 12(r1)
	l.lwz	r27, 344(r1)
	l.add	r12, r27, r12
	l.lwz	r5, 284(r1)
	l.sfltu	r12, r27
	l.add	r6, r12, r5
	l.ori	r31, r0, 1
	l.lwz	r5, 288(r1)
	l.bf	.L1002
	l.add	r27, r6, r5
	l.movhi	r31, hi(0)
.L1002:
	l.sfltu	r6, r12
	l.lwz	r29, 340(r1)
	l.lwz	r5, 292(r1)
	l.add	r29, r29, r11
	l.add	r12, r27, r5
	l.bf	.L1003
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L1003:
	l.sfltu	r27, r6
	l.add	r29, r31, r29
	l.lwz	r5, 296(r1)
	l.ori	r6, r0, 1
	l.bf	.L1004
	l.add	r31, r12, r5
	l.movhi	r6, hi(0)
.L1004:
	l.sfltu	r12, r27
	l.add	r11, r11, r29
	l.lwz	r5, 300(r1)
	l.ori	r29, r0, 1
	l.bf	.L1005
	l.add	r27, r31, r5
	l.movhi	r29, hi(0)
.L1005:
	l.sfltu	r31, r12
	l.add	r6, r6, r11
	l.lwz	r5, 304(r1)
	l.ori	r11, r0, 1
	l.bf	.L1006
	l.add	r12, r27, r5
	l.movhi	r11, hi(0)
.L1006:
	l.sfltu	r27, r31
	l.add	r29, r29, r6
	l.lwz	r5, 308(r1)
	l.ori	r6, r0, 1
	l.bf	.L1007
	l.add	r31, r12, r5
	l.movhi	r6, hi(0)
.L1007:
	l.sfltu	r12, r27
	l.add	r11, r11, r29
	l.lwz	r5, 312(r1)
	l.ori	r29, r0, 1
	l.bf	.L1008
	l.add	r27, r31, r5
	l.movhi	r29, hi(0)
.L1008:
	l.sfltu	r31, r12
	l.add	r6, r6, r11
	l.lwz	r5, 316(r1)
	l.ori	r11, r0, 1
	l.bf	.L1009
	l.add	r12, r27, r5
	l.movhi	r11, hi(0)
.L1009:
	l.sfltu	r27, r31
	l.add	r29, r29, r6
	l.bf	.L1010
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1010:
	l.sfltu	r12, r27
	l.add	r11, r11, r29
	l.lwz	r5, 320(r1)
	l.ori	r29, r0, 1
	l.bf	.L1011
	l.add	r27, r12, r5
	l.movhi	r29, hi(0)
.L1011:
	l.add	r31, r31, r11
	l.sfltu	r27, r12
	l.sw	284(r1), r27
	l.add	r29, r29, r31
	l.bf	.L1012
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1012:
	l.add	r31, r31, r29
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 76(r1)
	l.lwz	r4, 28(r1)
	l.jal	__muldi3
	l.sw	76(r1), r31
	l.lwz	r27, 284(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	284(r1), r29
	l.bf	.L1013
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1013:
	l.lwz	r31, 76(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	76(r1), r27
	l.lwz	r6, 56(r1)
	l.jal	__muldi3
	l.lwz	r4, 44(r1)
	l.lwz	r29, 284(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	284(r1), r31
	l.bf	.L1014
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1014:
	l.lwz	r27, 76(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	76(r1), r29
	l.lwz	r6, 48(r1)
	l.jal	__muldi3
	l.lwz	r4, 24(r1)
	l.lwz	r31, 284(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	284(r1), r27
	l.bf	.L1015
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1015:
	l.lwz	r29, 76(r1)
	l.add	r11, r29, r11
	l.movhi	r5, hi(0)
	l.add	r29, r31, r11
	l.movhi	r3, hi(0)
	l.lwz	r6, 36(r1)
	l.lwz	r4, 20(r1)
	l.jal	__muldi3
	l.sw	76(r1), r29
	l.lwz	r27, 284(r1)
	l.add	r12, r27, r12
	l.lwz	r6, 324(r1)
	l.sfltu	r12, r27
	l.add	r4, r12, r6
	l.ori	r27, r0, 1
	l.lwz	r6, 328(r1)
	l.bf	.L1016
	l.add	r5, r4, r6
	l.movhi	r27, hi(0)
.L1016:
	l.sfltu	r4, r12
	l.lwz	r29, 76(r1)
	l.lwz	r6, 332(r1)
	l.add	r29, r29, r11
	l.add	r6, r5, r6
	l.bf	.L1017
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1017:
	l.sfltu	r5, r4
	l.add	r11, r27, r29
	l.lwz	r4, 336(r1)
	l.ori	r12, r0, 1
	l.bf	.L1018
	l.add	r27, r6, r4
	l.movhi	r12, hi(0)
.L1018:
	l.sfltu	r6, r5
	l.add	r29, r31, r11
	l.lwz	r25, 372(r1)
	l.ori	r31, r0, 1
	l.bf	.L1019
	l.add	r25, r27, r25
	l.movhi	r31, hi(0)
.L1019:
	l.sfltu	r27, r6
	l.add	r12, r12, r29
	l.lwz	r23, 364(r1)
	l.ori	r29, r0, 1
	l.bf	.L1020
	l.add	r23, r25, r23
	l.movhi	r29, hi(0)
.L1020:
	l.sfltu	r25, r27
	l.lwz	r21, 360(r1)
	l.add	r31, r31, r12
	l.add	r21, r23, r21
	l.bf	.L1021
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1021:
	l.sfltu	r23, r25
	l.lwz	r19, 356(r1)
	l.add	r29, r29, r31
	l.add	r19, r21, r19
	l.bf	.L1022
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1022:
	l.sfltu	r21, r23
	l.lwz	r17, 216(r1)
	l.add	r27, r27, r29
	l.add	r23, r19, r17
	l.bf	.L1023
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1023:
	l.add	r25, r25, r27
	l.sfltu	r19, r21
	l.lwz	r27, 224(r1)
	l.add	r21, r23, r27
	l.bf	.L1024
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1024:
	l.sfltu	r23, r19
	l.add	r31, r31, r25
	l.lwz	r17, 232(r1)
	l.ori	r29, r0, 1
	l.bf	.L1025
	l.add	r25, r21, r17
	l.movhi	r29, hi(0)
.L1025:
	l.sfltu	r21, r23
	l.lwz	r13, 240(r1)
	l.add	r27, r27, r31
	l.add	r19, r25, r13
	l.bf	.L1026
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1026:
	l.sfltu	r25, r21
	l.add	r29, r29, r27
	l.lwz	r15, 248(r1)
	l.ori	r27, r0, 1
	l.bf	.L1027
	l.add	r21, r19, r15
	l.movhi	r27, hi(0)
.L1027:
	l.sfltu	r19, r25
	l.add	r23, r23, r29
	l.lwz	r12, 256(r1)
	l.ori	r29, r0, 1
	l.bf	.L1028
	l.add	r25, r21, r12
	l.movhi	r29, hi(0)
.L1028:
	l.sfltu	r21, r19
	l.add	r27, r27, r23
	l.lwz	r8, 264(r1)
	l.ori	r23, r0, 1
	l.bf	.L1029
	l.add	r19, r25, r8
	l.movhi	r23, hi(0)
.L1029:
	l.sfltu	r25, r21
	l.add	r29, r29, r27
	l.lwz	r7, 268(r1)
	l.ori	r27, r0, 1
	l.bf	.L1030
	l.add	r21, r19, r7
	l.movhi	r27, hi(0)
.L1030:
	l.sfltu	r19, r25
	l.lwz	r17, 352(r1)
	l.add	r23, r23, r29
	l.add	r17, r21, r17
	l.bf	.L1031
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1031:
	l.sfltu	r21, r19
	l.ori	r19, r0, 26
	l.add	r27, r27, r23
	l.lwz	r29, 212(r1)
	l.ori	r23, r0, 1
	l.bf	.L1032
	l.srl	r19, r29, r19
	l.movhi	r23, hi(0)
.L1032:
	l.sfltu	r17, r21
	l.add	r25, r25, r27
	l.add	r19, r17, r19
	l.bf	.L1033
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1033:
	l.add	r23, r23, r25
	l.sfltu	r19, r17
	l.add	r21, r21, r23
	l.bf	.L1034
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1034:
	l.lwz	r23, 220(r1)
	l.lwz	r13, 384(r1)
	l.sfgtu	r13, r23
	l.add	r17, r17, r21
	l.lwz	r15, 368(r1)
	l.ori	r21, r0, 1
	l.lwz	r8, 376(r1)
	l.bf	.L629
	l.lwz	r7, 380(r1)
	l.sfne	r13, r23
	l.bnf	.L1355
	l.lwz	r23, 404(r1)
	l.movhi	r21, hi(0)
.L629:
	l.add	r21, r19, r21
	l.sfltu	r21, r19
	l.bf	.L970
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L970:
	l.lwz	r23, 228(r1)
	l.sfgtu	r30, r23
	l.add	r19, r19, r17
	l.bf	.L631
	l.ori	r17, r0, 1
	l.sfne	r30, r23
	l.bnf	.L1356
	l.lwz	r23, 408(r1)
	l.movhi	r17, hi(0)
.L631:
	l.add	r17, r21, r17
	l.sfltu	r17, r21
	l.bf	.L969
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L969:
	l.lwz	r23, 236(r1)
	l.sfgtu	r28, r23
	l.add	r21, r21, r19
	l.bf	.L633
	l.ori	r19, r0, 1
	l.sfne	r28, r23
	l.bnf	.L1357
	 l.nop

	l.movhi	r19, hi(0)
.L633:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L968
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L968:
	l.add	r23, r23, r21
	l.lwz	r21, 244(r1)
	l.sfgtu	r26, r21
	l.bf	.L635
	l.ori	r17, r0, 1
	l.sfne	r26, r21
	l.bnf	.L1358
	 l.nop

	l.movhi	r17, hi(0)
.L635:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L967
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L967:
	l.add	r21, r21, r23
	l.lwz	r23, 252(r1)
	l.sfgtu	r24, r23
	l.bf	.L637
	l.ori	r19, r0, 1
	l.sfne	r24, r23
	l.bnf	.L1359
	 l.nop

	l.movhi	r19, hi(0)
.L637:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L966
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L966:
	l.add	r23, r23, r21
	l.lwz	r21, 260(r1)
	l.sfgtu	r22, r21
	l.bf	.L639
	l.ori	r17, r0, 1
	l.sfne	r22, r21
	l.bnf	.L1360
	 l.nop

	l.movhi	r17, hi(0)
.L639:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L965
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L965:
	l.add	r21, r21, r23
	l.lwz	r23, 156(r1)
	l.sfgtu	r20, r23
	l.bf	.L641
	l.ori	r19, r0, 1
	l.sfne	r20, r23
	l.bnf	.L1361
	 l.nop

	l.movhi	r19, hi(0)
.L641:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L964
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L964:
	l.sfgtu	r18, r14
	l.add	r23, r23, r21
	l.bf	.L643
	l.ori	r17, r0, 1
	l.sfne	r18, r14
	l.bnf	.L1362
	 l.nop

	l.movhi	r17, hi(0)
.L643:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L963
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L963:
	l.add	r21, r21, r23
	l.lwz	r23, 112(r1)
	l.sfgtu	r16, r23
	l.bf	.L645
	l.ori	r19, r0, 1
	l.sfne	r16, r23
	l.bnf	.L1363
	l.lwz	r25, 176(r1)
	l.movhi	r19, hi(0)
.L645:
	l.add	r20, r17, r19
.L1398:
	l.sfltu	r20, r17
	l.bf	.L927
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L927:
	l.lwz	r24, 96(r1)
	l.lwz	r16, 116(r1)
	l.or	r6, r24, r24
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.add	r22, r17, r21
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 20(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	308(r1), r12
	l.or	r6, r24, r24
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	228(r1), r11
	l.jal	__muldi3
	l.lwz	r4, 32(r1)
	l.add	r17, r16, r18
	l.ori	r27, r0, 6
	l.ori	r25, r0, 26
	l.sll	r21, r20, r27
	l.lwz	r19, 112(r1)
	l.sfltu	r17, r18
	l.srl	r19, r19, r25
	l.add	r24, r17, r12
	l.or	r21, r21, r19
	l.bf	.L928
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L928:
	l.sfltu	r24, r17
	l.sw	76(r1), r22
	l.srl	r19, r20, r25
	l.sll	r17, r22, r27
	l.add	r8, r21, r26
	l.bf	.L929
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L929:
	l.sfltu	r8, r21
	l.sw	208(r1), r8
	l.or	r17, r19, r17
	l.bf	.L930
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L930:
	l.add	r17, r17, r24
	l.add	r21, r25, r23
	l.lwz	r18, 120(r1)
	l.lwz	r16, 92(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	156(r1), r21
	l.add	r20, r19, r17
	l.jal	__muldi3
	l.sw	232(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 8(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	312(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	236(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 40(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r22, r17, r12
	l.bf	.L931
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L931:
	l.sfltu	r22, r17
	l.lwz	r8, 208(r1)
	l.ori	r23, r0, 1
	l.bf	.L932
	l.add	r15, r8, r26
	l.movhi	r23, hi(0)
.L932:
	l.sfltu	r15, r8
	l.sw	304(r1), r8
	l.sw	220(r1), r15
	l.bf	.L933
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L933:
	l.add	r17, r20, r22
	l.add	r26, r19, r17
	l.add	r27, r23, r21
	l.lwz	r18, 124(r1)
	l.lwz	r16, 88(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	212(r1), r27
	l.sw	208(r1), r20
	l.sw	240(r1), r11
	l.jal	__muldi3
	l.sw	216(r1), r26
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 4(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	316(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	244(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 52(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L934
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L934:
	l.sfltu	r20, r16
	l.lwz	r15, 220(r1)
	l.ori	r21, r0, 1
	l.bf	.L935
	l.add	r13, r15, r28
	l.movhi	r21, hi(0)
.L935:
	l.sfltu	r13, r15
	l.sw	300(r1), r15
	l.sw	252(r1), r13
	l.bf	.L936
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L936:
	l.add	r17, r26, r20
	l.add	r31, r21, r19
	l.add	r30, r2, r17
	l.lwz	r18, 140(r1)
	l.lwz	r16, 84(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	220(r1), r31
	l.sw	248(r1), r11
	l.jal	__muldi3
	l.sw	224(r1), r30
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r26, r11, r11
	l.lwz	r4, 16(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	320(r1), r12
	l.or	r4, r16, r16
	l.or	r21, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r26
	l.sw	296(r1), r21
	l.jal	__muldi3
	l.lwz	r6, 60(r1)
	l.sfltu	r16, r26
	l.add	r18, r16, r12
	l.bf	.L937
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L937:
	l.sfltu	r18, r16
	l.lwz	r13, 252(r1)
	l.add	r2, r13, r28
	l.bf	.L938
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L938:
	l.sfltu	r2, r13
	l.sw	292(r1), r13
	l.bf	.L939
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L939:
	l.add	r17, r30, r18
	l.lwz	r16, 148(r1)
	l.lwz	r26, 72(r1)
	l.or	r6, r16, r16
	l.or	r4, r26, r26
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r28, r28, r23
	l.add	r14, r14, r17
	l.jal	__muldi3
	l.sw	288(r1), r11
	l.or	r6, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r11, r11
	l.lwz	r4, 0(r1)
	l.or	r30, r12, r12
	l.jal	__muldi3
	l.sw	324(r1), r12
	l.or	r4, r26, r26
	l.or	r17, r11, r11
	l.or	r26, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r16
	l.sw	284(r1), r17
	l.jal	__muldi3
	l.lwz	r6, 68(r1)
	l.sfltu	r26, r16
	l.ori	r23, r0, 1
	l.bf	.L940
	l.add	r16, r26, r12
	l.movhi	r23, hi(0)
.L940:
	l.sfltu	r16, r26
	l.add	r7, r2, r30
	l.bf	.L941
	l.ori	r26, r0, 1
	l.movhi	r26, hi(0)
.L941:
	l.sfltu	r7, r2
	l.bf	.L942
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L942:
	l.add	r25, r14, r16
	l.add	r29, r29, r25
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r26, r26, r23
	l.sw	436(r1), r29
	l.sw	268(r1), r29
	l.sw	440(r1), r7
	l.sw	264(r1), r7
	l.lwz	r6, 20(r1)
	l.lwz	r4, 32(r1)
	l.jal	__muldi3
	l.or	r30, r11, r11
	l.or	r27, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	260(r1), r27
	l.sw	252(r1), r12
	l.lwz	r6, 40(r1)
	l.jal	__muldi3
	l.lwz	r4, 8(r1)
	l.lwz	r23, 252(r1)
	l.add	r25, r23, r12
	l.sfltu	r25, r23
	l.sw	256(r1), r25
	l.bf	.L943
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L943:
	l.lwz	r27, 260(r1)
	l.add	r27, r27, r11
	l.add	r23, r23, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	252(r1), r23
	l.lwz	r6, 52(r1)
	l.jal	__muldi3
	l.lwz	r4, 4(r1)
	l.lwz	r25, 256(r1)
	l.add	r27, r25, r12
	l.sfltu	r27, r25
	l.sw	256(r1), r27
	l.bf	.L944
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L944:
	l.lwz	r23, 252(r1)
	l.add	r23, r23, r11
	l.add	r25, r25, r23
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	252(r1), r25
	l.lwz	r6, 60(r1)
	l.jal	__muldi3
	l.lwz	r4, 16(r1)
	l.lwz	r27, 256(r1)
	l.add	r23, r27, r12
	l.sfltu	r23, r27
	l.sw	256(r1), r23
	l.bf	.L945
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L945:
	l.lwz	r25, 252(r1)
	l.add	r11, r25, r11
	l.add	r25, r27, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 68(r1)
	l.sw	252(r1), r25
	l.jal	__muldi3
	l.lwz	r4, 0(r1)
	l.lwz	r23, 256(r1)
	l.add	r12, r23, r12
	l.lwz	r13, 228(r1)
	l.sfltu	r12, r23
	l.add	r6, r12, r13
	l.ori	r27, r0, 1
	l.lwz	r13, 232(r1)
	l.bf	.L946
	l.add	r5, r6, r13
	l.movhi	r27, hi(0)
.L946:
	l.sfltu	r6, r12
	l.lwz	r25, 252(r1)
	l.lwz	r13, 236(r1)
	l.add	r25, r25, r11
	l.add	r23, r5, r13
	l.bf	.L947
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L947:
	l.sfltu	r5, r6
	l.add	r11, r27, r25
	l.lwz	r13, 240(r1)
	l.ori	r6, r0, 1
	l.bf	.L948
	l.add	r27, r23, r13
	l.movhi	r6, hi(0)
.L948:
	l.sfltu	r23, r5
	l.add	r12, r12, r11
	l.lwz	r13, 244(r1)
	l.ori	r11, r0, 1
	l.bf	.L949
	l.add	r25, r27, r13
	l.movhi	r11, hi(0)
.L949:
	l.sfltu	r27, r23
	l.add	r6, r6, r12
	l.lwz	r13, 248(r1)
	l.ori	r12, r0, 1
	l.bf	.L950
	l.add	r23, r25, r13
	l.movhi	r12, hi(0)
.L950:
	l.sfltu	r25, r27
	l.lwz	r21, 296(r1)
	l.add	r11, r11, r6
	l.add	r21, r23, r21
	l.bf	.L951
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L951:
	l.sfltu	r23, r25
	l.lwz	r19, 288(r1)
	l.add	r12, r12, r11
	l.add	r19, r21, r19
	l.bf	.L952
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L952:
	l.sfltu	r21, r23
	l.lwz	r17, 284(r1)
	l.add	r27, r27, r12
	l.add	r17, r19, r17
	l.bf	.L953
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L953:
	l.sfltu	r19, r21
	l.add	r25, r25, r27
	l.add	r30, r17, r30
	l.bf	.L954
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L954:
	l.sfltu	r17, r19
	l.add	r23, r23, r25
	l.lwz	r19, 156(r1)
	l.ori	r27, r0, 1
	l.bf	.L955
	l.add	r19, r30, r19
	l.movhi	r27, hi(0)
.L955:
	l.sfltu	r30, r17
	l.add	r21, r21, r23
	l.lwz	r29, 212(r1)
	l.ori	r25, r0, 1
	l.bf	.L956
	l.add	r23, r19, r29
	l.movhi	r25, hi(0)
.L956:
	l.sfltu	r19, r30
	l.add	r27, r27, r21
	l.lwz	r31, 220(r1)
	l.ori	r21, r0, 1
	l.bf	.L957
	l.add	r17, r23, r31
	l.movhi	r21, hi(0)
.L957:
	l.sfltu	r23, r19
	l.add	r25, r25, r27
	l.add	r28, r17, r28
	l.bf	.L958
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L958:
	l.sfltu	r17, r23
	l.add	r21, r21, r25
	l.add	r26, r28, r26
	l.bf	.L959
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L959:
	l.sfltu	r28, r17
	l.ori	r25, r0, 26
	l.add	r19, r19, r21
	l.lwz	r17, 76(r1)
	l.ori	r21, r0, 1
	l.bf	.L960
	l.srl	r17, r17, r25
	l.movhi	r21, hi(0)
.L960:
	l.sfltu	r26, r28
	l.add	r23, r23, r19
	l.add	r17, r26, r17
	l.bf	.L961
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L961:
	l.add	r21, r21, r23
	l.sfltu	r17, r26
	l.add	r19, r19, r21
	l.bf	.L962
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L962:
	l.lwz	r23, 208(r1)
	l.sfgtu	r24, r23
	l.add	r21, r21, r19
	l.lwz	r7, 264(r1)
	l.ori	r19, r0, 1
	l.lwz	r29, 268(r1)
	l.lwz	r13, 292(r1)
	l.bf	.L647
	l.lwz	r15, 300(r1)
	l.sfne	r24, r23
	l.bnf	.L1364
	l.lwz	r8, 304(r1)
	l.movhi	r19, hi(0)
.L647:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L926
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L926:
	l.add	r23, r23, r21
	l.lwz	r21, 216(r1)
	l.sfgtu	r22, r21
	l.bf	.L649
	l.ori	r17, r0, 1
	l.sfne	r22, r21
	l.bnf	.L1365
	 l.nop

	l.movhi	r17, hi(0)
.L649:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L925
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L925:
	l.add	r21, r21, r23
	l.lwz	r23, 224(r1)
	l.sfgtu	r20, r23
	l.bf	.L651
	l.ori	r19, r0, 1
	l.sfne	r20, r23
	l.bnf	.L1366
	 l.nop

	l.movhi	r19, hi(0)
.L651:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L924
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L924:
	l.sfgtu	r18, r14
	l.add	r23, r23, r21
	l.bf	.L653
	l.ori	r17, r0, 1
	l.sfne	r18, r14
	l.bnf	.L1367
	 l.nop

	l.movhi	r17, hi(0)
.L653:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L923
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L923:
	l.sfgtu	r16, r29
	l.add	r21, r21, r23
	l.bf	.L655
	l.ori	r19, r0, 1
	l.sfne	r16, r29
	l.bnf	.L1368
	l.lwz	r23, 324(r1)
	l.movhi	r19, hi(0)
.L655:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L901
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L901:
	l.add	r17, r17, r21
	l.addi	r3, r1, 436
	l.sw	444(r1), r17
	l.sw	448(r1), r19
	l.lwz	r7, 80(r1)
	l.lwz	r6, 12(r1)
	l.lwz	r4, 128(r1)
	l.jal	secp256k1_u128_accum_mul
	l.lwz	r5, 164(r1)
	l.movhi	r5, hi(0)
	l.lwz	r18, 144(r1)
	l.lwz	r16, 108(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.jal	__muldi3
	l.movhi	r3, hi(0)
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 28(r1)
	l.jal	__muldi3
	l.or	r28, r12, r12
	l.or	r4, r16, r16
	l.or	r29, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	236(r1), r29
	l.jal	__muldi3
	l.lwz	r6, 56(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r20, r17, r12
	l.bf	.L902
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L902:
	l.sfltu	r20, r17
	l.lwz	r31, 440(r1)
	l.ori	r17, r0, 1
	l.bf	.L903
	l.add	r14, r31, r28
	l.movhi	r17, hi(0)
.L903:
	l.sfltu	r14, r28
	l.bf	.L904
	l.ori	r26, r0, 1
	l.movhi	r26, hi(0)
.L904:
	l.add	r17, r17, r21
	l.lwz	r18, 132(r1)
	l.lwz	r16, 104(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r19, 436(r1)
	l.add	r19, r20, r19
	l.add	r26, r26, r19
	l.sw	228(r1), r17
	l.jal	__muldi3
	l.sw	232(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r22, r11, r11
	l.lwz	r4, 44(r1)
	l.or	r24, r12, r12
	l.jal	__muldi3
	l.sw	240(r1), r12
	l.or	r4, r16, r16
	l.or	r25, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	224(r1), r25
	l.jal	__muldi3
	l.lwz	r6, 48(r1)
	l.add	r19, r16, r22
	l.sfltu	r19, r22
	l.add	r18, r19, r12
	l.bf	.L905
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L905:
	l.sfltu	r18, r19
	l.add	r30, r14, r24
	l.bf	.L906
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L906:
	l.sfltu	r30, r14
	l.bf	.L907
	l.ori	r24, r0, 1
	l.movhi	r24, hi(0)
.L907:
	l.add	r19, r26, r18
	l.lwz	r16, 64(r1)
	l.lwz	r22, 100(r1)
	l.or	r6, r16, r16
	l.or	r4, r22, r22
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r2, r2, r21
	l.add	r24, r24, r19
	l.jal	__muldi3
	l.sw	220(r1), r11
	l.or	r6, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r11, r11
	l.lwz	r4, 24(r1)
	l.jal	__muldi3
	l.sw	76(r1), r12
	l.or	r4, r22, r22
	l.or	r21, r11, r11
	l.or	r22, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r22, r22, r16
	l.sw	216(r1), r21
	l.jal	__muldi3
	l.lwz	r6, 36(r1)
	l.sfltu	r22, r16
	l.ori	r7, r0, 1
	l.bf	.L908
	l.add	r16, r22, r12
	l.movhi	r7, hi(0)
.L908:
	l.lwz	r17, 76(r1)
	l.add	r17, r30, r17
	l.sfltu	r16, r22
	l.sw	144(r1), r17
	l.bf	.L909
	l.ori	r22, r0, 1
	l.movhi	r22, hi(0)
.L909:
	l.sfltu	r17, r30
	l.bf	.L910
	l.ori	r15, r0, 1
	l.movhi	r15, hi(0)
.L910:
	l.add	r13, r24, r16
	l.add	r17, r15, r13
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r22, r22, r7
	l.lwz	r6, 56(r1)
	l.lwz	r4, 28(r1)
	l.sw	56(r1), r17
	l.jal	__muldi3
	l.sw	212(r1), r11
	l.or	r13, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	208(r1), r13
	l.sw	156(r1), r12
	l.lwz	r6, 48(r1)
	l.jal	__muldi3
	l.lwz	r4, 44(r1)
	l.lwz	r15, 156(r1)
	l.add	r7, r15, r12
	l.sfltu	r7, r15
	l.bf	.L911
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L911:
	l.lwz	r15, 448(r1)
	l.add	r15, r7, r15
	l.lwz	r13, 208(r1)
	l.sfltu	r15, r7
	l.add	r13, r13, r11
	l.sw	208(r1), r15
	l.add	r12, r12, r13
	l.bf	.L912
	l.ori	r13, r0, 1
	l.movhi	r13, hi(0)
.L912:
	l.lwz	r11, 444(r1)
	l.add	r12, r12, r11
	l.add	r13, r13, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	156(r1), r13
	l.lwz	r6, 36(r1)
	l.jal	__muldi3
	l.lwz	r4, 24(r1)
	l.lwz	r15, 208(r1)
	l.add	r12, r15, r12
	l.lwz	r29, 236(r1)
	l.sfltu	r12, r15
	l.add	r29, r12, r29
	l.lwz	r27, 232(r1)
	l.ori	r7, r0, 1
	l.bf	.L913
	l.add	r27, r29, r27
	l.movhi	r7, hi(0)
.L913:
	l.sfltu	r29, r12
	l.lwz	r13, 156(r1)
	l.lwz	r25, 224(r1)
	l.add	r13, r13, r11
	l.add	r25, r27, r25
	l.bf	.L914
	l.ori	r15, r0, 1
	l.movhi	r15, hi(0)
.L914:
	l.sfltu	r27, r29
	l.add	r11, r7, r13
	l.lwz	r23, 220(r1)
	l.ori	r13, r0, 1
	l.bf	.L915
	l.add	r23, r25, r23
	l.movhi	r13, hi(0)
.L915:
	l.sfltu	r25, r27
	l.lwz	r21, 216(r1)
	l.add	r15, r15, r11
	l.add	r21, r23, r21
	l.bf	.L916
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L916:
	l.sfltu	r23, r25
	l.lwz	r19, 212(r1)
	l.add	r13, r13, r15
	l.add	r19, r21, r19
	l.bf	.L917
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L917:
	l.sfltu	r21, r23
	l.lwz	r17, 228(r1)
	l.add	r29, r29, r13
	l.add	r17, r19, r17
	l.bf	.L918
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L918:
	l.sfltu	r19, r21
	l.add	r27, r27, r29
	l.add	r2, r17, r2
	l.bf	.L919
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L919:
	l.sfltu	r17, r19
	l.add	r25, r25, r27
	l.bf	.L920
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L920:
	l.sfltu	r2, r17
	l.add	r23, r23, r25
	l.add	r22, r2, r22
	l.bf	.L921
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L921:
	l.add	r17, r21, r23
	l.sfltu	r22, r2
	l.add	r19, r19, r17
	l.bf	.L922
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L922:
	l.sfgtu	r20, r26
	l.add	r17, r17, r19
	l.bf	.L657
	l.ori	r19, r0, 1
	l.sfne	r20, r26
	l.bnf	.L1369
	l.sfgtu	r28, r14
	l.movhi	r19, hi(0)
.L657:
	l.add	r19, r22, r19
	l.sfltu	r19, r22
	l.bf	.L900
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L900:
	l.sfgtu	r18, r24
	l.add	r23, r23, r17
	l.bf	.L659
	l.ori	r17, r0, 1
	l.sfne	r18, r24
	l.bnf	.L1370
	 l.nop

	l.movhi	r17, hi(0)
.L659:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L899
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L899:
	l.add	r21, r21, r23
	l.lwz	r23, 56(r1)
	l.sfgtu	r16, r23
	l.bf	.L661
	l.ori	r19, r0, 1
	l.sfne	r16, r23
	l.bnf	.L1371
	l.lwz	r25, 144(r1)
	l.movhi	r19, hi(0)
.L661:
	l.add	r20, r17, r19
.L1397:
	l.sfltu	r20, r17
	l.bf	.L849
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L849:
	l.lwz	r16, 116(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.lwz	r26, 100(r1)
	l.or	r6, r26, r26
	l.jal	__muldi3
	l.add	r22, r17, r21
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 24(r1)
	l.or	r24, r12, r12
	l.jal	__muldi3
	l.sw	356(r1), r12
	l.movhi	r5, hi(0)
	l.or	r6, r26, r26
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	248(r1), r11
	l.jal	__muldi3
	l.lwz	r4, 32(r1)
	l.add	r17, r16, r18
	l.ori	r27, r0, 6
	l.ori	r25, r0, 26
	l.sll	r21, r20, r27
	l.lwz	r19, 56(r1)
	l.sfltu	r17, r18
	l.srl	r19, r19, r25
	l.add	r31, r17, r12
	l.or	r21, r21, r19
	l.bf	.L850
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L850:
	l.srl	r19, r20, r25
	l.add	r20, r21, r24
	l.sfltu	r31, r17
	l.sw	76(r1), r22
	l.sw	348(r1), r20
	l.sll	r17, r22, r27
	l.bf	.L851
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L851:
	l.sfltu	r20, r21
	l.or	r17, r19, r17
	l.bf	.L852
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L852:
	l.add	r17, r17, r31
	l.add	r23, r25, r23
	l.lwz	r18, 120(r1)
	l.lwz	r16, 96(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r24, r19, r17
	l.sw	344(r1), r31
	l.sw	156(r1), r23
	l.jal	__muldi3
	l.sw	252(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 20(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	360(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	256(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 40(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r26, r17, r12
	l.bf	.L853
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L853:
	l.add	r22, r20, r28
	l.sw	352(r1), r22
	l.sfltu	r26, r17
	l.bf	.L854
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L854:
	l.sfltu	r22, r20
	l.bf	.L855
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L855:
	l.add	r17, r24, r26
	l.add	r29, r23, r21
	l.add	r20, r19, r17
	l.lwz	r18, 124(r1)
	l.lwz	r16, 92(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	212(r1), r29
	l.sw	208(r1), r24
	l.sw	260(r1), r11
	l.jal	__muldi3
	l.sw	216(r1), r20
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 8(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	364(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	264(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 52(r1)
	l.sfltu	r16, r18
	l.add	r24, r16, r12
	l.bf	.L856
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L856:
	l.sfltu	r24, r16
	l.add	r8, r22, r28
	l.bf	.L857
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L857:
	l.sfltu	r8, r22
	l.sw	228(r1), r8
	l.bf	.L858
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L858:
	l.add	r17, r20, r24
	l.add	r31, r23, r21
	l.add	r20, r19, r17
	l.lwz	r18, 140(r1)
	l.lwz	r16, 88(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	220(r1), r31
	l.sw	268(r1), r11
	l.jal	__muldi3
	l.sw	224(r1), r20
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 4(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	368(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	284(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 60(r1)
	l.sfltu	r16, r18
	l.add	r22, r16, r12
	l.bf	.L859
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L859:
	l.sfltu	r22, r16
	l.lwz	r8, 228(r1)
	l.ori	r23, r0, 1
	l.bf	.L860
	l.add	r15, r8, r28
	l.movhi	r23, hi(0)
.L860:
	l.sfltu	r15, r8
	l.sw	340(r1), r8
	l.sw	236(r1), r15
	l.bf	.L861
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L861:
	l.add	r17, r20, r22
	l.add	r28, r19, r17
	l.add	r13, r23, r21
	l.lwz	r18, 148(r1)
	l.lwz	r16, 84(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	228(r1), r13
	l.sw	288(r1), r11
	l.jal	__muldi3
	l.sw	232(r1), r28
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 16(r1)
	l.or	r30, r12, r12
	l.jal	__muldi3
	l.sw	372(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	292(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 68(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L862
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L862:
	l.sfltu	r20, r16
	l.lwz	r15, 236(r1)
	l.ori	r21, r0, 1
	l.bf	.L863
	l.add	r13, r15, r30
	l.movhi	r21, hi(0)
.L863:
	l.sfltu	r13, r15
	l.sw	336(r1), r15
	l.sw	244(r1), r13
	l.bf	.L864
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L864:
	l.add	r17, r28, r20
	l.add	r19, r21, r19
	l.add	r30, r2, r17
	l.lwz	r18, 164(r1)
	l.lwz	r16, 72(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	236(r1), r19
	l.sw	296(r1), r11
	l.jal	__muldi3
	l.sw	240(r1), r30
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r28, r11, r11
	l.lwz	r4, 0(r1)
	l.or	r14, r12, r12
	l.jal	__muldi3
	l.sw	376(r1), r12
	l.or	r4, r16, r16
	l.or	r21, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r28
	l.sw	332(r1), r21
	l.jal	__muldi3
	l.lwz	r6, 128(r1)
	l.sfltu	r16, r28
	l.add	r18, r16, r12
	l.bf	.L865
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L865:
	l.sfltu	r18, r16
	l.lwz	r13, 244(r1)
	l.ori	r25, r0, 1
	l.bf	.L866
	l.add	r2, r13, r14
	l.movhi	r25, hi(0)
.L866:
	l.sfltu	r2, r13
	l.sw	328(r1), r13
	l.bf	.L867
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L867:
	l.add	r17, r30, r18
	l.add	r15, r25, r23
	l.lwz	r16, 168(r1)
	l.lwz	r28, 80(r1)
	l.or	r6, r16, r16
	l.or	r4, r28, r28
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	244(r1), r15
	l.add	r14, r14, r17
	l.jal	__muldi3
	l.sw	324(r1), r11
	l.or	r6, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r11, r11
	l.lwz	r4, 12(r1)
	l.or	r30, r12, r12
	l.jal	__muldi3
	l.sw	380(r1), r12
	l.or	r4, r28, r28
	l.or	r17, r11, r11
	l.or	r28, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r28, r28, r16
	l.sw	320(r1), r17
	l.jal	__muldi3
	l.lwz	r6, 152(r1)
	l.sfltu	r28, r16
	l.ori	r23, r0, 1
	l.bf	.L868
	l.add	r16, r28, r12
	l.movhi	r23, hi(0)
.L868:
	l.sfltu	r16, r28
	l.add	r7, r2, r30
	l.bf	.L869
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L869:
	l.sfltu	r7, r2
	l.bf	.L870
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L870:
	l.add	r25, r14, r16
	l.add	r29, r29, r25
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r28, r28, r23
	l.sw	436(r1), r29
	l.sw	316(r1), r29
	l.sw	440(r1), r7
	l.sw	312(r1), r7
	l.lwz	r6, 24(r1)
	l.lwz	r4, 32(r1)
	l.jal	__muldi3
	l.or	r30, r11, r11
	l.or	r23, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	308(r1), r23
	l.sw	300(r1), r12
	l.lwz	r6, 40(r1)
	l.jal	__muldi3
	l.lwz	r4, 20(r1)
	l.lwz	r25, 300(r1)
	l.add	r27, r25, r12
	l.sfltu	r27, r25
	l.sw	304(r1), r27
	l.bf	.L871
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L871:
	l.lwz	r23, 308(r1)
	l.add	r23, r23, r11
	l.add	r25, r25, r23
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	300(r1), r25
	l.lwz	r6, 52(r1)
	l.jal	__muldi3
	l.lwz	r4, 8(r1)
	l.lwz	r27, 304(r1)
	l.add	r23, r27, r12
	l.sfltu	r23, r27
	l.sw	304(r1), r23
	l.bf	.L872
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L872:
	l.lwz	r25, 300(r1)
	l.add	r25, r25, r11
	l.add	r27, r27, r25
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	300(r1), r27
	l.lwz	r6, 60(r1)
	l.jal	__muldi3
	l.lwz	r4, 4(r1)
	l.lwz	r23, 304(r1)
	l.add	r25, r23, r12
	l.sfltu	r25, r23
	l.sw	304(r1), r25
	l.bf	.L873
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L873:
	l.lwz	r27, 300(r1)
	l.add	r27, r27, r11
	l.add	r23, r23, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	300(r1), r23
	l.lwz	r6, 68(r1)
	l.jal	__muldi3
	l.lwz	r4, 16(r1)
	l.lwz	r25, 304(r1)
	l.add	r27, r25, r12
	l.sfltu	r27, r25
	l.sw	304(r1), r27
	l.bf	.L874
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L874:
	l.lwz	r23, 300(r1)
	l.add	r23, r23, r11
	l.add	r25, r25, r23
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	300(r1), r25
	l.lwz	r6, 128(r1)
	l.jal	__muldi3
	l.lwz	r4, 0(r1)
	l.lwz	r27, 304(r1)
	l.add	r23, r27, r12
	l.sfltu	r23, r27
	l.sw	304(r1), r23
	l.bf	.L875
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L875:
	l.lwz	r25, 300(r1)
	l.add	r11, r25, r11
	l.movhi	r5, hi(0)
	l.add	r25, r27, r11
	l.movhi	r3, hi(0)
	l.lwz	r6, 152(r1)
	l.lwz	r4, 12(r1)
	l.jal	__muldi3
	l.sw	300(r1), r25
	l.lwz	r23, 304(r1)
	l.add	r12, r23, r12
	l.lwz	r8, 248(r1)
	l.sfltu	r12, r23
	l.add	r4, r12, r8
	l.ori	r5, r0, 1
	l.lwz	r8, 252(r1)
	l.bf	.L876
	l.add	r6, r4, r8
	l.movhi	r5, hi(0)
.L876:
	l.sfltu	r4, r12
	l.lwz	r25, 300(r1)
	l.lwz	r12, 256(r1)
	l.add	r25, r25, r11
	l.add	r23, r6, r12
	l.bf	.L877
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L877:
	l.sfltu	r6, r4
	l.lwz	r12, 260(r1)
	l.add	r25, r5, r25
	l.add	r12, r23, r12
	l.bf	.L878
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L878:
	l.sfltu	r23, r6
	l.add	r25, r27, r25
	l.lwz	r8, 264(r1)
	l.ori	r6, r0, 1
	l.bf	.L879
	l.add	r27, r12, r8
	l.movhi	r6, hi(0)
.L879:
	l.sfltu	r12, r23
	l.add	r11, r11, r25
	l.lwz	r8, 268(r1)
	l.ori	r25, r0, 1
	l.bf	.L880
	l.add	r23, r27, r8
	l.movhi	r25, hi(0)
.L880:
	l.sfltu	r27, r12
	l.add	r6, r6, r11
	l.lwz	r12, 284(r1)
	l.ori	r11, r0, 1
	l.bf	.L881
	l.add	r12, r23, r12
	l.movhi	r11, hi(0)
.L881:
	l.sfltu	r23, r27
	l.add	r25, r25, r6
	l.lwz	r8, 288(r1)
	l.ori	r6, r0, 1
	l.bf	.L882
	l.add	r27, r12, r8
	l.movhi	r6, hi(0)
.L882:
	l.sfltu	r12, r23
	l.add	r11, r11, r25
	l.lwz	r8, 292(r1)
	l.ori	r25, r0, 1
	l.bf	.L883
	l.add	r23, r27, r8
	l.movhi	r25, hi(0)
.L883:
	l.sfltu	r27, r12
	l.add	r6, r6, r11
	l.lwz	r12, 296(r1)
	l.ori	r11, r0, 1
	l.bf	.L884
	l.add	r12, r23, r12
	l.movhi	r11, hi(0)
.L884:
	l.lwz	r21, 332(r1)
	l.sfltu	r23, r27
	l.add	r25, r25, r6
	l.add	r27, r12, r21
	l.bf	.L885
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L885:
	l.sfltu	r12, r23
	l.add	r11, r11, r25
	l.lwz	r19, 324(r1)
	l.ori	r25, r0, 1
	l.bf	.L886
	l.add	r23, r27, r19
	l.movhi	r25, hi(0)
.L886:
	l.sfltu	r27, r12
	l.add	r19, r21, r11
	l.lwz	r17, 320(r1)
	l.ori	r21, r0, 1
	l.bf	.L887
	l.add	r17, r23, r17
	l.movhi	r21, hi(0)
.L887:
	l.sfltu	r23, r27
	l.add	r25, r25, r19
	l.add	r30, r17, r30
	l.bf	.L888
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L888:
	l.lwz	r27, 156(r1)
	l.sfltu	r17, r23
	l.add	r21, r21, r25
	l.add	r23, r30, r27
	l.bf	.L889
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L889:
	l.sfltu	r30, r17
	l.add	r19, r19, r21
	l.lwz	r29, 212(r1)
	l.ori	r21, r0, 1
	l.bf	.L890
	l.add	r17, r23, r29
	l.movhi	r21, hi(0)
.L890:
	l.sfltu	r23, r30
	l.add	r27, r27, r19
	l.lwz	r31, 220(r1)
	l.ori	r25, r0, 1
	l.bf	.L891
	l.add	r19, r17, r31
	l.movhi	r25, hi(0)
.L891:
	l.sfltu	r17, r23
	l.add	r21, r21, r27
	l.lwz	r13, 228(r1)
	l.ori	r27, r0, 1
	l.bf	.L892
	l.add	r23, r19, r13
	l.movhi	r27, hi(0)
.L892:
	l.sfltu	r19, r17
	l.add	r25, r25, r21
	l.lwz	r29, 236(r1)
	l.ori	r21, r0, 1
	l.bf	.L893
	l.add	r17, r23, r29
	l.movhi	r21, hi(0)
.L893:
	l.sfltu	r23, r19
	l.add	r27, r27, r25
	l.lwz	r15, 244(r1)
	l.ori	r25, r0, 1
	l.bf	.L894
	l.add	r19, r17, r15
	l.movhi	r25, hi(0)
.L894:
	l.sfltu	r17, r23
	l.add	r21, r21, r27
	l.add	r28, r19, r28
	l.bf	.L895
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L895:
	l.add	r25, r25, r21
	l.sfltu	r19, r17
	l.lwz	r21, 76(r1)
	l.ori	r17, r0, 26
	l.srl	r17, r21, r17
	l.bf	.L896
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L896:
	l.sfltu	r28, r19
	l.add	r23, r23, r25
	l.add	r17, r28, r17
	l.bf	.L897
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L897:
	l.add	r21, r21, r23
	l.sfltu	r17, r28
	l.add	r19, r19, r21
	l.bf	.L898
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L898:
	l.lwz	r23, 208(r1)
	l.lwz	r31, 344(r1)
	l.sfgtu	r31, r23
	l.add	r21, r21, r19
	l.lwz	r7, 312(r1)
	l.ori	r19, r0, 1
	l.lwz	r29, 316(r1)
	l.lwz	r13, 328(r1)
	l.lwz	r15, 336(r1)
	l.bf	.L663
	l.lwz	r8, 340(r1)
	l.sfne	r31, r23
	l.bnf	.L1372
	 l.nop

	l.movhi	r19, hi(0)
.L663:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L848
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L848:
	l.add	r23, r23, r21
	l.lwz	r21, 216(r1)
	l.sfgtu	r26, r21
	l.bf	.L665
	l.ori	r17, r0, 1
	l.sfne	r26, r21
	l.bnf	.L1373
	 l.nop

	l.movhi	r17, hi(0)
.L665:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L847
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L847:
	l.add	r21, r21, r23
	l.lwz	r23, 224(r1)
	l.sfgtu	r24, r23
	l.bf	.L667
	l.ori	r19, r0, 1
	l.sfne	r24, r23
	l.bnf	.L1374
	 l.nop

	l.movhi	r19, hi(0)
.L667:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L846
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L846:
	l.add	r23, r23, r21
	l.lwz	r21, 232(r1)
	l.sfgtu	r22, r21
	l.bf	.L669
	l.ori	r17, r0, 1
	l.sfne	r22, r21
	l.bnf	.L1375
	 l.nop

	l.movhi	r17, hi(0)
.L669:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L845
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L845:
	l.add	r21, r21, r23
	l.lwz	r23, 240(r1)
	l.sfgtu	r20, r23
	l.bf	.L671
	l.ori	r19, r0, 1
	l.sfne	r20, r23
	l.bnf	.L1376
	 l.nop

	l.movhi	r19, hi(0)
.L671:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L844
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L844:
	l.sfgtu	r18, r14
	l.add	r23, r23, r21
	l.bf	.L673
	l.ori	r17, r0, 1
	l.sfne	r18, r14
	l.bnf	.L1377
	 l.nop

	l.movhi	r17, hi(0)
.L673:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L843
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L843:
	l.sfgtu	r16, r29
	l.add	r21, r21, r23
	l.bf	.L675
	l.ori	r19, r0, 1
	l.sfne	r16, r29
	l.bnf	.L1378
	l.lwz	r23, 380(r1)
	l.movhi	r19, hi(0)
.L675:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L835
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L835:
	l.add	r17, r17, r21
	l.addi	r3, r1, 436
	l.sw	444(r1), r17
	l.sw	448(r1), r19
	l.lwz	r7, 108(r1)
	l.lwz	r6, 28(r1)
	l.lwz	r4, 48(r1)
	l.jal	secp256k1_u128_accum_mul
	l.lwz	r5, 132(r1)
	l.movhi	r5, hi(0)
	l.lwz	r16, 64(r1)
	l.lwz	r18, 104(r1)
	l.or	r6, r16, r16
	l.or	r4, r18, r18
	l.jal	__muldi3
	l.movhi	r3, hi(0)
	l.or	r6, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r26, 44(r1)
	l.or	r4, r26, r26
	l.or	r20, r11, r11
	l.jal	__muldi3
	l.or	r16, r12, r12
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r22, 36(r1)
	l.or	r6, r22, r22
	l.or	r18, r12, r12
	l.jal	__muldi3
	l.or	r24, r11, r11
	l.add	r17, r18, r20
	l.sfltu	r17, r20
	l.ori	r25, r0, 1
	l.bf	.L836
	l.add	r20, r17, r12
	l.movhi	r25, hi(0)
.L836:
	l.sfltu	r20, r17
	l.lwz	r17, 440(r1)
	l.add	r17, r17, r16
	l.sw	156(r1), r17
	l.or	r19, r17, r17
	l.bf	.L837
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L837:
	l.sfltu	r19, r16
	l.bf	.L838
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L838:
	l.lwz	r21, 436(r1)
	l.add	r21, r20, r21
	l.or	r6, r22, r22
	l.or	r4, r26, r26
	l.movhi	r5, hi(0)
	l.add	r26, r23, r21
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.add	r22, r17, r25
	l.jal	__muldi3
	l.sw	76(r1), r26
	l.lwz	r23, 448(r1)
	l.add	r23, r12, r23
	l.add	r21, r23, r24
	l.sfltu	r23, r12
	l.add	r19, r21, r18
	l.bf	.L839
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L839:
	l.sfltu	r21, r23
	l.lwz	r23, 444(r1)
	l.add	r11, r11, r23
	l.bf	.L840
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L840:
	l.sfltu	r19, r21
	l.add	r25, r17, r11
	l.ori	r21, r0, 1
	l.bf	.L841
	l.add	r17, r19, r22
	l.movhi	r21, hi(0)
.L841:
	l.add	r23, r23, r25
	l.sfltu	r17, r19
	l.add	r19, r21, r23
	l.bf	.L842
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L842:
	l.sfgtu	r20, r26
	l.add	r21, r21, r19
	l.bf	.L677
	l.ori	r19, r0, 1
	l.sfne	r20, r26
	l.bnf	.L1379
	 l.nop

	l.movhi	r19, hi(0)
.L677:
	l.add	r20, r17, r19
.L1400:
	l.sfltu	r20, r17
	l.bf	.L771
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L771:
	l.lwz	r16, 116(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r16, r16
	l.movhi	r3, hi(0)
	l.lwz	r26, 104(r1)
	l.or	r6, r26, r26
	l.jal	__muldi3
	l.add	r22, r17, r21
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r6, 44(r1)
	l.or	r24, r12, r12
	l.jal	__muldi3
	l.sw	404(r1), r12
	l.movhi	r5, hi(0)
	l.or	r6, r26, r26
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	284(r1), r11
	l.jal	__muldi3
	l.lwz	r4, 32(r1)
	l.add	r17, r16, r18
	l.ori	r29, r0, 6
	l.ori	r25, r0, 26
	l.sll	r21, r20, r29
	l.lwz	r19, 76(r1)
	l.sfltu	r17, r18
	l.srl	r19, r19, r25
	l.add	r15, r17, r12
	l.or	r21, r21, r19
	l.bf	.L772
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L772:
	l.srl	r19, r20, r25
	l.add	r20, r21, r24
	l.sfltu	r15, r17
	l.sw	212(r1), r22
	l.sw	384(r1), r20
	l.sll	r17, r22, r29
	l.bf	.L773
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L773:
	l.sfltu	r20, r21
	l.or	r17, r19, r17
	l.bf	.L774
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L774:
	l.add	r17, r17, r15
	l.add	r21, r25, r23
	l.lwz	r18, 120(r1)
	l.lwz	r16, 100(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	216(r1), r21
	l.add	r24, r19, r17
	l.sw	380(r1), r15
	l.jal	__muldi3
	l.sw	288(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 24(r1)
	l.or	r26, r12, r12
	l.jal	__muldi3
	l.sw	408(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	292(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 40(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r13, r17, r12
	l.bf	.L775
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L775:
	l.add	r22, r20, r26
	l.sw	388(r1), r22
	l.sfltu	r13, r17
	l.bf	.L776
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L776:
	l.sfltu	r22, r20
	l.bf	.L777
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L777:
	l.add	r17, r24, r13
	l.add	r23, r23, r21
	l.add	r26, r19, r17
	l.lwz	r18, 124(r1)
	l.lwz	r16, 96(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	376(r1), r13
	l.sw	224(r1), r23
	l.sw	220(r1), r24
	l.sw	296(r1), r11
	l.jal	__muldi3
	l.sw	228(r1), r26
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 20(r1)
	l.or	r20, r12, r12
	l.jal	__muldi3
	l.sw	412(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	300(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 52(r1)
	l.sfltu	r16, r18
	l.add	r28, r16, r12
	l.bf	.L778
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L778:
	l.add	r20, r22, r20
	l.sw	392(r1), r20
	l.sfltu	r28, r16
	l.bf	.L779
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L779:
	l.sfltu	r20, r22
	l.bf	.L780
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L780:
	l.add	r17, r26, r28
	l.add	r31, r23, r21
	l.add	r30, r19, r17
	l.lwz	r18, 140(r1)
	l.lwz	r16, 92(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	232(r1), r31
	l.sw	304(r1), r11
	l.jal	__muldi3
	l.sw	236(r1), r30
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 8(r1)
	l.or	r14, r12, r12
	l.jal	__muldi3
	l.sw	416(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	308(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 60(r1)
	l.sfltu	r16, r18
	l.add	r26, r16, r12
	l.bf	.L781
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L781:
	l.add	r22, r20, r14
	l.sw	396(r1), r22
	l.sfltu	r26, r16
	l.bf	.L782
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L782:
	l.sfltu	r22, r20
	l.bf	.L783
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L783:
	l.add	r17, r30, r26
	l.add	r13, r23, r21
	l.add	r20, r19, r17
	l.lwz	r18, 148(r1)
	l.lwz	r16, 88(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	240(r1), r13
	l.sw	312(r1), r11
	l.jal	__muldi3
	l.sw	244(r1), r20
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 4(r1)
	l.or	r30, r12, r12
	l.jal	__muldi3
	l.sw	420(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	316(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 68(r1)
	l.sfltu	r16, r18
	l.add	r24, r16, r12
	l.bf	.L784
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L784:
	l.sfltu	r24, r16
	l.add	r7, r22, r30
	l.bf	.L785
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L785:
	l.sfltu	r7, r22
	l.sw	48(r1), r7
	l.bf	.L786
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L786:
	l.add	r17, r20, r24
	l.add	r15, r23, r21
	l.add	r20, r19, r17
	l.lwz	r18, 164(r1)
	l.lwz	r16, 84(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	248(r1), r15
	l.sw	320(r1), r11
	l.jal	__muldi3
	l.sw	252(r1), r20
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 16(r1)
	l.or	r30, r12, r12
	l.jal	__muldi3
	l.sw	424(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	324(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 128(r1)
	l.sfltu	r16, r18
	l.add	r22, r16, r12
	l.bf	.L787
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L787:
	l.sfltu	r22, r16
	l.lwz	r7, 48(r1)
	l.ori	r23, r0, 1
	l.bf	.L788
	l.add	r8, r7, r30
	l.movhi	r23, hi(0)
.L788:
	l.sfltu	r8, r7
	l.sw	372(r1), r7
	l.sw	48(r1), r8
	l.bf	.L789
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L789:
	l.add	r17, r20, r22
	l.add	r30, r19, r17
	l.add	r12, r23, r21
	l.lwz	r18, 168(r1)
	l.lwz	r16, 72(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	328(r1), r11
	l.sw	256(r1), r12
	l.jal	__muldi3
	l.sw	260(r1), r30
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 0(r1)
	l.or	r14, r12, r12
	l.jal	__muldi3
	l.sw	428(r1), r12
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.or	r16, r12, r12
	l.movhi	r3, hi(0)
	l.add	r16, r16, r18
	l.sw	332(r1), r11
	l.jal	__muldi3
	l.lwz	r6, 152(r1)
	l.sfltu	r16, r18
	l.add	r20, r16, r12
	l.bf	.L790
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L790:
	l.lwz	r8, 48(r1)
	l.add	r14, r8, r14
	l.sw	400(r1), r14
	l.sfltu	r20, r16
	l.bf	.L791
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L791:
	l.sfltu	r14, r8
	l.sw	368(r1), r8
	l.bf	.L792
	l.ori	r2, r0, 1
	l.movhi	r2, hi(0)
.L792:
	l.add	r17, r30, r20
	l.add	r19, r21, r19
	l.lwz	r18, 192(r1)
	l.lwz	r16, 80(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	264(r1), r19
	l.add	r19, r2, r17
	l.sw	132(r1), r19
	l.jal	__muldi3
	l.sw	364(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r30, r11, r11
	l.lwz	r4, 12(r1)
	l.or	r2, r12, r12
	l.jal	__muldi3
	l.sw	432(r1), r12
	l.or	r4, r16, r16
	l.or	r23, r11, r11
	l.or	r16, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r16, r16, r30
	l.sw	360(r1), r23
	l.jal	__muldi3
	l.lwz	r6, 172(r1)
	l.sfltu	r16, r30
	l.add	r18, r16, r12
	l.bf	.L793
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L793:
	l.sfltu	r18, r16
	l.add	r2, r14, r2
	l.bf	.L794
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L794:
	l.sfltu	r2, r14
	l.bf	.L795
	l.ori	r14, r0, 1
	l.movhi	r14, hi(0)
.L795:
	l.add	r8, r27, r19
	l.lwz	r23, 132(r1)
	l.lwz	r16, 64(r1)
	l.add	r17, r23, r18
	l.or	r6, r16, r16
	l.lwz	r30, 108(r1)
	l.movhi	r5, hi(0)
	l.or	r4, r30, r30
	l.movhi	r3, hi(0)
	l.sw	268(r1), r8
	l.add	r14, r14, r17
	l.jal	__muldi3
	l.sw	356(r1), r11
	l.or	r6, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r11, r11
	l.lwz	r4, 28(r1)
	l.jal	__muldi3
	l.sw	208(r1), r12
	l.or	r4, r30, r30
	l.or	r19, r11, r11
	l.or	r30, r12, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r30, r30, r16
	l.sw	352(r1), r19
	l.jal	__muldi3
	l.lwz	r6, 36(r1)
	l.sfltu	r30, r16
	l.ori	r31, r0, 1
	l.bf	.L796
	l.add	r16, r30, r12
	l.movhi	r31, hi(0)
.L796:
	l.lwz	r19, 208(r1)
	l.add	r19, r2, r19
	l.sfltu	r16, r30
	l.sw	64(r1), r19
	l.bf	.L797
	l.ori	r30, r0, 1
	l.movhi	r30, hi(0)
.L797:
	l.sfltu	r19, r2
	l.bf	.L798
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L798:
	l.add	r27, r14, r16
	l.add	r7, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r30, r30, r31
	l.sw	48(r1), r7
	l.lwz	r6, 44(r1)
	l.lwz	r4, 32(r1)
	l.jal	__muldi3
	l.sw	348(r1), r11
	l.or	r31, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	344(r1), r31
	l.sw	336(r1), r12
	l.lwz	r6, 40(r1)
	l.jal	__muldi3
	l.lwz	r4, 24(r1)
	l.lwz	r27, 336(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	340(r1), r29
	l.bf	.L799
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L799:
	l.lwz	r31, 344(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	336(r1), r27
	l.lwz	r6, 52(r1)
	l.jal	__muldi3
	l.lwz	r4, 20(r1)
	l.lwz	r29, 340(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	340(r1), r31
	l.bf	.L800
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L800:
	l.lwz	r27, 336(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	336(r1), r29
	l.lwz	r6, 60(r1)
	l.jal	__muldi3
	l.lwz	r4, 8(r1)
	l.lwz	r31, 340(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	340(r1), r27
	l.bf	.L801
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L801:
	l.lwz	r29, 336(r1)
	l.add	r29, r29, r11
	l.add	r31, r31, r29
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	336(r1), r31
	l.lwz	r6, 68(r1)
	l.jal	__muldi3
	l.lwz	r4, 4(r1)
	l.lwz	r27, 340(r1)
	l.add	r29, r27, r12
	l.sfltu	r29, r27
	l.sw	340(r1), r29
	l.bf	.L802
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L802:
	l.lwz	r31, 336(r1)
	l.add	r31, r31, r11
	l.add	r27, r27, r31
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	336(r1), r27
	l.lwz	r6, 128(r1)
	l.jal	__muldi3
	l.lwz	r4, 16(r1)
	l.lwz	r29, 340(r1)
	l.add	r31, r29, r12
	l.sfltu	r31, r29
	l.sw	340(r1), r31
	l.bf	.L803
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L803:
	l.lwz	r27, 336(r1)
	l.add	r27, r27, r11
	l.add	r29, r29, r27
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	336(r1), r29
	l.lwz	r6, 152(r1)
	l.jal	__muldi3
	l.lwz	r4, 0(r1)
	l.lwz	r31, 340(r1)
	l.add	r27, r31, r12
	l.sfltu	r27, r31
	l.sw	340(r1), r27
	l.bf	.L804
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L804:
	l.lwz	r29, 336(r1)
	l.add	r11, r29, r11
	l.add	r29, r31, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 172(r1)
	l.lwz	r4, 12(r1)
	l.jal	__muldi3
	l.sw	336(r1), r29
	l.lwz	r27, 340(r1)
	l.add	r12, r27, r12
	l.lwz	r7, 284(r1)
	l.sfltu	r12, r27
	l.add	r4, r12, r7
	l.ori	r27, r0, 1
	l.lwz	r7, 288(r1)
	l.bf	.L805
	l.add	r6, r4, r7
	l.movhi	r27, hi(0)
.L805:
	l.sfltu	r4, r12
	l.lwz	r29, 336(r1)
	l.lwz	r7, 292(r1)
	l.add	r29, r29, r11
	l.add	r5, r6, r7
	l.bf	.L806
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L806:
	l.sfltu	r6, r4
	l.add	r11, r27, r29
	l.lwz	r7, 296(r1)
	l.ori	r12, r0, 1
	l.bf	.L807
	l.add	r27, r5, r7
	l.movhi	r12, hi(0)
.L807:
	l.sfltu	r5, r6
	l.add	r29, r31, r11
	l.lwz	r7, 300(r1)
	l.ori	r6, r0, 1
	l.bf	.L808
	l.add	r31, r27, r7
	l.movhi	r6, hi(0)
.L808:
	l.sfltu	r27, r5
	l.add	r12, r12, r29
	l.lwz	r7, 304(r1)
	l.ori	r11, r0, 1
	l.bf	.L809
	l.add	r29, r31, r7
	l.movhi	r11, hi(0)
.L809:
	l.sfltu	r31, r27
	l.add	r6, r6, r12
	l.lwz	r7, 308(r1)
	l.ori	r12, r0, 1
	l.bf	.L810
	l.add	r27, r29, r7
	l.movhi	r12, hi(0)
.L810:
	l.sfltu	r29, r31
	l.add	r11, r11, r6
	l.lwz	r7, 312(r1)
	l.ori	r6, r0, 1
	l.bf	.L811
	l.add	r31, r27, r7
	l.movhi	r6, hi(0)
.L811:
	l.sfltu	r27, r29
	l.add	r12, r12, r11
	l.lwz	r7, 316(r1)
	l.ori	r11, r0, 1
	l.bf	.L812
	l.add	r29, r31, r7
	l.movhi	r11, hi(0)
.L812:
	l.sfltu	r31, r27
	l.add	r6, r6, r12
	l.lwz	r7, 320(r1)
	l.ori	r12, r0, 1
	l.bf	.L813
	l.add	r27, r29, r7
	l.movhi	r12, hi(0)
.L813:
	l.sfltu	r29, r31
	l.add	r11, r11, r6
	l.lwz	r7, 324(r1)
	l.ori	r6, r0, 1
	l.bf	.L814
	l.add	r31, r27, r7
	l.movhi	r6, hi(0)
.L814:
	l.sfltu	r27, r29
	l.add	r12, r12, r11
	l.lwz	r7, 328(r1)
	l.ori	r11, r0, 1
	l.bf	.L815
	l.add	r29, r31, r7
	l.movhi	r11, hi(0)
.L815:
	l.sfltu	r31, r27
	l.add	r6, r6, r12
	l.lwz	r7, 332(r1)
	l.ori	r12, r0, 1
	l.bf	.L816
	l.add	r27, r29, r7
	l.movhi	r12, hi(0)
.L816:
	l.sfltu	r29, r31
	l.lwz	r25, 364(r1)
	l.add	r11, r11, r6
	l.add	r25, r27, r25
	l.bf	.L817
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L817:
	l.sfltu	r27, r29
	l.lwz	r23, 360(r1)
	l.add	r12, r12, r11
	l.add	r23, r25, r23
	l.bf	.L818
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L818:
	l.sfltu	r25, r27
	l.add	r31, r31, r12
	l.bf	.L819
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L819:
	l.sfltu	r23, r25
	l.lwz	r21, 356(r1)
	l.add	r29, r29, r31
	l.add	r21, r23, r21
	l.bf	.L820
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L820:
	l.add	r27, r27, r29
	l.sfltu	r21, r23
	l.sw	284(r1), r21
	l.add	r25, r25, r27
	l.bf	.L821
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L821:
	l.add	r23, r23, r25
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 36(r1)
	l.lwz	r4, 28(r1)
	l.jal	__muldi3
	l.sw	36(r1), r23
	l.lwz	r21, 284(r1)
	l.add	r12, r21, r12
	l.lwz	r19, 352(r1)
	l.sfltu	r12, r21
	l.add	r19, r12, r19
	l.lwz	r17, 348(r1)
	l.ori	r25, r0, 1
	l.bf	.L822
	l.add	r17, r19, r17
	l.movhi	r25, hi(0)
.L822:
	l.lwz	r29, 216(r1)
	l.sfltu	r19, r12
	l.add	r21, r17, r29
	l.lwz	r23, 36(r1)
	l.ori	r29, r0, 1
	l.bf	.L823
	l.add	r23, r23, r11
	l.movhi	r29, hi(0)
.L823:
	l.sfltu	r17, r19
	l.add	r11, r25, r23
	l.lwz	r23, 224(r1)
	l.ori	r25, r0, 1
	l.bf	.L824
	l.add	r19, r21, r23
	l.movhi	r25, hi(0)
.L824:
	l.sfltu	r21, r17
	l.lwz	r31, 232(r1)
	l.add	r29, r29, r11
	l.add	r23, r19, r31
	l.bf	.L825
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L825:
	l.sfltu	r19, r21
	l.lwz	r13, 240(r1)
	l.add	r25, r25, r29
	l.add	r17, r23, r13
	l.bf	.L826
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L826:
	l.sfltu	r23, r19
	l.add	r27, r27, r25
	l.lwz	r15, 248(r1)
	l.ori	r25, r0, 1
	l.bf	.L827
	l.add	r19, r17, r15
	l.movhi	r25, hi(0)
.L827:
	l.sfltu	r17, r23
	l.add	r21, r21, r27
	l.lwz	r12, 256(r1)
	l.ori	r27, r0, 1
	l.bf	.L828
	l.add	r23, r19, r12
	l.movhi	r27, hi(0)
.L828:
	l.sfltu	r19, r17
	l.add	r25, r25, r21
	l.lwz	r29, 264(r1)
	l.ori	r21, r0, 1
	l.bf	.L829
	l.add	r17, r23, r29
	l.movhi	r21, hi(0)
.L829:
	l.sfltu	r23, r19
	l.add	r27, r27, r25
	l.lwz	r8, 268(r1)
	l.ori	r25, r0, 1
	l.bf	.L830
	l.add	r19, r17, r8
	l.movhi	r25, hi(0)
.L830:
	l.sfltu	r17, r23
	l.add	r21, r21, r27
	l.add	r30, r19, r30
	l.bf	.L831
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L831:
	l.sfltu	r19, r17
	l.ori	r17, r0, 26
	l.add	r25, r25, r21
	l.lwz	r27, 212(r1)
	l.ori	r21, r0, 1
	l.bf	.L832
	l.srl	r17, r27, r17
	l.movhi	r21, hi(0)
.L832:
	l.sfltu	r30, r19
	l.add	r23, r23, r25
	l.add	r17, r30, r17
	l.bf	.L833
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L833:
	l.add	r21, r21, r23
	l.sfltu	r17, r30
	l.add	r19, r19, r21
	l.bf	.L834
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L834:
	l.lwz	r21, 220(r1)
	l.lwz	r15, 380(r1)
	l.sfgtu	r15, r21
	l.add	r23, r23, r19
	l.lwz	r8, 368(r1)
	l.ori	r19, r0, 1
	l.lwz	r7, 372(r1)
	l.bf	.L679
	l.lwz	r13, 376(r1)
	l.sfne	r15, r21
	l.bnf	.L1380
	 l.nop

	l.movhi	r19, hi(0)
.L679:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L770
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L770:
	l.add	r21, r21, r23
	l.lwz	r23, 228(r1)
	l.sfgtu	r13, r23
	l.bf	.L681
	l.ori	r17, r0, 1
	l.sfne	r13, r23
	l.bnf	.L1381
	 l.nop

	l.movhi	r17, hi(0)
.L681:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L769
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L769:
	l.add	r23, r23, r21
	l.lwz	r21, 236(r1)
	l.sfgtu	r28, r21
	l.bf	.L683
	l.ori	r19, r0, 1
	l.sfne	r28, r21
	l.bnf	.L1382
	 l.nop

	l.movhi	r19, hi(0)
.L683:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L768
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L768:
	l.add	r21, r21, r23
	l.lwz	r23, 244(r1)
	l.sfgtu	r26, r23
	l.bf	.L685
	l.ori	r17, r0, 1
	l.sfne	r26, r23
	l.bnf	.L1383
	 l.nop

	l.movhi	r17, hi(0)
.L685:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L767
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L767:
	l.add	r23, r23, r21
	l.lwz	r21, 252(r1)
	l.sfgtu	r24, r21
	l.bf	.L687
	l.ori	r19, r0, 1
	l.sfne	r24, r21
	l.bnf	.L1384
	 l.nop

	l.movhi	r19, hi(0)
.L687:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L766
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L766:
	l.add	r21, r21, r23
	l.lwz	r23, 260(r1)
	l.sfgtu	r22, r23
	l.bf	.L689
	l.ori	r17, r0, 1
	l.sfne	r22, r23
	l.bnf	.L1385
	 l.nop

	l.movhi	r17, hi(0)
.L689:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L765
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L765:
	l.add	r23, r23, r21
	l.lwz	r21, 132(r1)
	l.sfgtu	r20, r21
	l.bf	.L691
	l.ori	r19, r0, 1
	l.sfne	r20, r21
	l.bnf	.L1386
	 l.nop

	l.movhi	r19, hi(0)
.L691:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L764
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L764:
	l.sfgtu	r18, r14
	l.add	r21, r21, r23
	l.bf	.L693
	l.ori	r17, r0, 1
	l.sfne	r18, r14
	l.bnf	.L1387
	l.lwz	r23, 432(r1)
	l.movhi	r17, hi(0)
.L693:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L763
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L763:
	l.lwz	r23, 48(r1)
	l.sfgtu	r16, r23
	l.add	r19, r19, r21
	l.bf	.L695
	l.ori	r21, r0, 1
	l.sfne	r16, r23
	l.bnf	.L1388
	l.lwz	r23, 208(r1)
	l.movhi	r21, hi(0)
.L695:
	l.add	r28, r17, r21
.L1399:
	l.sfltu	r28, r17
	l.bf	.L755
	l.ori	r16, r0, 1
	l.movhi	r16, hi(0)
.L755:
	l.lwz	r20, 108(r1)
	l.lwz	r18, 116(r1)
	l.or	r6, r20, r20
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.add	r16, r16, r19
	l.or	r4, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r26, r11, r11
	l.lwz	r6, 28(r1)
	l.jal	__muldi3
	l.or	r18, r12, r12
	l.or	r6, r20, r20
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r2, 32(r1)
	l.or	r4, r2, r2
	l.or	r22, r12, r12
	l.jal	__muldi3
	l.or	r30, r11, r11
	l.add	r17, r22, r26
	l.ori	r27, r0, 6
	l.ori	r14, r0, 26
	l.sll	r23, r28, r27
	l.lwz	r19, 48(r1)
	l.sfltu	r17, r26
	l.srl	r19, r19, r14
	l.add	r20, r17, r12
	l.or	r23, r23, r19
	l.bf	.L756
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L756:
	l.sfltu	r20, r17
	l.add	r26, r23, r18
	l.srl	r21, r28, r14
	l.sll	r19, r16, r27
	l.bf	.L757
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L757:
	l.sfltu	r26, r23
	l.or	r19, r21, r19
	l.bf	.L758
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L758:
	l.add	r19, r19, r20
	l.add	r24, r11, r30
	l.add	r28, r28, r19
	l.sfltu	r24, r30
	l.sw	436(r1), r28
	l.sw	440(r1), r26
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r4, r2, r2
	l.add	r22, r17, r25
	l.ori	r30, r0, 1
	l.bf	.L759
	l.lwz	r6, 28(r1)
	l.movhi	r30, hi(0)
.L759:
	l.jal	__muldi3
	l.srl	r16, r16, r14
	l.add	r12, r24, r12
	l.sfltu	r12, r24
	l.add	r17, r12, r22
	l.bf	.L760
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L760:
	l.sfltu	r17, r12
	l.add	r30, r30, r11
	l.add	r16, r17, r16
	l.bf	.L761
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L761:
	l.add	r19, r19, r30
	l.sfltu	r16, r17
	l.add	r11, r11, r19
	l.bf	.L762
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L762:
	l.sfgtu	r20, r28
	l.add	r21, r21, r11
	l.bf	.L697
	l.ori	r17, r0, 1
	l.sfne	r20, r28
	l.bnf	.L1389
	l.sfgtu	r18, r26
	l.movhi	r17, hi(0)
.L697:
	l.add	r17, r16, r17
	l.sfltu	r17, r16
	l.bf	.L733
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L733:
	l.add	r19, r19, r21
	l.addi	r3, r1, 436
	l.sw	444(r1), r19
	l.sw	448(r1), r17
	l.lwz	r6, 44(r1)
	l.lwz	r7, 104(r1)
	l.lwz	r4, 40(r1)
	l.jal	secp256k1_u128_accum_mul
	l.lwz	r5, 120(r1)
	l.addi	r3, r1, 436
	l.lwz	r7, 100(r1)
	l.lwz	r6, 24(r1)
	l.lwz	r4, 52(r1)
	l.jal	secp256k1_u128_accum_mul
	l.lwz	r5, 124(r1)
	l.movhi	r5, hi(0)
	l.lwz	r18, 140(r1)
	l.lwz	r16, 96(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.jal	__muldi3
	l.movhi	r3, hi(0)
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 20(r1)
	l.jal	__muldi3
	l.or	r30, r12, r12
	l.or	r4, r16, r16
	l.or	r31, r11, r11
	l.lwz	r2, 60(r1)
	l.movhi	r5, hi(0)
	l.or	r6, r2, r2
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.jal	__muldi3
	l.sw	60(r1), r31
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.add	r20, r17, r12
	l.bf	.L734
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L734:
	l.sfltu	r20, r17
	l.lwz	r25, 440(r1)
	l.ori	r26, r0, 1
	l.bf	.L735
	l.add	r14, r25, r30
	l.movhi	r26, hi(0)
.L735:
	l.sfltu	r14, r30
	l.bf	.L736
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L736:
	l.lwz	r16, 92(r1)
	l.lwz	r18, 148(r1)
	l.or	r4, r16, r16
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r17, 436(r1)
	l.add	r17, r20, r17
	l.add	r28, r28, r17
	l.add	r26, r26, r19
	l.jal	__muldi3
	l.sw	52(r1), r11
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r18, r11, r11
	l.lwz	r4, 8(r1)
	l.or	r22, r12, r12
	l.jal	__muldi3
	l.sw	92(r1), r12
	l.or	r4, r16, r16
	l.or	r21, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	44(r1), r21
	l.jal	__muldi3
	l.lwz	r6, 68(r1)
	l.add	r17, r16, r18
	l.sfltu	r17, r18
	l.ori	r27, r0, 1
	l.bf	.L737
	l.add	r18, r17, r12
	l.movhi	r27, hi(0)
.L737:
	l.sfltu	r18, r17
	l.add	r15, r14, r22
	l.bf	.L738
	l.ori	r24, r0, 1
	l.movhi	r24, hi(0)
.L738:
	l.sfltu	r15, r14
	l.sw	40(r1), r15
	l.bf	.L739
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L739:
	l.add	r17, r28, r18
	l.add	r29, r29, r17
	l.lwz	r22, 164(r1)
	l.lwz	r16, 88(r1)
	l.or	r6, r22, r22
	l.or	r4, r16, r16
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r24, r24, r27
	l.sw	32(r1), r29
	l.jal	__muldi3
	l.sw	36(r1), r11
	l.or	r6, r22, r22
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r22, r11, r11
	l.lwz	r4, 4(r1)
	l.jal	__muldi3
	l.sw	28(r1), r12
	l.or	r4, r16, r16
	l.or	r17, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r16, r12, r12
	l.sw	24(r1), r17
	l.jal	__muldi3
	l.lwz	r6, 128(r1)
	l.add	r27, r16, r22
	l.sfltu	r27, r22
	l.add	r16, r27, r12
	l.bf	.L740
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L740:
	l.sfltu	r16, r27
	l.bf	.L741
	l.ori	r22, r0, 1
	l.movhi	r22, hi(0)
.L741:
	l.or	r6, r2, r2
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r4, 20(r1)
	l.or	r2, r11, r11
	l.jal	__muldi3
	l.add	r22, r22, r12
	l.or	r27, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r4, 8(r1)
	l.sw	20(r1), r27
	l.sw	8(r1), r12
	l.jal	__muldi3
	l.lwz	r6, 68(r1)
	l.lwz	r8, 8(r1)
	l.add	r7, r8, r12
	l.sfltu	r7, r8
	l.bf	.L742
	l.ori	r12, r0, 1
	l.movhi	r12, hi(0)
.L742:
	l.lwz	r27, 20(r1)
	l.add	r11, r27, r11
	l.lwz	r27, 448(r1)
	l.add	r27, r7, r27
	l.sfltu	r27, r7
	l.sw	8(r1), r27
	l.add	r12, r12, r11
	l.bf	.L743
	l.ori	r8, r0, 1
	l.movhi	r8, hi(0)
.L743:
	l.lwz	r11, 444(r1)
	l.add	r12, r12, r11
	l.add	r8, r8, r12
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r6, 128(r1)
	l.lwz	r4, 4(r1)
	l.jal	__muldi3
	l.sw	4(r1), r8
	l.lwz	r27, 8(r1)
	l.add	r12, r27, r12
	l.sfltu	r12, r27
	l.lwz	r13, 28(r1)
	l.lwz	r15, 40(r1)
	l.lwz	r31, 60(r1)
	l.add	r7, r15, r13
	l.add	r27, r12, r31
	l.bf	.L744
	l.ori	r6, r0, 1
	l.movhi	r6, hi(0)
.L744:
	l.sfltu	r7, r15
	l.lwz	r23, 52(r1)
	l.ori	r12, r0, 1
	l.bf	.L745
	l.add	r23, r27, r23
	l.movhi	r12, hi(0)
.L745:
	l.sfltu	r27, r31
	l.lwz	r8, 4(r1)
	l.lwz	r21, 44(r1)
	l.add	r11, r8, r11
	l.add	r21, r23, r21
	l.bf	.L746
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L746:
	l.sfltu	r23, r27
	l.lwz	r19, 36(r1)
	l.add	r11, r6, r11
	l.add	r19, r21, r19
	l.bf	.L747
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L747:
	l.sfltu	r21, r23
	l.lwz	r17, 24(r1)
	l.add	r11, r31, r11
	l.add	r17, r19, r17
	l.bf	.L748
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L748:
	l.sfltu	r19, r21
	l.add	r11, r27, r11
	l.add	r2, r17, r2
	l.bf	.L749
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L749:
	l.sfltu	r17, r19
	l.add	r23, r23, r11
	l.add	r26, r2, r26
	l.bf	.L750
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L750:
	l.sfltu	r2, r17
	l.add	r21, r21, r23
	l.add	r24, r26, r24
	l.bf	.L751
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L751:
	l.sfltu	r26, r2
	l.add	r19, r19, r21
	l.bf	.L752
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L752:
	l.sfltu	r24, r26
	l.add	r23, r23, r19
	l.add	r22, r24, r22
	l.bf	.L753
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L753:
	l.add	r17, r17, r23
	l.lwz	r29, 32(r1)
	l.sfltu	r22, r24
	l.add	r21, r29, r16
	l.add	r19, r19, r17
	l.add	r21, r12, r21
	l.bf	.L754
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L754:
	l.sw	436(r1), r21
	l.sw	440(r1), r7
	l.sfgtu	r20, r28
	l.add	r17, r17, r19
	l.bf	.L699
	l.ori	r19, r0, 1
	l.sfne	r20, r28
	l.bnf	.L1390
	l.sfgtu	r30, r14
	l.movhi	r19, hi(0)
.L699:
	l.add	r19, r22, r19
	l.sfltu	r19, r22
	l.bf	.L732
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L732:
	l.sfgtu	r18, r29
	l.add	r25, r25, r17
	l.bf	.L701
	l.ori	r17, r0, 1
	l.sfne	r18, r29
	l.bnf	.L1391
	 l.nop

	l.movhi	r17, hi(0)
.L701:
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.bf	.L731
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L731:
	l.sfgtu	r16, r21
	l.add	r23, r23, r25
	l.bf	.L703
	l.ori	r19, r0, 1
	l.sfne	r16, r21
	l.bnf	.L1392
	l.sfgtu	r13, r7
	l.movhi	r19, hi(0)
.L703:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L716
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L716:
	l.add	r17, r17, r23
	l.addi	r3, r1, 436
	l.sw	444(r1), r17
	l.sw	448(r1), r19
	l.lwz	r7, 84(r1)
	l.lwz	r6, 16(r1)
	l.lwz	r4, 152(r1)
	l.jal	secp256k1_u128_accum_mul
	l.lwz	r5, 168(r1)
	l.movhi	r5, hi(0)
	l.lwz	r18, 192(r1)
	l.lwz	r16, 72(r1)
	l.or	r6, r18, r18
	l.or	r4, r16, r16
	l.jal	__muldi3
	l.movhi	r3, hi(0)
	l.or	r6, r18, r18
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r20, r11, r11
	l.lwz	r4, 0(r1)
	l.jal	__muldi3
	l.or	r18, r12, r12
	l.or	r4, r16, r16
	l.or	r31, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r14, 172(r1)
	l.or	r6, r14, r14
	l.or	r16, r12, r12
	l.jal	__muldi3
	l.sw	20(r1), r31
	l.add	r21, r16, r20
	l.sfltu	r21, r20
	l.add	r26, r21, r12
	l.bf	.L717
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L717:
	l.sfltu	r26, r21
	l.ori	r30, r0, 1
	l.lwz	r21, 440(r1)
	l.bf	.L718
	l.add	r20, r21, r18
	l.movhi	r30, hi(0)
.L718:
	l.sfltu	r20, r18
	l.bf	.L719
	l.ori	r16, r0, 1
	l.movhi	r16, hi(0)
.L719:
	l.lwz	r24, 272(r1)
	l.lwz	r22, 80(r1)
	l.or	r6, r24, r24
	l.or	r4, r22, r22
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.lwz	r23, 436(r1)
	l.add	r23, r26, r23
	l.add	r16, r16, r23
	l.add	r30, r30, r25
	l.jal	__muldi3
	l.sw	16(r1), r11
	l.or	r6, r24, r24
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r24, r11, r11
	l.lwz	r4, 12(r1)
	l.or	r28, r12, r12
	l.jal	__muldi3
	l.sw	24(r1), r12
	l.or	r4, r22, r22
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.or	r22, r12, r12
	l.or	r2, r11, r11
	l.jal	__muldi3
	l.lwz	r6, 196(r1)
	l.add	r23, r22, r24
	l.sfltu	r23, r24
	l.ori	r27, r0, 1
	l.bf	.L720
	l.add	r24, r23, r12
	l.movhi	r27, hi(0)
.L720:
	l.sfltu	r24, r23
	l.add	r25, r20, r28
	l.bf	.L721
	l.ori	r28, r0, 1
	l.movhi	r28, hi(0)
.L721:
	l.sfltu	r25, r20
	l.sw	8(r1), r25
	l.bf	.L722
	l.ori	r22, r0, 1
	l.movhi	r22, hi(0)
.L722:
	l.add	r23, r16, r24
	l.or	r6, r14, r14
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.add	r28, r28, r27
	l.lwz	r4, 0(r1)
	l.add	r22, r22, r23
	l.jal	__muldi3
	l.or	r14, r11, r11
	l.or	r23, r11, r11
	l.movhi	r5, hi(0)
	l.movhi	r3, hi(0)
	l.sw	4(r1), r23
	l.sw	0(r1), r12
	l.lwz	r6, 196(r1)
	l.jal	__muldi3
	l.lwz	r4, 12(r1)
	l.lwz	r27, 0(r1)
	l.add	r12, r27, r12
	l.sfltu	r12, r27
	l.bf	.L723
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L723:
	l.lwz	r29, 448(r1)
	l.add	r29, r12, r29
	l.lwz	r17, 16(r1)
	l.lwz	r23, 4(r1)
	l.lwz	r31, 20(r1)
	l.add	r23, r23, r11
	l.add	r31, r29, r31
	l.sfltu	r29, r12
	l.add	r27, r27, r23
	l.add	r23, r31, r17
	l.bf	.L724
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L724:
	l.lwz	r19, 444(r1)
	l.sfltu	r31, r29
	l.add	r27, r27, r19
	l.add	r2, r23, r2
	l.bf	.L725
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L725:
	l.sfltu	r23, r31
	l.add	r27, r17, r27
	l.add	r14, r2, r14
	l.bf	.L726
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L726:
	l.sfltu	r2, r23
	l.add	r19, r19, r27
	l.add	r30, r14, r30
	l.bf	.L727
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L727:
	l.sfltu	r14, r2
	l.add	r17, r17, r19
	l.bf	.L728
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L728:
	l.sfltu	r30, r14
	l.add	r23, r23, r17
	l.add	r28, r30, r28
	l.bf	.L729
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L729:
	l.add	r19, r19, r23
	l.sfltu	r28, r30
	l.add	r17, r17, r19
	l.bf	.L730
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L730:
	l.sfgtu	r26, r16
	l.add	r19, r19, r17
	l.lwz	r25, 8(r1)
	l.bf	.L705
	l.ori	r17, r0, 1
	l.sfne	r26, r16
	l.bnf	.L1393
	l.sfgtu	r18, r20
	l.movhi	r17, hi(0)
.L705:
	l.add	r17, r28, r17
	l.sfltu	r17, r28
	l.bf	.L715
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L715:
	l.sfgtu	r24, r22
	l.add	r21, r21, r19
	l.bf	.L707
	l.ori	r19, r0, 1
	l.sfne	r24, r22
	l.bnf	.L1394
	l.lwz	r23, 24(r1)
	l.movhi	r19, hi(0)
.L707:
	l.add	r19, r17, r19
	l.sfltu	r19, r17
	l.bf	.L713
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L713:
	l.ori	r29, r0, 7
	l.ori	r31, r0, 25
	l.sll	r23, r19, r29
	l.srl	r27, r22, r31
	l.or	r23, r23, r27
	l.add	r17, r17, r21
	l.lwz	r21, 204(r1)
	l.add	r27, r23, r21
	l.srl	r19, r19, r31
	l.sll	r21, r17, r29
	l.sfltu	r27, r23
	l.or	r21, r19, r21
	l.bf	.L714
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L714:
	l.lwz	r29, 276(r1)
	l.add	r21, r21, r29
	l.add	r19, r19, r21
	l.movhi	r21, hi(67043328)
	l.ori	r21, r21, 65535
	l.and	r21, r19, r21
	l.lwz	r23, 180(r1)
	l.sfgtu	r29, r19
	l.sw	0(r23), r21
	l.sw	4(r23), r27
	l.bf	.L709
	l.ori	r23, r0, 1
	l.sfne	r29, r19
	l.bnf	.L1395
	l.lwz	r21, 204(r1)
	l.movhi	r23, hi(0)
.L709:
	l.ori	r21, r0, 25
.L1396:
	l.srl	r17, r17, r21
	l.add	r17, r23, r17
	l.ori	r27, r0, 6
	l.ori	r29, r0, 26
	l.srl	r19, r19, r29
	l.sll	r21, r17, r27
	l.sfltu	r17, r23
	l.or	r17, r21, r19
	l.bf	.L711
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L711:
	l.lwz	r21, 188(r1)
	l.add	r15, r17, r21
	l.sfltu	r15, r17
	l.movhi	r17, hi(67043328)
	l.sll	r19, r19, r27
	l.ori	r17, r17, 65535
	l.bf	.L712
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L712:
	l.lwz	r21, 280(r1)
	l.add	r19, r19, r21
	l.add	r31, r31, r19
	l.lwz	r19, 160(r1)
	l.and	r29, r19, r17
	l.lwz	r19, 136(r1)
	l.and	r27, r19, r17
	l.lwz	r19, 112(r1)
	l.lwz	r13, 48(r1)
	l.and	r23, r19, r17
	l.lwz	r19, 56(r1)
	l.and	r21, r19, r17
	l.lwz	r19, 76(r1)
	l.and	r19, r19, r17
	l.and	r17, r13, r17
	l.movhi	r13, hi(33488896)
	l.ori	r13, r13, 65535
	l.and	r22, r22, r13
	l.lwz	r14, 452(r1)
	l.lwz	r13, 180(r1)
	l.lwz	r16, 456(r1)
	l.sw	8(r13), r31
	l.sw	24(r13), r27
	l.lwz	r31, 200(r1)
	l.lwz	r27, 184(r1)
	l.sw	32(r13), r23
	l.sw	40(r13), r21
	l.lwz	r23, 176(r1)
	l.lwz	r21, 144(r1)
	l.sw	48(r13), r19
	l.sw	56(r13), r17
	l.lwz	r19, 156(r1)
	l.lwz	r17, 64(r1)
	l.sw	64(r13), r22
	l.sw	12(r13), r15
	l.sw	16(r13), r29
	l.sw	20(r13), r31
	l.sw	28(r13), r27
	l.sw	36(r13), r23
	l.sw	44(r13), r21
	l.sw	52(r13), r19
	l.sw	60(r13), r17
	l.sw	68(r13), r25
	l.lwz	r18, 460(r1)
	l.lwz	r20, 464(r1)
	l.lwz	r22, 468(r1)
	l.lwz	r24, 472(r1)
	l.lwz	r26, 476(r1)
	l.lwz	r28, 480(r1)
	l.lwz	r30, 484(r1)
	l.lwz	r2, 488(r1)
	l.lwz	r9, 492(r1)
	l.jr	r9
	l.addi	r1, r1, 496
.L1395:
	l.sfgtu	r21, r27
	l.bf	.L1396
	l.ori	r21, r0, 25
	l.j	.L1396
	l.movhi	r23, hi(0)
.L1371:
	l.lwz	r23, 76(r1)
	l.sfgtu	r23, r25
	l.bf	.L1397
	l.add	r20, r17, r19
	l.j	.L661
	l.movhi	r19, hi(0)
.L1372:
	l.lwz	r23, 356(r1)
	l.lwz	r25, 348(r1)
	l.sfgtu	r23, r25
	l.bf	.L663
	 l.nop

	l.j	.L663
	l.movhi	r19, hi(0)
.L1373:
	l.lwz	r21, 360(r1)
	l.lwz	r25, 352(r1)
	l.sfgtu	r21, r25
	l.bf	.L665
	 l.nop

	l.j	.L665
	l.movhi	r17, hi(0)
.L1374:
	l.lwz	r23, 364(r1)
	l.sfgtu	r23, r8
	l.bf	.L667
	 l.nop

	l.j	.L667
	l.movhi	r19, hi(0)
.L1375:
	l.lwz	r21, 368(r1)
	l.sfgtu	r21, r15
	l.bf	.L669
	 l.nop

	l.j	.L669
	l.movhi	r17, hi(0)
.L1376:
	l.lwz	r23, 372(r1)
	l.sfgtu	r23, r13
	l.bf	.L671
	 l.nop

	l.j	.L671
	l.movhi	r19, hi(0)
.L1377:
	l.lwz	r21, 376(r1)
	l.sfgtu	r21, r2
	l.bf	.L673
	 l.nop

	l.j	.L673
	l.movhi	r17, hi(0)
.L1378:
	l.sfgtu	r23, r7
	l.bf	.L675
	 l.nop

	l.j	.L675
	l.movhi	r19, hi(0)
.L1363:
	l.lwz	r23, 208(r1)
	l.sfgtu	r23, r25
	l.bf	.L1398
	l.add	r20, r17, r19
	l.j	.L645
	l.movhi	r19, hi(0)
.L1364:
	l.lwz	r23, 308(r1)
	l.sfgtu	r23, r8
	l.bf	.L647
	 l.nop

	l.j	.L647
	l.movhi	r19, hi(0)
.L1365:
	l.lwz	r21, 312(r1)
	l.sfgtu	r21, r15
	l.bf	.L649
	 l.nop

	l.j	.L649
	l.movhi	r17, hi(0)
.L1366:
	l.lwz	r23, 316(r1)
	l.sfgtu	r23, r13
	l.bf	.L651
	 l.nop

	l.j	.L651
	l.movhi	r19, hi(0)
.L1367:
	l.lwz	r21, 320(r1)
	l.sfgtu	r21, r2
	l.bf	.L653
	 l.nop

	l.j	.L653
	l.movhi	r17, hi(0)
.L1368:
	l.sfgtu	r23, r7
	l.bf	.L655
	 l.nop

	l.j	.L655
	l.movhi	r19, hi(0)
.L1369:
	l.bf	.L657
	 l.nop

	l.j	.L657
	l.movhi	r19, hi(0)
.L1370:
	l.lwz	r21, 240(r1)
	l.sfgtu	r21, r30
	l.bf	.L659
	 l.nop

	l.j	.L659
	l.movhi	r17, hi(0)
.L1387:
	l.sfgtu	r23, r2
	l.bf	.L693
	 l.nop

	l.j	.L693
	l.movhi	r17, hi(0)
.L1388:
	l.lwz	r25, 64(r1)
	l.sfgtu	r23, r25
	l.bf	.L1399
	l.add	r28, r17, r21
	l.j	.L695
	l.movhi	r21, hi(0)
.L1389:
	l.bf	.L697
	 l.nop

	l.j	.L697
	l.movhi	r17, hi(0)
.L1390:
	l.bf	.L699
	 l.nop

	l.j	.L699
	l.movhi	r19, hi(0)
.L1391:
	l.lwz	r23, 92(r1)
	l.sfgtu	r23, r15
	l.bf	.L701
	 l.nop

	l.j	.L701
	l.movhi	r17, hi(0)
.L1392:
	l.bf	.L703
	 l.nop

	l.j	.L703
	l.movhi	r19, hi(0)
.L1393:
	l.bf	.L705
	 l.nop

	l.j	.L705
	l.movhi	r17, hi(0)
.L1394:
	l.sfgtu	r23, r25
	l.bf	.L707
	 l.nop

	l.j	.L707
	l.movhi	r19, hi(0)
.L1379:
	l.lwz	r23, 156(r1)
	l.sfgtu	r16, r23
	l.bf	.L1400
	l.add	r20, r17, r19
	l.j	.L677
	l.movhi	r19, hi(0)
.L1380:
	l.lwz	r21, 404(r1)
	l.lwz	r25, 384(r1)
	l.sfgtu	r21, r25
	l.bf	.L679
	 l.nop

	l.j	.L679
	l.movhi	r19, hi(0)
.L1381:
	l.lwz	r23, 408(r1)
	l.lwz	r25, 388(r1)
	l.sfgtu	r23, r25
	l.bf	.L681
	 l.nop

	l.j	.L681
	l.movhi	r17, hi(0)
.L1382:
	l.lwz	r21, 412(r1)
	l.lwz	r25, 392(r1)
	l.sfgtu	r21, r25
	l.bf	.L683
	 l.nop

	l.j	.L683
	l.movhi	r19, hi(0)
.L1383:
	l.lwz	r23, 416(r1)
	l.lwz	r25, 396(r1)
	l.sfgtu	r23, r25
	l.bf	.L685
	 l.nop

	l.j	.L685
	l.movhi	r17, hi(0)
.L1384:
	l.lwz	r21, 420(r1)
	l.sfgtu	r21, r7
	l.bf	.L687
	 l.nop

	l.j	.L687
	l.movhi	r19, hi(0)
.L1385:
	l.lwz	r23, 424(r1)
	l.sfgtu	r23, r8
	l.bf	.L689
	 l.nop

	l.j	.L689
	l.movhi	r17, hi(0)
.L1386:
	l.lwz	r21, 428(r1)
	l.lwz	r25, 400(r1)
	l.sfgtu	r21, r25
	l.bf	.L691
	 l.nop

	l.j	.L691
	l.movhi	r19, hi(0)
.L1339:
	l.lwz	r23, 412(r1)
	l.lwz	r25, 396(r1)
	l.sfgtu	r23, r25
	l.bf	.L597
	 l.nop

	l.j	.L597
	l.movhi	r19, hi(0)
.L1340:
	l.lwz	r21, 416(r1)
	l.lwz	r25, 400(r1)
	l.sfgtu	r21, r25
	l.bf	.L599
	 l.nop

	l.j	.L599
	l.movhi	r17, hi(0)
.L1341:
	l.lwz	r23, 420(r1)
	l.sfgtu	r23, r7
	l.bf	.L601
	 l.nop

	l.j	.L601
	l.movhi	r19, hi(0)
.L1342:
	l.lwz	r21, 424(r1)
	l.sfgtu	r21, r8
	l.bf	.L603
	 l.nop

	l.j	.L603
	l.movhi	r17, hi(0)
.L1343:
	l.lwz	r23, 428(r1)
	l.sfgtu	r23, r15
	l.bf	.L605
	 l.nop

	l.j	.L605
	l.movhi	r19, hi(0)
.L1344:
	l.lwz	r21, 432(r1)
	l.sfgtu	r21, r2
	l.bf	.L607
	 l.nop

	l.j	.L607
	l.movhi	r17, hi(0)
.L1345:
	l.lwz	r23, 208(r1)
	l.sfgtu	r23, r25
	l.bf	.L1401
	l.add	r20, r17, r19
	l.j	.L609
	l.movhi	r19, hi(0)
.L1346:
	l.lwz	r25, 388(r1)
	l.sfgtu	r23, r25
	l.bf	.L611
	 l.nop

	l.j	.L611
	l.movhi	r21, hi(0)
.L1331:
	l.lwz	r23, 308(r1)
	l.sfgtu	r23, r13
	l.bf	.L581
	 l.nop

	l.j	.L581
	l.movhi	r19, hi(0)
.L1332:
	l.lwz	r21, 312(r1)
	l.sfgtu	r21, r2
	l.bf	.L583
	 l.nop

	l.j	.L583
	l.movhi	r17, hi(0)
.L1333:
	l.sfgtu	r23, r7
	l.bf	.L585
	 l.nop

	l.j	.L585
	l.movhi	r19, hi(0)
.L1334:
	l.bf	.L587
	 l.nop

	l.j	.L587
	l.movhi	r19, hi(0)
.L1335:
	l.lwz	r21, 244(r1)
	l.sfgtu	r21, r14
	l.bf	.L589
	 l.nop

	l.j	.L589
	l.movhi	r17, hi(0)
.L1336:
	l.lwz	r23, 160(r1)
	l.sfgtu	r23, r25
	l.bf	.L1402
	l.add	r20, r17, r19
	l.j	.L591
	l.movhi	r19, hi(0)
.L1337:
	l.lwz	r25, 388(r1)
	l.sfgtu	r23, r25
	l.bf	.L593
	 l.nop

	l.j	.L593
	l.movhi	r21, hi(0)
.L1338:
	l.lwz	r25, 392(r1)
	l.sfgtu	r23, r25
	l.bf	.L595
	 l.nop

	l.j	.L595
	l.movhi	r17, hi(0)
.L1355:
	l.lwz	r25, 388(r1)
	l.sfgtu	r23, r25
	l.bf	.L629
	 l.nop

	l.j	.L629
	l.movhi	r21, hi(0)
.L1356:
	l.lwz	r25, 392(r1)
	l.sfgtu	r23, r25
	l.bf	.L631
	 l.nop

	l.j	.L631
	l.movhi	r17, hi(0)
.L1357:
	l.lwz	r23, 412(r1)
	l.lwz	r25, 396(r1)
	l.sfgtu	r23, r25
	l.bf	.L633
	 l.nop

	l.j	.L633
	l.movhi	r19, hi(0)
.L1358:
	l.lwz	r21, 416(r1)
	l.lwz	r25, 400(r1)
	l.sfgtu	r21, r25
	l.bf	.L635
	 l.nop

	l.j	.L635
	l.movhi	r17, hi(0)
.L1359:
	l.lwz	r23, 420(r1)
	l.sfgtu	r23, r7
	l.bf	.L637
	 l.nop

	l.j	.L637
	l.movhi	r19, hi(0)
.L1360:
	l.lwz	r21, 424(r1)
	l.sfgtu	r21, r8
	l.bf	.L639
	 l.nop

	l.j	.L639
	l.movhi	r17, hi(0)
.L1361:
	l.lwz	r23, 428(r1)
	l.sfgtu	r23, r15
	l.bf	.L641
	 l.nop

	l.j	.L641
	l.movhi	r19, hi(0)
.L1362:
	l.lwz	r21, 432(r1)
	l.sfgtu	r21, r2
	l.bf	.L643
	 l.nop

	l.j	.L643
	l.movhi	r17, hi(0)
.L1347:
	l.lwz	r25, 392(r1)
	l.sfgtu	r23, r25
	l.bf	.L613
	 l.nop

	l.j	.L613
	l.movhi	r17, hi(0)
.L1348:
	l.lwz	r23, 412(r1)
	l.lwz	r25, 396(r1)
	l.sfgtu	r23, r25
	l.bf	.L615
	 l.nop

	l.j	.L615
	l.movhi	r19, hi(0)
.L1349:
	l.lwz	r21, 416(r1)
	l.lwz	r25, 400(r1)
	l.sfgtu	r21, r25
	l.bf	.L617
	 l.nop

	l.j	.L617
	l.movhi	r17, hi(0)
.L1350:
	l.lwz	r23, 420(r1)
	l.sfgtu	r23, r7
	l.bf	.L619
	 l.nop

	l.j	.L619
	l.movhi	r19, hi(0)
.L1351:
	l.lwz	r21, 424(r1)
	l.sfgtu	r21, r8
	l.bf	.L621
	 l.nop

	l.j	.L621
	l.movhi	r17, hi(0)
.L1352:
	l.lwz	r23, 428(r1)
	l.sfgtu	r23, r15
	l.bf	.L623
	 l.nop

	l.j	.L623
	l.movhi	r19, hi(0)
.L1353:
	l.lwz	r21, 432(r1)
	l.sfgtu	r21, r2
	l.bf	.L625
	 l.nop

	l.j	.L625
	l.movhi	r17, hi(0)
.L1354:
	l.lwz	r23, 208(r1)
	l.sfgtu	r23, r25
	l.bf	.L1403
	l.add	r20, r17, r19
	l.j	.L627
	l.movhi	r19, hi(0)
.L1323:
	l.lwz	r21, 384(r1)
	l.sfgtu	r21, r13
	l.bf	.L565
	 l.nop

	l.j	.L565
	l.movhi	r17, hi(0)
.L1324:
	l.lwz	r23, 388(r1)
	l.sfgtu	r23, r7
	l.bf	.L567
	 l.nop

	l.j	.L567
	l.movhi	r19, hi(0)
.L1325:
	l.lwz	r21, 392(r1)
	l.sfgtu	r21, r8
	l.bf	.L569
	 l.nop

	l.j	.L569
	l.movhi	r17, hi(0)
.L1326:
	l.lwz	r23, 396(r1)
	l.sfgtu	r23, r15
	l.bf	.L571
	 l.nop

	l.j	.L571
	l.movhi	r19, hi(0)
.L1327:
	l.lwz	r21, 400(r1)
	l.sfgtu	r21, r2
	l.bf	.L573
	 l.nop

	l.j	.L573
	l.movhi	r17, hi(0)
.L1328:
	l.lwz	r23, 208(r1)
	l.sfgtu	r23, r25
	l.bf	.L1404
	l.add	r20, r17, r19
	l.j	.L575
	l.movhi	r19, hi(0)
.L1329:
	l.lwz	r23, 300(r1)
	l.sfgtu	r23, r8
	l.bf	.L577
	 l.nop

	l.j	.L577
	l.movhi	r19, hi(0)
.L1330:
	l.lwz	r21, 304(r1)
	l.sfgtu	r21, r15
	l.bf	.L579
	 l.nop

	l.j	.L579
	l.movhi	r17, hi(0)
.L1321:
	l.lwz	r25, 368(r1)
	l.sfgtu	r17, r25
	l.bf	.L1405
	l.add	r17, r19, r21
	l.j	.L561
	l.movhi	r21, hi(0)
.L1322:
	l.lwz	r23, 380(r1)
	l.lwz	r25, 372(r1)
	l.sfgtu	r23, r25
	l.bf	.L563
	 l.nop

	l.j	.L563
	l.movhi	r19, hi(0)
	.size	p521_fe_mul_inner, .-p521_fe_mul_inner
	.align 4
	.type	p521_gej_impl_add_ge, @function
p521_gej_impl_add_ge:
	l.addi	r1, r1, -1096
	l.sw	1060(r1), r18
	l.addi	r18, r4, 144
	l.sw	1056(r1), r16
	l.sw	1068(r1), r22
	l.or	r16, r4, r4
	l.sw	12(r1), r4
	l.or	r22, r3, r3
	l.or	r4, r18, r18
	l.addi	r3, r1, 44
	l.sw	1092(r1), r9
	l.sw	1052(r1), r14
	l.sw	1064(r1), r20
	l.sw	1084(r1), r30
	l.or	r20, r5, r5
	l.sw	1088(r1), r2
	l.sw	16(r1), r5
	l.addi	r30, r1, 188
	l.sw	1072(r1), r24
	l.sw	1076(r1), r26
	l.sw	1080(r1), r28
	l.jal	p521_fe_sqr_inner
	l.sw	8(r1), r18
	l.ori	r5, r0, 72
	l.or	r4, r16, r16
	l.jal	memcpy
	l.or	r3, r30, r30
	l.or	r4, r20, r20
	l.addi	r5, r1, 44
	l.jal	p521_fe_mul_inner
	l.addi	r3, r1, 260
	l.ori	r5, r0, 72
	l.add	r4, r16, r5
	l.jal	memcpy
	l.addi	r3, r1, 332
	l.addi	r17, r20, 72
	l.or	r4, r17, r17
	l.addi	r5, r1, 44
	l.addi	r3, r1, 404
	l.jal	p521_fe_mul_inner
	l.sw	4(r1), r17
	l.addi	r4, r1, 404
	l.or	r3, r4, r4
	l.jal	p521_fe_mul_inner
	l.or	r5, r18, r18
	l.ori	r5, r0, 72
	l.or	r4, r30, r30
	l.jal	memcpy
	l.addi	r3, r1, 476
	l.addi	r2, r1, 476
	l.addi	r14, r1, 260
	l.addi	r20, r1, 548
	l.or	r23, r14, r14
	l.or	r17, r2, r2
.L1407:
	l.lwz	r25, 4(r17)
	l.lwz	r19, 4(r23)
	l.add	r19, r25, r19
	l.sfltu	r19, r25
	l.lwz	r27, 0(r17)
	l.ori	r25, r0, 1
	l.bf	.L1480
	l.lwz	r29, 0(r23)
	l.movhi	r25, hi(0)
.L1480:
	l.add	r27, r27, r29
	l.add	r25, r25, r27
	l.sw	0(r17), r25
	l.sw	4(r17), r19
	l.addi	r17, r17, 8
	l.sfne	r20, r17
	l.bf	.L1407
	l.addi	r23, r23, 8
	l.ori	r5, r0, 72
	l.addi	r4, r1, 332
	l.jal	memcpy
	l.addi	r3, r1, 620
	l.addi	r24, r1, 620
	l.addi	r25, r1, 404
	l.addi	r26, r1, 692
	l.or	r17, r24, r24
.L1408:
	l.lwz	r27, 4(r17)
	l.lwz	r19, 4(r25)
	l.add	r19, r27, r19
	l.sfltu	r19, r27
	l.lwz	r29, 0(r17)
	l.ori	r27, r0, 1
	l.bf	.L1479
	l.lwz	r31, 0(r25)
	l.movhi	r27, hi(0)
.L1479:
	l.add	r29, r29, r31
	l.add	r27, r27, r29
	l.sw	0(r17), r27
	l.sw	4(r17), r19
	l.addi	r17, r17, 8
	l.sfne	r26, r17
	l.bf	.L1408
	l.addi	r25, r25, 8
	l.addi	r4, r1, 476
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 836
	l.addi	r18, r1, 908
	l.movhi	r15, hi(268369920)
	l.or	r16, r18, r18
	l.addi	r13, r1, 324
	l.or	r27, r18, r18
	l.ori	r15, r15, 65535
	l.xori	r29, r0, -4
.L1409:
	l.lwz	r19, 4(r14)
	l.sub	r19, r29, r19
	l.sfgtu	r19, r29
	l.ori	r31, r0, 1
	l.bf	.L1478
	l.lwz	r17, 0(r14)
	l.movhi	r31, hi(0)
.L1478:
	l.sub	r17, r15, r17
	l.sub	r17, r17, r31
	l.addi	r14, r14, 8
	l.sw	0(r27), r17
	l.sw	4(r27), r19
	l.sfne	r14, r13
	l.bf	.L1409
	l.addi	r27, r27, 8
	l.lwz	r19, 328(r1)
	l.sub	r19, r29, r19
	l.sfgtu	r19, r29
	l.bf	.L1477
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1477:
	l.movhi	r17, hi(134152192)
	l.ori	r17, r17, 65535
	l.lwz	r29, 324(r1)
	l.sub	r17, r17, r29
	l.sub	r17, r17, r27
	l.or	r5, r18, r18
	l.or	r4, r30, r30
	l.or	r3, r20, r20
	l.sw	972(r1), r17
	l.sw	976(r1), r19
	l.jal	p521_fe_mul_inner
	l.addi	r28, r1, 836
	l.or	r29, r20, r20
	l.or	r17, r28, r28
.L1410:
	l.lwz	r31, 4(r17)
	l.lwz	r19, 4(r29)
	l.add	r19, r31, r19
	l.sfltu	r19, r31
	l.lwz	r13, 0(r17)
	l.ori	r31, r0, 1
	l.bf	.L1476
	l.lwz	r15, 0(r29)
	l.movhi	r31, hi(0)
.L1476:
	l.add	r13, r13, r15
	l.add	r31, r31, r13
	l.sw	0(r17), r31
	l.sw	4(r17), r19
	l.addi	r17, r17, 8
	l.sfne	r18, r17
	l.bf	.L1410
	l.addi	r29, r29, 8
	l.addi	r4, r1, 44
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 116
	l.addi	r31, r1, 116
	l.or	r19, r31, r31
.L1411:
	l.lwz	r17, 4(r19)
	l.add	r13, r17, r17
	l.sfltu	r13, r17
	l.ori	r29, r0, 1
	l.bf	.L1474
	l.lwz	r15, 0(r19)
	l.movhi	r29, hi(0)
.L1474:
	l.add	r17, r13, r17
	l.add	r12, r15, r15
	l.sfltu	r17, r13
	l.add	r29, r29, r12
	l.bf	.L1475
	l.ori	r13, r0, 1
	l.movhi	r13, hi(0)
.L1475:
	l.add	r29, r29, r15
	l.add	r29, r13, r29
	l.sw	0(r19), r29
	l.sw	4(r19), r17
	l.addi	r19, r19, 8
	l.sfne	r19, r30
	l.bf	.L1411
	l.addi	r17, r1, 836
	l.movhi	r12, hi(536805376)
	l.addi	r11, r1, 900
	l.or	r19, r17, r17
	l.ori	r12, r12, 65535
.L1412:
	l.lwz	r17, 4(r19)
	l.addi	r13, r17, -8
	l.sfltu	r13, r17
	l.lwz	r15, 0(r19)
	l.bf	.L1472
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1472:
	l.lwz	r29, 4(r31)
	l.sub	r29, r13, r29
	l.add	r15, r15, r12
	l.sfgtu	r29, r13
	l.add	r17, r17, r15
	l.ori	r13, r0, 1
	l.bf	.L1473
	l.lwz	r15, 0(r31)
	l.movhi	r13, hi(0)
.L1473:
	l.sub	r17, r17, r15
	l.sub	r17, r17, r13
	l.sw	0(r19), r17
	l.sw	4(r19), r29
	l.addi	r19, r19, 8
	l.sfne	r19, r11
	l.bf	.L1412
	l.addi	r31, r31, 8
	l.lwz	r17, 904(r1)
	l.addi	r29, r17, -8
	l.sfltu	r29, r17
	l.bf	.L1470
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1470:
	l.movhi	r19, hi(268369920)
	l.ori	r19, r19, 65535
	l.lwz	r31, 900(r1)
	l.add	r31, r31, r19
	l.lwz	r19, 184(r1)
	l.sub	r19, r29, r19
	l.sfgtu	r19, r29
	l.add	r17, r17, r31
	l.bf	.L1471
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1471:
	l.lwz	r31, 180(r1)
	l.sub	r17, r17, r31
	l.sub	r17, r17, r29
	l.addi	r3, r1, 620
	l.sw	900(r1), r17
	l.jal	p521_fe_impl_normalizes_to_zero
	l.sw	904(r1), r19
	l.ori	r5, r0, 72
	l.addi	r4, r1, 332
	l.addi	r3, r1, 980
	l.jal	memcpy
	l.sw	0(r1), r11
	l.addi	r17, r1, 980
	l.addi	r13, r1, 1052
	l.or	r19, r17, r17
.L1413:
	l.lwz	r29, 4(r19)
	l.add	r15, r29, r29
	l.sfltu	r15, r29
	l.ori	r31, r0, 1
	l.bf	.L1469
	l.lwz	r29, 0(r19)
	l.movhi	r31, hi(0)
.L1469:
	l.add	r29, r29, r29
	l.add	r29, r31, r29
	l.sw	0(r19), r29
	l.sw	4(r19), r15
	l.addi	r19, r19, 8
	l.sfne	r19, r13
	l.bf	.L1413
	l.addi	r31, r18, 72
	l.or	r19, r18, r18
.L1414:
	l.lwz	r15, 4(r19)
	l.lwz	r29, 4(r30)
	l.add	r29, r15, r29
	l.sfltu	r29, r15
	l.lwz	r12, 0(r19)
	l.ori	r15, r0, 1
	l.bf	.L1468
	l.lwz	r11, 0(r30)
	l.movhi	r15, hi(0)
.L1468:
	l.add	r12, r12, r11
	l.add	r15, r15, r12
	l.sw	0(r19), r15
	l.sw	4(r19), r29
	l.addi	r19, r19, 8
	l.sfne	r19, r31
	l.bf	.L1414
	l.addi	r30, r30, 8
	l.movhi	r19, hi(0)
	l.lwz	r21, 0(r1)
	l.sfeq	r21, r19
	l.bf	.L1465
	l.ori	r6, r0, 1
	l.movhi	r6, hi(0)
.L1465:
	l.sw	28(r1), r6
	l.lwz	r12, 28(r1)
	l.ori	r21, r0, 31
	l.sfne	r12, r19
	l.sra	r11, r12, r21
	l.bnf	.L1482
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
	l.sfne	r12, r19
.L1482:
	l.bf	.L1467
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1467:
	l.sub	r8, r0, r11
	l.addi	r7, r12, -1
	l.sub	r11, r11, r29
	l.sub	r12, r0, r12
	l.sub	r8, r8, r19
.L1415:
	l.lwz	r29, 0(r17)
	l.lwz	r19, 4(r17)
	l.lwz	r5, 0(r28)
	l.lwz	r15, 4(r28)
	l.and	r29, r29, r11
	l.and	r19, r19, r7
	l.and	r5, r5, r8
	l.and	r15, r15, r12
	l.or	r29, r29, r5
	l.or	r19, r19, r15
	l.sw	0(r17), r29
	l.sw	4(r17), r19
	l.addi	r17, r17, 8
	l.sfne	r17, r13
	l.bf	.L1415
	l.addi	r28, r28, 8
	l.sw	24(r1), r6
	l.movhi	r17, hi(0)
	l.ori	r19, r0, 31
	l.lwz	r15, 24(r1)
	l.sfne	r15, r17
	l.sra	r11, r15, r19
	l.bnf	.L1483
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
	l.sfne	r15, r17
.L1483:
	l.bf	.L1464
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1464:
	l.sub	r12, r0, r11
	l.addi	r8, r15, -1
	l.sub	r11, r11, r19
	l.sub	r15, r0, r15
	l.sub	r12, r12, r17
	l.addi	r27, r1, 620
.L1416:
	l.lwz	r19, 0(r16)
	l.lwz	r17, 4(r16)
	l.lwz	r13, 0(r27)
	l.lwz	r29, 4(r27)
	l.and	r19, r19, r11
	l.and	r17, r17, r8
	l.and	r13, r13, r12
	l.and	r29, r29, r15
	l.or	r19, r19, r13
	l.or	r17, r17, r29
	l.sw	0(r16), r19
	l.sw	4(r16), r17
	l.addi	r16, r16, 8
	l.sfne	r16, r31
	l.bf	.L1416
	l.addi	r27, r27, 8
	l.or	r4, r18, r18
	l.jal	p521_fe_sqr_inner
	l.or	r3, r26, r26
	l.addi	r14, r1, 764
	l.addi	r17, r1, 476
	l.movhi	r11, hi(805240832)
	l.or	r16, r14, r14
	l.addi	r28, r1, 540
	l.or	r13, r14, r14
	l.or	r19, r17, r17
	l.ori	r11, r11, 65535
	l.xori	r15, r0, -12
.L1417:
	l.lwz	r27, 4(r19)
	l.sub	r27, r15, r27
	l.sfgtu	r27, r15
	l.ori	r12, r0, 1
	l.bf	.L1462
	l.lwz	r17, 0(r19)
	l.movhi	r12, hi(0)
.L1462:
	l.sub	r17, r11, r17
	l.sub	r17, r17, r12
	l.addi	r19, r19, 8
	l.sw	0(r13), r17
	l.sw	4(r13), r27
	l.sfne	r19, r28
	l.bf	.L1417
	l.addi	r13, r13, 8
	l.lwz	r19, 544(r1)
	l.sub	r19, r15, r19
	l.sfgtu	r19, r15
	l.bf	.L1459
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L1459:
	l.movhi	r17, hi(402587648)
	l.ori	r17, r17, 65535
	l.lwz	r13, 540(r1)
	l.sub	r17, r17, r13
	l.sub	r17, r17, r27
	l.or	r5, r26, r26
	l.or	r4, r14, r14
	l.or	r3, r14, r14
	l.sw	828(r1), r17
	l.jal	p521_fe_mul_inner
	l.sw	832(r1), r19
	l.or	r4, r26, r26
	l.jal	p521_fe_sqr_inner
	l.or	r3, r26, r26
	l.lwz	r17, 0(r1)
	l.sw	20(r1), r17
	l.movhi	r17, hi(0)
	l.ori	r19, r0, 31
	l.lwz	r12, 20(r1)
	l.sfne	r12, r17
	l.sra	r11, r12, r19
	l.bnf	.L1484
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
	l.sfne	r12, r17
.L1484:
	l.bf	.L1461
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1461:
	l.sub	r8, r0, r11
	l.addi	r7, r12, -1
	l.sub	r8, r8, r17
	l.sub	r11, r11, r19
	l.sub	r12, r0, r12
	l.or	r17, r26, r26
.L1418:
	l.lwz	r27, 0(r17)
	l.lwz	r19, 4(r17)
	l.lwz	r15, 0(r24)
	l.lwz	r13, 4(r24)
	l.and	r27, r27, r11
	l.and	r19, r19, r7
	l.and	r15, r15, r8
	l.and	r13, r13, r12
	l.or	r27, r27, r15
	l.or	r19, r19, r13
	l.sw	0(r17), r27
	l.sw	4(r17), r19
	l.addi	r17, r17, 8
	l.sfne	r14, r17
	l.bf	.L1418
	l.addi	r24, r24, 8
	l.addi	r4, r1, 980
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 476
	l.addi	r30, r22, 144
	l.or	r5, r18, r18
	l.or	r3, r30, r30
	l.jal	p521_fe_mul_inner
	l.lwz	r4, 8(r1)
	l.or	r4, r14, r14
	l.addi	r17, r1, 476
.L1419:
	l.lwz	r23, 4(r17)
	l.lwz	r19, 4(r4)
	l.add	r19, r23, r19
	l.sfltu	r19, r23
	l.lwz	r25, 0(r17)
	l.ori	r23, r0, 1
	l.bf	.L1458
	l.lwz	r27, 0(r4)
	l.movhi	r23, hi(0)
.L1458:
	l.add	r25, r25, r27
	l.add	r23, r23, r25
	l.sw	0(r17), r23
	l.sw	4(r17), r19
	l.addi	r17, r17, 8
	l.sfne	r20, r17
	l.bf	.L1419
	l.addi	r4, r4, 8
	l.ori	r5, r0, 72
	l.addi	r4, r1, 476
	l.jal	memcpy
	l.or	r3, r22, r22
	l.addi	r17, r1, 476
.L1420:
	l.lwz	r19, 4(r17)
	l.add	r25, r19, r19
	l.sfltu	r25, r19
	l.ori	r23, r0, 1
	l.bf	.L1457
	l.lwz	r19, 0(r17)
	l.movhi	r23, hi(0)
.L1457:
	l.add	r19, r19, r19
	l.add	r19, r23, r19
	l.sw	0(r17), r19
	l.sw	4(r17), r25
	l.addi	r17, r17, 8
	l.sfne	r20, r17
	l.bf	.L1420
	 l.nop

	l.addi	r17, r1, 476
.L1421:
	l.lwz	r23, 4(r17)
	l.lwz	r19, 4(r16)
	l.add	r19, r23, r19
	l.sfltu	r19, r23
	l.lwz	r25, 0(r17)
	l.ori	r23, r0, 1
	l.bf	.L1456
	l.lwz	r27, 0(r16)
	l.movhi	r23, hi(0)
.L1456:
	l.add	r25, r25, r27
	l.add	r23, r23, r25
	l.sw	0(r17), r23
	l.sw	4(r17), r19
	l.addi	r17, r17, 8
	l.sfne	r20, r17
	l.bf	.L1421
	l.addi	r16, r16, 8
	l.addi	r4, r1, 476
	l.addi	r5, r1, 980
	l.jal	p521_fe_mul_inner
	l.or	r3, r4, r4
	l.addi	r17, r1, 476
.L1422:
	l.lwz	r23, 4(r17)
	l.lwz	r19, 4(r26)
	l.add	r19, r23, r19
	l.sfltu	r19, r23
	l.lwz	r25, 0(r17)
	l.ori	r23, r0, 1
	l.bf	.L1455
	l.lwz	r27, 0(r26)
	l.movhi	r23, hi(0)
.L1455:
	l.add	r25, r25, r27
	l.add	r23, r23, r25
	l.sw	0(r17), r23
	l.sw	4(r17), r19
	l.addi	r17, r17, 8
	l.sfne	r20, r17
	l.bf	.L1422
	l.addi	r26, r26, 8
	l.addi	r26, r22, 72
	l.movhi	r27, hi(939458560)
	l.or	r16, r26, r26
	l.or	r21, r26, r26
	l.ori	r27, r27, 65535
	l.xori	r23, r0, -14
.L1423:
	l.lwz	r19, 4(r2)
	l.sub	r19, r23, r19
	l.sfgtu	r19, r23
	l.ori	r25, r0, 1
	l.bf	.L1454
	l.lwz	r17, 0(r2)
	l.movhi	r25, hi(0)
.L1454:
	l.sub	r17, r27, r17
	l.sub	r17, r17, r25
	l.addi	r2, r2, 8
	l.sw	0(r21), r17
	l.sw	4(r21), r19
	l.sfne	r2, r28
	l.bf	.L1423
	l.addi	r21, r21, 8
	l.lwz	r19, 544(r1)
	l.sub	r19, r23, r19
	l.sfgtu	r19, r23
	l.bf	.L1451
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1451:
	l.movhi	r17, hi(469696512)
	l.ori	r17, r17, 65535
	l.lwz	r23, 540(r1)
	l.sub	r17, r17, r23
	l.sub	r17, r17, r21
	l.sw	136(r22), r17
	l.sw	140(r22), r19
	l.jal	p521_fe_impl_half
	l.or	r3, r26, r26
	l.lwz	r17, 12(r1)
	l.lwz	r27, 216(r17)
	l.movhi	r17, hi(0)
	l.sw	40(r1), r27
	l.ori	r19, r0, 31
	l.lwz	r29, 40(r1)
	l.sfne	r29, r17
	l.sra	r31, r29, r19
	l.bnf	.L1485
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
	l.sfne	r29, r17
.L1485:
	l.bf	.L1453
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1453:
	l.sub	r13, r0, r31
	l.addi	r15, r29, -1
	l.sub	r13, r13, r17
	l.sub	r31, r31, r19
	l.sub	r29, r0, r29
	l.or	r17, r22, r22
	l.lwz	r18, 16(r1)
.L1424:
	l.lwz	r25, 0(r18)
	l.lwz	r23, 4(r18)
	l.lwz	r21, 0(r17)
	l.lwz	r19, 4(r17)
	l.and	r21, r21, r31
	l.and	r19, r19, r15
	l.and	r25, r25, r13
	l.and	r23, r23, r29
	l.or	r21, r21, r25
	l.or	r19, r19, r23
	l.sw	0(r17), r21
	l.sw	4(r17), r19
	l.addi	r17, r17, 8
	l.sfne	r26, r17
	l.bf	.L1424
	l.addi	r18, r18, 8
	l.sw	36(r1), r27
	l.movhi	r17, hi(0)
	l.ori	r19, r0, 31
	l.lwz	r25, 36(r1)
	l.sfne	r25, r17
	l.sra	r29, r25, r19
	l.bnf	.L1486
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
	l.sfne	r25, r17
.L1486:
	l.bf	.L1450
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1450:
	l.sub	r31, r0, r29
	l.addi	r13, r25, -1
	l.sub	r29, r29, r19
	l.sub	r25, r0, r25
	l.sub	r31, r31, r17
	l.lwz	r20, 4(r1)
.L1425:
	l.lwz	r23, 0(r20)
	l.lwz	r21, 4(r20)
	l.lwz	r19, 0(r16)
	l.lwz	r17, 4(r16)
	l.and	r19, r19, r29
	l.and	r17, r17, r13
	l.and	r23, r23, r31
	l.and	r21, r21, r25
	l.or	r19, r19, r23
	l.or	r17, r17, r21
	l.sw	0(r16), r19
	l.sw	4(r16), r17
	l.addi	r16, r16, 8
	l.sfne	r30, r16
	l.bf	.L1425
	l.addi	r20, r20, 8
	l.sw	32(r1), r27
	l.movhi	r17, hi(0)
	l.ori	r19, r0, 31
	l.lwz	r29, 32(r1)
	l.sfne	r29, r17
	l.sra	r31, r29, r19
	l.bnf	.L1487
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
	l.sfne	r29, r17
.L1487:
	l.bf	.L1448
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1448:
	l.movhi	r23, ha(.LANCHOR0)
	l.sub	r13, r0, r31
	l.addi	r23, r23, lo(.LANCHOR0)
	l.addi	r12, r29, -1
	l.sub	r13, r13, r17
	l.sub	r31, r31, r19
	l.sub	r29, r0, r29
	l.or	r17, r30, r30
	l.addi	r15, r23, 72
.L1426:
	l.lwz	r27, 0(r23)
	l.lwz	r25, 4(r23)
	l.lwz	r21, 0(r17)
	l.lwz	r19, 4(r17)
	l.and	r21, r21, r31
	l.and	r19, r19, r12
	l.and	r27, r27, r13
	l.and	r25, r25, r29
	l.or	r21, r21, r27
	l.or	r19, r19, r25
	l.addi	r23, r23, 8
	l.sw	0(r17), r21
	l.sw	4(r17), r19
	l.sfne	r15, r23
	l.bf	.L1426
	l.addi	r17, r17, 8
	l.jal	p521_fe_impl_normalizes_to_zero
	l.or	r3, r30, r30
	l.sw	216(r22), r11
	l.lwz	r14, 1052(r1)
	l.lwz	r16, 1056(r1)
	l.lwz	r18, 1060(r1)
	l.lwz	r20, 1064(r1)
	l.lwz	r22, 1068(r1)
	l.lwz	r24, 1072(r1)
	l.lwz	r26, 1076(r1)
	l.lwz	r28, 1080(r1)
	l.lwz	r30, 1084(r1)
	l.lwz	r2, 1088(r1)
	l.lwz	r9, 1092(r1)
	l.jr	r9
	l.addi	r1, r1, 1096
	.size	p521_gej_impl_add_ge, .-p521_gej_impl_add_ge
	.align 4
	.type	p521_ecmult_gen, @function
p521_ecmult_gen:
	l.addi	r1, r1, -1032
	l.sw	996(r1), r18
	l.addi	r18, r1, 696
	l.or	r19, r3, r3
	l.sw	992(r1), r16
	l.sw	1000(r1), r20
	l.or	r16, r5, r5
	l.or	r3, r18, r18
	l.ori	r5, r0, 144
	l.or	r20, r4, r4
	l.movhi	r4, hi(0)
	l.sw	24(r1), r19
	l.sw	1004(r1), r22
	l.sw	1016(r1), r28
	l.or	r22, r19, r19
	l.sw	1028(r1), r9
	l.sw	988(r1), r14
	l.sw	1008(r1), r24
	l.sw	1012(r1), r26
	l.sw	1020(r1), r30
	l.jal	memset
	l.sw	1024(r1), r2
	l.ori	r5, r0, 68
	l.movhi	r4, hi(0)
	l.jal	memset
	l.addi	r3, r1, 52
	l.addi	r23, r1, 840
	l.or	r25, r22, r22
	l.or	r17, r16, r16
	l.addi	r28, r22, 72
	l.or	r29, r23, r23
	l.movhi	r19, hi(0)
.L1489:
	l.lwz	r31, 4(r25)
	l.lwz	r21, 4(r17)
	l.add	r21, r31, r21
	l.sfltu	r21, r31
	l.add	r27, r21, r19
	l.bf	.L1590
	l.ori	r13, r0, 1
	l.movhi	r13, hi(0)
.L1590:
	l.sfltu	r27, r21
	l.bf	.L1591
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1591:
	l.lwz	r31, 0(r25)
	l.lwz	r21, 0(r17)
	l.add	r21, r31, r21
	l.add	r19, r19, r13
	l.sfltu	r21, r31
	l.add	r19, r21, r19
	l.bf	.L1592
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1592:
	l.sfltu	r19, r21
	l.bf	.L1593
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1593:
	l.addi	r25, r25, 8
	l.sw	0(r29), r19
	l.sw	4(r29), r27
	l.sfne	r28, r25
	l.add	r19, r21, r31
	l.addi	r17, r17, 8
	l.bf	.L1489
	l.addi	r29, r29, 8
	l.movhi	r21, ha(.LANCHOR0)
	l.addi	r21, r21, lo(.LANCHOR0)
	l.addi	r17, r1, 840
	l.addi	r21, r21, 72
	l.or	r27, r17, r17
	l.addi	r25, r1, 912
	l.or	r29, r21, r21
	l.movhi	r17, hi(0)
.L1490:
	l.lwz	r31, 4(r27)
	l.sub	r19, r31, r17
	l.sfgtu	r19, r31
	l.ori	r17, r0, 1
	l.lwz	r31, 4(r29)
	l.bf	.L1586
	l.sub	r31, r19, r31
	l.movhi	r17, hi(0)
.L1586:
	l.sfgtu	r31, r19
	l.bf	.L1587
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1587:
	l.sub	r17, r0, r17
	l.lwz	r31, 0(r27)
	l.sub	r17, r17, r19
	l.ori	r13, r0, 31
	l.lwz	r19, 0(r29)
	l.sub	r19, r31, r19
	l.sfgtu	r19, r31
	l.sra	r17, r17, r13
	l.add	r19, r17, r19
	l.bf	.L1588
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1588:
	l.sfltu	r19, r17
	l.bf	.L1589
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1589:
	l.sub	r17, r17, r31
	l.addi	r27, r27, 8
	l.add	r17, r19, r17
	l.sfne	r27, r25
	l.srl	r17, r17, r13
	l.bf	.L1490
	l.addi	r29, r29, 8
	l.xori	r17, r17, 1
	l.sw	36(r1), r17
	l.movhi	r17, hi(0)
	l.lwz	r29, 36(r1)
	l.sfne	r29, r17
	l.sra	r15, r29, r13
	l.bf	.L1598
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
	l.sfne	r29, r17
.L1598:
	l.sub	r12, r0, r15
	l.bnf	.L1585
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1585:
	l.addi	r16, r1, 192
	l.sub	r11, r0, r29
	l.sub	r15, r15, r17
	l.sub	r12, r12, r19
	l.addi	r29, r29, -1
	l.or	r13, r16, r16
	l.movhi	r17, hi(0)
.L1491:
	l.lwz	r8, 4(r23)
	l.sub	r19, r8, r17
	l.sfgtu	r19, r8
	l.lwz	r27, 4(r21)
	l.ori	r17, r0, 1
	l.bf	.L1580
	l.sub	r27, r19, r27
	l.movhi	r17, hi(0)
.L1580:
	l.sfgtu	r27, r19
	l.bf	.L1581
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1581:
	l.sub	r17, r0, r17
	l.sub	r17, r17, r19
	l.lwz	r7, 0(r23)
	l.ori	r5, r0, 31
	l.lwz	r19, 0(r21)
	l.sub	r19, r7, r19
	l.sra	r17, r17, r5
	l.sfgtu	r19, r7
	l.add	r31, r19, r17
	l.bf	.L1582
	l.ori	r6, r0, 1
	l.movhi	r6, hi(0)
.L1582:
	l.sfltu	r31, r19
	l.bf	.L1583
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L1583:
	l.sub	r17, r17, r6
	l.and	r31, r31, r12
	l.and	r27, r27, r11
	l.and	r7, r7, r15
	l.and	r8, r8, r29
	l.add	r17, r19, r17
	l.or	r31, r31, r7
	l.or	r19, r27, r8
	l.addi	r23, r23, 8
	l.sw	0(r13), r31
	l.sw	4(r13), r19
	l.sfne	r23, r25
	l.srl	r17, r17, r5
	l.addi	r21, r21, 8
	l.bf	.L1491
	l.addi	r13, r13, 8
	l.ori	r5, r0, 72
	l.movhi	r4, hi(0)
	l.jal	memset
	l.addi	r3, r1, 840
	l.addi	r17, r1, 840
	l.movhi	r21, hi(0)
	l.addi	r19, r1, 52
	l.ori	r31, r0, 31
	l.ori	r17, r0, 6
.L1597:
	l.srl	r17, r21, r17
	l.ori	r23, r0, 3
	l.sll	r17, r17, r23
	l.addi	r17, r17, 956
	l.addi	r23, r1, 32
	l.andi	r27, r21, 63
	l.add	r17, r17, r23
	l.ori	r25, r0, 1
	l.lwz	r23, -796(r17)
	l.sub	r13, r31, r27
	l.sll	r25, r23, r25
	l.sll	r25, r25, r13
	l.lwz	r17, -792(r17)
	l.srl	r17, r17, r27
	l.addi	r29, r27, -32
	l.or	r17, r25, r17
	l.movhi	r25, hi(0)
	l.sfges	r29, r25
	l.srl	r23, r23, r29
	l.bnf	.L1533
	l.addi	r21, r21, 32
	l.or	r17, r23, r23
.L1533:
	l.sw	0(r19), r17
	l.addi	r19, r19, 4
	l.addi	r17, r1, 120
	l.sfne	r17, r19
	l.bf	.L1597
	l.ori	r17, r0, 6
	l.ori	r5, r0, 72
	l.movhi	r4, hi(0)
	l.jal	memset
	l.or	r3, r16, r16
	l.ori	r17, r0, 7
	l.sw	4(r1), r17
	l.movhi	r17, ha(p521_ecmult_gen_prec_table)
	l.addi	r17, r17, lo(p521_ecmult_gen_prec_table)
	l.sw	12(r1), r17
	l.movhi	r17, hi(268369920)
	l.ori	r14, r17, 65535
	l.movhi	r17, hi(134152192)
	l.ori	r26, r0, 1
	l.ori	r17, r17, 65535
	l.sw	28(r1), r28
	l.addi	r16, r1, 768
	l.addi	r2, r1, 184
	l.addi	r30, r1, 984
	l.sw	0(r1), r17
	l.or	r24, r26, r26
	l.or	r28, r20, r20
.L1513:
	l.movhi	r26, hi(0)
	l.lwz	r20, 4(r1)
.L1493:
	l.or	r25, r20, r20
	l.movhi	r21, hi(0)
	l.movhi	r19, hi(0)
	l.ori	r13, r0, 1
	l.ori	r31, r0, 6
.L1494:
	l.ori	r17, r0, 5
	l.srl	r17, r25, r17
	l.ori	r27, r0, 2
	l.andi	r23, r25, 31
	l.sll	r17, r17, r27
	l.sub	r29, r0, r23
	l.addi	r17, r17, 956
	l.addi	r15, r1, 32
	l.add	r17, r17, r15
	l.andi	r29, r29, 31
	l.sll	r27, r13, r21
	l.lwz	r17, -936(r17)
	l.srl	r23, r17, r23
	l.sll	r17, r17, r29
	l.or	r17, r17, r23
	l.xori	r27, r27, -1
	l.sll	r17, r17, r21
	l.sw	32(r1), r27
	l.addi	r21, r21, 1
	l.lwz	r23, 32(r1)
	l.sfne	r21, r31
	l.and	r19, r23, r19
	l.xor	r19, r17, r19
	l.bf	.L1494
	l.addi	r25, r25, 8
	l.ori	r17, r0, 5
	l.srl	r22, r19, r17
	l.andi	r22, r22, 1
	l.sub	r27, r0, r22
	l.xor	r27, r27, r19
	l.lwz	r17, 12(r1)
	l.addi	r20, r20, 48
	l.andi	r27, r27, 31
	l.add	r25, r17, r26
	l.movhi	r21, hi(0)
	l.addi	r23, r18, 144
	l.ori	r29, r0, 32
.L1497:
	l.sfeq	r21, r27
	l.bf	.L1577
	l.ori	r31, r0, 1
	l.movhi	r31, hi(0)
.L1577:
	l.sw	44(r1), r31
	l.movhi	r17, hi(0)
	l.ori	r19, r0, 31
	l.lwz	r12, 44(r1)
	l.sfne	r12, r17
	l.sra	r11, r12, r19
	l.bnf	.L1599
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
	l.sfne	r12, r17
.L1599:
	l.bf	.L1579
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1579:
	l.sub	r8, r0, r11
	l.addi	r7, r12, -1
	l.sub	r8, r8, r17
	l.sub	r11, r11, r19
	l.sub	r12, r0, r12
	l.or	r13, r25, r25
	l.or	r17, r18, r18
.L1495:
	l.lwz	r15, 0(r17)
	l.lwz	r19, 4(r17)
	l.lwz	r5, 0(r13)
	l.lwz	r6, 4(r13)
	l.and	r15, r15, r11
	l.and	r19, r19, r7
	l.and	r5, r5, r8
	l.and	r6, r6, r12
	l.or	r15, r15, r5
	l.or	r19, r19, r6
	l.sw	0(r17), r15
	l.sw	4(r17), r19
	l.addi	r17, r17, 8
	l.sfne	r16, r17
	l.bf	.L1495
	l.addi	r13, r13, 8
	l.sw	40(r1), r31
	l.movhi	r17, hi(0)
	l.ori	r19, r0, 31
	l.lwz	r12, 40(r1)
	l.sfne	r12, r17
	l.sra	r11, r12, r19
	l.bnf	.L1600
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
	l.sfne	r12, r17
.L1600:
	l.bf	.L1576
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1576:
	l.sub	r8, r0, r11
	l.addi	r7, r12, -1
	l.sub	r8, r8, r17
	l.sub	r11, r11, r19
	l.sub	r12, r0, r12
	l.or	r17, r16, r16
	l.addi	r13, r25, 72
.L1496:
	l.lwz	r31, 0(r17)
	l.lwz	r19, 4(r17)
	l.lwz	r6, 0(r13)
	l.lwz	r15, 4(r13)
	l.and	r31, r31, r11
	l.and	r19, r19, r7
	l.and	r6, r6, r8
	l.and	r15, r15, r12
	l.or	r31, r31, r6
	l.or	r19, r19, r15
	l.sw	0(r17), r31
	l.sw	4(r17), r19
	l.addi	r17, r17, 8
	l.sfne	r23, r17
	l.bf	.L1496
	l.addi	r13, r13, 8
	l.addi	r21, r21, 1
	l.sfne	r21, r29
	l.bf	.L1497
	l.addi	r25, r25, 144
	l.or	r4, r18, r18
	l.jal	p521_fe_unpack_words
	l.addi	r3, r1, 840
	l.or	r4, r16, r16
	l.jal	p521_fe_unpack_words
	l.addi	r3, r1, 912
	l.addi	r17, r1, 912
	l.addi	r27, r1, 120
	l.sw	984(r1), r0
	l.or	r21, r27, r27
	l.or	r25, r17, r17
	l.xori	r29, r0, -4
.L1498:
	l.lwz	r23, 4(r25)
	l.sub	r23, r29, r23
	l.sfgtu	r23, r29
	l.ori	r31, r0, 1
	l.bf	.L1574
	l.lwz	r19, 0(r25)
	l.movhi	r31, hi(0)
.L1574:
	l.sub	r19, r14, r19
	l.sub	r19, r19, r31
	l.sw	0(r21), r19
	l.sw	4(r21), r23
	l.addi	r21, r21, 8
	l.sfne	r2, r21
	l.bf	.L1498
	l.addi	r25, r25, 8
	l.sw	48(r1), r22
	l.lwz	r21, 980(r1)
	l.sub	r21, r29, r21
	l.sfgtu	r21, r29
	l.lwz	r29, 48(r1)
	l.bf	.L1571
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1571:
	l.movhi	r19, hi(0)
	l.ori	r25, r0, 31
	l.sfne	r29, r19
	l.sra	r31, r29, r25
	l.bnf	.L1601
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
	l.sfne	r29, r19
.L1601:
	l.lwz	r13, 0(r1)
	l.lwz	r19, 976(r1)
	l.sub	r19, r13, r19
	l.sub	r19, r19, r23
	l.bf	.L1573
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1573:
	l.sub	r13, r0, r31
	l.addi	r15, r29, -1
	l.sw	184(r1), r19
	l.sw	188(r1), r21
	l.sub	r31, r31, r25
	l.sub	r29, r0, r29
	l.sub	r13, r13, r23
.L1499:
	l.lwz	r21, 0(r17)
	l.lwz	r19, 4(r17)
	l.lwz	r25, 0(r27)
	l.lwz	r23, 4(r27)
	l.and	r21, r21, r31
	l.and	r19, r19, r15
	l.and	r25, r25, r13
	l.and	r23, r23, r29
	l.or	r21, r21, r25
	l.or	r19, r19, r23
	l.sw	0(r17), r21
	l.sw	4(r17), r19
	l.addi	r17, r17, 8
	l.sfne	r30, r17
	l.bf	.L1499
	l.addi	r27, r27, 8
	l.movhi	r17, hi(0)
	l.sfeq	r24, r17
	l.bnf	.L1595
	l.addi	r4, r1, 840
	l.addi	r5, r1, 840
	l.or	r4, r28, r28
	l.jal	p521_gej_impl_add_ge
	l.or	r3, r28, r28
	l.addi	r26, r26, 4608
.L1596:
	l.ori	r17, r0, 50688
	l.sfeq	r26, r17
	l.bnf	.L1493
	l.movhi	r24, hi(0)
	l.lwz	r17, 4(r1)
	l.xori	r19, r0, -1
	l.addi	r17, r17, -1
	l.sfeq	r17, r19
	l.bf	.L1503
	l.sw	4(r1), r17
	l.addi	r17, r28, 144
	l.or	r4, r17, r17
	l.addi	r3, r1, 264
	l.jal	p521_fe_sqr_inner
	l.sw	8(r1), r17
	l.addi	r17, r28, 72
	l.or	r4, r17, r17
	l.addi	r3, r1, 336
	l.jal	p521_fe_sqr_inner
	l.sw	16(r1), r17
	l.addi	r5, r1, 336
	l.or	r4, r28, r28
	l.jal	p521_fe_mul_inner
	l.addi	r3, r1, 408
	l.addi	r20, r1, 264
	l.addi	r26, r1, 552
	l.or	r22, r28, r28
	l.addi	r11, r1, 328
	l.or	r31, r26, r26
	l.or	r21, r20, r20
	l.or	r29, r28, r28
	l.xori	r12, r0, -4
.L1504:
	l.lwz	r17, 4(r29)
	l.addi	r23, r17, -4
	l.sfltu	r23, r17
	l.bf	.L1569
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1569:
	l.lwz	r19, 4(r21)
	l.sub	r19, r23, r19
	l.sfgtu	r19, r23
	l.lwz	r25, 0(r29)
	l.add	r25, r25, r14
	l.add	r17, r17, r25
	l.ori	r23, r0, 1
	l.bf	.L1570
	l.lwz	r25, 0(r21)
	l.movhi	r23, hi(0)
.L1570:
	l.sub	r17, r17, r25
	l.sub	r17, r17, r23
	l.addi	r21, r21, 8
	l.sw	0(r31), r17
	l.sw	4(r31), r19
	l.sfne	r11, r21
	l.addi	r29, r29, 8
	l.bf	.L1504
	l.addi	r31, r31, 8
	l.lwz	r21, 332(r1)
	l.sub	r21, r12, r21
	l.sfgtu	r21, r12
	l.bf	.L1567
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1567:
	l.lwz	r25, 68(r28)
	l.add	r25, r21, r25
	l.sfltu	r25, r21
	l.lwz	r19, 328(r1)
	l.lwz	r17, 0(r1)
	l.sub	r19, r17, r19
	l.sub	r19, r19, r29
	l.bf	.L1568
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1568:
	l.lwz	r29, 64(r28)
	l.add	r19, r19, r29
	l.add	r19, r21, r19
	l.ori	r5, r0, 72
	l.or	r4, r28, r28
	l.addi	r3, r1, 624
	l.sw	620(r1), r25
	l.sw	616(r1), r19
	l.jal	memcpy
	l.addi	r24, r1, 624
	l.addi	r25, r1, 264
	l.or	r21, r24, r24
.L1505:
	l.lwz	r19, 4(r21)
	l.lwz	r17, 4(r25)
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.lwz	r23, 0(r21)
	l.ori	r19, r0, 1
	l.bf	.L1566
	l.lwz	r27, 0(r25)
	l.movhi	r19, hi(0)
.L1566:
	l.add	r23, r23, r27
	l.add	r19, r19, r23
	l.sw	0(r21), r19
	l.sw	4(r21), r17
	l.addi	r21, r21, 8
	l.sfne	r18, r21
	l.bf	.L1505
	l.addi	r25, r25, 8
	l.addi	r5, r1, 624
	l.addi	r4, r1, 552
	l.jal	p521_fe_mul_inner
	l.addi	r3, r1, 480
	l.addi	r25, r1, 480
.L1506:
	l.lwz	r17, 4(r25)
	l.add	r21, r17, r17
	l.sfltu	r21, r17
	l.ori	r19, r0, 1
	l.bf	.L1564
	l.lwz	r23, 0(r25)
	l.movhi	r19, hi(0)
.L1564:
	l.add	r17, r21, r17
	l.add	r27, r23, r23
	l.sfltu	r17, r21
	l.add	r19, r19, r27
	l.bf	.L1565
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1565:
	l.add	r19, r19, r23
	l.add	r19, r21, r19
	l.sw	4(r25), r17
	l.sw	0(r25), r19
	l.addi	r17, r1, 552
	l.addi	r25, r25, 8
	l.sfne	r17, r25
	l.bf	.L1506
	 l.nop

	l.jal	p521_fe_impl_half
	l.addi	r3, r1, 480
	l.ori	r5, r0, 72
	l.addi	r3, r1, 552
	l.jal	memcpy
	l.lwz	r4, 16(r1)
	l.lwz	r31, 8(r1)
	l.addi	r11, r1, 624
	l.or	r25, r31, r31
	l.addi	r21, r1, 552
.L1507:
	l.lwz	r19, 4(r21)
	l.lwz	r17, 4(r31)
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.lwz	r23, 0(r21)
	l.ori	r19, r0, 1
	l.bf	.L1563
	l.lwz	r27, 0(r31)
	l.movhi	r19, hi(0)
.L1563:
	l.add	r23, r23, r27
	l.add	r19, r19, r23
	l.sw	0(r21), r19
	l.sw	4(r21), r17
	l.addi	r21, r21, 8
	l.sfne	r11, r21
	l.bf	.L1507
	l.addi	r31, r31, 8
	l.addi	r4, r1, 552
	l.sw	20(r1), r25
	l.jal	p521_fe_sqr_inner
	l.lwz	r3, 8(r1)
	l.ori	r5, r0, 72
	l.addi	r4, r1, 336
	l.jal	memcpy
	l.addi	r3, r1, 624
	l.addi	r21, r1, 624
	l.lwz	r25, 20(r1)
.L1508:
	l.lwz	r19, 4(r21)
	l.lwz	r17, 4(r20)
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.lwz	r23, 0(r21)
	l.ori	r19, r0, 1
	l.bf	.L1562
	l.lwz	r27, 0(r20)
	l.movhi	r19, hi(0)
.L1562:
	l.add	r23, r23, r27
	l.add	r19, r19, r23
	l.sw	0(r21), r19
	l.sw	4(r21), r17
	l.addi	r21, r21, 8
	l.sfne	r18, r21
	l.bf	.L1508
	l.addi	r20, r20, 8
	l.addi	r17, r1, 624
	l.addi	r27, r1, 688
	l.movhi	r11, hi(402587648)
	l.sw	20(r1), r27
	l.or	r29, r17, r17
	l.ori	r11, r11, 65535
	l.xori	r12, r0, -6
.L1509:
	l.lwz	r17, 4(r25)
	l.addi	r21, r17, -6
	l.sfltu	r21, r17
	l.lwz	r23, 0(r25)
	l.bf	.L1560
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1560:
	l.lwz	r19, 4(r29)
	l.sub	r19, r21, r19
	l.add	r23, r23, r11
	l.sfgtu	r19, r21
	l.add	r17, r17, r23
	l.ori	r21, r0, 1
	l.bf	.L1561
	l.lwz	r23, 0(r29)
	l.movhi	r21, hi(0)
.L1561:
	l.sub	r17, r17, r23
	l.sub	r17, r17, r21
	l.addi	r29, r29, 8
	l.sw	0(r25), r17
	l.sw	4(r25), r19
	l.sfne	r27, r29
	l.bf	.L1509
	l.addi	r25, r25, 8
	l.lwz	r21, 692(r1)
	l.sub	r21, r12, r21
	l.sfgtu	r21, r12
	l.ori	r31, r0, 1
	l.bf	.L1549
	l.lwz	r29, 212(r28)
	l.movhi	r31, hi(0)
.L1549:
	l.movhi	r25, hi(201261056)
	l.add	r21, r29, r21
	l.ori	r25, r25, 65535
	l.sfltu	r21, r29
	l.lwz	r13, 688(r1)
	l.sub	r25, r25, r13
	l.sub	r25, r25, r31
	l.ori	r29, r0, 1
	l.bf	.L1550
	l.lwz	r31, 208(r28)
	l.movhi	r29, hi(0)
.L1550:
	l.add	r25, r31, r25
	l.add	r25, r29, r25
	l.sw	212(r28), r21
	l.sw	208(r28), r25
	l.jal	p521_fe_impl_half
	l.lwz	r3, 8(r1)
	l.ori	r17, r0, 25
	l.lwz	r23, 208(r28)
	l.srl	r21, r23, r17
	l.lwz	r8, 148(r28)
	l.add	r8, r21, r8
	l.sfltu	r8, r21
	l.bf	.L1551
	l.ori	r20, r0, 1
	l.movhi	r20, hi(0)
.L1551:
	l.lwz	r21, 144(r28)
	l.ori	r17, r0, 26
	l.add	r20, r20, r21
	l.srl	r21, r20, r17
	l.lwz	r11, 156(r28)
	l.add	r11, r21, r11
	l.sfltu	r11, r21
	l.bf	.L1552
	l.ori	r3, r0, 1
	l.movhi	r3, hi(0)
.L1552:
	l.lwz	r21, 152(r28)
	l.add	r3, r3, r21
	l.srl	r21, r3, r17
	l.lwz	r12, 164(r28)
	l.add	r12, r21, r12
	l.sfltu	r12, r21
	l.bf	.L1553
	l.ori	r4, r0, 1
	l.movhi	r4, hi(0)
.L1553:
	l.lwz	r21, 160(r28)
	l.add	r4, r4, r21
	l.srl	r21, r4, r17
	l.lwz	r15, 172(r28)
	l.add	r15, r21, r15
	l.sfltu	r15, r21
	l.bf	.L1554
	l.ori	r5, r0, 1
	l.movhi	r5, hi(0)
.L1554:
	l.lwz	r21, 168(r28)
	l.add	r5, r5, r21
	l.srl	r21, r5, r17
	l.lwz	r13, 180(r28)
	l.add	r13, r21, r13
	l.sfltu	r13, r21
	l.bf	.L1555
	l.ori	r6, r0, 1
	l.movhi	r6, hi(0)
.L1555:
	l.lwz	r21, 176(r28)
	l.add	r6, r6, r21
	l.srl	r21, r6, r17
	l.lwz	r31, 188(r28)
	l.add	r31, r21, r31
	l.sfltu	r31, r21
	l.bf	.L1556
	l.ori	r7, r0, 1
	l.movhi	r7, hi(0)
.L1556:
	l.lwz	r21, 184(r28)
	l.add	r7, r7, r21
	l.srl	r21, r7, r17
	l.lwz	r29, 196(r28)
	l.add	r29, r21, r29
	l.sfltu	r29, r21
	l.bf	.L1557
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1557:
	l.lwz	r21, 192(r28)
	l.add	r25, r25, r21
	l.srl	r21, r25, r17
	l.lwz	r9, 204(r28)
	l.add	r19, r21, r9
	l.sfltu	r19, r21
	l.bf	.L1558
	l.ori	r9, r0, 1
	l.movhi	r9, hi(0)
.L1558:
	l.lwz	r21, 200(r28)
	l.add	r27, r9, r21
	l.srl	r9, r27, r17
	l.lwz	r21, 212(r28)
	l.add	r17, r9, r21
	l.sfltu	r17, r9
	l.movhi	r21, hi(67043328)
	l.movhi	r9, hi(33488896)
	l.ori	r21, r21, 65535
	l.ori	r9, r9, 65535
	l.and	r23, r23, r9
	l.and	r20, r20, r21
	l.and	r3, r3, r21
	l.and	r4, r4, r21
	l.and	r5, r5, r21
	l.and	r6, r6, r21
	l.and	r7, r7, r21
	l.and	r25, r25, r21
	l.bf	.L1559
	l.ori	r9, r0, 1
	l.movhi	r9, hi(0)
.L1559:
	l.and	r21, r27, r21
	l.add	r9, r9, r23
	l.sw	148(r28), r8
	l.sw	152(r28), r3
	l.sw	160(r28), r4
	l.sw	172(r28), r15
	l.sw	180(r28), r13
	l.sw	192(r28), r25
	l.sw	196(r28), r29
	l.sw	144(r28), r20
	l.sw	156(r28), r11
	l.sw	164(r28), r12
	l.sw	168(r28), r5
	l.sw	176(r28), r6
	l.sw	184(r28), r7
	l.sw	188(r28), r31
	l.sw	200(r28), r21
	l.addi	r4, r1, 480
	l.sw	204(r28), r19
	l.sw	208(r28), r9
	l.sw	212(r28), r17
	l.jal	p521_fe_sqr_inner
	l.or	r3, r28, r28
	l.addi	r25, r1, 408
	l.movhi	r8, hi(402587648)
	l.addi	r15, r1, 472
	l.or	r13, r25, r25
	l.or	r29, r28, r28
	l.ori	r8, r8, 65535
.L1510:
	l.lwz	r17, 4(r29)
	l.addi	r27, r17, -6
	l.sfltu	r27, r17
	l.lwz	r21, 4(r13)
	l.ori	r17, r0, 1
	l.bf	.L1546
	l.add	r19, r21, r21
	l.movhi	r17, hi(0)
.L1546:
	l.sfltu	r19, r21
	l.ori	r23, r0, 1
	l.bf	.L1547
	l.lwz	r31, 0(r29)
	l.movhi	r23, hi(0)
.L1547:
	l.sub	r19, r27, r19
	l.add	r31, r31, r8
	l.lwz	r21, 0(r13)
	l.sfgtu	r19, r27
	l.add	r21, r21, r21
	l.add	r21, r23, r21
	l.add	r17, r17, r31
	l.bf	.L1548
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1548:
	l.sub	r17, r17, r21
	l.sub	r17, r17, r23
	l.addi	r13, r13, 8
	l.sw	0(r29), r17
	l.sw	4(r29), r19
	l.sfne	r15, r13
	l.bf	.L1510
	l.addi	r29, r29, 8
	l.lwz	r21, 68(r28)
	l.addi	r31, r21, -6
	l.sfltu	r31, r21
	l.lwz	r7, 476(r1)
	l.ori	r12, r0, 1
	l.bf	.L1543
	l.add	r13, r7, r7
	l.movhi	r12, hi(0)
.L1543:
	l.sfltu	r13, r7
	l.bf	.L1544
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L1544:
	l.movhi	r29, hi(201261056)
	l.ori	r29, r29, 65535
	l.sub	r6, r31, r13
	l.lwz	r21, 64(r28)
	l.lwz	r8, 472(r1)
	l.add	r21, r21, r29
	l.sfgtu	r6, r31
	l.add	r29, r8, r8
	l.add	r11, r11, r29
	l.add	r12, r12, r21
	l.bf	.L1545
	l.ori	r29, r0, 1
	l.movhi	r29, hi(0)
.L1545:
	l.sub	r21, r12, r11
	l.sub	r21, r21, r29
	l.sw	68(r28), r6
	l.movhi	r6, hi(671023104)
	l.sw	64(r28), r21
	l.ori	r6, r6, 65535
.L1511:
	l.lwz	r17, 4(r25)
	l.addi	r21, r17, -10
	l.sfltu	r21, r17
	l.bf	.L1541
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1541:
	l.lwz	r19, 4(r22)
	l.sub	r19, r21, r19
	l.sfgtu	r19, r21
	l.lwz	r23, 0(r25)
	l.add	r23, r23, r6
	l.add	r17, r17, r23
	l.ori	r21, r0, 1
	l.bf	.L1542
	l.lwz	r23, 0(r22)
	l.movhi	r21, hi(0)
.L1542:
	l.sub	r17, r17, r23
	l.sub	r17, r17, r21
	l.addi	r25, r25, 8
	l.sw	0(r26), r17
	l.sw	4(r26), r19
	l.sfne	r15, r25
	l.addi	r22, r22, 8
	l.bf	.L1511
	l.addi	r26, r26, 8
	l.addi	r21, r7, -10
	l.sfltu	r21, r7
	l.add	r23, r21, r13
	l.bf	.L1538
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L1538:
	l.movhi	r29, hi(335478784)
	l.ori	r29, r29, 65535
	l.add	r8, r8, r29
	l.sfltu	r23, r21
	l.add	r25, r25, r8
	l.bf	.L1539
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L1539:
	l.sub	r31, r23, r31
	l.add	r25, r25, r11
	l.sfgtu	r31, r23
	l.add	r21, r21, r25
	l.bf	.L1540
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L1540:
	l.sub	r21, r21, r12
	l.sub	r21, r21, r23
	l.addi	r5, r1, 552
	l.addi	r4, r1, 480
	l.lwz	r22, 16(r1)
	l.or	r3, r22, r22
	l.sw	620(r1), r31
	l.jal	p521_fe_mul_inner
	l.sw	616(r1), r21
	l.addi	r4, r1, 336
	l.jal	p521_fe_sqr_inner
	l.addi	r3, r1, 624
	l.xori	r31, r0, -4
	l.lwz	r25, 20(r1)
.L1512:
	l.lwz	r17, 4(r22)
	l.addi	r21, r17, -4
	l.sfltu	r21, r17
	l.lwz	r23, 0(r22)
	l.bf	.L1536
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L1536:
	l.lwz	r19, 4(r24)
	l.sub	r19, r21, r19
	l.add	r23, r23, r14
	l.sfgtu	r19, r21
	l.add	r17, r17, r23
	l.ori	r21, r0, 1
	l.bf	.L1537
	l.lwz	r23, 0(r24)
	l.movhi	r21, hi(0)
.L1537:
	l.sub	r17, r17, r23
	l.sub	r17, r17, r21
	l.addi	r24, r24, 8
	l.sw	0(r22), r17
	l.sw	4(r22), r19
	l.sfne	r25, r24
	l.bf	.L1512
	l.addi	r22, r22, 8
	l.lwz	r19, 692(r1)
	l.sub	r19, r31, r19
	l.sfgtu	r19, r31
	l.ori	r25, r0, 1
	l.bf	.L1534
	l.lwz	r23, 140(r28)
	l.movhi	r25, hi(0)
.L1534:
	l.add	r19, r23, r19
	l.sfltu	r19, r23
	l.lwz	r21, 688(r1)
	l.lwz	r17, 0(r1)
	l.sub	r21, r17, r21
	l.sub	r21, r21, r25
	l.ori	r23, r0, 1
	l.bf	.L1535
	l.lwz	r25, 136(r28)
	l.movhi	r23, hi(0)
.L1535:
	l.add	r21, r25, r21
	l.add	r21, r23, r21
	l.sw	136(r28), r21
	l.sw	140(r28), r19
	l.j	.L1513
	l.movhi	r24, hi(0)
.L1595:
	l.or	r3, r28, r28
	l.sw	216(r28), r0
	l.jal	memcpy
	l.ori	r5, r0, 72
	l.addi	r22, r28, 72
	l.ori	r5, r0, 72
	l.addi	r4, r1, 912
	l.jal	memcpy
	l.or	r3, r22, r22
	l.movhi	r19, hi(0)
	l.ori	r17, r0, 1
	l.lwz	r21, 24(r1)
	l.addi	r24, r21, 220
	l.sw	144(r28), r19
	l.sw	148(r28), r17
	l.or	r4, r24, r24
	l.addi	r3, r1, 624
	l.sw	176(r28), r0
	l.sw	180(r28), r0
	l.sw	168(r28), r0
	l.sw	172(r28), r0
	l.sw	160(r28), r0
	l.sw	164(r28), r0
	l.sw	152(r28), r0
	l.sw	156(r28), r0
	l.sw	208(r28), r0
	l.sw	212(r28), r0
	l.sw	200(r28), r0
	l.sw	204(r28), r0
	l.sw	192(r28), r0
	l.sw	196(r28), r0
	l.sw	184(r28), r0
	l.jal	p521_fe_sqr_inner
	l.sw	188(r28), r0
	l.addi	r5, r1, 624
	l.or	r4, r28, r28
	l.jal	p521_fe_mul_inner
	l.or	r3, r28, r28
	l.addi	r5, r1, 624
	l.or	r4, r22, r22
	l.jal	p521_fe_mul_inner
	l.or	r3, r22, r22
	l.or	r5, r24, r24
	l.or	r4, r22, r22
	l.jal	p521_fe_mul_inner
	l.or	r3, r22, r22
	l.addi	r4, r28, 144
	l.or	r5, r24, r24
	l.jal	p521_fe_mul_inner
	l.or	r3, r4, r4
	l.j	.L1596
	l.addi	r26, r26, 4608
.L1503:
	l.or	r20, r28, r28
	l.or	r4, r20, r20
	l.or	r3, r20, r20
	l.lwz	r28, 28(r1)
	l.jal	p521_gej_impl_add_ge
	l.or	r5, r28, r28
	l.ori	r5, r0, 68
	l.movhi	r4, hi(0)
	l.jal	memset
	l.addi	r3, r1, 52
	l.addi	r17, r1, 52
	l.ori	r5, r0, 144
	l.movhi	r4, hi(0)
	l.jal	memset
	l.or	r3, r18, r18
	l.ori	r5, r0, 148
	l.movhi	r4, hi(0)
	l.jal	memset
	l.addi	r3, r1, 840
	l.addi	r17, r1, 840
	l.ori	r5, r0, 72
	l.movhi	r4, hi(0)
	l.jal	memset
	l.addi	r3, r1, 120
	l.addi	r17, r1, 120
	l.lwz	r14, 988(r1)
	l.lwz	r16, 992(r1)
	l.lwz	r18, 996(r1)
	l.lwz	r20, 1000(r1)
	l.lwz	r22, 1004(r1)
	l.lwz	r24, 1008(r1)
	l.lwz	r26, 1012(r1)
	l.lwz	r28, 1016(r1)
	l.lwz	r30, 1020(r1)
	l.lwz	r2, 1024(r1)
	l.lwz	r9, 1028(r1)
	l.jr	r9
	l.addi	r1, r1, 1032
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
	.size	p521_fe_one, 72
p521_fe_one:
	.long	0
	.long	1
	.zero	64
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
