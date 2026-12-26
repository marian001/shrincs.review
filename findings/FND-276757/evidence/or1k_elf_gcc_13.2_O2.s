// or1k_elf_gcc_13.2_O2
// compiler: or1k-elf-gcc (GCC 13.2.0-6ubuntu1 Debian 1.0.6) 13.2.0
// cmd: or1k-elf-gcc -isystem /home/marian/.hermes/cache/scratch/w1392/shimc -isystem /home/marian/.local/share/cross-shims/or1k-elf/include -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/include -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/src -I/home/marian/.hermes/cache/scratch/w1373/repo/src -S -o - /home/marian/.hermes/cache/scratch/w1435/probe_full.c -O2
// source: rbitcoin-org/libsecp521r1 @ 5576d1da62415864b2046e0e208ad63f89d95258, unmodified p521/src/scalar_impl.h + field_impl.h
// rc=0
	.file	"probe_full.c"
	.section	.text
	.align 4
	.type	p521_sc_gte_n, @function
p521_sc_gte_n:
	l.movhi	r21, ha(.LANCHOR0)
	l.addi	r21, r21, lo(.LANCHOR0)
	l.addi	r25, r21, 72
	l.movhi	r11, hi(0)
.L2:
	l.lwz	r17, 4(r3)
	l.sub	r11, r17, r11
	l.sfgtu	r11, r17
	l.lwz	r19, 4(r21)
	l.ori	r17, r0, 1
	l.bf	.L4
	l.sub	r19, r11, r19
	l.movhi	r17, hi(0)
.L4:
	l.sfgtu	r19, r11
	l.bf	.L5
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L5:
	l.sub	r17, r0, r17
	l.lwz	r23, 0(r3)
	l.sub	r17, r17, r19
	l.ori	r27, r0, 31
	l.lwz	r19, 0(r21)
	l.sub	r19, r23, r19
	l.sfgtu	r19, r23
	l.sra	r17, r17, r27
	l.add	r19, r17, r19
	l.bf	.L6
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L6:
	l.sfltu	r19, r17
	l.bf	.L7
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L7:
	l.sub	r17, r17, r23
	l.addi	r21, r21, 8
	l.add	r11, r11, r17
	l.sfne	r25, r21
	l.srl	r11, r11, r27
	l.bf	.L2
	l.addi	r3, r3, 8
	l.jr	r9
	l.xori	r11, r11, 1
	.size	p521_sc_gte_n, .-p521_sc_gte_n
	.align 4
	.type	p521_sc_csub_n, @function
p521_sc_csub_n:
	l.addi	r1, r1, -4
	l.sw	0(r1), r5
	l.movhi	r17, hi(0)
	l.ori	r19, r0, 31
	l.lwz	r31, 0(r1)
	l.sfne	r31, r17
	l.sra	r13, r31, r19
	l.bf	.L20
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
	l.sfne	r31, r17
.L20:
	l.sub	r15, r0, r13
	l.bnf	.L17
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L17:
	l.movhi	r29, ha(.LANCHOR0)
	l.sub	r11, r0, r31
	l.sub	r15, r15, r19
	l.addi	r31, r31, -1
	l.sub	r13, r13, r17
	l.addi	r29, r29, lo(.LANCHOR0)
	l.addi	r12, r4, 72
	l.movhi	r19, hi(0)
.L10:
	l.lwz	r25, 4(r4)
	l.sub	r19, r25, r19
	l.sfgtu	r19, r25
	l.lwz	r21, 4(r29)
	l.ori	r17, r0, 1
	l.bf	.L12
	l.sub	r21, r19, r21
	l.movhi	r17, hi(0)
.L12:
	l.sfgtu	r21, r19
	l.bf	.L13
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L13:
	l.sub	r17, r0, r17
	l.sub	r17, r17, r19
	l.lwz	r27, 0(r4)
	l.ori	r7, r0, 31
	l.lwz	r19, 0(r29)
	l.sub	r19, r27, r19
	l.sra	r17, r17, r7
	l.sfgtu	r19, r27
	l.add	r23, r19, r17
	l.bf	.L14
	l.ori	r8, r0, 1
	l.movhi	r8, hi(0)
.L14:
	l.sfltu	r23, r19
	l.bf	.L15
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L15:
	l.and	r23, r23, r15
	l.and	r21, r21, r11
	l.and	r27, r27, r13
	l.and	r25, r25, r31
	l.sub	r17, r17, r8
	l.or	r23, r23, r27
	l.or	r21, r21, r25
	l.addi	r4, r4, 8
	l.add	r19, r19, r17
	l.sw	0(r3), r23
	l.sw	4(r3), r21
	l.sfne	r12, r4
	l.srl	r19, r19, r7
	l.addi	r29, r29, 8
	l.bf	.L10
	l.addi	r3, r3, 8
	l.jr	r9
	l.addi	r1, r1, 4
	.size	p521_sc_csub_n, .-p521_sc_csub_n
	.align 4
	.type	p521_scalar_negate, @function
