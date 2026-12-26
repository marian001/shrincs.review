// sh2a_elf_gcc_13.2_O2
// compiler: sh-elf-gcc (GCC 13.2.0-3ubuntu1 Debian 8ubuntu1) 13.2.0
// cmd: sh-elf-gcc -m2a -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/include -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/src -I/home/marian/.hermes/cache/scratch/w1373/repo/src -S -o - /home/marian/.hermes/cache/scratch/w1435/probe_full.c -O2
// source: rbitcoin-org/libsecp521r1 @ 5576d1da62415864b2046e0e208ad63f89d95258, unmodified p521/src/scalar_impl.h + field_impl.h
// rc=0
	.file	"probe_full.c"
	.text
	.text
	.align 1
	.align 2
	.type	_p521_sc_gte_n, @function
_p521_sc_gte_n:
	mov.l	r8,@-r15
	mov	#0,r0
	mov.l	.L6,r3
	mov	#0,r6
	mov.l	r9,@-r15
	mov	#9,r7
	mov.l	r10,@-r15
	mov	#0,r10
	.align 2
.L2:
	mov.l	@(4,r4),r2
	clrt
	mov.l	@(4,r3),r9
	mov	#0,r1
	mov.l	@r4,r8
	add	#8,r4
	subc	r0,r2
	mov.l	@r3,r5
	subc	r10,r1
	clrt
	mov	#0,r10
	subc	r9,r2
	subc	r10,r1
	cmp/gt	r1,r6
	mov	#0,r2
	subc	r9,r9
	mov	r8,r1
	clrt
	mov	#0,r8
	subc	r5,r1
	mov	r9,r0
	subc	r8,r2
	clrt
	addc	r1,r9
	addc	r2,r0
	shll	r0
	movt	r0
	dt	r7
	bf.s	.L2
	add	#8,r3
	mov.l	@r15+,r10
	xor	#1,r0
	mov.l	@r15+,r9
	rts	
	mov.l	@r15+,r8
.L7:
	.align 2
.L6:
	.long	_p521_sc_n
	.size	_p521_sc_gte_n, .-_p521_sc_gte_n
	.align 1
	.align 2
	.type	_p521_sc_csub_n, @function
_p521_sc_csub_n:
	mov.l	r8,@-r15
	mov	#-1,r3
	mov.l	r9,@-r15
	mov	#9,r8
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov	#0,r12
	mov.l	r13,@-r15
	mov.l	r14,@-r15
	add	#-8,r15
	mov.l	.L11,r0
	mov.l	r6,@(4,r15)
	mov.l	@(4,r15),r2
	mov	r2,r9
	shll	r2
	subc	r1,r1
	clrt
	mov	#-1,r2
	negc	r9,r11
	negc	r1,r10
	clrt
	addc	r3,r9
	addc	r2,r1
	mov.l	r1,@r15
	mov	#0,r1
	.align 2
.L9:
	mov.l	@(4,r5),r3
	clrt
	mov.l	@(4,r0),r13
	mov	#0,r14
	mov.l	@r5,r7
	add	#8,r5
	mov	r3,r2
	subc	r1,r2
	mov	r14,r1
	subc	r12,r1
	clrt
	mov.l	@r0,r6
	subc	r13,r2
	mov	r1,r13
	mov	#0,r12
	subc	r12,r13
	mov	r7,r12
	clrt
	mov	#0,r1
	subc	r6,r12
	subc	r14,r1
	cmp/gt	r13,r14
	and	r11,r2
	subc	r6,r6
	clrt
	mov	r6,r13
	addc	r12,r6
	addc	r13,r1
	mov.l	@r15,r13
	and	r10,r6
	and	r9,r3
	and	r13,r7
	shll	r1
	or	r7,r6
	or	r3,r2
	mov.l	r6,@r4
	movt	r1
	mov.l	r2,@(4,r4)
	dt	r8
	add	#8,r0
	mov	#0,r12
	bf.s	.L9
	add	#8,r4
	add	#8,r15
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts	
	mov.l	@r15+,r8
.L12:
	.align 2
.L11:
	.long	_p521_sc_n
	.size	_p521_sc_csub_n, .-_p521_sc_csub_n
	.align 1
	.align 2
	.type	_p521_scalar_negate, @function
