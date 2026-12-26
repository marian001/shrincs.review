// armv7_clang_18.1_O2
// compiler: Ubuntu clang version 18.1.3 (1ubuntu1)
// cmd: clang-18 -ffreestanding -nostdinc -isystem /home/marian/.hermes/cache/scratch/w1392/shimc --target=armv7-linux-gnueabihf -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/include -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/src -I/home/marian/.hermes/cache/scratch/w1373/repo/src -S -o - /home/marian/.hermes/cache/scratch/w1435/probe_full.c -O2
// source: rbitcoin-org/libsecp521r1 @ 5576d1da62415864b2046e0e208ad63f89d95258, unmodified p521/src/scalar_impl.h + field_impl.h
// rc=0
	.text
	.syntax unified
	.eabi_attribute	67, "2.09"	@ Tag_conformance
	.eabi_attribute	6, 10	@ Tag_CPU_arch
	.eabi_attribute	7, 65	@ Tag_CPU_arch_profile
	.eabi_attribute	8, 1	@ Tag_ARM_ISA_use
	.eabi_attribute	9, 2	@ Tag_THUMB_ISA_use
	.fpu	vfpv3-d16
	.eabi_attribute	34, 1	@ Tag_CPU_unaligned_access
	.eabi_attribute	15, 1	@ Tag_ABI_PCS_RW_data
	.eabi_attribute	16, 1	@ Tag_ABI_PCS_RO_data
	.eabi_attribute	17, 2	@ Tag_ABI_PCS_GOT_use
	.eabi_attribute	20, 1	@ Tag_ABI_FP_denormal
	.eabi_attribute	21, 0	@ Tag_ABI_FP_exceptions
	.eabi_attribute	23, 3	@ Tag_ABI_FP_number_model
	.eabi_attribute	24, 1	@ Tag_ABI_align_needed
	.eabi_attribute	25, 1	@ Tag_ABI_align_preserved
	.eabi_attribute	28, 1	@ Tag_ABI_VFP_args
	.eabi_attribute	38, 1	@ Tag_ABI_FP_16bit_format
	.eabi_attribute	18, 4	@ Tag_ABI_PCS_wchar_t
	.eabi_attribute	26, 2	@ Tag_ABI_enum_size
	.eabi_attribute	14, 0	@ Tag_ABI_PCS_R9_use
	.file	"probe_full.c"
	.globl	w1435_subb                      @ -- Begin function w1435_subb
	.p2align	2
	.type	w1435_subb,%function
	.code	32                              @ @w1435_subb