p521_scalar_negate:
	l.addi	r1, r1, -4
	l.addi	r27, r4, 72
	l.or	r17, r4, r4
	l.movhi	r19, hi(0)
	l.movhi	r21, hi(0)
.L22:
	l.lwz	r25, 0(r17)
	l.lwz	r23, 4(r17)
	l.addi	r17, r17, 8
	l.sfne	r27, r17
	l.or	r19, r25, r19
	l.bf	.L22
	l.or	r21, r23, r21
	l.or	r19, r19, r21
	l.movhi	r21, hi(0)
	l.sfne	r19, r21
	l.bf	.L30
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L30:
	l.sw	0(r1), r17
	l.lwz	r29, 0(r1)
	l.sfne	r29, r21
	l.bf	.L31
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L31:
	l.ori	r19, r0, 31
	l.movhi	r23, ha(.LANCHOR0)
	l.srl	r31, r29, r19
	l.addi	r23, r23, lo(.LANCHOR0)
	l.sub	r29, r0, r29
	l.sub	r31, r31, r17
	l.addi	r13, r23, 72
	l.movhi	r19, hi(0)
.L23:
	l.lwz	r17, 4(r23)
	l.lwz	r21, 4(r4)
	l.sub	r21, r17, r21
	l.sfgtu	r21, r17
	l.sub	r19, r21, r19
	l.bf	.L26
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L26:
	l.sfgtu	r19, r21
	l.bf	.L27
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L27:
	l.sub	r17, r0, r17
	l.lwz	r25, 0(r23)
	l.sub	r17, r17, r21
	l.ori	r15, r0, 31
	l.lwz	r21, 0(r4)
	l.sub	r21, r25, r21
	l.sra	r17, r17, r15
	l.sfgtu	r21, r25
	l.ori	r27, r0, 1
	l.bf	.L28
	l.add	r25, r21, r17
	l.movhi	r27, hi(0)
.L28:
	l.sfltu	r25, r21
	l.bf	.L29
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L29:
	l.and	r19, r19, r29
	l.sub	r17, r17, r27
	l.and	r25, r25, r31
	l.addi	r23, r23, 8
	l.sw	4(r3), r19
	l.add	r17, r21, r17
	l.sw	0(r3), r25
	l.sfne	r13, r23
	l.srl	r19, r17, r15
	l.addi	r4, r4, 8
	l.bf	.L23
	l.addi	r3, r3, 8
	l.jr	r9
	l.addi	r1, r1, 4
	.size	p521_scalar_negate, .-p521_scalar_negate
	.global	__muldi3
	.align 4
	.type	p521_scalar_set_b66, @function
p521_scalar_set_b66:
	l.addi	r1, r1, -192
	l.sw	152(r1), r16
	l.addi	r16, r4, 58
	l.sw	168(r1), r24
	l.sw	172(r1), r26
	l.sw	148(r1), r14
	l.sw	156(r1), r18
	l.sw	160(r1), r20
	l.sw	164(r1), r22
	l.sw	176(r1), r28
	l.sw	180(r1), r30
	l.sw	184(r1), r2
	l.sw	188(r1), r9
	l.or	r24, r4, r4
	l.sw	0(r1), r3
	l.or	r26, r5, r5
	l.addi	r27, r1, 4
	l.addi	r13, r1, 68
	l.or	r17, r16, r16
.L34:
	l.lbz	r31, 4(r17)
	l.lbz	r25, 5(r17)
	l.ori	r15, r0, 24
	l.ori	r12, r0, 16
	l.lbz	r29, 0(r17)
	l.lbz	r23, 1(r17)
	l.sll	r31, r31, r15
	l.sll	r25, r25, r12
	l.lbz	r21, 6(r17)
	l.lbz	r19, 2(r17)
	l.sll	r29, r29, r15
	l.or	r25, r25, r31
	l.sll	r23, r23, r12
	l.ori	r31, r0, 8
	l.sll	r21, r21, r31
	l.or	r23, r23, r29
	l.sll	r19, r19, r31
	l.lbz	r29, 7(r17)
	l.lbz	r31, 3(r17)
	l.or	r21, r21, r25
	l.or	r19, r19, r23
	l.or	r21, r29, r21
	l.or	r19, r31, r19
	l.sw	0(r27), r19
	l.sw	4(r27), r21
	l.addi	r27, r27, 8
	l.sfne	r27, r13
	l.bf	.L34
	l.addi	r17, r17, -8
	l.lbz	r17, 0(r24)
	l.ori	r20, r0, 8
	l.sll	r17, r17, r20
	l.lbz	r31, 1(r24)
	l.or	r31, r31, r17
	l.movhi	r28, hi(0)
	l.ori	r22, r0, 9
	l.sw	68(r1), r0
	l.sw	72(r1), r31
	l.sfeq	r26, r28
	l.bf	.L35
	l.srl	r18, r31, r22
	l.jal	p521_sc_gte_n
	l.addi	r3, r1, 4
	l.sfne	r18, r28
	l.bnf	.L57
	l.ori	r17, r0, 1