_p521_scalar_negate:
	mov.l	r8,@-r15
	mov	r5,r6
	mov.l	r9,@-r15
	add	#72,r6
	mov.l	r10,@-r15
	mov	#0,r3
	mov.l	r11,@-r15
	mov	#0,r7
	mov.l	r12,@-r15
	mov	#9,r2
	mov.l	r13,@-r15
	mov	r5,r1
	mov.l	r14,@-r15
	add	#-4,r15
	.align 2
.L14:
	mov.l	@r1,r8
	dt	r2
	mov.l	@(4,r1),r0
	add	#8,r1
	or	r8,r3
	bf.s	.L14
	or	r0,r7
	or	r7,r3
	mov.l	.L19,r7
	tst	r3,r3
	sub	r5,r6
	movrt	r1
	mov.l	r1,@r15
	add	#-8,r6
	mov.l	@r15,r1
	shlr2	r6
	mov	#0,r12
	mov	#0,r9
	mov	r1,r8
	shll	r1
	subc	r0,r0
	clrt
	mov	#0,r1
	negc	r8,r8
	negc	r0,r0
	shlr	r6
	add	#1,r6
	.align 2
.L15:
	mov.l	@(4,r7),r3
	clrt
	mov.l	@(4,r5),r14
	mov	#0,r10
	mov	#0,r13
	mov.l	@r7,r2
	mov.l	@r5,r11
	add	#8,r7
	subc	r14,r3
	subc	r13,r10
	clrt
	add	#8,r5
	subc	r1,r3
	subc	r12,r10
	clrt
	mov	#0,r1
	subc	r11,r2
	mov	#0,r12
	subc	r12,r1
	cmp/gt	r10,r9
	and	r8,r3
	subc	r10,r10
	mov.l	r3,@(4,r4)
	clrt
	addc	r10,r2
	addc	r10,r1
	shll	r1
	and	r0,r2
	movt	r1
	mov.l	r2,@r4
	dt	r6
	bf.s	.L15
	add	#8,r4
	add	#4,r15
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts	
	mov.l	@r15+,r8
.L20:
	.align 2
.L19:
	.long	_p521_sc_n
	.size	_p521_scalar_negate, .-_p521_scalar_negate
	.align 1
	.align 2
	.type	_p521_scalar_set_b66, @function
_p521_scalar_set_b66:
	mov.l	r8,@-r15
	mov	#8,r7
	mov.l	r9,@-r15
	mov	r5,r9
	mov.l	r10,@-r15
	mov	r5,r10
	mov.l	r11,@-r15
	add	#58,r10
	mov.l	r12,@-r15
	mov	r6,r11
	mov.l	r13,@-r15
	mov	r10,r1
	mov.l	r14,@-r15
	sts.l	pr,@-r15
	add	#-80,r15
	add	#-80,r15
	mov	r15,r8
	mov.l	r4,@(12,r15)
	add	#16,r8
	mov	r8,r3
	.align 2
.L22:
	mov.b	@(4,r1),r2
	dt	r7
	mov.b	@(5,r1),r6
	add	#-8,r1
	shll16	r2
	mov.b	@(15,r1),r5
	extu.b	r6,r6
	shll8	r2
	shll16	r6
	or	r2,r6
	mov.b	@(14,r1),r2
	extu.b	r5,r5
	extu.b	r2,r2
	swap.b	r2,r2
	or	r6,r2
	mov.b	@(9,r1),r6
	or	r2,r5
	mov.b	@(8,r1),r2
	extu.b	r6,r6
	mov.l	r5,@(4,r3)
	shll16	r2
	shll8	r2
	shll16	r6
	or	r2,r6
	mov.b	@(10,r1),r2
	extu.b	r2,r2
	swap.b	r2,r2
	or	r6,r2
	mov.b	@(11,r1),r6
	extu.b	r6,r6
	or	r6,r2
	mov.l	r2,@r3
	bf.s	.L22
	add	#8,r3
	mov.b	@r9,r7
	mov.b	@(1,r9),r1
	extu.b	r7,r7
	extu.b	r1,r1
	swap.b	r7,r7
	or	r1,r7
	mov	r7,r2
	shlr8	r2
	shlr	r2
	mov.l	r7,@(68,r8)
	clrt
	mov	#0,r1
	movt	r4
	mov.l	r1,@(64,r8)
	mov.l	r2,@(4,r15)
	tst	r11,r11
	bf.s	.L53
	mov.l	r4,@r15
	bra	.L43
	nop
