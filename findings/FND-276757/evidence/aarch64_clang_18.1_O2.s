// aarch64_clang_18.1_O2
// compiler: Ubuntu clang version 18.1.3 (1ubuntu1)
// cmd: clang-18 -ffreestanding -nostdinc -isystem /home/marian/.hermes/cache/scratch/w1392/shimc --target=aarch64-linux-gnu -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/include -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/src -I/home/marian/.hermes/cache/scratch/w1373/repo/src -S -o - /home/marian/.hermes/cache/scratch/w1435/probe_full.c -O2
// source: rbitcoin-org/libsecp521r1 @ 5576d1da62415864b2046e0e208ad63f89d95258, unmodified p521/src/scalar_impl.h + field_impl.h
// rc=0
	.text
	.file	"probe_full.c"
	.globl	w1435_subb                      // -- Begin function w1435_subb
	.p2align	2
	.type	w1435_subb,@function
w1435_subb:                             // @w1435_subb
// %bb.0:
	adds	x8, x3, x4
	cset	w9, hs
	subs	x8, x2, x8
	ngc	x9, x9
	str	x8, [x0]
	lsr	x9, x9, #63
	str	x9, [x1]
	ret
.Lfunc_end0:
	.size	w1435_subb, .Lfunc_end0-w1435_subb
                                        // -- End function
	.globl	w1435_addc                      // -- Begin function w1435_addc
	.p2align	2
	.type	w1435_addc,@function
w1435_addc:                             // @w1435_addc
// %bb.0:
	adds	x8, x3, x2
	cset	w9, hs
	adds	x8, x8, x4
	cinc	x9, x9, hs
	str	x8, [x0]
	str	x9, [x1]
	ret
.Lfunc_end1:
	.size	w1435_addc, .Lfunc_end1-w1435_addc
                                        // -- End function
	.globl	w1435_add3                      // -- Begin function w1435_add3
	.p2align	2
	.type	w1435_add3,@function
w1435_add3:                             // @w1435_add3
// %bb.0:
	adds	x8, x3, x2
	cset	w9, hs
	adds	x8, x8, x4
	cinc	x9, x9, hs
	str	x8, [x0]
	str	x9, [x1]
	ret
.Lfunc_end2:
	.size	w1435_add3, .Lfunc_end2-w1435_add3
                                        // -- End function
	.globl	w1435_is_zero                   // -- Begin function w1435_is_zero
	.p2align	2
	.type	w1435_is_zero,@function