.L55:
	l.or	r17, r17, r11
	l.sw	0(r26), r17
	l.lbz	r18, 0(r24)
	l.sll	r18, r18, r20
	l.lbz	r31, 1(r24)
	l.or	r31, r31, r18
	l.srl	r18, r18, r22
.L35:
	l.addi	r24, r1, 76
	l.or	r28, r24, r24
	l.addi	r13, r1, 140
	l.or	r25, r24, r24
.L36:
	l.lbz	r29, 4(r16)
	l.lbz	r23, 5(r16)
	l.ori	r15, r0, 24
	l.ori	r12, r0, 16
	l.lbz	r27, 0(r16)
	l.lbz	r21, 1(r16)
	l.sll	r29, r29, r15
	l.sll	r23, r23, r12
	l.lbz	r19, 6(r16)
	l.lbz	r17, 2(r16)
	l.sll	r27, r27, r15
	l.or	r23, r23, r29
	l.sll	r21, r21, r12
	l.ori	r29, r0, 8
	l.sll	r19, r19, r29
	l.or	r21, r21, r27
	l.sll	r17, r17, r29
	l.lbz	r27, 7(r16)
	l.lbz	r29, 3(r16)
	l.or	r19, r19, r23
	l.or	r17, r17, r21
	l.or	r19, r27, r19
	l.or	r17, r29, r17
	l.sw	0(r25), r17
	l.sw	4(r25), r19
	l.addi	r25, r25, 8
	l.sfne	r25, r13
	l.bf	.L36
	l.addi	r16, r16, -8
	l.movhi	r2, ha(.LANCHOR0)
	l.andi	r31, r31, 511
	l.addi	r2, r2, lo(.LANCHOR0)
	l.sw	140(r1), r0
	l.sw	144(r1), r31
	l.addi	r2, r2, 72
	l.addi	r26, r24, 40
	l.or	r14, r24, r24
	l.movhi	r22, hi(0)
	l.movhi	r16, hi(0)
.L37:
	l.movhi	r5, hi(0)
	l.or	r6, r18, r18
	l.movhi	r3, hi(0)
	l.jal	__muldi3
	l.lwz	r4, 4(r2)
	l.lwz	r30, 0(r2)
	l.movhi	r5, hi(0)
	l.or	r4, r30, r30
	l.or	r6, r18, r18
	l.movhi	r3, hi(0)
	l.or	r20, r11, r11
	l.jal	__muldi3
	l.or	r30, r12, r12
	l.add	r17, r12, r20
	l.lwz	r25, 4(r14)
	l.sfltu	r17, r20
	l.add	r12, r25, r30
	l.add	r27, r12, r16
	l.bf	.L48
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L48:
	l.sfltu	r12, r25
	l.bf	.L49
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L49:
	l.sfltu	r27, r12
	l.bf	.L50
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L50:
	l.add	r23, r25, r22
	l.lwz	r25, 0(r14)
	l.add	r12, r25, r17
	l.add	r19, r19, r23
	l.sfltu	r12, r25
	l.add	r17, r12, r19
	l.bf	.L51
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L51:
	l.sfltu	r17, r12
	l.bf	.L52
	l.ori	r16, r0, 1
	l.movhi	r16, hi(0)
.L52:
	l.add	r19, r21, r11
	l.add	r16, r16, r23
	l.sfltu	r19, r11
	l.add	r16, r19, r16
	l.bf	.L53
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L53:
	l.sfltu	r16, r19
	l.sw	0(r14), r17
	l.sw	4(r14), r27
	l.bf	.L54
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L54:
	l.addi	r14, r14, 8
	l.sfne	r26, r14
	l.add	r22, r23, r21
	l.bf	.L37
	l.addi	r2, r2, 8
	l.addi	r21, r24, 32
.L38:
	l.lwz	r17, 44(r28)
	l.add	r16, r17, r16
	l.sfltu	r16, r17
	l.bf	.L46
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L46:
	l.add	r17, r17, r22
	l.lwz	r19, 40(r28)
	l.add	r17, r19, r17
	l.sw	44(r28), r16
	l.sw	40(r28), r17
	l.sfltu	r17, r19
	l.addi	r28, r28, 8
	l.bf	.L47
	l.ori	r16, r0, 1
	l.movhi	r16, hi(0)