.L53:
	mov.l	.L48,r1
	mov	r8,r4
	jsr	@r1
	mov.l	r1,@(8,r15)
	mov.l	@r15,r1
	tst	r1,r1
	bf.s	.L42
	mov.l	@(4,r15),r2
	bra	.L44
	tst	r2,r2
.L42:
	movrt	r1
.L54:
	or	r0,r1
	mov.l	r1,@r11
	mov.b	@r9,r7
	mov.b	@(1,r9),r9
	extu.b	r7,r7
	extu.b	r9,r9
	swap.b	r7,r7
	or	r9,r7
	mov	r7,r2
	shlr8	r2
	shlr	r2
	clrt
	mov.l	r2,@(4,r15)
	movt	r4
	mov.l	r4,@r15
.L23:
	mov	r15,r9
	mov	#8,r3
	add	#88,r9
	mov	r9,r2
	.align 2
.L24:
	mov.b	@(4,r10),r1
	dt	r3
	mov.b	@(5,r10),r6
	add	#-8,r10
	shll16	r1
	mov.b	@(15,r10),r5
	extu.b	r6,r6
	shll8	r1
	shll16	r6
	or	r1,r6
	mov.b	@(14,r10),r1
	extu.b	r5,r5
	extu.b	r1,r1
	swap.b	r1,r1
	or	r6,r1
	mov.b	@(9,r10),r6
	or	r1,r5
	mov.b	@(8,r10),r1
	extu.b	r6,r6
	mov.l	r5,@(4,r2)
	shll16	r1
	shll8	r1
	shll16	r6
	or	r1,r6
	mov.b	@(10,r10),r1
	extu.b	r1,r1
	swap.b	r1,r1
	or	r6,r1
	mov.b	@(11,r10),r6
	extu.b	r6,r6
	or	r6,r1
	mov.l	r1,@r2
	bf.s	.L24
	add	#8,r2
	mov	#0,r1
	mov.l	.L46,r11
	mov.l	r1,@(64,r9)
	movi20	#511,r1
	and	r1,r7
	mov	r9,r10
	mov.l	r7,@(68,r9)
	mov	#0,r1
	mov	#0,r7
	mov	#5,r12
	.align 2
.L25:
	mov.l	@(4,r11),r2
	clrt
	mov.l	@(4,r15),r4
	mov	#0,r13
	mov.l	@r15,r0
	mov.l	@r11,r3
	mov	r2,r6
	dmulu.l	r4,r2
	mov.l	@(4,r10),r14
	mulr	r0,r6
	sts	macl,r5
	sts	mach,r2
	dmulu.l	r4,r3
	add	r6,r2
	mov	r3,r6
	mov	#0,r4
	mulr	r0,r6
	sts	mach,r3
	sts	macl,r0
	add	r6,r3
	addc	r0,r2
	mov.l	@r10,r0
	mov	#0,r6
	addc	r6,r4
	clrt
	add	#8,r10
	addc	r14,r5
	addc	r13,r6
	clrt
	addc	r7,r5
	addc	r1,r6
	clrt
	mov	#0,r1
	addc	r0,r2
	mov	#0,r7
	addc	r1,r7
	clrt
	addc	r6,r2
	addc	r1,r7
	mov	r10,r1
	clrt
	add	#-8,r1
	mov.l	r2,@r1
	addc	r4,r3
	mov	#0,r2
	mov.l	r5,@(4,r1)
	mov	#0,r1
	addc	r2,r1
	clrt
	addc	r3,r7
	addc	r2,r1
	dt	r12
	bf.s	.L25
	add	#8,r11
	movi20	#128,r5
	mov	#4,r4
	add	r15,r5
	mov	r1,r6
	mov	r7,r2