w1435_is_zero:                          // @w1435_is_zero
// %bb.0:
	ldp	q0, q1, [x0, #32]
	ldr	x8, [x0, #64]
	ldp	q2, q3, [x0]
	orr	v1.16b, v3.16b, v1.16b
	orr	v0.16b, v2.16b, v0.16b
	orr	v0.16b, v0.16b, v1.16b
	ext	v1.16b, v0.16b, v0.16b, #8
	orr	v0.8b, v0.8b, v1.8b
	fmov	x9, d0
	orr	x8, x9, x8
	and	x9, x8, #0xffffffff
	orr	x8, x9, x8, lsr #32
	cmp	x8, #0
	cset	w0, eq
	ret
.Lfunc_end3:
	.size	w1435_is_zero, .Lfunc_end3-w1435_is_zero
                                        // -- End function
	.globl	w1435_is_one                    // -- Begin function w1435_is_one
	.p2align	2
	.type	w1435_is_one,@function
w1435_is_one:                           // @w1435_is_one
// %bb.0:
	ldur	q0, [x0, #40]
	ldur	q1, [x0, #8]
	ldur	q2, [x0, #56]
	ldur	q3, [x0, #24]
	ldr	x8, [x0]
	orr	v0.16b, v1.16b, v0.16b
	orr	v2.16b, v3.16b, v2.16b
	eor	x8, x8, #0x1
	orr	v0.16b, v0.16b, v2.16b
	ext	v1.16b, v0.16b, v0.16b, #8
	orr	v0.8b, v0.8b, v1.8b
	fmov	x9, d0
	orr	x8, x9, x8
	cmp	x8, #0
	cset	w0, eq
	ret
.Lfunc_end4:
	.size	w1435_is_one, .Lfunc_end4-w1435_is_one
                                        // -- End function
	.globl	w1435_is_even                   // -- Begin function w1435_is_even
	.p2align	2
	.type	w1435_is_even,@function
w1435_is_even:                          // @w1435_is_even
// %bb.0:
	ldr	w8, [x0]
	mov	w9, #1                          // =0x1
	bic	w0, w9, w8
	ret
.Lfunc_end5:
	.size	w1435_is_even, .Lfunc_end5-w1435_is_even
                                        // -- End function
	.globl	w1435_is_high                   // -- Begin function w1435_is_high
	.p2align	2
	.type	w1435_is_high,@function
w1435_is_high:                          // @w1435_is_high
// %bb.0:
	mov	x9, #12804                      // =0x3204
	ldp	x8, x10, [x0]
	movk	x9, #18588, lsl #16
	movk	x9, #56207, lsl #32
	movk	x9, #23991, lsl #48
	cmp	x8, x9
	mov	x9, #9175                       // =0x23d7
	movk	x9, #17614, lsl #16
	cset	w8, hi
	movk	x9, #58588, lsl #32
	adds	x8, x10, x8
	movk	x9, #7642, lsl #48
	cset	w10, hs
	cmp	x9, x8
	ngcs	xzr, x10
	ldp	x8, x10, [x0, #16]
	cset	w9, lo
	adds	x8, x9, x8
	mov	x9, #53992                      // =0xd2e8
	movk	x9, #31620, lsl #16
	cset	w11, hs
	movk	x9, #164, lsl #32
	movk	x9, #49126, lsl #48
	cmp	x9, x8
	mov	x9, #52021                      // =0xcb35
	ngcs	xzr, x11
	movk	x9, #57239, lsl #16
	cset	w8, lo
	movk	x9, #17345, lsl #32
	adds	x8, x8, x10
	movk	x9, #10435, lsl #48
	cset	w10, hs
	cmp	x9, x8
	ngcs	xzr, x10
	ldp	x8, x10, [x0, #32]
	cset	w9, lo
	adds	x8, x9, x8
	mov	x9, #-3                         // =0xfffffffffffffffd
	cset	w11, hs
	cmp	x9, x8
	ngcs	xzr, x11
	cset	w8, lo
	cmn	x8, x10
	ldp	x8, x10, [x0, #48]
	cset	w9, hs
	cmn	x9, x8
	cset	w8, hs
	cmn	x8, x10
	ldr	x8, [x0, #64]
	cset	w9, hs
	adds	x8, x9, x8
	mov	w9, #255                        // =0xff
	cset	w10, hs
	cmp	x9, x8
	ngcs	xzr, x10
	cset	w0, lo
	ret
.Lfunc_end6:
	.size	w1435_is_high, .Lfunc_end6-w1435_is_high
                                        // -- End function
	.globl	w1435_eq                        // -- Begin function w1435_eq
	.p2align	2
	.type	w1435_eq,@function
w1435_eq:                               // @w1435_eq
// %bb.0:
	ldp	q0, q1, [x0, #32]
	ldr	x8, [x0, #64]
	ldp	q2, q3, [x1, #32]
	ldr	x9, [x1, #64]
	ldp	q4, q5, [x0]
	cmp	x9, x8
	ldp	q6, q7, [x1]
	cmeq	v1.2d, v3.2d, v1.2d
	cmeq	v0.2d, v2.2d, v0.2d
	cset	w8, eq
	cmeq	v2.2d, v7.2d, v5.2d
	cmeq	v3.2d, v6.2d, v4.2d
	uzp1	v0.4s, v0.4s, v1.4s
	uzp1	v1.4s, v3.4s, v2.4s
	uzp1	v0.8h, v1.8h, v0.8h
	mvn	v0.16b, v0.16b
	xtn	v0.8b, v0.8h
	umaxv	b0, v0.8b
	fmov	w9, s0
	bic	w0, w8, w9
	ret
.Lfunc_end7:
	.size	w1435_eq, .Lfunc_end7-w1435_eq
                                        // -- End function
	.globl	w1435_cond_negate               // -- Begin function w1435_cond_negate
	.p2align	2
	.type	w1435_cond_negate,@function
w1435_cond_negate:                      // @w1435_cond_negate
// %bb.0:
	sub	sp, sp, #128
	stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
	mov	x20, x0
	mov	w19, w1
	mov	x0, sp
	mov	x1, x20
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	str	x21, [sp, #96]                  // 8-byte Folded Spill
	add	x29, sp, #80
	mov	x21, sp
	bl	p521_scalar_negate
	str	w19, [x29, #28]
	mov	x0, sp
	mov	w1, wzr
	ldrsw	x8, [x29, #28]
	ldp	q0, q3, [x20]
	ldp	q4, q5, [sp]
	mov	w2, #72                         // =0x48
	sub	x9, x8, #1
	neg	x8, x8
	ldr	x10, [x20, #64]
	dup	v1.2d, x9
	dup	v2.2d, x8
	ldr	x11, [sp, #64]
	ldp	q6, q7, [x20, #32]
	and	x9, x10, x9
	ldp	q16, q17, [sp, #32]
	and	x8, x11, x8
	and	v0.16b, v1.16b, v0.16b
	and	v4.16b, v4.16b, v2.16b
	and	v3.16b, v3.16b, v1.16b
	and	v5.16b, v5.16b, v2.16b
	and	v6.16b, v6.16b, v1.16b
	and	v1.16b, v7.16b, v1.16b
	and	v7.16b, v16.16b, v2.16b
	and	v2.16b, v17.16b, v2.16b
	orr	x8, x8, x9
	orr	v0.16b, v4.16b, v0.16b
	str	x8, [x20, #64]
	orr	v3.16b, v5.16b, v3.16b
	orr	v4.16b, v7.16b, v6.16b
	orr	v1.16b, v2.16b, v1.16b
	stp	q0, q3, [x20]
	stp	q4, q1, [x20, #32]
	bl	memset
	//APP
	//NO_APP
	cmp	w19, #0
	mov	w8, #1                          // =0x1
	ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
	ldr	x21, [sp, #96]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	cneg	w0, w8, ne
	add	sp, sp, #128
	ret
.Lfunc_end8:
	.size	w1435_cond_negate, .Lfunc_end8-w1435_cond_negate
                                        // -- End function
	.globl	w1435_negate                    // -- Begin function w1435_negate
	.p2align	2
	.type	w1435_negate,@function
w1435_negate:                           // @w1435_negate
// %bb.0:
	b	p521_scalar_negate
.Lfunc_end9:
	.size	w1435_negate, .Lfunc_end9-w1435_negate
                                        // -- End function
	.p2align	2                               // -- Begin function p521_scalar_negate
	.type	p521_scalar_negate,@function
p521_scalar_negate:                     // @p521_scalar_negate
// %bb.0:
	sub	sp, sp, #16
	ldur	q0, [x1, #40]
	ldur	q1, [x1, #8]
	mov	x9, #25609                      // =0x6409
	ldur	q2, [x1, #56]
	ldur	q3, [x1, #24]
	movk	x9, #37176, lsl #16
	orr	v0.16b, v1.16b, v0.16b
	ldr	x10, [x1]
	movk	x9, #46878, lsl #32
	orr	v2.16b, v3.16b, v2.16b
	movk	x9, #47983, lsl #48
	orr	v0.16b, v0.16b, v2.16b
	ext	v1.16b, v0.16b, v0.16b, #8
	orr	v0.8b, v0.8b, v1.8b
	fmov	x8, d0
	orr	x8, x8, x10
	and	x11, x8, #0xffffffff
	orr	x8, x11, x8, lsr #32
	cmp	x8, #0
	cset	w8, ne
	subs	x9, x9, x10
	str	w8, [sp, #12]
	ngc	x10, xzr
	ldrsw	x8, [sp, #12]
	neg	x8, x8
	and	x9, x9, x8
	str	x9, [x0]
	ldr	x9, [x1, #8]
	adds	x9, x9, x10, lsr #63
	mov	x10, #18350                     // =0x47ae
	movk	x10, #35228, lsl #16
	cset	w11, hs
	movk	x10, #51640, lsl #32
	movk	x10, #15285, lsl #48
	subs	x9, x10, x9
	and	x9, x9, x8
	ngc	x10, x11
	str	x9, [x0, #8]
	ldr	x9, [x1, #16]
	adds	x9, x9, x10, lsr #63
	mov	x10, #42448                     // =0xa5d0
	movk	x10, #63241, lsl #16
	cset	w11, hs
	movk	x10, #328, lsl #32
	movk	x10, #32716, lsl #48
	subs	x9, x10, x9
	and	x9, x9, x8
	ngc	x10, x11
	str	x9, [x0, #16]
	ldr	x9, [x1, #24]
	adds	x9, x9, x10, lsr #63
	mov	x10, #38507                     // =0x966b
	movk	x10, #48943, lsl #16
	cset	w11, hs
	movk	x10, #34691, lsl #32
	movk	x10, #20870, lsl #48
	subs	x9, x10, x9
	and	x9, x9, x8
	ngc	x10, x11
	str	x9, [x0, #24]
	ldr	x9, [x1, #32]
	adds	x9, x9, x10, lsr #63
	mov	x10, #-6                        // =0xfffffffffffffffa
	cset	w11, hs
	subs	x9, x10, x9
	and	x9, x9, x8
	ngc	x10, x11
	str	x9, [x0, #32]
	ldr	x9, [x1, #40]
	adds	x9, x9, x10, lsr #63
	bic	x9, x8, x9
	str	x9, [x0, #40]
	cset	w9, hs
	ldr	x10, [x1, #48]
	neg	x9, x9
	adds	x9, x10, x9, lsr #63
	bic	x9, x8, x9
	str	x9, [x0, #48]
	cset	w9, hs
	ldr	x10, [x1, #56]
	neg	x9, x9
	adds	x9, x10, x9, lsr #63
	bic	x9, x8, x9
	str	x9, [x0, #56]
	cset	w9, hs
	ldr	x10, [x1, #64]
	neg	x9, x9
	add	x9, x10, x9, lsr #63
	mov	w10, #511                       // =0x1ff
	sub	x9, x10, x9
	and	x8, x9, x8
	str	x8, [x0, #64]
	add	sp, sp, #16
	ret
.Lfunc_end10:
	.size	p521_scalar_negate, .Lfunc_end10-p521_scalar_negate
                                        // -- End function
	.globl	w1435_cmov                      // -- Begin function w1435_cmov
	.p2align	2
	.type	w1435_cmov,@function
w1435_cmov:                             // @w1435_cmov
// %bb.0:
	sub	sp, sp, #16
	str	w2, [sp, #12]
	ldrsw	x9, [sp, #12]
	ldp	x11, x12, [x0]
	ldr	x10, [x1]
	sub	x8, x9, #1
	neg	x9, x9
	and	x11, x8, x11
	and	x10, x10, x9
	orr	x10, x10, x11
	and	x11, x12, x8
	str	x10, [x0]
	ldr	x10, [x1, #8]
	and	x10, x10, x9
	orr	x10, x10, x11
	ldp	x11, x12, [x0, #16]
	str	x10, [x0, #8]
	ldr	x10, [x1, #16]
	and	x11, x11, x8
	and	x10, x10, x9
	orr	x10, x10, x11
	and	x11, x12, x8
	str	x10, [x0, #16]
	ldr	x10, [x1, #24]
	and	x10, x10, x9
	orr	x10, x10, x11
	ldp	x11, x12, [x0, #32]
	str	x10, [x0, #24]
	ldr	x10, [x1, #32]
	and	x11, x11, x8
	and	x10, x10, x9
	orr	x10, x10, x11
	and	x11, x12, x8
	str	x10, [x0, #32]
	ldr	x10, [x1, #40]
	and	x10, x10, x9
	orr	x10, x10, x11
	ldp	x11, x12, [x0, #48]
	str	x10, [x0, #40]
	ldr	x10, [x1, #48]
	and	x11, x11, x8
	and	x10, x10, x9
	orr	x10, x10, x11
	and	x11, x12, x8
	str	x10, [x0, #48]
	ldr	x10, [x1, #56]
	and	x10, x10, x9
	orr	x10, x10, x11
	str	x10, [x0, #56]
	ldr	x10, [x0, #64]
	ldr	x11, [x1, #64]
	and	x8, x10, x8
	and	x9, x11, x9
	orr	x8, x9, x8
	str	x8, [x0, #64]
	add	sp, sp, #16
	ret
.Lfunc_end11:
	.size	w1435_cmov, .Lfunc_end11-w1435_cmov
                                        // -- End function
	.globl	w1435_set_b66                   // -- Begin function w1435_set_b66
	.p2align	2
	.type	w1435_set_b66,@function
w1435_set_b66:                          // @w1435_set_b66
// %bb.0:
	b	p521_scalar_set_b66
.Lfunc_end12:
	.size	w1435_set_b66, .Lfunc_end12-w1435_set_b66
                                        // -- End function
	.p2align	2                               // -- Begin function p521_scalar_set_b66
	.type	p521_scalar_set_b66,@function
p521_scalar_set_b66:                    // @p521_scalar_set_b66
// %bb.0:
	sub	sp, sp, #256
	ldur	x10, [x1, #58]
	ldur	x11, [x1, #50]
	mov	x15, x1
	ldur	x12, [x1, #42]
	ldur	x13, [x1, #34]
	mov	x8, #42449                      // =0xa5d1
	rev	x10, x10
	rev	x11, x11
	ldrb	w16, [x1]
	stp	x10, x11, [sp, #8]
	rev	x10, x12
	ldur	x12, [x1, #26]
	rev	x11, x13
	ldur	x13, [x1, #18]
	mov	x9, #42448                      // =0xa5d0
	stp	x10, x11, [sp, #24]
	ldr	x14, [x15, #2]!
	rev	x10, x12
	ldur	x12, [x1, #10]
	rev	x11, x13
	ldrb	w13, [x1, #1]
	stp	x10, x11, [sp, #40]
	rev	x14, x14
	rev	x11, x12
	mov	x10, #38508                     // =0x966c
	mov	x12, #18351                     // =0x47af
	orr	x17, x13, x16, lsl #8
	stp	x11, x14, [sp, #56]
	mov	x11, #38507                     // =0x966b
	mov	x13, #18350                     // =0x47ae
	mov	x14, #25609                     // =0x6409
	movk	x8, #63241, lsl #16
	movk	x9, #63241, lsl #16
	movk	x10, #48943, lsl #16
	movk	x11, #48943, lsl #16
	movk	x12, #35228, lsl #16
	movk	x13, #35228, lsl #16
	movk	x14, #37176, lsl #16
	movk	x8, #328, lsl #32
	movk	x9, #328, lsl #32
	movk	x10, #34691, lsl #32
	movk	x11, #34691, lsl #32
	movk	x12, #51640, lsl #32
	movk	x13, #51640, lsl #32
	movk	x14, #46878, lsl #32
	movk	x8, #32716, lsl #48
	movk	x9, #32716, lsl #48
	movk	x10, #20870, lsl #48
	movk	x11, #20870, lsl #48
	movk	x12, #15285, lsl #48
	movk	x13, #15285, lsl #48
	movk	x14, #47983, lsl #48
	stp	x29, x30, [sp, #160]            // 16-byte Folded Spill
	stp	x28, x27, [sp, #176]            // 16-byte Folded Spill
	add	x29, sp, #160
	stp	x26, x25, [sp, #192]            // 16-byte Folded Spill
	stp	x24, x23, [sp, #208]            // 16-byte Folded Spill
	stp	x22, x21, [sp, #224]            // 16-byte Folded Spill
	stp	x20, x19, [sp, #240]            // 16-byte Folded Spill
	str	x17, [sp, #72]
	cbz	x2, .LBB13_2
// %bb.1:
	ldp	x18, x3, [sp, #8]
	cmp	x18, x14
	csel	x18, x12, x13, lo
	cmp	x18, x3
	ldp	x18, x4, [sp, #24]
	csel	x3, x8, x9, hi
	cmp	x3, x18
	ldp	x3, x5, [sp, #40]
	csel	x18, x10, x11, hi
	cmp	x18, x4
	ldp	x6, x4, [sp, #56]
	mov	x18, #-6                        // =0xfffffffffffffffa
	cinc	x18, x18, hi
	and	x5, x5, x6
	cmp	x18, x3
	mov	x3, #-1                         // =0xffffffffffffffff
	and	x18, x5, x4
	ccmp	x18, x3, #0, ls
	mov	w18, #511                       // =0x1ff
	cinc	x18, x18, ne
	cmp	w16, #1
	ccmp	x18, x17, #0, ls
	cset	w16, ls
	str	w16, [x2]
.LBB13_2:
	mov	x16, xzr
	add	x17, sp, #80
.LBB13_3:                               // =>This Inner Loop Header: Depth=1
	eor	x18, x16, #0x38
	ldr	x18, [x15, x18]
	rev	x18, x18
	str	x18, [x17, x16]
	add	x16, x16, #8
	cmp	x16, #64
	b.ne	.LBB13_3
// %bb.4:
	ldrb	w3, [x1]
	mov	x17, #47185                     // =0xb851
	mov	x2, #39927                      // =0x9bf7
	movk	x17, #30307, lsl #16
	movk	x2, #28359, lsl #16
	mov	x5, #23087                      // =0x5a2f
	lsr	x18, x3, #1
	movk	x17, #13895, lsl #32
	movk	x2, #18657, lsl #32
	movk	x17, #50250, lsl #48
	movk	x2, #17552, lsl #48
	movk	x5, #2294, lsl #16
	mul	x4, x18, x17
	ldp	x19, x6, [sp, #80]
	movk	x5, #65207, lsl #32
	mov	x25, #-1                        // =0xffffffffffffffff
	mul	x15, x18, x2
	movk	x5, #32819, lsl #48
	umulh	x16, x18, x2
	adds	x4, x4, x6
	umulh	x17, x18, x17
	cset	w6, hs
	adds	x15, x15, x19
	mov	x19, #27028                     // =0x6994
	movk	x19, #16592, lsl #16
	mul	x7, x18, x5
	movk	x19, #30844, lsl #32
	adcs	x16, x4, x16
	movk	x19, #44665, lsl #48
	umulh	x5, x18, x5
	adc	x17, x17, x6
	ldp	x20, x6, [sp, #96]
	mul	x4, x18, x19
	umulh	x19, x18, x19
	adds	x7, x7, x20
	cset	w20, hs
	adds	x17, x7, x17
	ldp	x7, x21, [sp, #112]
	adc	x5, x5, x20
	adds	x4, x4, x6
	add	x6, x18, x18, lsl #2
	cset	w20, hs
	adds	x18, x4, x5
	mov	x5, #47186                      // =0xb852
	adc	x19, x19, x20
	adds	x6, x6, x7
	movk	x5, #30307, lsl #16
	cset	w20, hs
	adds	x2, x15, x2
	movk	x5, #13895, lsl #32
	adc	x4, xzr, x25
	movk	x5, #50250, lsl #48
	asr	x4, x4, #63
	adds	x7, x4, x16
	cinc	x22, x4, hs
	adds	x4, x7, x5
	mov	x7, #23088                      // =0x5a30
	adc	x5, x22, x25
	movk	x7, #2294, lsl #16
	asr	x5, x5, #63
	movk	x7, #65207, lsl #32
	movk	x7, #32819, lsl #48
	adds	x22, x5, x17
	cinc	x23, x5, hs
	adds	x5, x22, x7
	mov	x22, #27029                     // =0x6995
	adc	x7, x23, x25
	movk	x22, #16592, lsl #16
	asr	x7, x7, #63
	movk	x22, #30844, lsl #32
	movk	x22, #44665, lsl #48
	adds	x23, x7, x18
	cinc	x24, x7, hs
	adds	x7, x23, x22
	adc	x22, x24, x25
	adds	x19, x6, x19
	ldp	x6, x23, [sp, #128]
	adcs	x21, x21, x20
	asr	x22, x22, #63
	adcs	x20, x6, xzr
	adcs	x6, x23, xzr
	mrs	x26, NZCV
	ldrb	w30, [x1, #1]
	adds	x23, x22, x19
	cinc	x24, x22, hs
	adds	x22, x23, #6
	bfi	x30, x3, #8, #1
	adc	x23, x24, x25
	asr	x23, x23, #63
	adds	x24, x21, x23
	cinc	x23, x23, hs
	adds	x24, x24, #1
	adc	x23, x23, x25
	asr	x23, x23, #63
	adds	x27, x20, x23
	cinc	x28, x23, hs
	adds	x23, x27, #1
	adc	x27, x28, x25
	asr	x27, x27, #63
	adds	x28, x6, x27
	cinc	x27, x27, hs
	adds	x1, x28, #1
	adc	x27, x27, x25
	msr	NZCV, x26
	cinc	x3, x30, hs
	asr	x27, x27, #63
	stp	x15, x16, [sp, #80]
	stp	x17, x18, [sp, #96]
	adc	x26, x27, x30
	cmp	x15, x14
	stp	x19, x21, [sp, #112]
	csel	x12, x12, x13, lo
	stp	x20, x6, [sp, #128]
	cmp	x12, x16
	str	x3, [sp, #144]
	csel	x8, x8, x9, hi
	mov	x9, #-6                         // =0xfffffffffffffffa
	cmp	x8, x17
	csel	x8, x10, x11, hi
	cmp	x8, x18
	and	x8, x21, x20
	cinc	x9, x9, hi
	and	x8, x8, x6
	cmp	x9, x19
	mov	w9, #511                        // =0x1ff
	ccmp	x8, x25, #0, ls
	cinc	x8, x9, ne
	sub	x9, x26, #511
	cmp	x8, x3
	cset	w8, ls
	stur	w8, [x29, #-4]
	ldursw	x8, [x29, #-4]
	neg	x10, x8
	sub	x8, x8, #1
	and	x11, x8, x15
	and	x12, x10, x2
	and	x13, x8, x16
	and	x14, x10, x4
	and	x15, x8, x17
	and	x16, x10, x5
	and	x17, x8, x18
	and	x18, x7, x10
	orr	x11, x11, x12
	orr	x13, x13, x14
	orr	x14, x15, x16
	orr	x15, x18, x17
	and	x2, x8, x19
	and	x4, x22, x10
	and	x5, x21, x8
	and	x12, x24, x10
	stp	x11, x13, [x0]
	and	x11, x20, x8
	and	x13, x23, x10
	stp	x14, x15, [x0, #16]
	and	x14, x6, x8
	and	x15, x1, x10
	and	x8, x3, x8
	and	x9, x9, x10
	orr	x16, x4, x2
	orr	x12, x12, x5
	orr	x11, x13, x11
	orr	x10, x15, x14
	orr	x8, x9, x8
	stp	x16, x12, [x0, #32]
	stp	x11, x10, [x0, #48]
	mov	w1, wzr
	mov	w2, #72                         // =0x48
	str	x8, [x0, #64]
	add	x0, sp, #80
	add	x19, sp, #80
	bl	memset
	//APP
	//NO_APP
	add	x0, sp, #8
	mov	w1, wzr
	mov	w2, #72                         // =0x48
	add	x19, sp, #8
	bl	memset
	//APP
	//NO_APP
	ldp	x20, x19, [sp, #240]            // 16-byte Folded Reload
	ldp	x22, x21, [sp, #224]            // 16-byte Folded Reload
	ldp	x24, x23, [sp, #208]            // 16-byte Folded Reload
	ldp	x26, x25, [sp, #192]            // 16-byte Folded Reload
	ldp	x28, x27, [sp, #176]            // 16-byte Folded Reload
	ldp	x29, x30, [sp, #160]            // 16-byte Folded Reload
	add	sp, sp, #256
	ret
.Lfunc_end13:
	.size	p521_scalar_set_b66, .Lfunc_end13-p521_scalar_set_b66
                                        // -- End function
	.globl	w1435_set_b66_sk                // -- Begin function w1435_set_b66_sk
	.p2align	2
	.type	w1435_set_b66_sk,@function
w1435_set_b66_sk:                       // @w1435_set_b66_sk
// %bb.0:
	stp	x29, x30, [sp, #-32]!           // 16-byte Folded Spill
	mov	x29, sp
	str	x19, [sp, #16]                  // 8-byte Folded Spill
	mov	x19, x0
	add	x2, x29, #24
	str	wzr, [x29, #24]
	bl	p521_scalar_set_b66
	ldp	x8, x9, [x19]
	ldr	x1, [x19, #64]
	ldp	x10, x11, [x19, #16]
	ldp	x12, x13, [x19, #32]
	ldp	x16, x18, [x19, #48]
	orr	x14, x9, x8
	orr	x15, x10, x11
	orr	x17, x12, x13
	orr	x14, x14, x15
	orr	x15, x17, x16
	orr	x14, x14, x15
	orr	x15, x18, x1
	orr	x14, x14, x15
	ldr	w15, [x29, #24]
	and	x17, x14, #0xffffffff
	orr	x14, x17, x14, lsr #32
	cmp	w15, #0
	ccmp	x14, #0, #4, eq
	cset	w0, ne
	eor	w14, w0, #0x1
	str	w14, [x29, #28]
	ldrsw	x14, [x29, #28]
	sub	x14, x14, #1
	and	x8, x14, x8
	and	x9, x14, x9
	stp	x8, x9, [x19]
	and	x8, x14, x10
	and	x9, x14, x11
	stp	x8, x9, [x19, #16]
	and	x8, x14, x12
	and	x9, x14, x13
	stp	x8, x9, [x19, #32]
	and	x8, x14, x16
	and	x9, x14, x18
	stp	x8, x9, [x19, #48]
	and	x8, x14, x1
	str	x8, [x19, #64]
	ldr	x19, [sp, #16]                  // 8-byte Folded Reload
	ldp	x29, x30, [sp], #32             // 16-byte Folded Reload
	ret
.Lfunc_end14:
	.size	w1435_set_b66_sk, .Lfunc_end14-w1435_set_b66_sk
                                        // -- End function
	.globl	w1435_sc_add                    // -- Begin function w1435_sc_add
	.p2align	2
	.type	w1435_sc_add,@function
w1435_sc_add:                           // @w1435_sc_add
// %bb.0:
	sub	sp, sp, #112
	ldp	x8, x11, [x2]
	mov	x4, #47186                      // =0xb852
	ldp	x9, x10, [x1]
	movk	x4, #30307, lsl #16
	movk	x4, #13895, lsl #32
	mov	x5, #23088                      // =0x5a30
	mov	x6, #27029                      // =0x6995
	movk	x4, #50250, lsl #48
	movk	x5, #2294, lsl #16
	movk	x6, #16592, lsl #16
	adds	x8, x8, x9
	movk	x5, #65207, lsl #32
	movk	x6, #30844, lsl #32
	adcs	x9, x10, xzr
	ldp	x10, x14, [x1, #16]
	cset	w13, hs
	adds	x9, x9, x11
	movk	x5, #32819, lsl #48
	movk	x6, #44665, lsl #48
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #80
	adcs	x10, x10, x13
	ldp	x12, x13, [x2, #16]
	cset	w15, hs
	str	x19, [sp, #96]                  // 8-byte Folded Spill
	stp	x8, x9, [sp, #8]
	adds	x11, x10, x12
	adcs	x10, x14, x15
	cset	w15, hs
	adds	x10, x10, x13
	ldp	x12, x13, [x1, #32]
	stp	x11, x10, [sp, #24]
	adcs	x12, x12, x15
	ldp	x14, x15, [x2, #32]
	cset	w16, hs
	adds	x12, x12, x14
	adcs	x13, x13, x16
	cset	w18, hs
	adds	x14, x13, x15
	ldp	x16, x15, [x1, #48]
	stp	x12, x14, [sp, #40]
	adcs	x13, x16, x18
	ldp	x17, x16, [x2, #48]
	cset	w18, hs
	adds	x13, x13, x17
	ldr	x17, [x1, #64]
	ldr	x1, [x2, #64]
	adcs	x15, x15, x18
	cset	w18, hs
	adds	x15, x15, x16
	add	x16, x1, x17
	mov	x17, #25609                     // =0x6409
	adc	x16, x16, x18
	and	x18, x14, x13
	movk	x17, #37176, lsl #16
	and	x18, x18, x15
	stp	x13, x15, [sp, #56]
	movk	x17, #46878, lsl #32
	str	x16, [sp, #72]
	movk	x17, #47983, lsl #48
	cmp	x8, x17
	mov	x17, #18350                     // =0x47ae
	movk	x17, #35228, lsl #16
	movk	x17, #51640, lsl #32
	movk	x17, #15285, lsl #48
	cinc	x17, x17, lo
	cmp	x17, x9
	mov	x17, #42448                     // =0xa5d0
	movk	x17, #63241, lsl #16
	movk	x17, #328, lsl #32
	movk	x17, #32716, lsl #48
	cinc	x17, x17, hi
	cmp	x17, x11
	mov	x17, #38507                     // =0x966b
	movk	x17, #48943, lsl #16
	movk	x17, #34691, lsl #32
	movk	x17, #20870, lsl #48
	cinc	x17, x17, hi
	cmp	x17, x10
	mov	x17, #-6                        // =0xfffffffffffffffa
	cinc	x17, x17, hi
	cmp	x17, x12
	mov	x17, #-1                        // =0xffffffffffffffff
	ccmp	x18, x17, #0, ls
	mov	w18, #511                       // =0x1ff
	cinc	x18, x18, ne
	cmp	x18, x16
	mov	x18, #39927                     // =0x9bf7
	movk	x18, #28359, lsl #16
	cset	w1, ls
	movk	x18, #18657, lsl #32
	str	w1, [x29, #28]
	movk	x18, #17552, lsl #48
	ldrsw	x1, [x29, #28]
	adds	x2, x8, x18
	adc	x18, xzr, x17
	asr	x18, x18, #63
	adds	x3, x18, x9
	cinc	x18, x18, hs
	adds	x3, x3, x4
	adc	x18, x18, x17
	asr	x18, x18, #63
	adds	x4, x11, x18
	cinc	x18, x18, hs
	adds	x4, x4, x5
	adc	x18, x18, x17
	asr	x18, x18, #63
	adds	x5, x10, x18
	cinc	x18, x18, hs
	adds	x5, x5, x6
	adc	x18, x18, x17
	asr	x18, x18, #63
	adds	x6, x12, x18
	cinc	x18, x18, hs
	adds	x6, x6, #6
	adc	x18, x18, x17
	asr	x7, x18, #63
	neg	x18, x1
	sub	x1, x1, #1
	and	x8, x1, x8
	and	x2, x18, x2
	and	x9, x1, x9
	adds	x19, x14, x7
	orr	x8, x8, x2
	and	x3, x18, x3
	cinc	x2, x7, hs
	adds	x7, x19, #1
	orr	x9, x9, x3
	adc	x2, x2, x17
	stp	x8, x9, [x0]
	and	x8, x1, x11
	asr	x2, x2, #63
	and	x9, x18, x4
	and	x10, x1, x10
	orr	x8, x8, x9
	add	x19, sp, #8
	adds	x11, x13, x2
	cinc	x9, x2, hs
	adds	x11, x11, #1
	and	x2, x18, x5
	adc	x9, x9, x17
	orr	x10, x10, x2
	mov	w2, #72                         // =0x48
	asr	x9, x9, #63
	stp	x8, x10, [x0, #16]
	and	x8, x1, x12
	and	x10, x18, x6
	adds	x12, x15, x9
	orr	x8, x8, x10
	and	x10, x1, x14
	cinc	x9, x9, hs
	adds	x12, x12, #1
	and	x14, x18, x7
	adc	x9, x9, x17
	orr	x10, x10, x14
	and	x12, x18, x12
	add	x9, x16, x9, asr #63
	stp	x8, x10, [x0, #32]
	and	x8, x1, x13
	and	x10, x18, x11
	and	x11, x1, x15
	sub	x9, x9, #511
	orr	x8, x8, x10
	orr	x10, x11, x12
	and	x11, x1, x16
	and	x9, x9, x18
	stp	x8, x10, [x0, #48]
	orr	x8, x11, x9
	mov	w1, wzr
	str	x8, [x0, #64]
	add	x0, sp, #8
	bl	memset
	//APP
	//NO_APP
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	ldr	x19, [sp, #96]                  // 8-byte Folded Reload
	add	sp, sp, #112
	ret
.Lfunc_end15:
	.size	w1435_sc_add, .Lfunc_end15-w1435_sc_add
                                        // -- End function
	.globl	w1435_fe_equal                  // -- Begin function w1435_fe_equal
	.p2align	2
	.type	w1435_fe_equal,@function
w1435_fe_equal:                         // @w1435_fe_equal
// %bb.0:
	ldr	x9, [x0, #64]
	ldr	x10, [x1, #64]
	mov	x8, #576460752303423484         // =0x7fffffffffffffc
	ldp	x12, x13, [x0]
	sub	x9, x10, x9
	ldp	x11, x10, [x1]
	add	x9, x9, x8
	mov	x8, #1152921504606846972        // =0xffffffffffffffc
	sub	x11, x11, x12
	sub	x10, x10, x13
	add	x11, x11, x9, lsr #57
	ldp	x12, x15, [x1, #16]
	ldp	x13, x14, [x0, #16]
	and	x9, x9, #0x1ffffffffffffff
	add	x11, x11, x8
	add	x10, x10, x11, lsr #58
	sub	x12, x12, x13
	sub	x13, x15, x14
	add	x10, x10, x8
	ldp	x14, x17, [x1, #32]
	add	x12, x12, x10, lsr #58
	ldp	x15, x16, [x0, #32]
	add	x12, x12, x8
	add	x13, x13, x12, lsr #58
	sub	x14, x14, x15
	sub	x15, x17, x16
	ldp	x17, x18, [x0, #48]
	add	x13, x13, x8
	ldp	x16, x0, [x1, #48]
	add	x14, x14, x13, lsr #58
	add	x14, x14, x8
	sub	x16, x16, x17
	sub	x17, x0, x18
	add	x15, x15, x14, lsr #58
	orr	x18, x10, x11
	and	x10, x11, x10
	orr	x11, x18, x12
	and	x10, x10, x12
	add	x15, x15, x8
	orr	x11, x11, x13
	and	x10, x10, x13
	add	x16, x16, x15, lsr #58
	orr	x11, x11, x14
	and	x10, x10, x14
	orr	x11, x11, x15
	and	x10, x10, x15
	add	x12, x16, x8
	add	x13, x17, x12, lsr #58
	orr	x11, x11, x12
	and	x10, x10, x12
	add	x8, x13, x8
	add	x9, x9, x8, lsr #58
	orr	x11, x11, x8
	and	x8, x10, x8
	mov	x10, #288230376151711743        // =0x3ffffffffffffff
	and	x11, x11, #0x3ffffffffffffff
	bics	xzr, x10, x8
	mov	x8, #144115188075855871         // =0x1ffffffffffffff
	orr	x10, x11, x9
	ccmp	x9, x8, #0, eq
	ccmp	x10, #0, #4, ne
	cset	w0, eq
	ret
.Lfunc_end16:
	.size	w1435_fe_equal, .Lfunc_end16-w1435_fe_equal
                                        // -- End function
	.globl	w1435_fe_cmov                   // -- Begin function w1435_fe_cmov
	.p2align	2
	.type	w1435_fe_cmov,@function
w1435_fe_cmov:                          // @w1435_fe_cmov
// %bb.0:
	sub	sp, sp, #16
	str	w2, [sp, #12]
	ldrsw	x9, [sp, #12]
	ldp	x11, x12, [x0]
	ldr	x10, [x1]
	sub	x8, x9, #1
	neg	x9, x9
	and	x11, x8, x11
	and	x10, x10, x9
	orr	x10, x10, x11
	and	x11, x12, x8
	str	x10, [x0]
	ldr	x10, [x1, #8]
	and	x10, x10, x9
	orr	x10, x10, x11
	ldp	x11, x12, [x0, #16]
	str	x10, [x0, #8]
	ldr	x10, [x1, #16]
	and	x11, x11, x8
	and	x10, x10, x9
	orr	x10, x10, x11
	and	x11, x12, x8
	str	x10, [x0, #16]
	ldr	x10, [x1, #24]
	and	x10, x10, x9
	orr	x10, x10, x11
	ldp	x11, x12, [x0, #32]
	str	x10, [x0, #24]
	ldr	x10, [x1, #32]
	and	x11, x11, x8
	and	x10, x10, x9
	orr	x10, x10, x11
	and	x11, x12, x8
	str	x10, [x0, #32]
	ldr	x10, [x1, #40]
	and	x10, x10, x9
	orr	x10, x10, x11
	ldp	x11, x12, [x0, #48]
	str	x10, [x0, #40]
	ldr	x10, [x1, #48]
	and	x11, x11, x8
	and	x10, x10, x9
	orr	x10, x10, x11
	and	x11, x12, x8
	str	x10, [x0, #48]
	ldr	x10, [x1, #56]
	and	x10, x10, x9
	orr	x10, x10, x11
	str	x10, [x0, #56]
	ldr	x10, [x0, #64]
	ldr	x11, [x1, #64]
	and	x8, x10, x8
	and	x9, x11, x9
	orr	x8, x9, x8
	str	x8, [x0, #64]
	add	sp, sp, #16
	ret
.Lfunc_end17:
	.size	w1435_fe_cmov, .Lfunc_end17-w1435_fe_cmov
                                        // -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