.L47:
	l.sfne	r28, r21
	l.bf	.L38
	l.movhi	r22, hi(0)
	l.jal	p521_sc_gte_n
	l.or	r3, r24, r24
	l.or	r5, r11, r11
	l.or	r4, r24, r24
	l.jal	p521_sc_csub_n
	l.lwz	r3, 0(r1)
	l.ori	r5, r0, 72
	l.movhi	r4, hi(0)
	l.jal	memset
	l.or	r3, r24, r24
	l.ori	r5, r0, 72
	l.movhi	r4, hi(0)
	l.jal	memset
	l.addi	r3, r1, 4
	l.addi	r17, r1, 4
	l.lwz	r14, 148(r1)
	l.lwz	r16, 152(r1)
	l.lwz	r18, 156(r1)
	l.lwz	r20, 160(r1)
	l.lwz	r22, 164(r1)
	l.lwz	r24, 168(r1)
	l.lwz	r26, 172(r1)
	l.lwz	r28, 176(r1)
	l.lwz	r30, 180(r1)
	l.lwz	r2, 184(r1)
	l.lwz	r9, 188(r1)
	l.jr	r9
	l.addi	r1, r1, 192
.L57:
	l.j	.L55
	l.movhi	r17, hi(0)
	.size	p521_scalar_set_b66, .-p521_scalar_set_b66
	.align 4
	.global	w1435_subb
	.type	w1435_subb, @function
w1435_subb:
	l.sub	r8, r6, r8
	l.sfgtu	r8, r6
	l.bf	.L59
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L59:
	l.lwz	r21, 4(r1)
	l.sub	r21, r8, r21
	l.sfgtu	r21, r8
	l.sub	r17, r0, r17
	l.bf	.L60
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L60:
	l.lwz	r23, 0(r1)
	l.sub	r17, r17, r23
	l.sub	r7, r5, r7
	l.sub	r17, r17, r19
	l.ori	r27, r0, 31
	l.sra	r17, r17, r27
	l.sfgtu	r7, r5
	l.add	r23, r7, r17
	l.bf	.L61
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L61:
	l.sfltu	r23, r7
	l.bf	.L62
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L62:
	l.sub	r17, r17, r25
	l.add	r19, r19, r17
	l.sw	0(r3), r23
	l.sw	4(r3), r21
	l.srl	r19, r19, r27
	l.sw	4(r4), r19
	l.jr	r9
	l.sw	0(r4), r0
	.size	w1435_subb, .-w1435_subb
	.align 4
	.global	w1435_addc
	.type	w1435_addc, @function
w1435_addc:
	l.lwz	r17, 4(r1)
	l.add	r17, r8, r17
	l.sfltu	r17, r8
	l.add	r6, r17, r6
	l.bf	.L64
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L64:
	l.sfltu	r6, r17
	l.bf	.L65
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L65:
	l.add	r7, r5, r7
	l.lwz	r21, 0(r1)
	l.add	r19, r19, r21
	l.add	r17, r17, r19
	l.sfltu	r7, r5
	l.add	r17, r7, r17
	l.bf	.L66
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L66:
	l.sfltu	r17, r7
	l.bf	.L67
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L67:
	l.sw	0(r3), r17
	l.sw	4(r3), r6
	l.add	r19, r19, r21
	l.sw	4(r4), r19
	l.jr	r9
	l.sw	0(r4), r0
	.size	w1435_addc, .-w1435_addc
	.align 4
	.global	w1435_add3
	.type	w1435_add3, @function
w1435_add3:
	l.lwz	r17, 4(r1)
	l.add	r17, r8, r17
	l.sfltu	r17, r8
	l.add	r6, r17, r6
	l.bf	.L69
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L69:
	l.sfltu	r6, r17
	l.bf	.L70
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L70:
	l.lwz	r19, 0(r1)
	l.add	r19, r7, r19
	l.sfltu	r19, r7
	l.add	r17, r17, r21
	l.add	r5, r19, r5
	l.bf	.L71
	l.ori	r21, r0, 1
	l.movhi	r21, hi(0)
.L71:
	l.sfltu	r5, r19
	l.add	r17, r5, r17
	l.bf	.L72
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L72:
	l.sfltu	r17, r5
	l.add	r21, r19, r21
	l.bf	.L73
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L73:
	l.sw	0(r3), r17
	l.sw	4(r3), r6
	l.add	r19, r19, r21
	l.sw	4(r4), r19
	l.jr	r9
	l.sw	0(r4), r0
	.size	w1435_add3, .-w1435_add3
	.align 4
	.global	w1435_is_zero
	.type	w1435_is_zero, @function