.L26:
	mov.l	@(4,r5),r7
	clrt
	mov.l	@r5,r1
	mov	#0,r3
	add	#8,r5
	addc	r2,r7
	addc	r6,r3
	clrt
	mov	#0,r2
	addc	r3,r1
	mov	r5,r3
	mov	#0,r6
	add	#-8,r3
	addc	r6,r2
	mov.l	r1,@r3
	dt	r4
	bf.s	.L26
	mov.l	r7,@(4,r3)
	mov.l	@(8,r15),r1
	jsr	@r1
	mov	r9,r4
	mov.l	.L47,r1
	mov	r0,r6
	mov.l	@(12,r15),r4
	jsr	@r1
	mov	r9,r5
	mov	#0,r0
	mov	r9,r2
	mov	#18,r1
.L28:
	dt	r1
	bf.s	.L28
	mov.l	r0,@r2+
	mov	#0,r0
	mov	r8,r2
	mov	#18,r1
.L31:
	dt	r1
	bf.s	.L31
	mov.l	r0,@r2+
	add	#80,r15
	add	#80,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r14
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts	
	mov.l	@r15+,r8
	.align 1
.L44:
	bra	.L54
	movrt	r1
	.align 1
.L43:
	mov.l	.L48,r5
	bra	.L23
	mov.l	r5,@(8,r15)
.L49:
	.align 2
.L48:
	.long	_p521_sc_gte_n
.L46:
	.long	_p521_sc_nc
.L47:
	.long	_p521_sc_csub_n
	.size	_p521_scalar_set_b66, .-_p521_scalar_set_b66
	.align 1
	.align 2
	.global	_w1435_subb
	.type	_w1435_subb, @function
_w1435_subb:
	mov.l	r8,@-r15
	clrt
	mov.l	@(8,r15),r3
	mov	r7,r2
	mov.l	@(16,r15),r8
	mov	#0,r7
	mov	#0,r1
	mov.l	@(12,r15),r0
	subc	r3,r2
	subc	r7,r1
	mov	r2,r7
	clrt
	mov	r1,r3
	subc	r8,r7
	mov	r6,r2
	subc	r0,r3
	mov.l	@(4,r15),r0
	clrt
	mov	#0,r6
	mov	#0,r1
	mov.l	r7,@(4,r4)
	subc	r0,r2
	subc	r6,r1
	mov	#0,r8
	cmp/gt	r3,r8
	subc	r6,r6
	clrt
	addc	r6,r2
	addc	r6,r1
	mov.l	r2,@r4
	shll	r1
	mov.l	r8,@r5
	movt	r1
	mov.l	@r15+,r8
	rts	
	mov.l	r1,@(4,r5)
	.size	_w1435_subb, .-_w1435_subb
	.align 1
	.align 2
	.global	_w1435_addc
	.type	_w1435_addc, @function
_w1435_addc:
	mov.l	@(12,r15),r0
	clrt
	mov.l	@(4,r15),r2
	mov	#0,r1
	mov.l	@(8,r15),r3
	addc	r0,r2
	addc	r3,r1
	mov	r7,r3
	clrt
	mov	#0,r0
	mov	r2,r7
	addc	r3,r7
	mov	r1,r3
	addc	r0,r3
	mov.l	@r15,r0
	clrt
	mov	r6,r2
	mov	#0,r1
	mov	#0,r6
	mov.l	r7,@(4,r4)
	addc	r0,r2
	addc	r6,r1
	clrt
	addc	r3,r2
	addc	r6,r1
	mov.l	r2,@r4
	mov.l	r1,@(4,r5)
	mov	#0,r1
	rts	
	mov.l	r1,@r5
	.size	_w1435_addc, .-_w1435_addc
	.align 1
	.align 2
	.global	_w1435_add3
	.type	_w1435_add3, @function
_w1435_add3:
	mov.l	r8,@-r15
	clrt
	mov.l	@(16,r15),r3
	mov	#0,r0
	mov.l	@(8,r15),r1
	mov	#0,r2
	mov.l	@(12,r15),r8
	addc	r3,r1
	mov	r7,r3
	addc	r0,r2
	clrt
	mov	r2,r7
	addc	r1,r3
	mov.l	@(4,r15),r2
	addc	r0,r7
	mov.l	r3,@(4,r4)
	clrt
	mov	#0,r1
	addc	r8,r2
	mov.l	@r15+,r8
	addc	r0,r1
	clrt
	addc	r6,r2
	addc	r0,r1
	clrt
	mov	#0,r6
	addc	r7,r2
	addc	r6,r1
	mov.l	r2,@r4
	mov.l	r1,@(4,r5)
	mov	#0,r1
	rts	
	mov.l	r1,@r5
	.size	_w1435_add3, .-_w1435_add3
	.align 1
	.align 2
	.global	_w1435_is_zero
	.type	_w1435_is_zero, @function