w1435_subb:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r12, [sp, #32]
	mov	r7, #0
	ldr	lr, [sp, #24]
	ldr	r4, [sp, #36]
	adds	r5, lr, r12
	ldr	r6, [sp, #28]
	adc	r4, r4, #0
	subs	r2, r2, r5
	rsc	r5, r4, #0
	subs	r3, r3, r6
	sbc	r6, r7, #0
	adds	r3, r3, r5, asr #31
	strd	r2, r3, [r0]
	asr	r0, r5, #31
	adc	r0, r0, r6
	lsr	r6, r0, #31
	strd	r6, r7, [r1]
	pop	{r4, r5, r6, r7, r11, pc}
.Lfunc_end0:
	.size	w1435_subb, .Lfunc_end0-w1435_subb
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_addc                      @ -- Begin function w1435_addc
	.p2align	2
	.type	w1435_addc,%function
	.code	32                              @ @w1435_addc
w1435_addc:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	ldr	r4, [sp, #16]
	mov	r5, #0
	ldr	r6, [sp, #24]
	adds	r2, r4, r2
	ldr	r12, [sp, #28]
	ldr	lr, [sp, #20]
	adc	r4, r5, #0
	adds	r2, r2, r6
	adc	r6, r4, r12
	adds	r3, lr, r3
	adc	r4, r5, #0
	adds	r3, r3, r6
	adc	r4, r4, #0
	strd	r2, r3, [r0]
	strd	r4, r5, [r1]
	pop	{r4, r5, r6, pc}
.Lfunc_end1:
	.size	w1435_addc, .Lfunc_end1-w1435_addc
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_add3                      @ -- Begin function w1435_add3
	.p2align	2
	.type	w1435_add3,%function
	.code	32                              @ @w1435_add3
w1435_add3:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	ldr	r4, [sp, #20]
	mov	r5, #0
	ldr	r6, [sp, #28]
	adds	r3, r4, r3
	ldr	r12, [sp, #16]
	adc	r4, r5, #0
	adds	r3, r3, r6
	ldr	lr, [sp, #24]
	adc	r4, r4, #0
	adds	r2, r12, r2
	adc	r6, r5, #0
	adds	r2, r2, lr
	adcs	r3, r3, r6
	adc	r4, r4, #0
	strd	r2, r3, [r0]
	strd	r4, r5, [r1]
	pop	{r4, r5, r6, pc}
.Lfunc_end2:
	.size	w1435_add3, .Lfunc_end2-w1435_add3
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_is_zero                   @ -- Begin function w1435_is_zero
	.p2align	2
	.type	w1435_is_zero,%function
	.code	32                              @ @w1435_is_zero
w1435_is_zero:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	ldm	r0, {r1, r12}
	ldr	r3, [r0, #8]
	ldr	r5, [r0, #16]
	orr	r1, r3, r1
	ldr	r6, [r0, #24]
	orr	r1, r1, r5
	ldr	r3, [r0, #32]
	orr	r1, r1, r6
	ldr	r5, [r0, #40]
	orr	r1, r1, r3
	ldr	r6, [r0, #48]
	orr	r1, r1, r5
	ldr	r3, [r0, #56]
	orr	r1, r1, r6
	ldr	r2, [r0, #12]
	orr	r1, r1, r3
	ldr	r5, [r0, #64]
	ldr	r3, [r0, #20]
	orr	r2, r2, r12
	orr	r1, r1, r5
	ldr	lr, [r0, #52]
	orr	r2, r2, r3
	ldr	r4, [r0, #60]
	ldr	r6, [r0, #44]
	ldr	r5, [r0, #36]
	ldr	r3, [r0, #68]
	ldr	r0, [r0, #28]
	orr	r0, r2, r0
	orr	r0, r0, r5
	orr	r0, r0, r6
	orr	r0, r0, lr
	orr	r0, r0, r4
	orr	r0, r0, r3
	orr	r0, r0, r1
	clz	r0, r0
	lsr	r0, r0, #5
	pop	{r4, r5, r6, pc}
.Lfunc_end3:
	.size	w1435_is_zero, .Lfunc_end3-w1435_is_zero
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_is_one                    @ -- Begin function w1435_is_one
	.p2align	2
	.type	w1435_is_one,%function
	.code	32                              @ @w1435_is_one
w1435_is_one:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, lr}
	push	{r4, r5, r6, lr}
	ldr	r1, [r0, #12]
	ldr	r4, [r0, #20]
	ldm	r0, {r2, r3, lr}
	orr	r1, r1, r3
	orr	r1, r1, r4
	ldr	r5, [r0, #28]
	eor	r2, r2, #1
	ldr	r3, [r0, #36]
	orr	r2, lr, r2
	orr	r1, r1, r5
	ldr	r4, [r0, #44]
	orr	r1, r1, r3
	ldr	r5, [r0, #52]
	orr	r1, r1, r4
	ldr	r3, [r0, #60]
	orr	r1, r1, r5
	ldr	r4, [r0, #68]
	orr	r1, r1, r3
	ldr	r12, [r0, #56]
	orr	r6, r1, r4
	ldr	r4, [r0, #16]
	ldr	r5, [r0, #48]
	orr	r2, r2, r4
	ldr	r3, [r0, #40]
	ldr	r1, [r0, #32]
	ldr	r4, [r0, #64]
	ldr	r0, [r0, #24]
	orr	r0, r2, r0
	orr	r0, r0, r1
	orr	r0, r0, r3
	orr	r0, r0, r5
	orr	r0, r0, r12
	orr	r0, r0, r4
	orr	r0, r0, r6
	clz	r0, r0
	lsr	r0, r0, #5
	pop	{r4, r5, r6, pc}
.Lfunc_end4:
	.size	w1435_is_one, .Lfunc_end4-w1435_is_one
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_is_even                   @ -- Begin function w1435_is_even
	.p2align	2
	.type	w1435_is_even,%function
	.code	32                              @ @w1435_is_even
w1435_is_even:
	.fnstart
@ %bb.0:
	ldr	r0, [r0]
	mov	r1, #1
	bic	r0, r1, r0
	bx	lr
.Lfunc_end5:
	.size	w1435_is_even, .Lfunc_end5-w1435_is_even
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_is_high                   @ -- Begin function w1435_is_high
	.p2align	2
	.type	w1435_is_high,%function
	.code	32                              @ @w1435_is_high
w1435_is_high:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, lr}
	push	{r4, r5, r6, r7, r8, lr}
	ldm	r0, {r2, r3, r12, lr}
	movw	r4, #12804
	movt	r4, #18588
	cmp	r2, r4
	mov	r2, #0
	mvnhi	r2, #0
	movw	r6, #56207
	subs	r4, r2, r3
	movt	r6, #23991
	sbc	r5, r2, #0
	adds	r4, r4, r6
	adc	r4, r5, #0
	mov	r1, r0
	mov	r0, #0
	ldr	r7, [r1, #16]
	adds	r6, r12, r4, lsr #31
	movw	r4, #9175
	adc	r5, r0, #0
	movt	r4, #17614
	subs	r6, r4, r6
	movw	r4, #58588
	rscs	r6, r5, #0
	movt	r4, #7642
	mov	r6, #0
	ldr	r2, [r1, #20]
	movwlo	r6, #1
	cmp	r6, #0
	mvnne	r6, #0
	subs	r5, r6, lr
	sbc	r6, r6, #0
	adds	r5, r5, r4
	adc	r6, r6, #0
	movw	r5, #53992
	movt	r5, #31620
	ldr	r4, [r1, #24]
	adds	r7, r7, r6, lsr #31
	ldr	r8, [r1, #64]
	adc	r6, r0, #0
	subs	r7, r5, r7
	rscs	r7, r6, #0
	movw	r6, #164
	mov	r7, #0
	movt	r6, #49126
	movwlo	r7, #1
	cmp	r7, #0
	mvnne	r7, #0
	subs	r2, r7, r2
	sbc	r7, r7, #0
	adds	r2, r2, r6
	adc	r2, r7, #0
	movw	r6, #52021
	movt	r6, #57239
	ldr	r5, [r1, #28]
	adds	r2, r4, r2, lsr #31
	ldr	r4, [r1, #32]
	adc	r7, r0, #0
	subs	r2, r6, r2
	rscs	r2, r7, #0
	movw	r6, #17345
	mov	r2, #0
	movt	r6, #10435
	movwlo	r2, #1
	cmp	r2, #0
	mvnne	r2, #0
	subs	r7, r2, r5
	sbc	r2, r2, #0
	adds	r7, r7, r6
	adc	r2, r2, #0
	ldr	r5, [r1, #36]
	ldr	r6, [r1, #40]
	adds	r2, r4, r2, lsr #31
	mvn	r4, #2
	mvn	r7, r5
	adc	r5, r0, #0
	subs	r2, r4, r2
	ldr	r4, [r1, #52]
	rscs	r5, r5, #0
	ldr	r2, [r1, #44]
	mov	r5, #0
	ldr	r3, [r1, #60]
	movwlo	r5, #1
	subs	r7, r7, #1
	sbc	r7, r0, #0
	cmp	r5, #0
	moveq	r7, r5
	mvn	r2, r2
	adds	r7, r6, r7, lsr #31
	ldr	r5, [r1, #56]
	adc	r7, r0, #0
	subs	r2, r2, #1
	sbc	r2, r0, #0
	cmp	r7, #0
	moveq	r2, r7
	ldr	r7, [r1, #68]
	ldr	r1, [r1, #48]
	adds	r1, r1, r2, lsr #31
	mvn	r2, r4
	adc	r1, r0, #0
	subs	r2, r2, #1
	sbc	r2, r0, #0
	cmp	r1, #0
	moveq	r2, r1
	adds	r1, r5, r2, lsr #31
	mvn	r2, r3
	adc	r1, r0, #0
	subs	r2, r2, #1
	sbc	r2, r0, #0
	cmp	r1, #0
	moveq	r2, r1
	adds	r1, r8, r2, lsr #31
	adc	r2, r0, #0
	rsbs	r1, r1, #255
	rscs	r1, r2, #0
	mov	r1, #0
	movwlo	r1, #1
	cmp	r1, #0
	mvnne	r1, #0
	subs	r2, r1, r7
	sbcs	r1, r1, #0
	movwlt	r0, #1
	pop	{r4, r5, r6, r7, r8, pc}
.Lfunc_end6:
	.size	w1435_is_high, .Lfunc_end6-w1435_is_high
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_eq                        @ -- Begin function w1435_eq
	.p2align	2
	.type	w1435_eq,%function
	.code	32                              @ @w1435_eq
w1435_eq:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	ldr	r4, [r0, #4]
	ldr	r6, [r1, #4]
	ldr	r5, [r0, #12]
	ldr	r7, [r1, #12]
	eor	r4, r6, r4
	ldr	r6, [r1, #20]
	eor	r5, r7, r5
	ldr	r3, [r0, #8]
	orr	r4, r4, r5
	ldr	r5, [r0, #20]
	ldr	r2, [r1, #8]
	eor	r5, r6, r5
	ldr	r6, [r1, #28]
	orr	r4, r4, r5
	ldr	r5, [r0, #28]
	ldr	r12, [r0]
	eor	r2, r2, r3
	eor	r5, r6, r5
	ldr	r6, [r1, #36]
	orr	r4, r4, r5
	ldr	r5, [r0, #36]
	ldr	lr, [r1]
	eor	r5, r6, r5
	ldr	r6, [r1, #44]
	orr	r4, r4, r5
	ldr	r5, [r0, #44]
	ldr	r3, [r0, #16]
	eor	r7, lr, r12
	eor	r5, r6, r5
	ldr	r6, [r1, #52]
	orr	r4, r4, r5
	ldr	r5, [r0, #52]
	orr	r2, r7, r2
	ldr	r7, [r0, #24]
	eor	r5, r6, r5
	ldr	r6, [r1, #60]
	orr	r4, r4, r5
	ldr	r5, [r0, #60]
	eor	r5, r6, r5
	ldr	r6, [r1, #68]
	orr	r4, r4, r5
	ldr	r5, [r0, #68]
	eor	r5, r6, r5
	ldr	r6, [r1, #16]
	orr	r4, r4, r5
	ldr	r5, [r0, #56]
	eor	r3, r6, r3
	ldr	r6, [r1, #24]
	orr	r2, r2, r3
	ldr	r3, [r0, #32]
	eor	r7, r6, r7
	ldr	r6, [r1, #32]
	orr	r2, r2, r7
	ldr	r7, [r0, #48]
	eor	r3, r6, r3
	ldr	r6, [r0, #64]
	orr	r2, r2, r3
	ldr	r0, [r0, #40]
	ldr	r3, [r1, #40]
	eor	r0, r3, r0
	ldr	r3, [r1, #56]
	orr	r0, r2, r0
	ldr	r2, [r1, #64]
	ldr	r1, [r1, #48]
	eor	r1, r1, r7
	orr	r0, r0, r1
	eor	r1, r3, r5
	orr	r0, r0, r1
	eor	r1, r2, r6
	orr	r0, r0, r1
	orr	r0, r0, r4
	clz	r0, r0
	lsr	r0, r0, #5
	pop	{r4, r5, r6, r7, r11, pc}
.Lfunc_end7:
	.size	w1435_eq, .Lfunc_end7-w1435_eq
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_cond_negate               @ -- Begin function w1435_cond_negate
	.p2align	2
	.type	w1435_cond_negate,%function
	.code	32                              @ @w1435_cond_negate
w1435_cond_negate:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#228
	sub	sp, sp, #228
	mov	r11, r1
	ldm	r0, {r1, r6}
	mov	r9, r0
	ldr	r7, [r0, #12]
	add	r10, sp, #152
	ldr	r3, [r0, #20]
	mov	r12, #0
	ldr	r5, [r0, #8]!
	str	r0, [sp, #144]                  @ 4-byte Spill
	mov	r0, r9
	ldr	r2, [r0, #16]!
	str	r0, [sp, #148]                  @ 4-byte Spill
	mov	r0, r9
	str	r1, [sp, #48]                   @ 4-byte Spill
	orr	r1, r5, r1
	str	r2, [sp, #52]                   @ 4-byte Spill
	orr	r1, r1, r2
	ldr	r2, [r0, #24]!
	str	r0, [sp, #112]                  @ 4-byte Spill
	mov	r0, r9
	str	r2, [sp, #56]                   @ 4-byte Spill
	orr	r1, r1, r2
	ldr	r2, [r0, #32]!
	str	r0, [sp, #120]                  @ 4-byte Spill
	mov	r0, r9
	str	r2, [sp, #60]                   @ 4-byte Spill
	orr	r1, r1, r2
	ldr	r2, [r0, #40]!
	str	r0, [sp, #124]                  @ 4-byte Spill
	mov	r0, r9
	str	r2, [sp, #64]                   @ 4-byte Spill
	orr	r1, r1, r2
	ldr	r2, [r0, #48]!
	str	r0, [sp, #128]                  @ 4-byte Spill
	mov	r0, r9
	str	r2, [sp, #68]                   @ 4-byte Spill
	orr	r1, r1, r2
	ldr	r2, [r0, #56]!
	str	r0, [sp, #132]                  @ 4-byte Spill
	mov	r0, r9
	str	r2, [sp, #72]                   @ 4-byte Spill
	orr	r1, r1, r2
	ldr	r2, [r0, #64]!
	str	r0, [sp, #140]                  @ 4-byte Spill
	ldr	r0, [r9, #28]
	orr	r1, r1, r2
	str	r2, [sp, #136]                  @ 4-byte Spill
	orr	r2, r7, r6
	orr	r2, r2, r3
	str	r0, [sp, #80]                   @ 4-byte Spill
	orr	r2, r2, r0
	ldr	r0, [r9, #36]
	str	r0, [sp, #84]                   @ 4-byte Spill
	orr	r2, r2, r0
	ldr	r0, [r9, #44]
	str	r0, [sp, #88]                   @ 4-byte Spill
	orr	r2, r2, r0
	ldr	r0, [r9, #52]
	str	r0, [sp, #92]                   @ 4-byte Spill
	orr	r2, r2, r0
	ldr	r0, [r9, #60]
	str	r0, [sp, #96]                   @ 4-byte Spill
	orr	r2, r2, r0
	ldr	r0, [r9, #68]
	str	r3, [sp, #116]                  @ 4-byte Spill
	mov	r3, #0
	orr	r2, r2, r0
	str	r0, [sp, #100]                  @ 4-byte Spill
	orrs	r1, r2, r1
	str	r5, [sp, #44]                   @ 4-byte Spill
	movwne	r1, #1
	str	r7, [sp, #108]                  @ 4-byte Spill
	str	r6, [sp, #104]                  @ 4-byte Spill
	add	r0, r10, #8
	str	r1, [sp, #224]
	mov	r2, #0
	ldr	r1, [sp, #224]
	str	r0, [sp, #12]                   @ 4-byte Spill
	add	r0, r10, #16
	str	r0, [sp, #16]                   @ 4-byte Spill
	add	r0, r10, #24
	str	r0, [sp, #20]                   @ 4-byte Spill
	add	r0, r10, #32
	str	r0, [sp, #24]                   @ 4-byte Spill
	add	r0, r10, #40
	str	r0, [sp, #28]                   @ 4-byte Spill
	add	r0, r10, #48
	str	r0, [sp, #32]                   @ 4-byte Spill
	add	r0, r10, #56
	str	r0, [sp, #36]                   @ 4-byte Spill
	add	r0, r10, #64
	str	r0, [sp, #76]                   @ 4-byte Spill
	rsbs	r8, r1, #0
	ldr	lr, .LCPI8_0
	sbc	r7, r12, r1, asr #31
.LPC8_0:
	add	lr, pc, lr
.LBB8_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r5, r9
	mov	r1, lr
	ldr	r4, [r5, r2]!
	ldr	r6, [r1, r2]!
	ldr	r5, [r5, #4]
	ldr	r1, [r1, #4]
	subs	r1, r1, r5
	sbc	r5, r12, #0
	adds	r6, r6, r3
	adc	r3, r3, #0
	subs	r4, r6, r4
	sbc	r3, r3, #0
	and	r4, r4, r8
	str	r4, [r10, r2]
	add	r4, r10, r2
	adds	r1, r1, r3, asr #31
	and	r1, r1, r7
	str	r1, [r4, #4]
	asr	r1, r3, #31
	add	r2, r2, #8
	adc	r1, r1, r5
	cmp	r2, #72
	asr	r3, r1, #31
	bne	.LBB8_1
@ %bb.2:
	str	r11, [sp, #224]
	mov	r2, #0
	ldr	r4, [sp, #224]
	ldr	r0, [sp, #156]
	str	r0, [sp, #8]                    @ 4-byte Spill
	rsbs	lr, r4, #0
	ldr	r1, [sp, #152]
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	str	r11, [sp, #40]                  @ 4-byte Spill
	sbc	r11, r2, r4, asr #31
	subs	r12, r4, #1
	and	r1, r1, lr
	and	r2, r12, r0
	ldr	r0, [sp, #44]                   @ 4-byte Reload
	orr	r1, r2, r1
	str	r1, [r9]
	and	r1, r12, r0
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	ldr	r7, [sp, #120]                  @ 4-byte Reload
	ldr	r6, [sp, #124]                  @ 4-byte Reload
	ldr	r2, [r0]
	ldr	r0, [r0, #4]
	str	r0, [sp, #48]                   @ 4-byte Spill
	and	r2, r2, lr
	ldr	r0, [sp, #144]                  @ 4-byte Reload
	orr	r1, r2, r1
	ldr	r5, [sp, #128]                  @ 4-byte Reload
	str	r1, [r0]
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	and	r1, r12, r0
	ldr	r0, [sp, #16]                   @ 4-byte Reload
	ldr	r8, [r0]
	ldr	r0, [r0, #4]
	str	r0, [sp, #52]                   @ 4-byte Spill
	and	r3, r8, lr
	ldr	r0, [sp, #148]                  @ 4-byte Reload
	orr	r1, r3, r1
	str	r1, [r0]
	ldr	r0, [sp, #56]                   @ 4-byte Reload
	and	r1, r12, r0
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	ldr	r8, [r0]
	ldr	r0, [r0, #4]
	and	r3, r8, lr
	ldr	r8, [sp, #112]                  @ 4-byte Reload
	str	r0, [sp, #56]                   @ 4-byte Spill
	orr	r1, r3, r1
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	str	r1, [r8]
	and	r1, r12, r0
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	ldr	r3, [r0]
	ldr	r0, [r0, #4]
	str	r0, [sp, #60]                   @ 4-byte Spill
	and	r3, r3, lr
	ldr	r0, [sp, #64]                   @ 4-byte Reload
	orr	r1, r3, r1
	str	r1, [r7]
	and	r1, r12, r0
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	ldr	r3, [r0]
	ldr	r0, [r0, #4]
	str	r0, [sp, #64]                   @ 4-byte Spill
	and	r3, r3, lr
	ldr	r0, [sp, #68]                   @ 4-byte Reload
	orr	r1, r3, r1
	str	r1, [r6]
	and	r1, r12, r0
	ldr	r0, [sp, #32]                   @ 4-byte Reload
	ldr	r3, [sp, #132]                  @ 4-byte Reload
	ldr	r2, [r0]
	ldr	r0, [r0, #4]
	str	r0, [sp, #68]                   @ 4-byte Spill
	and	r2, r2, lr
	ldr	r0, [sp, #72]                   @ 4-byte Reload
	orr	r1, r2, r1
	str	r1, [r5]
	and	r2, r12, r0
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	ldrd	r0, r1, [r0]
	and	r0, r0, lr
	orr	r0, r0, r2
	asr	r2, r4, #31
	str	r0, [r3]
	sbc	r4, r2, #0
	ldr	r0, [sp, #8]                    @ 4-byte Reload
	ldr	r2, [sp, #104]                  @ 4-byte Reload
	and	r0, r0, r11
	and	r2, r4, r2
	orr	r0, r2, r0
	ldr	r2, [sp, #108]                  @ 4-byte Reload
	str	r0, [r9, #4]
	ldr	r0, [sp, #48]                   @ 4-byte Reload
	and	r2, r4, r2
	and	r0, r0, r11
	orr	r0, r0, r2
	ldr	r2, [sp, #144]                  @ 4-byte Reload
	str	r0, [r2, #4]
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	ldr	r2, [sp, #116]                  @ 4-byte Reload
	and	r0, r0, r11
	and	r2, r4, r2
	orr	r0, r0, r2
	ldr	r2, [sp, #148]                  @ 4-byte Reload
	str	r0, [r2, #4]
	ldr	r0, [sp, #56]                   @ 4-byte Reload
	ldr	r2, [sp, #80]                   @ 4-byte Reload
	and	r0, r0, r11
	and	r2, r4, r2
	orr	r0, r0, r2
	ldr	r2, [sp, #84]                   @ 4-byte Reload
	str	r0, [r8, #4]
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	and	r2, r4, r2
	and	r0, r0, r11
	orr	r0, r0, r2
	ldr	r2, [sp, #88]                   @ 4-byte Reload
	str	r0, [r7, #4]
	ldr	r0, [sp, #64]                   @ 4-byte Reload
	and	r2, r4, r2
	and	r0, r0, r11
	orr	r0, r0, r2
	ldr	r2, [sp, #92]                   @ 4-byte Reload
	str	r0, [r6, #4]
	ldr	r0, [sp, #68]                   @ 4-byte Reload
	and	r2, r4, r2
	and	r0, r0, r11
	orr	r0, r0, r2
	str	r0, [r5, #4]
	and	r0, r1, r11
	ldr	r1, [sp, #96]                   @ 4-byte Reload
	ldr	r2, [sp, #100]                  @ 4-byte Reload
	and	r1, r4, r1
	orr	r0, r0, r1
	str	r0, [r3, #4]
	ldr	r0, [sp, #76]                   @ 4-byte Reload
	and	r2, r4, r2
	ldrd	r0, r1, [r0]
	and	r1, r1, r11
	orr	r1, r1, r2
	ldr	r2, [sp, #136]                  @ 4-byte Reload
	and	r0, r0, lr
	and	r2, r12, r2
	orr	r0, r0, r2
	ldr	r2, [sp, #140]                  @ 4-byte Reload
	strd	r0, r1, [r2]
	mov	r0, r10
	mov	r1, #0
	mov	r2, #72
	bl	memset
	@APP
	@NO_APP
	mvn	r0, #0
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	cmp	r1, #0
	movweq	r0, #1
	add	sp, sp, #228
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.3:
.LCPI8_0:
	.long	p521_sc_n-(.LPC8_0+8)
.Lfunc_end8:
	.size	w1435_cond_negate, .Lfunc_end8-w1435_cond_negate
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_negate                    @ -- Begin function w1435_negate
	.p2align	2
	.type	w1435_negate,%function
	.code	32                              @ @w1435_negate
w1435_negate:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	ldm	r1, {r2, r3, r5}
	ldr	r6, [r1, #16]
	orr	r2, r5, r2
	ldr	r7, [r1, #24]
	orr	r2, r2, r6
	ldr	r5, [r1, #32]
	orr	r2, r2, r7
	ldr	r6, [r1, #40]
	orr	r2, r2, r5
	ldr	r7, [r1, #48]
	orr	r2, r2, r6
	ldr	r5, [r1, #56]
	orr	r2, r2, r7
	ldr	r4, [r1, #12]
	ldr	r6, [r1, #64]
	orr	r2, r2, r5
	ldr	r5, [r1, #20]
	orr	r3, r4, r3
	orr	r2, r2, r6
	ldr	r6, [r1, #28]
	orr	r3, r3, r5
	ldr	r4, [r1, #36]
	orr	r3, r3, r6
	ldr	r7, [r1, #44]
	orr	r3, r3, r4
	ldr	r12, [r1, #52]
	orr	r3, r3, r7
	ldr	lr, [r1, #60]
	orr	r3, r3, r12
	ldr	r5, [r1, #68]
	orr	r3, r3, lr
	mov	r12, #0
	orr	r3, r3, r5
	mov	r4, #0
	orrs	r2, r3, r2
	mov	r5, #0
	movwne	r2, #1
	str	r2, [sp]
	ldr	r2, [sp]
	ldr	lr, .LCPI9_0
	rsbs	r8, r2, #0
	sbc	r9, r12, r2, asr #31
.LPC9_0:
	add	lr, pc, lr
.LBB9_1:                                @ =>This Inner Loop Header: Depth=1
	mov	r6, r1
	mov	r3, lr
	ldr	r7, [r6, r4]!
	ldr	r2, [r3, r4]!
	ldr	r6, [r6, #4]
	ldr	r3, [r3, #4]
	subs	r3, r3, r6
	sbc	r6, r12, #0
	adds	r2, r2, r5
	adc	r5, r5, #0
	subs	r2, r2, r7
	sbc	r5, r5, #0
	and	r2, r2, r8
	mov	r7, r0
	adds	r3, r3, r5, asr #31
	str	r2, [r7, r4]!
	asr	r2, r5, #31
	add	r4, r4, #8
	adc	r2, r2, r6
	cmp	r4, #72
	and	r3, r3, r9
	str	r3, [r7, #4]
	asr	r5, r2, #31
	bne	.LBB9_1
@ %bb.2:
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
	.p2align	2
@ %bb.3:
.LCPI9_0:
	.long	p521_sc_n-(.LPC9_0+8)
.Lfunc_end9:
	.size	w1435_negate, .Lfunc_end9-w1435_negate
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_cmov                      @ -- Begin function w1435_cmov
	.p2align	2
	.type	w1435_cmov,%function
	.code	32                              @ @w1435_cmov
w1435_cmov:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	str	r2, [sp]
	mov	r2, #0
	ldr	r3, [sp]
	ldm	r0, {r4, r5, r9}
	rsbs	r12, r3, #0
	ldr	r7, [r1]
	sbc	lr, r2, r3, asr #31
	subs	r2, r3, #1
	asr	r3, r3, #31
	and	r4, r2, r4
	and	r7, r7, r12
	ldr	r6, [r1, #4]
	orr	r4, r7, r4
	sbc	r3, r3, #0
	str	r4, [r0]
	and	r4, r6, lr
	and	r5, r3, r5
	orr	r4, r4, r5
	str	r4, [r0, #4]
	ldr	r5, [r1, #8]
	and	r4, r9, r2
	ldr	r8, [r0, #12]
	and	r5, r5, r12
	ldr	r7, [r0, #44]
	orr	r4, r5, r4
	str	r4, [r0, #8]
	ldr	r4, [r1, #12]
	and	r5, r8, r3
	and	r7, r7, r3
	and	r4, r4, lr
	orr	r4, r4, r5
	ldr	r5, [r0, #16]
	str	r4, [r0, #12]
	and	r4, r5, r2
	ldr	r5, [r1, #16]
	and	r5, r5, r12
	orr	r4, r5, r4
	ldr	r5, [r1, #20]
	str	r4, [r0, #16]
	and	r4, r5, lr
	ldr	r5, [r0, #20]
	and	r5, r5, r3
	orr	r4, r4, r5
	ldr	r5, [r0, #24]
	str	r4, [r0, #20]
	and	r4, r5, r2
	ldr	r5, [r1, #24]
	and	r5, r5, r12
	orr	r4, r5, r4
	ldr	r5, [r1, #28]
	str	r4, [r0, #24]
	and	r4, r5, lr
	ldr	r5, [r0, #28]
	and	r5, r5, r3
	orr	r4, r4, r5
	ldr	r5, [r0, #32]
	str	r4, [r0, #28]
	and	r4, r5, r2
	ldr	r5, [r1, #32]
	ldr	r6, [r1, #36]
	and	r5, r5, r12
	orr	r4, r5, r4
	ldr	r5, [r0, #36]
	str	r4, [r0, #32]
	and	r4, r6, lr
	and	r5, r5, r3
	ldr	r6, [r0, #40]
	orr	r4, r4, r5
	str	r4, [r0, #36]
	ldr	r5, [r1, #44]
	ldr	r4, [r1, #40]
	and	r5, r5, lr
	orr	r5, r5, r7
	str	r5, [r0, #44]
	and	r5, r6, r2
	and	r4, r4, r12
	orr	r4, r4, r5
	str	r4, [r0, #40]
	ldr	r5, [r1, #52]
	ldr	r7, [r0, #52]
	ldr	r4, [r1, #48]
	and	r5, r5, lr
	and	r7, r7, r3
	ldr	r6, [r0, #48]
	orr	r5, r5, r7
	str	r5, [r0, #52]
	and	r5, r6, r2
	and	r4, r4, r12
	orr	r4, r4, r5
	str	r4, [r0, #48]
	ldr	r5, [r1, #60]
	ldr	r7, [r0, #60]
	ldr	r4, [r1, #56]
	and	r5, r5, lr
	and	r7, r7, r3
	ldr	r6, [r0, #56]
	orr	r5, r5, r7
	str	r5, [r0, #60]
	and	r5, r6, r2
	and	r4, r4, r12
	orr	r4, r4, r5
	str	r4, [r0, #56]
	ldrd	r4, r5, [r1, #64]
	and	r1, r5, lr
	ldrd	r6, r7, [r0, #64]
	and	r3, r7, r3
	orr	r1, r1, r3
	and	r3, r4, r12
	and	r2, r6, r2
	orr	r2, r3, r2
	str	r2, [r0, #64]
	str	r1, [r0, #68]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r8, r9, r11, pc}
.Lfunc_end10:
	.size	w1435_cmov, .Lfunc_end10-w1435_cmov
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_set_b66                   @ -- Begin function w1435_set_b66
	.p2align	2
	.type	w1435_set_b66,%function
	.code	32                              @ @w1435_set_b66
w1435_set_b66:
	.fnstart
@ %bb.0:
	b	p521_scalar_set_b66
.Lfunc_end11:
	.size	w1435_set_b66, .Lfunc_end11-w1435_set_b66
	.cantunwind
	.fnend
                                        @ -- End function
	.p2align	2                               @ -- Begin function p521_scalar_set_b66
	.type	p521_scalar_set_b66,%function
	.code	32                              @ @p521_scalar_set_b66
p521_scalar_set_b66:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#244
	sub	sp, sp, #244
	add	r11, sp, #168
	mov	r5, r2
	add	r2, r11, #8
	str	r2, [sp, #64]                   @ 4-byte Spill
	add	r2, r11, #16
	add	r3, sp, #96
	str	r2, [sp, #68]                   @ 4-byte Spill
	add	r2, r11, #24
	str	r2, [sp, #92]                   @ 4-byte Spill
	add	r2, r11, #32
	mov	r12, r1
	add	lr, r1, #2
	add	r1, r3, #8
	str	r1, [sp, #52]                   @ 4-byte Spill
	add	r1, r3, #16
	str	r2, [sp, #88]                   @ 4-byte Spill
	add	r2, r11, #40
	str	r1, [sp, #56]                   @ 4-byte Spill
	add	r1, r3, #24
	str	r2, [sp, #72]                   @ 4-byte Spill
	add	r2, r11, #48
	str	r1, [sp, #60]                   @ 4-byte Spill
	add	r1, r3, #32
	str	r2, [sp, #76]                   @ 4-byte Spill
	add	r2, r11, #56
	str	r1, [sp, #48]                   @ 4-byte Spill
	str	r2, [sp, #80]                   @ 4-byte Spill
	add	r2, r11, #64
	add	r9, r3, #40
	add	r8, r3, #48
	add	r1, r3, #56
	add	r7, r3, #64
	str	r2, [sp, #84]                   @ 4-byte Spill
	mov	r2, #0
.LBB12_1:                               @ =>This Inner Loop Header: Depth=1
	eor	r4, r2, #56
	mov	r6, lr
	ldr	r4, [r6, r4]!
	ldr	r6, [r6, #4]
	rev	r4, r4
	rev	r6, r6
	str	r6, [r3, r2]
	add	r6, r3, r2
	add	r2, r2, #8
	cmp	r2, #64
	str	r4, [r6, #4]
	bne	.LBB12_1
@ %bb.2:
	ldrb	r3, [r12]
	mov	r4, #0
	ldrb	r2, [r12, #1]
	mvn	r10, #0
	cmp	r5, #0
	orr	r6, r2, r3, lsl #8
	movw	r2, #18658
	str	r6, [r7]
	movt	r2, #17552
	str	r4, [r7, #4]
	movw	r7, #18350
	movt	r7, #35228
	beq	.LBB12_4
@ %bb.3:
	str	r1, [sp, #36]                   @ 4-byte Spill
	ldr	r1, [r9, #4]
	str	r1, [sp, #28]                   @ 4-byte Spill
	ldr	r1, [sp, #48]                   @ 4-byte Reload
	str	r5, [sp, #44]                   @ 4-byte Spill
	ldr	r5, [r9]
	str	r5, [sp, #24]                   @ 4-byte Spill
	mov	r5, r7
	ldm	r1, {r1, r7}
	str	r8, [sp, #32]                   @ 4-byte Spill
	mov	r8, r12
	str	r1, [sp, #20]                   @ 4-byte Spill
	ldr	r1, [sp, #52]                   @ 4-byte Reload
	ldr	r12, [sp, #100]
	str	r3, [sp, #40]                   @ 4-byte Spill
	str	r6, [sp, #48]                   @ 4-byte Spill
	adds	r6, r12, r2
	ldr	r3, [sp, #96]
	adc	r2, r10, #0
	subs	r6, r6, #1
	ldr	r12, [r1]
	ldr	r9, [r1, #4]
	movw	r1, #25609
	sbc	r6, r2, #0
	movt	r1, #37176
	cmp	r3, r1
	movw	r1, #13896
	movhs	r6, r2
	movt	r1, #50250
	orr	r3, r5, r6, lsr #31
	adds	r6, r9, r1
	adc	r2, r10, #0
	subs	r6, r6, #1
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	sbc	r6, r2, #0
	cmp	r12, r3
	movw	r3, #65208
	movhs	r6, r2
	movw	r2, #42448
	movt	r2, #63241
	ldm	r1, {r1, r9}
	orr	r2, r2, r6, lsr #31
	movt	r3, #32819
	adds	r6, r9, r3
	ldr	r3, [sp, #60]                   @ 4-byte Reload
	adc	r5, r10, #0
	subs	r6, r6, #1
	mov	r12, r8
	sbc	r6, r5, #0
	cmp	r1, r2
	movw	r1, #30845
	movhs	r6, r5
	movt	r1, #44665
	movw	r5, #38507
	ldm	r3, {r3, r9}
	adds	r1, r9, r1
	adc	r2, r10, #0
	movt	r5, #48943
	adds	r6, r5, r6, lsr #31
	adc	r5, r4, #0
	subs	r1, r1, #1
	sbc	r1, r2, #0
	subs	r3, r3, r6
	rscs	r6, r5, #0
	ldr	r5, [sp, #20]                   @ 4-byte Reload
	movhs	r1, r2
	mvn	r3, #5
	orr	r1, r3, r1, lsr #31
	subs	r2, r7, #1
	sbc	r3, r4, #0
	cmp	r5, r1
	movhs	r3, r4
	movhs	r2, r7
	adds	r1, r2, #1
	ldr	r5, [sp, #28]                   @ 4-byte Reload
	sbc	r1, r3, #0
	ldr	r3, [sp, #24]                   @ 4-byte Reload
	adds	r1, r10, r1, lsr #31
	adc	r2, r4, #0
	subs	r1, r3, r1
	rscs	r1, r2, #0
	mov	r1, #0
	movwlo	r1, #1
	subs	r2, r5, #1
	sbc	r3, r4, #0
	cmp	r1, #0
	moveq	r3, r1
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	moveq	r2, r5
	ldrd	r6, r7, [r1]
	adds	r1, r2, #1
	sbc	r1, r3, #0
	adds	r1, r10, r1, lsr #31
	adc	r2, r4, #0
	subs	r1, r6, r1
	rscs	r1, r2, #0
	mov	r1, #0
	movwlo	r1, #1
	subs	r2, r7, #1
	sbc	r3, r4, #0
	cmp	r1, #0
	moveq	r3, r1
	moveq	r2, r7
	ldr	r1, [sp, #36]                   @ 4-byte Reload
	adds	r2, r2, #1
	sbc	r2, r3, #0
	ldr	r6, [r1]
	adds	r2, r10, r2, lsr #31
	adc	r3, r4, #0
	ldr	r1, [r1, #4]
	subs	r2, r6, r2
	rscs	r2, r3, #0
	mov	r2, #0
	movwlo	r2, #1
	subs	r3, r1, #1
	sbc	r7, r4, #0
	cmp	r2, #0
	moveq	r7, r2
	moveq	r3, r1
	adds	r1, r3, #1
	movw	r2, #511
	sbc	r1, r7, #0
	add	r1, r2, r1, lsr #31
	ldr	r2, [sp, #48]                   @ 4-byte Reload
	subs	r1, r2, r1
	ldr	r2, [sp, #40]                   @ 4-byte Reload
	sbcs	r1, r4, #0
	mov	r1, #0
	movwhs	r1, #1
	cmp	r2, #1
	mov	r2, #0
	movwhi	r2, #1
	orr	r1, r2, r1
	ldr	r2, [sp, #44]                   @ 4-byte Reload
	str	r1, [r2]
.LBB12_4:                               @ =>This Inner Loop Header: Depth=1
	eor	r1, r4, #56
	mov	r2, lr
	ldr	r1, [r2, r1]!
	ldr	r2, [r2, #4]
	rev	r1, r1
	rev	r2, r2
	str	r2, [r11, r4]
	add	r2, r11, r4
	add	r4, r4, #8
	cmp	r4, #64
	str	r1, [r2, #4]
	bne	.LBB12_4
@ %bb.5:
	ldrb	r1, [r12]
	mov	lr, #0
	ldrb	r2, [r12, #1]
	str	r2, [sp, #60]                   @ 4-byte Spill
	lsrs	r2, lr, #1
	str	r1, [sp, #56]                   @ 4-byte Spill
	rrx	r6, r1
	movw	r1, #30844
	add	r5, r2, r2, lsl #2
	movt	r1, #44665
	umull	r3, r7, r6, r1
	mla	r1, r2, r1, r7
	mov	r7, #5
	umlal	r1, r5, r6, r7
	movw	r7, #27028
	movt	r7, #16592
	umull	r12, r4, r6, r7
	mla	r7, r2, r7, r4
	ldr	r4, [sp, #88]                   @ 4-byte Reload
	adds	r3, r7, r3
	str	r3, [sp, #40]                   @ 4-byte Spill
	adcs	r1, r1, #0
	adc	r3, r5, #0
	ldrd	r4, r5, [r4]
	adds	r1, r1, r4
	str	r1, [sp, #48]                   @ 4-byte Spill
	adc	r1, r3, #0
	str	r1, [sp, #44]                   @ 4-byte Spill
	movw	r1, #65207
	str	r5, [sp, #52]                   @ 4-byte Spill
	movt	r1, #32819
	umull	r3, r4, r6, r1
	mla	r4, r2, r1, r4
	movw	r1, #23087
	movt	r1, #2294
	umull	r5, r7, r6, r1
	mla	r1, r2, r1, r7
	adds	r1, r1, r3
	str	r1, [sp, #36]                   @ 4-byte Spill
	ldr	r1, [sp, #92]                   @ 4-byte Reload
	adcs	r12, r12, r4
	adc	r3, lr, #0
	ldr	lr, [sp, #68]                   @ 4-byte Reload
	ldr	r4, [r1]
	ldr	r1, [r1, #4]
	str	r1, [sp, #32]                   @ 4-byte Spill
	adds	r1, r12, r4
	str	r1, [sp, #24]                   @ 4-byte Spill
	adc	r1, r3, #0
	movw	r3, #13895
	str	r1, [sp, #20]                   @ 4-byte Spill
	movt	r3, #50250
	umull	r1, r12, r6, r3
	mla	r3, r2, r3, r12
	movw	r12, #47185
	movt	r12, #30307
	umull	r8, r4, r6, r12
	mla	r4, r2, r12, r4
	mov	r12, #0
	adds	r10, r4, r1
	adcs	r3, r5, r3
	ldrd	r4, r5, [lr]
	adc	r1, r12, #0
	adds	r3, r3, r4
	str	r3, [sp, #16]                   @ 4-byte Spill
	movw	r3, #18657
	adc	r1, r1, #0
	movt	r3, #17552
	str	r1, [sp, #12]                   @ 4-byte Spill
	umull	r1, r7, r6, r3
	mla	r3, r2, r3, r7
	movw	r7, #39927
	movt	r7, #28359
	umull	r6, r4, r6, r7
	mla	r2, r2, r7, r4
	str	r6, [sp, #28]                   @ 4-byte Spill
	ldr	r6, [sp, #32]                   @ 4-byte Reload
	adds	r9, r2, r1
	ldr	r1, [sp, #64]                   @ 4-byte Reload
	adcs	r2, r8, r3
	ldr	r8, [sp, #28]                   @ 4-byte Reload
	adc	r7, r12, #0
	ldr	r4, [r1]
	ldr	r3, [r1, #4]
	adds	r4, r2, r4
	ldr	r2, [sp, #40]                   @ 4-byte Reload
	adc	r7, r7, #0
	adds	r2, r6, r2
	str	r2, [sp, #4]                    @ 4-byte Spill
	adc	r2, r12, #0
	str	r2, [sp, #8]                    @ 4-byte Spill
	ldr	r2, [sp, #36]                   @ 4-byte Reload
	adds	r5, r5, r2
	ldr	r2, [sp, #172]
	adc	r6, r12, #0
	adds	r10, r3, r10
	ldr	r3, [sp, #168]
	adc	r12, r12, #0
	adds	r3, r3, r8
	ldr	r8, [sp, #72]                   @ 4-byte Reload
	adcs	r9, r9, r2
	str	r3, [sp, #168]
	adcs	r2, r4, #0
	str	r2, [sp, #28]                   @ 4-byte Spill
	adcs	r7, r10, r7
	stm	r1, {r2, r7}
	mov	r4, #0
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	adcs	r1, r1, r12
	str	r1, [sp, #36]                   @ 4-byte Spill
	adcs	r2, r5, r2
	stm	lr, {r1, r2}
	movw	r5, #25609
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	movt	r5, #37176
	str	r2, [sp, #32]                   @ 4-byte Spill
	adcs	r1, r1, r6
	ldr	r2, [sp, #20]                   @ 4-byte Reload
	ldr	r6, [sp, #4]                    @ 4-byte Reload
	str	r1, [sp, #40]                   @ 4-byte Spill
	adcs	lr, r6, r2
	ldr	r2, [sp, #92]                   @ 4-byte Reload
	ldr	r6, [sp, #52]                   @ 4-byte Reload
	stm	r2, {r1, lr}
	ldr	r1, [sp, #48]                   @ 4-byte Reload
	ldr	r2, [sp, #8]                    @ 4-byte Reload
	str	r9, [sp, #172]
	adcs	r2, r1, r2
	ldr	r1, [sp, #44]                   @ 4-byte Reload
	str	r2, [sp, #48]                   @ 4-byte Spill
	adc	r1, r1, #0
	adds	r12, r1, r6
	ldr	r1, [sp, #88]                   @ 4-byte Reload
	movw	r6, #18658
	stm	r1, {r2, r12}
	movt	r6, #17552
	ldr	r2, [r8]
	ldr	r1, [r8, #4]
	adcs	r2, r2, #0
	str	r2, [r8]
	adcs	r1, r1, #0
	str	r1, [r8, #4]
	ldr	r8, [sp, #76]                   @ 4-byte Reload
	str	r2, [sp, #52]                   @ 4-byte Spill
	str	r1, [sp, #64]                   @ 4-byte Spill
	ldr	r2, [r8]
	ldr	r1, [r8, #4]
	adcs	r2, r2, #0
	str	r2, [r8]
	adcs	r1, r1, #0
	str	r1, [r8, #4]
	ldr	r8, [sp, #80]                   @ 4-byte Reload
	str	r2, [sp, #68]                   @ 4-byte Spill
	str	r1, [sp, #72]                   @ 4-byte Spill
	ldr	r2, [r8]
	ldr	r1, [r8, #4]
	adcs	r2, r2, #0
	str	r2, [r8]
	adcs	r1, r1, #0
	str	r1, [r8, #4]
	str	r2, [sp, #88]                   @ 4-byte Spill
	mov	r8, r1
	ldr	r1, [sp, #60]                   @ 4-byte Reload
	ldr	r2, [sp, #56]                   @ 4-byte Reload
	bfi	r1, r2, #8, #1
	adc	r2, r1, #0
	ldr	r1, [sp, #84]                   @ 4-byte Reload
	str	r2, [sp, #92]                   @ 4-byte Spill
	stm	r1, {r2, r4}
	movw	r1, #13896
	movt	r1, #50250
	adds	r1, r7, r1
	mvn	r4, #0
	adc	r2, r4, #0
	subs	r7, r6, #1
	sbc	r10, r4, #0
	cmp	r3, r5
	movhs	r7, r6
	movhs	r10, r4
	adds	r3, r7, r9
	movw	r6, #18350
	adc	r3, r10, #0
	ldr	r5, [sp, #28]                   @ 4-byte Reload
	subs	r1, r1, #1
	movt	r6, #35228
	orr	r3, r6, r3, lsr #31
	sbc	r1, r2, #0
	cmp	r5, r3
	ldr	r3, [sp, #32]                   @ 4-byte Reload
	movhs	r1, r2
	movw	r2, #42448
	movt	r2, #63241
	orr	r1, r2, r1, lsr #31
	movw	r2, #65208
	ldr	r5, [sp, #36]                   @ 4-byte Reload
	movt	r2, #32819
	movw	r7, #38507
	adds	r2, r3, r2
	movt	r7, #48943
	adc	r3, r4, #0
	subs	r2, r2, #1
	sbc	r2, r3, #0
	cmp	r5, r1
	movw	r1, #30845
	movhs	r2, r3
	movt	r1, #44665
	ldr	r5, [sp, #40]                   @ 4-byte Reload
	adds	r1, lr, r1
	mov	r6, #0
	adc	r3, r4, #0
	subs	r1, r1, #1
	sbc	r1, r3, #0
	adds	r2, r7, r2, lsr #31
	adc	r7, r6, #0
	subs	r2, r5, r2
	rscs	r2, r7, #0
	ldr	r7, [sp, #48]                   @ 4-byte Reload
	movhs	r1, r3
	mvn	r2, #5
	orr	r1, r2, r1, lsr #31
	subs	r2, r12, #1
	sbc	r3, r6, #0
	cmp	r7, r1
	movhs	r3, r6
	movhs	r2, r12
	adds	r1, r2, #1
	ldr	r7, [sp, #52]                   @ 4-byte Reload
	sbc	r2, r3, #0
	mvn	r1, #0
	ldr	r5, [sp, #64]                   @ 4-byte Reload
	adds	r2, r1, r2, lsr #31
	adc	r3, r6, #0
	subs	r2, r7, r2
	rscs	r2, r3, #0
	mov	r2, #0
	movwlo	r2, #1
	subs	r3, r5, #1
	sbc	r7, r6, #0
	cmp	r2, #0
	moveq	r3, r5
	moveq	r7, r2
	adds	r2, r3, #1
	ldr	r5, [sp, #72]                   @ 4-byte Reload
	sbc	r2, r7, #0
	ldr	r7, [sp, #68]                   @ 4-byte Reload
	adds	r2, r1, r2, lsr #31
	adc	r3, r6, #0
	subs	r2, r7, r2
	rscs	r2, r3, #0
	mov	r2, #0
	movwlo	r2, #1
	subs	r3, r5, #1
	sbc	r7, r6, #0
	cmp	r2, #0
	moveq	r3, r5
	moveq	r7, r2
	adds	r2, r3, #1
	ldr	r3, [sp, #88]                   @ 4-byte Reload
	sbc	r2, r7, #0
	mov	r7, #0
	mov	r5, #0
	adds	r1, r1, r2, lsr #31
	adc	r2, r6, #0
	subs	r1, r3, r1
	rscs	r1, r2, #0
	mov	r1, #0
	movwlo	r1, #1
	subs	r2, r8, #1
	sbc	r3, r6, #0
	cmp	r1, #0
	moveq	r3, r1
	moveq	r2, r8
	adds	r1, r2, #1
	movw	r2, #511
	sbc	r1, r3, #0
	add	r1, r2, r1, lsr #31
	ldr	r2, [sp, #92]                   @ 4-byte Reload
	subs	r1, r2, r1
	sbcs	r1, r7, #0
	mov	r1, #0
	movwhs	r1, #1
	str	r1, [sp, #240]
	ldr	r1, [sp, #240]
	rsbs	lr, r1, #0
	sbc	r10, r7, r1, asr #31
	asr	r6, r1, #31
	subs	r7, r1, #1
	mov	r1, #0
	sbc	r6, r6, #0
.LBB12_6:                               @ =>This Inner Loop Header: Depth=1
	ldr	r4, .LCPI12_0
	add	r3, r11, r1
	mov	r12, r11
	ldr	r11, [r11, r1]
.LPC12_0:
	add	r4, pc, r4
	ldr	r3, [r3, #4]
	mov	r8, r0
	ldr	r2, [r4, r1]!
	mov	r0, #0
	ldr	r4, [r4, #4]
	subs	r4, r3, r4
	and	r3, r3, r6
	sbc	r9, r0, #0
	adds	r0, r11, r5
	adc	r5, r5, #0
	subs	r0, r0, r2
	sbc	r2, r5, #0
	and	r5, r0, lr
	mov	r0, r8
	adds	r4, r4, r2, asr #31
	asr	r2, r2, #31
	and	r4, r4, r10
	adc	r2, r2, r9
	orr	r3, r4, r3
	and	r4, r11, r7
	orr	r5, r5, r4
	mov	r4, r8
	str	r5, [r4, r1]!
	add	r1, r1, #8
	mov	r11, r12
	asr	r5, r2, #31
	cmp	r1, #72
	str	r3, [r4, #4]
	bne	.LBB12_6
@ %bb.7:
	mov	r0, r11
	mov	r1, #0
	mov	r2, #72
	bl	memset
	add	r4, sp, #96
	mov	r1, #0
	mov	r2, #72
	@APP
	@NO_APP
	mov	r0, r4
	bl	memset
	@APP
	@NO_APP
	add	sp, sp, #244
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.8:
.LCPI12_0:
	.long	p521_sc_n-(.LPC12_0+8)
.Lfunc_end12:
	.size	p521_scalar_set_b66, .Lfunc_end12-p521_scalar_set_b66
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_set_b66_sk                @ -- Begin function w1435_set_b66_sk
	.p2align	2
	.type	w1435_set_b66_sk,%function
	.code	32                              @ @w1435_set_b66_sk
w1435_set_b66_sk:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#44
	sub	sp, sp, #44
	mov	r4, r0
	mov	r0, #0
	add	r2, sp, #36
	str	r0, [sp, #36]
	mov	r0, r4
	bl	p521_scalar_set_b66
	ldr	r0, [r4]
	ldr	r1, [r4, #8]
	ldr	r2, [r4, #16]
	str	r0, [sp, #16]                   @ 4-byte Spill
	orr	r0, r1, r0
	ldr	r11, [r4, #24]
	orr	r0, r0, r2
	ldr	r9, [r4, #32]
	orr	r0, r0, r11
	ldr	r7, [r4, #40]
	orr	r0, r0, r9
	ldr	lr, [r4, #48]
	orr	r0, r0, r7
	ldr	r3, [r4, #56]
	ldr	r12, [r4, #4]
	str	r1, [sp, #12]                   @ 4-byte Spill
	orr	r1, r0, lr
	ldr	r8, [r4, #12]
	orr	r1, r1, r3
	str	r2, [sp, #4]                    @ 4-byte Spill
	ldr	r2, [r4, #64]
	ldr	r10, [r4, #20]
	ldr	r5, [r4, #28]
	orr	r6, r1, r2
	orr	r1, r8, r12
	ldr	r0, [r4, #36]
	orr	r1, r1, r10
	str	r10, [sp, #24]                  @ 4-byte Spill
	orr	r1, r1, r5
	ldr	r10, [r4, #44]
	orr	r1, r1, r0
	str	r8, [sp, #28]                   @ 4-byte Spill
	ldr	r8, [r4, #52]
	orr	r1, r1, r10
	str	r5, [sp, #20]                   @ 4-byte Spill
	ldr	r5, [r4, #60]
	orr	r1, r1, r8
	str	r12, [sp, #32]                  @ 4-byte Spill
	ldr	r12, [r4, #68]
	str	r0, [sp, #8]                    @ 4-byte Spill
	orr	r0, r1, r5
	orr	r0, r0, r12
	orrs	r0, r0, r6
	ldr	r6, [sp, #36]
	movwne	r0, #1
	clz	r6, r6
	lsr	r6, r6, #5
	and	r6, r6, r0
	eor	r0, r6, #1
	str	r0, [sp, #40]
	ldr	r1, [sp, #40]
	subs	r0, r1, #1
	and	r2, r0, r2
	str	r2, [r4, #64]
	and	r2, r0, r3
	str	r2, [r4, #56]
	and	r2, r0, lr
	str	r2, [r4, #48]
	and	r2, r0, r7
	str	r2, [r4, #40]
	and	r2, r0, r9
	str	r2, [r4, #32]
	and	r2, r0, r11
	str	r2, [r4, #24]
	ldr	r2, [sp, #4]                    @ 4-byte Reload
	and	r2, r0, r2
	str	r2, [r4, #16]
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	and	r2, r0, r2
	str	r2, [r4, #8]
	ldr	r2, [sp, #16]                   @ 4-byte Reload
	and	r0, r0, r2
	str	r0, [r4]
	asr	r0, r1, #31
	sbc	r0, r0, #0
	and	r1, r0, r12
	str	r1, [r4, #68]
	and	r1, r0, r5
	str	r1, [r4, #60]
	and	r1, r0, r8
	str	r1, [r4, #52]
	and	r1, r0, r10
	str	r1, [r4, #44]
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	and	r1, r0, r1
	str	r1, [r4, #36]
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	and	r1, r0, r1
	str	r1, [r4, #28]
	ldr	r1, [sp, #24]                   @ 4-byte Reload
	and	r1, r0, r1
	str	r1, [r4, #20]
	ldr	r1, [sp, #28]                   @ 4-byte Reload
	and	r1, r0, r1
	str	r1, [r4, #12]
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	and	r0, r0, r1
	str	r0, [r4, #4]
	mov	r0, r6
	add	sp, sp, #44
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.Lfunc_end13:
	.size	w1435_set_b66_sk, .Lfunc_end13-w1435_set_b66_sk
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_sc_add                    @ -- Begin function w1435_sc_add
	.p2align	2
	.type	w1435_sc_add,%function
	.code	32                              @ @w1435_sc_add
w1435_sc_add:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#100
	sub	sp, sp, #100
	str	r0, [sp, #20]                   @ 4-byte Spill
	add	r0, sp, #24
	add	r3, r0, #24
	str	r3, [sp]                        @ 4-byte Spill
	add	r3, r0, #32
	str	r3, [sp, #4]                    @ 4-byte Spill
	add	r3, r0, #48
	str	r3, [sp, #8]                    @ 4-byte Spill
	add	r3, r0, #56
	str	r3, [sp, #12]                   @ 4-byte Spill
	add	r3, r0, #64
	add	r12, r0, #8
	add	lr, r0, #16
	add	r8, r0, #40
	str	r3, [sp, #16]                   @ 4-byte Spill
	mov	r10, #0
	mov	r3, #0
	mov	r5, #0
.LBB14_1:                               @ =>This Inner Loop Header: Depth=1
	mov	r7, r1
	mov	r6, r2
	ldr	r4, [r7, r3]!
	ldr	r11, [r6, r3]!
	ldr	r7, [r7, #4]
	ldr	r6, [r6, #4]
	adds	r6, r6, r7
	adc	r7, r10, #0
	adds	r4, r4, r5
	adc	r5, r10, #0
	adds	r4, r4, r11
	str	r4, [r0, r3]
	adc	r4, r5, #0
	add	r5, r0, r3
	adds	r4, r6, r4
	add	r3, r3, #8
	str	r4, [r5, #4]
	adc	r5, r7, #0
	cmp	r3, #72
	bne	.LBB14_1
@ %bb.2:
	ldr	r5, [sp, #28]
	movw	r9, #25609
	ldr	r3, [sp, #24]
	movt	r9, #37176
	subs	r2, r5, #1
	mov	r4, #0
	sbc	r7, r4, #0
	cmp	r3, r9
	movw	r3, #18658
	movhs	r2, r5
	movhs	r7, r4
	movt	r3, #17552
	adds	r2, r2, r3
	ldr	r5, [r12, #4]
	sbc	r2, r7, #0
	ldr	r10, [r12]
	movw	r12, #18350
	subs	r3, r5, #1
	movt	r12, #35228
	orr	r2, r12, r2, lsr #31
	sbc	r7, r4, #0
	cmp	r10, r2
	movhs	r3, r5
	movw	r5, #13896
	movhs	r7, r4
	movt	r5, #50250
	adds	r3, r3, r5
	movw	r2, #42448
	ldr	r1, [lr, #4]
	sbc	r3, r7, #0
	movt	r2, #63241
	ldr	r6, [lr]
	orr	r2, r2, r3, lsr #31
	subs	r3, r1, #1
	sbc	r7, r4, #0
	cmp	r6, r2
	movhs	r3, r1
	movw	r1, #65208
	ldr	r2, [sp]                        @ 4-byte Reload
	movt	r1, #32819
	movhs	r7, r4
	adds	r1, r3, r1
	sbc	r1, r7, #0
	movw	r6, #38507
	ldm	r2, {r2, r5}
	movt	r6, #48943
	add	r1, r6, r1, lsr #31
	subs	r1, r2, r1
	movw	r6, #30845
	sbcs	r1, r4, #0
	movt	r6, #44665
	mov	r1, #0
	mvn	r7, #5
	movwlo	r1, #1
	subs	r2, r5, #1
	sbc	r3, r4, #0
	cmp	r1, #0
	moveq	r3, r1
	ldr	r1, [sp, #4]                    @ 4-byte Reload
	moveq	r2, r5
	ldm	r8, {r8, r11}
	adds	r2, r2, r6
	sbc	r2, r3, #0
	ldr	r10, [r1]
	ldr	r1, [r1, #4]
	mvn	r5, #0
	orr	r2, r7, r2, lsr #31
	subs	r3, r1, #1
	sbc	r7, r4, #0
	cmp	r10, r2
	movhs	r7, r4
	movhs	r3, r1
	adds	r1, r3, #1
	sbc	r1, r7, #0
	adds	r1, r5, r1, lsr #31
	adc	r2, r4, #0
	subs	r1, r8, r1
	rscs	r1, r2, #0
	mov	r1, #0
	movwlo	r1, #1
	subs	r2, r11, #1
	sbc	r3, r4, #0
	cmp	r1, #0
	moveq	r3, r1
	moveq	r2, r11
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	adds	r2, r2, #1
	sbc	r2, r3, #0
	ldr	r6, [r1]
	adds	r2, r5, r2, lsr #31
	adc	r3, r4, #0
	ldr	r1, [r1, #4]
	subs	r2, r6, r2
	rscs	r2, r3, #0
	mov	r2, #0
	movwlo	r2, #1
	subs	r3, r1, #1
	sbc	r7, r4, #0
	cmp	r2, #0
	moveq	r7, r2
	ldr	r2, [sp, #12]                   @ 4-byte Reload
	moveq	r3, r1
	adds	r1, r3, #1
	sbc	r1, r7, #0
	ldm	r2, {r2, r11}
	adds	r1, r5, r1, lsr #31
	adc	r3, r4, #0
	subs	r1, r2, r1
	rscs	r1, r3, #0
	mov	r1, #0
	movwlo	r1, #1
	subs	r2, r11, #1
	sbc	r3, r4, #0
	cmp	r1, #0
	moveq	r3, r1
	ldr	r1, [sp, #16]                   @ 4-byte Reload
	moveq	r2, r11
	adds	r2, r2, #1
	ldr	r6, [r1]
	sbc	r2, r3, #0
	ldr	r1, [r1, #4]
	movw	r3, #511
	add	r2, r3, r2, lsr #31
	subs	r1, r1, #1
	sbc	r1, r4, #0
	subs	r2, r6, r2
	sbcs	r2, r4, #0
	mvnlo	r5, r1
	lsr	r1, r5, #31
	mov	r5, #0
	str	r1, [sp, #96]
	ldr	r1, [sp, #96]
	ldr	r0, [sp, #20]                   @ 4-byte Reload
	rsbs	lr, r1, #0
	sbc	r8, r4, r1, asr #31
	subs	r11, r1, #1
	asr	r6, r1, #31
	sbc	r9, r6, #0
	mov	r1, #0
	mov	r6, #0
.LBB14_3:                               @ =>This Inner Loop Header: Depth=1
	ldr	r4, .LCPI14_0
	add	r7, sp, #24
	add	r3, r7, r1
.LPC14_0:
	add	r4, pc, r4
	ldr	r7, [r7, r1]
	ldr	r3, [r3, #4]
	ldr	r2, [r4, r1]!
	ldr	r4, [r4, #4]
	subs	r4, r3, r4
	and	r3, r3, r9
	sbc	r10, r6, #0
	adds	r12, r7, r5
	adc	r5, r5, #0
	subs	r2, r12, r2
	sbc	r5, r5, #0
	and	r2, r2, lr
	and	r7, r7, r11
	orr	r2, r2, r7
	mov	r7, r0
	adds	r4, r4, r5, asr #31
	str	r2, [r7, r1]!
	asr	r2, r5, #31
	add	r1, r1, #8
	adc	r2, r2, r10
	and	r4, r4, r8
	cmp	r1, #72
	orr	r3, r4, r3
	asr	r5, r2, #31
	str	r3, [r7, #4]
	bne	.LBB14_3
@ %bb.4:
	add	r4, sp, #24
	mov	r1, #0
	mov	r2, #72
	mov	r0, r4
	bl	memset
	@APP
	@NO_APP
	add	sp, sp, #100
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.p2align	2
@ %bb.5:
.LCPI14_0:
	.long	p521_sc_n-(.LPC14_0+8)
.Lfunc_end14:
	.size	w1435_sc_add, .Lfunc_end14-w1435_sc_add
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_fe_equal                  @ -- Begin function w1435_fe_equal
	.p2align	2
	.type	w1435_fe_equal,%function
	.code	32                              @ @w1435_fe_equal
w1435_fe_equal:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	.pad	#204
	sub	sp, sp, #204
	ldr	r2, [r0, #76]
	ldr	r3, [r1, #76]
	ldr	r8, [r1, #64]
	sub	r3, r3, r2
	mvn	r2, #-134217725
	add	r3, r3, r2
	str	r3, [sp, #16]                   @ 4-byte Spill
	ldr	r3, [r1]
	str	r3, [sp, #116]                  @ 4-byte Spill
	ldr	r3, [r1, #4]
	str	r3, [sp, #112]                  @ 4-byte Spill
	ldr	r3, [r1, #8]
	str	r3, [sp, #108]                  @ 4-byte Spill
	ldr	r3, [r1, #12]
	str	r3, [sp, #100]                  @ 4-byte Spill
	ldr	r3, [r1, #16]
	str	r3, [sp, #92]                   @ 4-byte Spill
	ldr	r3, [r1, #20]
	str	r3, [sp, #88]                   @ 4-byte Spill
	ldr	r3, [r1, #24]
	str	r3, [sp, #84]                   @ 4-byte Spill
	ldr	r3, [r1, #28]
	str	r3, [sp, #76]                   @ 4-byte Spill
	ldr	r3, [r1, #80]
	str	r3, [sp, #104]                  @ 4-byte Spill
	ldr	r3, [r1, #32]
	str	r3, [sp, #60]                   @ 4-byte Spill
	ldr	r3, [r1, #36]
	str	r3, [sp, #52]                   @ 4-byte Spill
	ldr	r3, [r1, #40]
	str	r3, [sp, #44]                   @ 4-byte Spill
	ldr	r3, [r1, #44]
	str	r3, [sp, #36]                   @ 4-byte Spill
	ldr	r3, [r1, #48]
	str	r3, [sp, #28]                   @ 4-byte Spill
	ldr	r3, [r1, #52]
	str	r3, [sp, #24]                   @ 4-byte Spill
	ldr	r3, [r1, #56]
	str	r3, [sp, #12]                   @ 4-byte Spill
	ldr	r3, [r1, #60]
	ldr	r7, [r1, #68]
	ldr	r4, [r1, #72]
	ldr	r1, [r0]
	str	r1, [sp, #96]                   @ 4-byte Spill
	ldr	r1, [r0, #4]
	str	r1, [sp, #80]                   @ 4-byte Spill
	ldr	r1, [r0, #8]
	str	r1, [sp, #72]                   @ 4-byte Spill
	ldr	r1, [r0, #12]
	str	r1, [sp, #64]                   @ 4-byte Spill
	ldr	r1, [r0, #16]
	str	r1, [sp, #56]                   @ 4-byte Spill
	ldr	r1, [r0, #20]
	str	r1, [sp, #48]                   @ 4-byte Spill
	ldr	r1, [r0, #24]
	str	r1, [sp, #40]                   @ 4-byte Spill
	ldr	r1, [r0, #28]
	str	r1, [sp, #32]                   @ 4-byte Spill
	ldr	r1, [r0, #80]
	str	r1, [sp, #68]                   @ 4-byte Spill
	ldr	r1, [r0, #32]
	str	r1, [sp, #20]                   @ 4-byte Spill
	ldr	r1, [r0, #36]
	str	r3, [sp, #4]                    @ 4-byte Spill
	str	r1, [sp, #8]                    @ 4-byte Spill
	ldr	r11, [r0, #40]
	ldr	r9, [r0, #44]
	ldr	r6, [r0, #48]
	ldr	r5, [r0, #52]
	ldr	lr, [r0, #56]
	ldr	r12, [r0, #60]
	ldr	r3, [r0, #64]
	ldr	r1, [r0, #68]
	ldr	r0, [r0, #72]
	ldr	r10, [sp, #16]                  @ 4-byte Reload
	sub	r0, r4, r0
	add	r4, sp, #120
	add	r0, r0, r2
	str	r0, [sp, #192]
	sub	r0, r7, r1
	ldr	r1, [sp, #8]                    @ 4-byte Reload
	add	r0, r0, r2
	str	r0, [sp, #188]
	sub	r0, r8, r3
	ldr	r3, [sp, #96]                   @ 4-byte Reload
	add	r0, r0, r2
	str	r0, [sp, #184]
	ldr	r0, [sp, #4]                    @ 4-byte Reload
	movw	r8, #65535
	movt	r8, #31
	mov	r7, #0
	sub	r0, r0, r12
	str	r10, [sp, #196]
	add	r0, r0, r2
	str	r0, [sp, #180]
	ldr	r0, [sp, #12]                   @ 4-byte Reload
	sub	r0, r0, lr
	add	r0, r0, r2
	str	r0, [sp, #176]
	ldr	r0, [sp, #24]                   @ 4-byte Reload
	sub	r0, r0, r5
	mvn	r5, #-33554432
	add	r0, r0, r2
	str	r0, [sp, #172]
	ldr	r0, [sp, #28]                   @ 4-byte Reload
	sub	r0, r0, r6
	add	r0, r0, r2
	str	r0, [sp, #168]
	ldr	r0, [sp, #36]                   @ 4-byte Reload
	sub	r0, r0, r9
	add	r0, r0, r2
	str	r0, [sp, #164]
	ldr	r0, [sp, #44]                   @ 4-byte Reload
	sub	r0, r0, r11
	add	r0, r0, r2
	str	r0, [sp, #160]
	ldr	r0, [sp, #52]                   @ 4-byte Reload
	sub	r0, r0, r1
	ldr	r1, [sp, #20]                   @ 4-byte Reload
	add	r0, r0, r2
	str	r0, [sp, #156]
	ldr	r0, [sp, #60]                   @ 4-byte Reload
	sub	r0, r0, r1
	ldr	r1, [sp, #32]                   @ 4-byte Reload
	add	r0, r0, r2
	str	r0, [sp, #152]
	ldr	r0, [sp, #76]                   @ 4-byte Reload
	sub	r0, r0, r1
	ldr	r1, [sp, #40]                   @ 4-byte Reload
	add	r0, r0, r2
	str	r0, [sp, #148]
	ldr	r0, [sp, #84]                   @ 4-byte Reload
	sub	r0, r0, r1
	ldr	r1, [sp, #48]                   @ 4-byte Reload
	add	r0, r0, r2
	str	r0, [sp, #144]
	ldr	r0, [sp, #88]                   @ 4-byte Reload
	sub	r0, r0, r1
	ldr	r1, [sp, #56]                   @ 4-byte Reload
	add	r0, r0, r2
	str	r0, [sp, #140]
	ldr	r0, [sp, #92]                   @ 4-byte Reload
	sub	r0, r0, r1
	ldr	r1, [sp, #64]                   @ 4-byte Reload
	add	r0, r0, r2
	str	r0, [sp, #136]
	ldr	r0, [sp, #100]                  @ 4-byte Reload
	sub	r0, r0, r1
	ldr	r1, [sp, #72]                   @ 4-byte Reload
	add	r0, r0, r2
	str	r0, [sp, #132]
	ldr	r0, [sp, #108]                  @ 4-byte Reload
	sub	r0, r0, r1
	ldr	r1, [sp, #80]                   @ 4-byte Reload
	add	r0, r0, r2
	str	r0, [sp, #128]
	ldr	r0, [sp, #112]                  @ 4-byte Reload
	sub	r0, r0, r1
	ldr	r1, [sp, #68]                   @ 4-byte Reload
	add	r0, r0, r2
	str	r0, [sp, #124]
	ldr	r0, [sp, #104]                  @ 4-byte Reload
	sub	r0, r0, r1
	movw	r1, #65532
	movt	r1, #127
	add	r0, r0, r1
	mov	r1, r0
	bfc	r1, #21, #11
	str	r1, [sp, #200]
	ldr	r1, [sp, #116]                  @ 4-byte Reload
	sub	r1, r1, r3
	add	r0, r1, r0, lsr #21
	mov	r1, #0
	add	r0, r0, r2
	str	r0, [sp, #120]
.LBB15_1:                               @ =>This Inner Loop Header: Depth=1
	sub	r2, r4, r1, lsl #2
	bic	r6, r0, #-33554432
	str	r6, [r4, -r1, lsl #2]
	sub	r1, r1, #1
	and	r5, r5, r6
	ldr	r3, [r2, #4]
	orr	r7, r6, r7
	cmn	r1, #20
	add	r0, r3, r0, lsr #25
	str	r0, [r2, #4]
	bne	.LBB15_1
@ %bb.2:
	mov	r0, r4
	mov	r1, #0
	mov	r2, #84
	ldr	r6, [sp, #200]
	bl	memset
	mvn	r0, #-33554432
	eor	r1, r6, r8
	eor	r0, r5, r0
	@APP
	@NO_APP
	orr	r0, r0, r1
	orr	r1, r6, r7
	clz	r0, r0
	clz	r1, r1
	lsr	r0, r0, #5
	lsr	r1, r1, #5
	orr	r0, r1, r0
	add	sp, sp, #204
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
.Lfunc_end15:
	.size	w1435_fe_equal, .Lfunc_end15-w1435_fe_equal
	.cantunwind
	.fnend
                                        @ -- End function
	.globl	w1435_fe_cmov                   @ -- Begin function w1435_fe_cmov
	.p2align	2
	.type	w1435_fe_cmov,%function
	.code	32                              @ @w1435_fe_cmov
w1435_fe_cmov:
	.fnstart
@ %bb.0:
	.save	{r4, r5, r6, r7, r11, lr}
	push	{r4, r5, r6, r7, r11, lr}
	.pad	#4
	sub	sp, sp, #4
	str	r2, [sp]
	ldr	r3, [sp]
	ldm	r0, {r12, lr}
	sub	r2, r3, #1
	ldr	r6, [r1]
	rsb	r3, r3, #0
	and	r5, r12, r2
	ldr	r4, [r0, #8]
	and	r6, r6, r3
	ldr	r7, [r0, #12]
	orr	r6, r6, r5
	str	r6, [r0]
	ldr	r5, [r1, #4]
	and	r6, lr, r2
	and	r7, r7, r2
	and	r5, r5, r3
	orr	r6, r5, r6
	str	r6, [r0, #4]
	ldr	r6, [r1, #8]
	and	r5, r4, r2
	and	r6, r6, r3
	orr	r6, r6, r5
	str	r6, [r0, #8]
	ldr	r6, [r1, #12]
	ldr	r5, [r0, #16]
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #12]
	ldr	r7, [r1, #16]
	and	r6, r5, r2
	and	r7, r7, r3
	orr	r7, r7, r6
	str	r7, [r0, #16]
	ldr	r7, [r0, #20]
	ldr	r6, [r1, #20]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #20]
	ldr	r7, [r0, #24]
	ldr	r6, [r1, #24]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #24]
	ldr	r7, [r0, #28]
	ldr	r6, [r1, #28]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #28]
	ldr	r7, [r0, #32]
	ldr	r6, [r1, #32]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #32]
	ldr	r7, [r0, #36]
	ldr	r6, [r1, #36]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #36]
	ldr	r7, [r0, #40]
	ldr	r6, [r1, #40]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #40]
	ldr	r7, [r0, #44]
	ldr	r6, [r1, #44]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #44]
	ldr	r7, [r0, #48]
	ldr	r6, [r1, #48]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #48]
	ldr	r7, [r0, #52]
	ldr	r6, [r1, #52]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #52]
	ldr	r7, [r0, #56]
	ldr	r6, [r1, #56]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #56]
	ldr	r7, [r0, #60]
	ldr	r6, [r1, #60]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #60]
	ldr	r7, [r0, #64]
	ldr	r6, [r1, #64]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #64]
	ldr	r7, [r0, #68]
	ldr	r6, [r1, #68]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #68]
	ldr	r7, [r0, #72]
	ldr	r6, [r1, #72]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #72]
	ldr	r7, [r0, #76]
	ldr	r6, [r1, #76]
	and	r7, r7, r2
	and	r6, r6, r3
	orr	r7, r6, r7
	str	r7, [r0, #76]
	ldr	r1, [r1, #80]
	ldr	r7, [r0, #80]
	and	r1, r1, r3
	and	r2, r7, r2
	orr	r1, r1, r2
	str	r1, [r0, #80]
	add	sp, sp, #4
	pop	{r4, r5, r6, r7, r11, pc}
.Lfunc_end16:
	.size	w1435_fe_cmov, .Lfunc_end16-w1435_fe_cmov
	.cantunwind
	.fnend
                                        @ -- End function
	.type	p521_sc_n,%object               @ @p521_sc_n
	.section	.rodata,"a",%progbits
	.p2align	3, 0x0
p521_sc_n:
	.long	2436391945                      @ 0xbb6fb71e91386409
	.long	3144660766
	.long	2308720558                      @ 0x3bb5c9b8899c47ae
	.long	1001769400
	.long	4144604624                      @ 0x7fcc0148f709a5d0
	.long	2144076104
	.long	3207566955                      @ 0x51868783bf2f966b
	.long	1367771011
	.long	4294967290                      @ 0xfffffffffffffffa
	.long	4294967295
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.long	4294967295                      @ 0xffffffffffffffff
	.long	4294967295
	.long	511                             @ 0x1ff
	.long	0
	.size	p521_sc_n, 72

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",%progbits
	.addrsig
	.eabi_attribute	30, 1	@ Tag_ABI_optimization_goals