w1435_is_zero:
	l.addi	r25, r3, 72
	l.movhi	r17, hi(0)
	l.movhi	r19, hi(0)
.L75:
	l.lwz	r23, 0(r3)
	l.lwz	r21, 4(r3)
	l.addi	r3, r3, 8
	l.sfne	r25, r3
	l.or	r17, r23, r17
	l.bf	.L75
	l.or	r19, r21, r19
	l.or	r17, r17, r19
	l.movhi	r19, hi(0)
	l.sfeq	r17, r19
	l.bf	.L77
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L77:
	l.jr	r9
	 l.nop

	.size	w1435_is_zero, .-w1435_is_zero
	.align 4
	.global	w1435_is_one
	.type	w1435_is_one, @function
w1435_is_one:
	l.lwz	r21, 4(r3)
	l.addi	r17, r3, 8
	l.xori	r21, r21, 1
	l.addi	r27, r3, 72
	l.lwz	r19, 0(r3)
.L79:
	l.lwz	r25, 0(r17)
	l.lwz	r23, 4(r17)
	l.addi	r17, r17, 8
	l.sfne	r17, r27
	l.or	r19, r25, r19
	l.bf	.L79
	l.or	r21, r23, r21
	l.or	r19, r19, r21
	l.movhi	r17, hi(0)
	l.sfeq	r19, r17
	l.bf	.L81
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L81:
	l.jr	r9
	 l.nop

	.size	w1435_is_one, .-w1435_is_one
	.align 4
	.global	w1435_is_even
	.type	w1435_is_even, @function
w1435_is_even:
	l.lwz	r11, 4(r3)
	l.xori	r11, r11, -1
	l.jr	r9
	l.andi	r11, r11, 1
	.size	w1435_is_even, .-w1435_is_even
	.align 4
	.global	w1435_is_high
	.type	w1435_is_high, @function
w1435_is_high:
	l.movhi	r25, ha(.LANCHOR0)
	l.addi	r25, r25, lo(.LANCHOR0)
	l.addi	r21, r25, 112
	l.movhi	r11, hi(0)
	l.addi	r25, r25, 184
.L84:
	l.lwz	r17, 4(r21)
	l.lwz	r19, 4(r3)
	l.sub	r19, r17, r19
	l.sfgtu	r19, r17
	l.sub	r11, r19, r11
	l.bf	.L86
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L86:
	l.sfgtu	r11, r19
	l.bf	.L87
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L87:
	l.sub	r17, r0, r17
	l.lwz	r23, 0(r21)
	l.sub	r17, r17, r19
	l.ori	r27, r0, 31
	l.lwz	r19, 0(r3)
	l.sub	r19, r23, r19
	l.sfgtu	r19, r23
	l.sra	r17, r17, r27
	l.add	r19, r17, r19
	l.bf	.L88
	l.ori	r23, r0, 1
	l.movhi	r23, hi(0)
.L88:
	l.sfltu	r19, r17
	l.bf	.L89
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L89:
	l.sub	r17, r17, r23
	l.addi	r21, r21, 8
	l.add	r11, r11, r17
	l.sfne	r25, r21
	l.srl	r11, r11, r27
	l.bf	.L84
	l.addi	r3, r3, 8
	l.jr	r9
	 l.nop

	.size	w1435_is_high, .-w1435_is_high
	.align 4
	.global	w1435_eq
	.type	w1435_eq, @function
w1435_eq:
	l.addi	r29, r3, 72
	l.movhi	r21, hi(0)
	l.movhi	r23, hi(0)
.L91:
	l.lwz	r19, 0(r3)
	l.lwz	r17, 4(r3)
	l.addi	r3, r3, 8
	l.lwz	r27, 0(r4)
	l.lwz	r25, 4(r4)
	l.xor	r19, r19, r27
	l.xor	r17, r17, r25
	l.sfne	r3, r29
	l.or	r21, r21, r19
	l.or	r23, r23, r17
	l.bf	.L91
	l.addi	r4, r4, 8
	l.or	r21, r21, r23
	l.movhi	r17, hi(0)
	l.sfeq	r21, r17
	l.bf	.L93
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L93:
	l.jr	r9
	 l.nop

	.size	w1435_eq, .-w1435_eq
	.align 4
	.global	w1435_cond_negate
	.type	w1435_cond_negate, @function
w1435_cond_negate:
	l.addi	r1, r1, -92
	l.sw	76(r1), r16
	l.sw	84(r1), r20
	l.or	r16, r3, r3
	l.addi	r20, r1, 4
	l.sw	80(r1), r18
	l.or	r3, r20, r20
	l.or	r18, r4, r4
	l.sw	88(r1), r9
	l.jal	p521_scalar_negate
	l.or	r4, r16, r16
	l.movhi	r17, hi(0)
	l.sw	0(r1), r18
	l.lwz	r29, 0(r1)
	l.ori	r19, r0, 31
	l.sfne	r29, r17
	l.bnf	.L101
	l.sra	r31, r29, r19
	l.movhi	r19, hi(0)