_w1435_is_zero:
	mov	#0,r2
	mov	#0,r3
	mov	#9,r1
	.align 2
.L61:
	mov.l	@r4,r6
	dt	r1
	mov.l	@(4,r4),r7
	add	#8,r4
	or	r6,r2
	bf.s	.L61
	or	r7,r3
	or	r3,r2
	tst	r2,r2
	rts	
	movt	r0
	.size	_w1435_is_zero, .-_w1435_is_zero
	.align 1
	.align 2
	.global	_w1435_is_one
	.type	_w1435_is_one, @function
_w1435_is_one:
	mov.l	@(4,r4),r0
	mov	#1,r3
	mov.l	@r4,r2
	mov	#8,r6
	add	#8,r4
	xor	r0,r3
	.align 2
.L64:
	mov.l	@r4,r7
	dt	r6
	mov.l	@(4,r4),r1
	add	#8,r4
	or	r2,r7
	or	r3,r1
	mov	r7,r2
	bf.s	.L64
	mov	r1,r3
	tst	r7,r7
	bf	.L66
	tst	r1,r1
.L66:
	rts	
	movt	r0
	.size	_w1435_is_one, .-_w1435_is_one
	.align 1
	.align 2
	.global	_w1435_is_even
	.type	_w1435_is_even, @function
_w1435_is_even:
	mov.l	@(4,r4),r0
	tst	#1,r0
	rts	
	movt	r0
	.size	_w1435_is_even, .-_w1435_is_even
	.align 1
	.align 2
	.global	_w1435_is_high
	.type	_w1435_is_high, @function
_w1435_is_high:
	mov.l	r8,@-r15
	mov	#0,r0
	mov.l	r9,@-r15
	mov	#0,r6
	mov.l	.L72,r3
	mov	#0,r9
	mov.l	r10,@-r15
	mov	#9,r7
	mov.l	r11,@-r15
	.align 2
.L69:
	mov.l	@(4,r3),r2
	clrt
	mov.l	@(4,r4),r10
	mov	#0,r1
	mov	#0,r11
	mov.l	@r3,r8
	mov.l	@r4,r5
	add	#8,r3
	subc	r10,r2
	subc	r11,r1
	clrt
	add	#8,r4
	subc	r0,r2
	subc	r9,r1
	cmp/gt	r1,r6
	mov	#0,r2
	subc	r9,r9
	mov	r8,r1
	clrt
	mov	#0,r8
	subc	r5,r1
	mov	r9,r0
	subc	r8,r2
	clrt
	addc	r1,r9
	addc	r2,r0
	shll	r0
	movt	r0
	dt	r7
	bf.s	.L69
	mov	#0,r9
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts	
	mov.l	@r15+,r8
.L73:
	.align 2
.L72:
	.long	_p521_sc_half_n
	.size	_w1435_is_high, .-_w1435_is_high
	.align 1
	.align 2
	.global	_w1435_eq
	.type	_w1435_eq, @function
_w1435_eq:
	mov.l	r8,@-r15
	mov	#0,r6
	mov	#0,r7
	mov	#9,r3
	.align 2
.L75:
	mov.l	@r4,r2
	dt	r3
	mov.l	@(4,r4),r1
	add	#8,r4
	mov.l	@r5,r8
	mov.l	@(4,r5),r0
	add	#8,r5
	xor	r8,r2
	xor	r0,r1
	or	r6,r2
	or	r7,r1
	mov	r2,r6
	bf.s	.L75
	mov	r1,r7
	tst	r2,r2
	bf	.L77
	tst	r1,r1
.L77:
	movt	r0
	rts	
	mov.l	@r15+,r8
	.size	_w1435_eq, .-_w1435_eq
	.align 1
	.align 2
	.global	_w1435_cond_negate
	.type	_w1435_cond_negate, @function