.L99:
	l.sfne	r29, r17
	l.bf	.L100
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L100:
	l.sub	r13, r0, r31
	l.addi	r12, r29, -1
	l.sub	r13, r13, r17
	l.sub	r31, r31, r19
	l.sub	r29, r0, r29
	l.or	r17, r16, r16
	l.or	r23, r20, r20
	l.addi	r15, r1, 76
.L95:
	l.lwz	r21, 0(r17)
	l.lwz	r19, 4(r17)
	l.lwz	r27, 0(r23)
	l.lwz	r25, 4(r23)
	l.and	r21, r21, r31
	l.and	r19, r19, r12
	l.and	r27, r27, r13
	l.and	r25, r25, r29
	l.or	r21, r21, r27
	l.or	r19, r19, r25
	l.addi	r23, r23, 8
	l.sw	0(r17), r21
	l.sw	4(r17), r19
	l.sfne	r23, r15
	l.bf	.L95
	l.addi	r17, r17, 8
	l.ori	r5, r0, 72
	l.movhi	r4, hi(0)
	l.jal	memset
	l.or	r3, r20, r20
	l.movhi	r17, hi(0)
	l.sfne	r18, r17
	l.bf	.L94
	l.xori	r11, r0, -1
	l.ori	r11, r0, 1
.L94:
	l.lwz	r16, 76(r1)
	l.lwz	r18, 80(r1)
	l.lwz	r20, 84(r1)
	l.lwz	r9, 88(r1)
	l.jr	r9
	l.addi	r1, r1, 92
.L101:
	l.j	.L99
	l.ori	r19, r0, 1
	.size	w1435_cond_negate, .-w1435_cond_negate
	.align 4
	.global	w1435_negate
	.type	w1435_negate, @function
w1435_negate:
	l.j	p521_scalar_negate
	 l.nop

	.size	w1435_negate, .-w1435_negate
	.align 4
	.global	w1435_cmov
	.type	w1435_cmov, @function
w1435_cmov:
	l.addi	r1, r1, -4
	l.sw	0(r1), r5
	l.movhi	r17, hi(0)
	l.lwz	r25, 0(r1)
	l.ori	r19, r0, 31
	l.sfne	r25, r17
	l.bnf	.L109
	l.sra	r27, r25, r19
	l.movhi	r19, hi(0)
.L107:
	l.sfne	r25, r17
	l.bf	.L108
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L108:
	l.sub	r29, r0, r27
	l.addi	r13, r25, -1
	l.sub	r27, r27, r19
	l.sub	r25, r0, r25
	l.sub	r29, r29, r17
	l.addi	r31, r3, 72
.L105:
	l.lwz	r23, 0(r4)
	l.lwz	r21, 4(r4)
	l.lwz	r19, 0(r3)
	l.lwz	r17, 4(r3)
	l.and	r19, r19, r27
	l.and	r17, r17, r13
	l.and	r23, r23, r29
	l.and	r21, r21, r25
	l.or	r19, r19, r23
	l.or	r17, r17, r21
	l.sw	0(r3), r19
	l.sw	4(r3), r17
	l.addi	r3, r3, 8
	l.sfne	r3, r31
	l.bf	.L105
	l.addi	r4, r4, 8
	l.jr	r9
	l.addi	r1, r1, 4
.L109:
	l.j	.L107
	l.ori	r19, r0, 1
	.size	w1435_cmov, .-w1435_cmov
	.align 4
	.global	w1435_set_b66
	.type	w1435_set_b66, @function
w1435_set_b66:
	l.j	p521_scalar_set_b66
	 l.nop

	.size	w1435_set_b66, .-w1435_set_b66
	.align 4
	.global	w1435_set_b66_sk
	.type	w1435_set_b66_sk, @function
w1435_set_b66_sk:
	l.addi	r1, r1, -16
	l.or	r5, r1, r1
	l.sw	8(r1), r16
	l.sw	12(r1), r9
	l.or	r16, r3, r3
	l.jal	p521_scalar_set_b66
	l.sw	0(r1), r0
	l.movhi	r19, hi(0)
	l.lwz	r17, 0(r1)
	l.sfeq	r17, r19
	l.bf	.L121
	l.or	r3, r16, r16
	l.movhi	r11, hi(0)
.L120:
	l.addi	r27, r3, 72
	l.or	r17, r3, r3
	l.movhi	r21, hi(0)
.L113:
	l.lwz	r25, 0(r17)
	l.lwz	r23, 4(r17)
	l.addi	r17, r17, 8
	l.sfne	r27, r17
	l.or	r19, r25, r19
	l.bf	.L113
	l.or	r21, r23, r21
	l.or	r19, r19, r21
	l.movhi	r21, hi(0)
	l.sfne	r19, r21
	l.bf	.L117
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L117:
	l.and	r11, r11, r17
	l.xori	r17, r11, 1
	l.sw	4(r1), r17
	l.lwz	r27, 4(r1)
	l.ori	r17, r0, 31
	l.sfne	r27, r21
	l.sra	r31, r27, r17
	l.bnf	.L118
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L118:
	l.movhi	r29, ha(.LANCHOR0)
	l.sfne	r27, r21
	l.addi	r29, r29, lo(.LANCHOR0)
	l.bf	.L119
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L119:
	l.sub	r13, r0, r31
	l.addi	r15, r27, -1
	l.addi	r21, r29, 184
	l.sub	r31, r31, r19
	l.sub	r27, r0, r27
	l.sub	r13, r13, r17
	l.addi	r29, r29, 256
.L114:
	l.lwz	r25, 0(r21)
	l.lwz	r23, 4(r21)
	l.lwz	r19, 0(r3)
	l.lwz	r17, 4(r3)
	l.and	r19, r19, r31
	l.and	r17, r17, r15
	l.and	r25, r25, r13
	l.and	r23, r23, r27
	l.or	r19, r19, r25
	l.or	r17, r17, r23
	l.addi	r21, r21, 8
	l.sw	0(r3), r19
	l.sw	4(r3), r17
	l.sfne	r29, r21
	l.bf	.L114
	l.addi	r3, r3, 8
	l.lwz	r16, 8(r1)
	l.lwz	r9, 12(r1)
	l.jr	r9
	l.addi	r1, r1, 16
.L121:
	l.j	.L120
	l.ori	r11, r0, 1
	.size	w1435_set_b66_sk, .-w1435_set_b66_sk
	.align 4
	.global	w1435_sc_add
	.type	w1435_sc_add, @function
w1435_sc_add:
	l.addi	r1, r1, -84
	l.sw	72(r1), r16
	l.or	r16, r1, r1
	l.sw	76(r1), r18
	l.sw	80(r1), r9
	l.or	r18, r3, r3
	l.or	r23, r16, r16
	l.addi	r29, r4, 72
	l.movhi	r21, hi(0)
.L124:
	l.lwz	r19, 4(r4)
	l.lwz	r17, 4(r5)
	l.add	r17, r19, r17
	l.sfltu	r17, r19
	l.add	r21, r17, r21
	l.bf	.L126
	l.ori	r27, r0, 1
	l.movhi	r27, hi(0)
.L126:
	l.sfltu	r21, r17
	l.bf	.L127
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L127:
	l.lwz	r25, 0(r4)
	l.lwz	r19, 0(r5)
	l.add	r19, r25, r19
	l.add	r17, r17, r27
	l.sfltu	r19, r25
	l.add	r17, r19, r17
	l.bf	.L128
	l.ori	r25, r0, 1
	l.movhi	r25, hi(0)
.L128:
	l.sfltu	r17, r19
	l.bf	.L129
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L129:
	l.addi	r4, r4, 8
	l.sw	4(r23), r21
	l.sw	0(r23), r17
	l.sfne	r29, r4
	l.add	r21, r19, r25
	l.addi	r5, r5, 8
	l.bf	.L124
	l.addi	r23, r23, 8
	l.jal	p521_sc_gte_n
	l.or	r3, r16, r16
	l.or	r5, r11, r11
	l.or	r4, r16, r16
	l.jal	p521_sc_csub_n
	l.or	r3, r18, r18
	l.ori	r5, r0, 72
	l.movhi	r4, hi(0)
	l.jal	memset
	l.or	r3, r16, r16
	l.lwz	r16, 72(r1)
	l.lwz	r18, 76(r1)
	l.lwz	r9, 80(r1)
	l.jr	r9
	l.addi	r1, r1, 84
	.size	w1435_sc_add, .-w1435_sc_add
	.align 4
	.global	w1435_fe_equal
	.type	w1435_fe_equal, @function
w1435_fe_equal:
	l.addi	r1, r1, -188
	l.movhi	r25, hi(134152192)
	l.sw	168(r1), r16
	l.sw	172(r1), r18
	l.sw	176(r1), r20
	l.sw	180(r1), r22
	l.sw	184(r1), r9
	l.or	r23, r3, r3
	l.or	r17, r1, r1
	l.addi	r27, r1, 80
	l.or	r19, r1, r1
	l.ori	r25, r25, 65532