_w1435_cond_negate:
	mov.l	r8,@-r15
	mov.l	r9,@-r15
	mov	r5,r9
	mov.l	r10,@-r15
	mov	r4,r5
	mov.l	r11,@-r15
	mov	#-1,r11
	mov.l	r12,@-r15
	mov	#-1,r12
	mov.l	r13,@-r15
	mov	r4,r13
	sts.l	pr,@-r15
	mov.l	.L89,r1
	add	#-76,r15
	mov	r15,r10
	add	#4,r10
	jsr	@r1
	mov	r10,r4
	mov.l	r9,@r15
	mov	#9,r6
	mov.l	@r15,r1
	mov	r13,r4
	mov	r10,r7
	mov	r1,r5
	shll	r1
	subc	r8,r8
	clrt
	addc	r5,r12
	addc	r8,r11
	clrt
	negc	r5,r5
	negc	r8,r8
	.align 2
.L80:
	mov.l	@r4,r3
	dt	r6
	mov.l	@(4,r4),r1
	add	#8,r4
	mov.l	@r7,r13
	mov	r4,r0
	mov.l	@(4,r7),r2
	and	r11,r3
	and	r12,r1
	and	r8,r13
	and	r5,r2
	add	#-8,r0
	or	r13,r3
	or	r2,r1
	mov.l	r3,@r0
	mov.l	r1,@(4,r0)
	bf.s	.L80
	add	#8,r7
	mov	#0,r0
	mov	r10,r2
	mov	#18,r1
.L82:
	dt	r1
	bf.s	.L82
	mov.l	r0,@r2+
	tst	r9,r9
	bf.s	.L88
	mov	#-1,r0
	mov	#1,r0
.L88:
	add	#76,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts	
	mov.l	@r15+,r8
.L90:
	.align 2
.L89:
	.long	_p521_scalar_negate
	.size	_w1435_cond_negate, .-_w1435_cond_negate
	.align 1
	.align 2
	.global	_w1435_negate
	.type	_w1435_negate, @function
_w1435_negate:
	mov.l	.L92,r1
	jmp	@r1
	nop
.L93:
	.align 2
.L92:
	.long	_p521_scalar_negate
	.size	_w1435_negate, .-_w1435_negate
	.align 1
	.align 2
	.global	_w1435_cmov
	.type	_w1435_cmov, @function
_w1435_cmov:
	mov.l	r8,@-r15
	mov	#9,r7
	mov.l	r9,@-r15
	mov	#-1,r9
	mov.l	r10,@-r15
	mov	#-1,r10
	mov.l	r11,@-r15
	add	#-4,r15
	mov.l	r6,@r15
	mov.l	@r15,r1
	mov	r1,r8
	shll	r1
	subc	r0,r0
	clrt
	addc	r8,r10
	addc	r0,r9
	clrt
	negc	r8,r8
	negc	r0,r0
	.align 2
.L95:
	mov.l	@r4,r2
	dt	r7
	mov.l	@(4,r4),r1
	add	#8,r4
	mov.l	@r5,r11
	mov	r4,r6
	mov.l	@(4,r5),r3
	and	r9,r2
	and	r10,r1
	and	r0,r11
	and	r8,r3
	add	#-8,r6
	or	r11,r2
	or	r3,r1
	mov.l	r2,@r6
	mov.l	r1,@(4,r6)
	bf.s	.L95
	add	#8,r5
	add	#4,r15
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts	
	mov.l	@r15+,r8
	.size	_w1435_cmov, .-_w1435_cmov
	.align 1
	.align 2
	.global	_w1435_set_b66
	.type	_w1435_set_b66, @function
_w1435_set_b66:
	mov.l	.L99,r1
	jmp	@r1
	nop
.L100:
	.align 2
.L99:
	.long	_p521_scalar_set_b66
	.size	_w1435_set_b66, .-_w1435_set_b66
	.align 1
	.align 2
	.global	_w1435_set_b66_sk
	.type	_w1435_set_b66_sk, @function
_w1435_set_b66_sk:
	mov.l	r8,@-r15
	mov	#0,r1
	mov.l	r9,@-r15
	mov.l	r10,@-r15
	mov.l	r11,@-r15
	mov.l	r12,@-r15
	mov	r4,r12
	sts.l	pr,@-r15
	add	#-8,r15
	mov.l	r1,@r15
	mov.l	.L106,r1
	jsr	@r1
	mov	r15,r6
	mov.l	@r15,r1
	mov	r12,r5
	mov	#0,r3
	mov	r12,r7
	add	#72,r5
	tst	r1,r1
	mov	#0,r6
	movt	r11
	mov	r12,r1
	mov	#9,r2
	.align 2
.L102:
	mov.l	@r1,r0
	dt	r2
	mov.l	@(4,r1),r4
	add	#8,r1
	or	r0,r3
	bf.s	.L102
	or	r4,r6
	or	r6,r3
	mov.l	.L107,r6
	tst	r3,r3
	mov	#-1,r10
	movrt	r1
	and	r1,r11
	mov	r11,r0
	xor	#1,r0
	mov.l	r0,@(4,r15)
	mov	#-1,r0
	mov.l	@(4,r15),r1
	sub	r12,r5
	add	#-8,r5
	shlr2	r5
	mov	r1,r9
	shll	r1
	subc	r8,r8
	clrt
	addc	r9,r0
	addc	r8,r10
	clrt
	negc	r9,r9
	negc	r8,r8
	shlr	r5
	add	#1,r5
	.align 2
.L103:
	mov.l	@r7,r3
	dt	r5
	mov.l	@(4,r7),r1
	add	#8,r7
	mov.l	@r6,r12
	mov	r7,r4
	mov.l	@(4,r6),r2
	and	r10,r3
	and	r0,r1
	and	r8,r12
	and	r9,r2
	add	#-8,r4
	or	r12,r3
	or	r2,r1
	mov.l	r3,@r4
	mov.l	r1,@(4,r4)
	bf.s	.L103
	add	#8,r6
	mov	r11,r0
	add	#8,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts	
	mov.l	@r15+,r8
.L108:
	.align 2
.L106:
	.long	_p521_scalar_set_b66
.L107:
	.long	_p521_scalar_zero
	.size	_w1435_set_b66_sk, .-_w1435_set_b66_sk
	.align 1
	.align 2
	.global	_w1435_sc_add
	.type	_w1435_sc_add, @function
_w1435_sc_add:
	mov.l	r8,@-r15
	mov	#0,r2
	mov.l	r9,@-r15
	mov	r4,r8
	mov.l	r10,@-r15
	mov	#9,r4
	mov.l	r11,@-r15
	mov	#0,r11
	mov.l	r12,@-r15
	mov.l	r13,@-r15
	sts.l	pr,@-r15
	add	#-72,r15
	mov	r15,r9
	mov	r15,r7
	.align 2
.L110:
	mov.l	@(4,r5),r3
	clrt
	mov.l	@(4,r6),r12
	mov	#0,r0
	mov	#0,r13
	mov.l	@r6,r10
	mov.l	@r5,r1
	add	#8,r6
	addc	r12,r3
	addc	r13,r0
	clrt
	add	#8,r5
	addc	r2,r3
	addc	r11,r0
	mov.l	r3,@(4,r7)
	clrt
	mov	#0,r2
	addc	r10,r1
	mov	#0,r11
	addc	r11,r2
	clrt
	mov	#0,r10
	addc	r0,r1
	addc	r10,r2
	mov.l	r1,@r7
	dt	r4
	bf.s	.L110
	add	#8,r7
	mov.l	.L116,r0
	jsr	@r0
	mov	r15,r4
	mov.l	.L117,r1
	mov	r0,r6
	mov	r15,r5
	jsr	@r1
	mov	r8,r4
	mov	#0,r0
	mov	r15,r2
	mov	#18,r1
.L112:
	dt	r1
	bf.s	.L112
	mov.l	r0,@r2+
	add	#72,r15
	lds.l	@r15+,pr
	mov.l	@r15+,r13
	mov.l	@r15+,r12
	mov.l	@r15+,r11
	mov.l	@r15+,r10
	mov.l	@r15+,r9
	rts	
	mov.l	@r15+,r8
.L118:
	.align 2
.L116:
	.long	_p521_sc_gte_n
.L117:
	.long	_p521_sc_csub_n
	.size	_w1435_sc_add, .-_w1435_sc_add
	.align 1
	.align 2
	.global	_w1435_fe_equal
	.type	_w1435_fe_equal, @function