.L132:
	l.lwz	r21, 0(r23)
	l.sub	r21, r25, r21
	l.sw	0(r19), r21
	l.addi	r19, r19, 4
	l.sfne	r19, r27
	l.bf	.L132
	l.addi	r23, r23, 4
	l.movhi	r19, hi(8323072)
	l.ori	r19, r19, 65532
	l.lwz	r21, 80(r3)
	l.sub	r19, r19, r21
	l.sw	80(r1), r19
	l.addi	r23, r1, 84
.L133:
	l.lwz	r19, 0(r17)
	l.lwz	r21, 0(r4)
	l.add	r19, r19, r21
	l.sw	0(r17), r19
	l.addi	r17, r17, 4
	l.sfne	r17, r23
	l.bf	.L133
	l.addi	r4, r4, 4
	l.addi	r3, r1, 84
	l.ori	r5, r0, 84
	l.jal	memcpy
	l.or	r4, r1, r1
	l.ori	r17, r0, 21
	l.movhi	r21, hi(2031616)
	l.lwz	r19, 164(r1)
	l.ori	r21, r21, 65535
	l.srl	r17, r19, r17
	l.movhi	r16, hi(33488896)
	l.and	r19, r19, r21
	l.ori	r16, r16, 65535
	l.lwz	r21, 84(r1)
	l.add	r17, r17, r21
	l.sw	164(r1), r19
	l.or	r3, r11, r11
	l.sw	84(r1), r17
	l.addi	r19, r1, 88
	l.addi	r25, r1, 168
	l.movhi	r18, hi(0)
	l.or	r20, r16, r16
.L134:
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
	l.bf	.L134
	l.and	r16, r16, r21
	l.ori	r5, r0, 84
	l.movhi	r4, hi(0)
	l.jal	memset
	l.lwz	r22, 164(r1)
	l.sfeq	r16, r20
	l.bf	.L138
	l.ori	r17, r0, 1
	l.movhi	r17, hi(0)
.L138:
	l.movhi	r19, hi(2031616)
	l.ori	r19, r19, 65535
	l.sfeq	r22, r19
	l.or	r18, r18, r22
	l.bf	.L139
	l.ori	r19, r0, 1
	l.movhi	r19, hi(0)
.L139:
	l.movhi	r21, hi(0)
	l.sfeq	r18, r21
	l.and	r17, r17, r19
	l.bf	.L140
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L140:
	l.or	r11, r11, r17
	l.lwz	r16, 168(r1)
	l.lwz	r18, 172(r1)
	l.lwz	r20, 176(r1)
	l.lwz	r22, 180(r1)
	l.lwz	r9, 184(r1)
	l.jr	r9
	l.addi	r1, r1, 188
	.size	w1435_fe_equal, .-w1435_fe_equal
	.align 4
	.global	w1435_fe_cmov
	.type	w1435_fe_cmov, @function
w1435_fe_cmov:
	l.addi	r1, r1, -4
	l.sw	0(r1), r5
	l.lwz	r21, 0(r1)
	l.addi	r23, r3, 84
	l.addi	r25, r21, -1
	l.sub	r21, r0, r21
.L143:
	l.lwz	r17, 0(r3)
	l.lwz	r19, 0(r4)
	l.and	r17, r25, r17
	l.and	r19, r21, r19
	l.or	r17, r17, r19
	l.sw	0(r3), r17
	l.addi	r3, r3, 4
	l.sfne	r3, r23
	l.bf	.L143
	l.addi	r4, r4, 4
	l.jr	r9
	l.addi	r1, r1, 4
	.size	w1435_fe_cmov, .-w1435_fe_cmov
	.section	.rodata
	.align 4
	.set	.LANCHOR0,. + 0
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
	.type	p521_sc_nc, @object
	.size	p521_sc_nc, 40
p521_sc_nc:
	.long	1150306529
	.long	1858575351
	.long	-1001769401
	.long	1986246737
	.long	-2144076105
	.long	150362671
	.long	-1367771012
	.long	1087400340
	.long	0
	.long	5
	.type	p521_sc_half_n, @object
	.size	p521_sc_half_n, 72
p521_sc_half_n:
	.long	1572330383
	.long	1218195972
	.long	500884700
	.long	1154360279
	.long	-1075445596
	.long	2072302312
	.long	683885505
	.long	-543700171
	.long	-1
	.long	-3
	.long	-1
	.long	-1
	.long	-1
	.long	-1
	.long	-1
	.long	-1
	.long	0
	.long	255
	.type	p521_scalar_zero, @object
	.size	p521_scalar_zero, 72
p521_scalar_zero:
	.zero	72
	.ident	"GCC: (GCC 13.2.0-6ubuntu1 Debian 1.0.6) 13.2.0"