_w1435_fe_equal:
	mov.l	r8,@-r15
	mov	#20,r1
	sts.l	pr,@-r15
	mov.l	.L130,r8
	add	#-84,r15
	add	#-84,r15
	mov	r4,r7
	mov	r15,r3
	mov	r15,r2
	.align 2
.L120:
	mov.l	@r7+,r6
	mov	r8,r0
	dt	r1
	sub	r6,r0
	bf.s	.L120
	mov.l	r0,@r2+
	mov.l	@(80,r4),r2
	mov.l	.L131,r1
	sub	r2,r1
	mov.l	r1,@(80,r15)
	mov	#21,r2
	.align 2
.L121:
	mov.l	@r3+,r1
	dt	r2
	mov.l	@r5+,r6
	mov	r3,r7
	add	#-64,r7
	add	r6,r1
	bf.s	.L121
	mov.l	r1,@(60,r7)
	mov.l	.L132,r1
	mov	r15,r8
	add	#84,r8
	mov	r15,r5
	mov	#11,r6
	jsr	@r1
	mov	r8,r4
	mov.l	@(80,r8),r1
	mov	#0,r7
	mov.l	.L136,r2
	mov	#20,r3
	mov.l	.L135,r6
	and	r1,r2
	mov.l	r2,@(80,r8)
	mov	#-21,r2
	shld	r2,r1
	mov.l	@r8,r2
	mov	r6,r4
	add	r2,r1
	mov	r8,r2
	mov.l	r1,@r8
	.align 2
.L122:
	mov	#-25,r5
	mov	r1,r0
	shld	r5,r1
	mov.l	@(4,r2),r5
	and	r4,r0
	dt	r3
	add	r5,r1
	mov.l	r1,@(4,r2)
	or	r0,r7
	mov.l	r0,@r2+
	bf.s	.L122
	and	r0,r6
	mov.l	@(80,r8),r3
	mov	#0,r0
	mov	#21,r1
	mov	r8,r2
.L124:
	dt	r1
	bf.s	.L124
	mov.l	r0,@r2+
	mov.l	.L135,r1
	or	r3,r7
	mov.l	.L136,r2
	cmp/eq	r1,r6
	movt	r1
	cmp/eq	r2,r3
	movt	r2
	tst	r7,r7
	and	r2,r1
	movt	r0
	or	r1,r0
	add	#84,r15
	add	#84,r15
	lds.l	@r15+,pr
	rts	
	mov.l	@r15+,r8
.L137:
	.align 2
.L130:
	.long	134217724
.L131:
	.long	8388604
.L132:
	.long	___movmem
.L136:
	.long	2097151
.L135:
	.long	33554431
	.size	_w1435_fe_equal, .-_w1435_fe_equal
	.align 1
	.align 2
	.global	_w1435_fe_cmov
	.type	_w1435_fe_cmov, @function
_w1435_fe_cmov:
	add	#-4,r15
	mov.l	r6,@r15
	mov	#21,r3
	mov.l	@r15,r6
	mov	r6,r0
	neg	r6,r6
	add	#-1,r0
	.align 2
.L139:
	mov.l	@r4+,r1
	dt	r3
	mov.l	@r5+,r2
	mov	r4,r7
	add	#-64,r7
	and	r0,r1
	and	r6,r2
	or	r2,r1
	bf.s	.L139
	mov.l	r1,@(60,r7)
	rts	
	add	#4,r15
	.size	_w1435_fe_cmov, .-_w1435_fe_cmov
	.section	.rodata
	.align 2
	.type	_p521_sc_half_n, @object
	.size	_p521_sc_half_n, 72
_p521_sc_half_n:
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
	.align 2
	.type	_p521_sc_nc, @object
	.size	_p521_sc_nc, 40
_p521_sc_nc:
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
	.align 2
	.type	_p521_sc_n, @object
	.size	_p521_sc_n, 72
_p521_sc_n:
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
	.align 2
	.type	_p521_scalar_zero, @object
	.size	_p521_scalar_zero, 72
_p521_scalar_zero:
	.zero	72
	.ident	"GCC: (GCC 13.2.0-3ubuntu1 Debian 8ubuntu1) 13.2.0"
