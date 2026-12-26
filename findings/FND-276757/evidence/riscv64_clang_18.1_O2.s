// riscv64_clang_18.1_O2
// compiler: Ubuntu clang version 18.1.3 (1ubuntu1)
// cmd: clang-18 -ffreestanding -nostdinc -isystem /home/marian/.hermes/cache/scratch/w1392/shimc --target=riscv64-linux-gnu -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/include -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/src -I/home/marian/.hermes/cache/scratch/w1373/repo/src -S -o - /home/marian/.hermes/cache/scratch/w1435/probe_full.c -O2
// source: rbitcoin-org/libsecp521r1 @ 5576d1da62415864b2046e0e208ad63f89d95258, unmodified p521/src/scalar_impl.h + field_impl.h
// rc=0
	.text
	.attribute	4, 16
	.attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"probe_full.c"
	.globl	w1435_subb                      # -- Begin function w1435_subb
	.p2align	1
	.type	w1435_subb,@function
w1435_subb:                             # @w1435_subb
# %bb.0:
	add	a4, a4, a3
	sltu	a3, a4, a3
	sltu	a5, a2, a4
	add	a3, a3, a5
	neg	a3, a3
	sub	a2, a2, a4
	sd	a2, 0(a0)
	srli	a3, a3, 63
	sd	a3, 0(a1)
	ret
.Lfunc_end0:
	.size	w1435_subb, .Lfunc_end0-w1435_subb
                                        # -- End function
	.globl	w1435_addc                      # -- Begin function w1435_addc
	.p2align	1
	.type	w1435_addc,@function
w1435_addc:                             # @w1435_addc
# %bb.0:
	add	a2, a2, a3
	sltu	a3, a2, a3
	add	a4, a4, a2
	sltu	a2, a4, a2
	add	a2, a2, a3
	sd	a4, 0(a0)
	sd	a2, 0(a1)
	ret
.Lfunc_end1:
	.size	w1435_addc, .Lfunc_end1-w1435_addc
                                        # -- End function
	.globl	w1435_add3                      # -- Begin function w1435_add3
	.p2align	1
	.type	w1435_add3,@function
w1435_add3:                             # @w1435_add3
# %bb.0:
	add	a2, a2, a3
	sltu	a3, a2, a3
	add	a4, a4, a2
	sltu	a2, a4, a2
	add	a2, a2, a3
	sd	a4, 0(a0)
	sd	a2, 0(a1)
	ret
.Lfunc_end2:
	.size	w1435_add3, .Lfunc_end2-w1435_add3
                                        # -- End function
	.globl	w1435_is_zero                   # -- Begin function w1435_is_zero
	.p2align	1
	.type	w1435_is_zero,@function
w1435_is_zero:                          # @w1435_is_zero
# %bb.0:
	ld	a1, 0(a0)
	ld	a2, 8(a0)
	ld	a3, 16(a0)
	ld	a4, 24(a0)
	or	a1, a1, a2
	or	a3, a3, a4
	or	a1, a1, a3
	ld	a2, 32(a0)
	ld	a3, 40(a0)
	ld	a4, 48(a0)
	ld	a5, 56(a0)
	ld	a0, 64(a0)
	or	a2, a2, a3
	or	a2, a2, a4
	or	a1, a1, a2
	or	a0, a0, a5
	or	a0, a0, a1
	srli	a1, a0, 32
	slli	a0, a0, 32
	srli	a0, a0, 32
	or	a0, a0, a1
	seqz	a0, a0
	ret
.Lfunc_end3:
	.size	w1435_is_zero, .Lfunc_end3-w1435_is_zero
                                        # -- End function
	.globl	w1435_is_one                    # -- Begin function w1435_is_one
	.p2align	1
	.type	w1435_is_one,@function
w1435_is_one:                           # @w1435_is_one
# %bb.0:
	ld	a1, 0(a0)
	ld	a2, 8(a0)
	ld	a3, 16(a0)
	ld	a4, 24(a0)
	ld	a5, 32(a0)
	xori	a1, a1, 1
	or	a2, a2, a3
	or	a1, a1, a2
	or	a4, a4, a5
	ld	a2, 40(a0)
	ld	a3, 48(a0)
	ld	a5, 56(a0)
	ld	a0, 64(a0)
	or	a2, a2, a4
	or	a1, a1, a2
	or	a3, a3, a5
	or	a0, a0, a3
	or	a0, a0, a1
	seqz	a0, a0
	ret
.Lfunc_end4:
	.size	w1435_is_one, .Lfunc_end4-w1435_is_one
                                        # -- End function
	.globl	w1435_is_even                   # -- Begin function w1435_is_even
	.p2align	1
	.type	w1435_is_even,@function
w1435_is_even:                          # @w1435_is_even
# %bb.0:
	lw	a0, 0(a0)
	not	a0, a0
	andi	a0, a0, 1
	ret
.Lfunc_end5:
	.size	w1435_is_even, .Lfunc_end5-w1435_is_even
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function w1435_is_high
.LCPI6_0:
	.quad	6753107574710350340             # 0x5db7db8f489c3204
.LCPI6_1:
	.quad	2151283406721131479             # 0x1ddae4dc44ce23d7
.LCPI6_2:
	.quad	-4619003661374926104            # 0xbfe600a47b84d2e8
.LCPI6_3:
	.quad	2937265881934711605             # 0x28c343c1df97cb35
	.text
	.globl	w1435_is_high
	.p2align	1
	.type	w1435_is_high,@function
w1435_is_high:                          # @w1435_is_high
# %bb.0:
	ld	a1, 0(a0)
.Lpcrel_hi0:
	auipc	a2, %pcrel_hi(.LCPI6_0)
	ld	a2, %pcrel_lo(.Lpcrel_hi0)(a2)
	ld	a3, 8(a0)
.Lpcrel_hi1:
	auipc	a4, %pcrel_hi(.LCPI6_1)
	ld	a4, %pcrel_lo(.Lpcrel_hi1)(a4)
	sltu	a1, a2, a1
	add	a1, a1, a3
	sltu	a2, a1, a3
	sltu	a1, a4, a1
	ld	a3, 16(a0)
.Lpcrel_hi2:
	auipc	a4, %pcrel_hi(.LCPI6_2)
	ld	a4, %pcrel_lo(.Lpcrel_hi2)(a4)
	or	a1, a1, a2
	add	a3, a3, a1
	sltu	a1, a3, a1
	sltu	a2, a4, a3
	ld	a3, 24(a0)
	or	a1, a1, a2
.Lpcrel_hi3:
	auipc	a2, %pcrel_hi(.LCPI6_3)
	ld	a2, %pcrel_lo(.Lpcrel_hi3)(a2)
	add	a3, a3, a1
	ld	a4, 32(a0)
	sltu	a1, a3, a1
	sltu	a2, a2, a3
	or	a1, a1, a2
	add	a4, a4, a1
	sltu	a1, a4, a1
	sltiu	a2, a4, -2
	ld	a3, 40(a0)
	xori	a2, a2, 1
	or	a1, a1, a2
	ld	a2, 48(a0)
	add	a3, a3, a1
	sltu	a1, a3, a1
	ld	a3, 56(a0)
	add	a2, a2, a1
	ld	a0, 64(a0)
	sltu	a1, a2, a1
	add	a3, a3, a1
	sltu	a1, a3, a1
	add	a0, a0, a1
	sltu	a1, a0, a1
	sltiu	a0, a0, 256
	xori	a0, a0, 1
	or	a0, a0, a1
	ret
.Lfunc_end6:
	.size	w1435_is_high, .Lfunc_end6-w1435_is_high
                                        # -- End function
	.globl	w1435_eq                        # -- Begin function w1435_eq
	.p2align	1
	.type	w1435_eq,@function
w1435_eq:                               # @w1435_eq
# %bb.0:
	addi	sp, sp, -32
	sd	s0, 24(sp)                      # 8-byte Folded Spill
	sd	s1, 16(sp)                      # 8-byte Folded Spill
	sd	s2, 8(sp)                       # 8-byte Folded Spill
	ld	a6, 0(a0)
	ld	a7, 0(a1)
	ld	a4, 8(a0)
	ld	a5, 8(a1)
	ld	t0, 16(a0)
	ld	t5, 16(a1)
	ld	t1, 24(a0)
	ld	a2, 24(a1)
	ld	t2, 32(a0)
	ld	t3, 32(a1)
	ld	t4, 40(a0)
	ld	a3, 40(a1)
	ld	t6, 48(a0)
	ld	s0, 48(a1)
	ld	s2, 56(a0)
	ld	s1, 56(a1)
	ld	a0, 64(a0)
	ld	a1, 64(a1)
	xor	a4, a4, a5
	xor	a5, a7, a6
	or	a4, a4, a5
	xor	a5, t5, t0
	xor	a2, a2, t1
	or	a2, a2, a5
	or	a2, a2, a4
	xor	a4, t3, t2
	xor	a3, a3, t4
	or	a3, a3, a4
	xor	a4, s0, t6
	or	a3, a3, a4
	or	a2, a2, a3
	xor	a3, s1, s2
	xor	a0, a0, a1
	or	a0, a0, a3
	or	a0, a0, a2
	seqz	a0, a0
	ld	s0, 24(sp)                      # 8-byte Folded Reload
	ld	s1, 16(sp)                      # 8-byte Folded Reload
	ld	s2, 8(sp)                       # 8-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end7:
	.size	w1435_eq, .Lfunc_end7-w1435_eq
                                        # -- End function
	.globl	w1435_cond_negate               # -- Begin function w1435_cond_negate
	.p2align	1
	.type	w1435_cond_negate,@function
w1435_cond_negate:                      # @w1435_cond_negate
# %bb.0:
	addi	sp, sp, -112
	sd	ra, 104(sp)                     # 8-byte Folded Spill
	sd	s0, 96(sp)                      # 8-byte Folded Spill
	sd	s1, 88(sp)                      # 8-byte Folded Spill
	sd	s2, 80(sp)                      # 8-byte Folded Spill
	mv	s0, a1
	mv	s1, a0
	mv	a0, sp
	mv	s2, sp
	mv	a1, s1
	call	p521_scalar_negate
	sw	s0, 76(sp)
	lw	a1, 76(sp)
	ld	a2, 0(s1)
	ld	a3, 0(sp)
	addi	a0, a1, -1
	neg	a1, a1
	and	a2, a2, a0
	and	a3, a3, a1
	ld	a4, 8(s1)
	ld	a5, 8(sp)
	or	a2, a2, a3
	sd	a2, 0(s1)
	and	a4, a4, a0
	and	a5, a5, a1
	ld	a2, 16(s1)
	ld	a3, 16(sp)
	or	a4, a4, a5
	sd	a4, 8(s1)
	and	a2, a2, a0
	and	a3, a3, a1
	ld	a4, 24(s1)
	ld	a5, 24(sp)
	or	a2, a2, a3
	sd	a2, 16(s1)
	and	a4, a4, a0
	and	a5, a5, a1
	ld	a2, 32(s1)
	ld	a3, 32(sp)
	or	a4, a4, a5
	sd	a4, 24(s1)
	and	a2, a2, a0
	and	a3, a3, a1
	ld	a4, 40(s1)
	ld	a5, 40(sp)
	or	a2, a2, a3
	sd	a2, 32(s1)
	and	a4, a4, a0
	and	a5, a5, a1
	ld	a2, 48(s1)
	ld	a3, 48(sp)
	or	a4, a4, a5
	sd	a4, 40(s1)
	and	a2, a2, a0
	and	a3, a3, a1
	ld	a4, 56(s1)
	ld	a5, 56(sp)
	or	a2, a2, a3
	sd	a2, 48(s1)
	and	a4, a4, a0
	and	a5, a5, a1
	ld	a2, 64(s1)
	ld	a3, 64(sp)
	or	a4, a4, a5
	sd	a4, 56(s1)
	and	a0, a0, a2
	and	a1, a1, a3
	or	a0, a0, a1
	sd	a0, 64(s1)
	mv	a0, sp
	li	a2, 72
	li	a1, 0
	call	memset
	#APP
	#NO_APP
	seqz	a0, s0
	addi	a0, a0, -1
	ori	a0, a0, 1
	ld	ra, 104(sp)                     # 8-byte Folded Reload
	ld	s0, 96(sp)                      # 8-byte Folded Reload
	ld	s1, 88(sp)                      # 8-byte Folded Reload
	ld	s2, 80(sp)                      # 8-byte Folded Reload
	addi	sp, sp, 112
	ret
.Lfunc_end8:
	.size	w1435_cond_negate, .Lfunc_end8-w1435_cond_negate
                                        # -- End function
	.globl	w1435_negate                    # -- Begin function w1435_negate
	.p2align	1
	.type	w1435_negate,@function
w1435_negate:                           # @w1435_negate
# %bb.0:
	tail	p521_scalar_negate
.Lfunc_end9:
	.size	w1435_negate, .Lfunc_end9-w1435_negate
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function p521_scalar_negate
.LCPI10_0:
	.quad	-4940528924288850935            # 0xbb6fb71e91386409
.LCPI10_1:
	.quad	4302566813442262958             # 0x3bb5c9b8899c47ae
.LCPI10_2:
	.quad	9208736750959699408             # 0x7fcc0148f709a5d0
.LCPI10_3:
	.quad	5874531763869423211             # 0x51868783bf2f966b
	.text
	.p2align	1
	.type	p521_scalar_negate,@function
p521_scalar_negate:                     # @p521_scalar_negate
# %bb.0:
	addi	sp, sp, -16
	ld	a6, 8(a1)
	ld	a2, 16(a1)
	ld	a4, 24(a1)
	ld	a5, 32(a1)
	ld	a3, 0(a1)
	or	a7, a6, a2
	or	a4, a4, a5
	ld	a6, 40(a1)
	ld	t0, 48(a1)
	ld	t1, 56(a1)
	or	a4, a7, a4
	ld	a5, 64(a1)
	or	a2, a6, t0
	or	a2, a2, t1
	or	a2, a2, a4
	or	a5, a5, a3
	or	a2, a2, a5
	srli	a4, a2, 32
	slli	a2, a2, 32
	srli	a2, a2, 32
	or	a2, a2, a4
	snez	a2, a2
	sw	a2, 12(sp)
	lw	a2, 12(sp)
.Lpcrel_hi4:
	auipc	a4, %pcrel_hi(.LCPI10_0)
	ld	a4, %pcrel_lo(.Lpcrel_hi4)(a4)
	neg	a2, a2
	sub	a5, a4, a3
	sltu	a3, a4, a3
	neg	a3, a3
	and	a5, a5, a2
	sd	a5, 0(a0)
	ld	a4, 8(a1)
.Lpcrel_hi5:
	auipc	a5, %pcrel_hi(.LCPI10_1)
	ld	a5, %pcrel_lo(.Lpcrel_hi5)(a5)
	srli	a3, a3, 63
	add	a4, a4, a3
	sltu	a6, a4, a3
	sltu	a3, a5, a4
	add	a3, a3, a6
	neg	a3, a3
	sub	a5, a5, a4
	and	a5, a5, a2
	sd	a5, 8(a0)
	ld	a4, 16(a1)
.Lpcrel_hi6:
	auipc	a5, %pcrel_hi(.LCPI10_2)
	ld	a5, %pcrel_lo(.Lpcrel_hi6)(a5)
	srli	a3, a3, 63
	add	a4, a4, a3
	sltu	a6, a4, a3
	sltu	a3, a5, a4
	add	a3, a3, a6
	neg	a3, a3
	sub	a5, a5, a4
	and	a5, a5, a2
	sd	a5, 16(a0)
	ld	a4, 24(a1)
.Lpcrel_hi7:
	auipc	a5, %pcrel_hi(.LCPI10_3)
	ld	a5, %pcrel_lo(.Lpcrel_hi7)(a5)
	srli	a3, a3, 63
	add	a4, a4, a3
	sltu	a6, a4, a3
	sltu	a3, a5, a4
	sub	a5, a5, a4
	and	a5, a5, a2
	sd	a5, 24(a0)
	ld	a4, 32(a1)
	add	a3, a3, a6
	neg	a3, a3
	srli	a3, a3, 63
	add	a4, a4, a3
	sltu	a6, a4, a3
	sltiu	a5, a4, -5
	xori	a5, a5, 1
	li	a3, -6
	sub	a3, a3, a4
	and	a3, a3, a2
	sd	a3, 32(a0)
	ld	a3, 40(a1)
	neg	a4, a6
	sub	a4, a4, a5
	srli	a4, a4, 63
	add	a3, a3, a4
	not	a5, a3
	and	a5, a5, a2
	sd	a5, 40(a0)
	ld	a5, 48(a1)
	sltu	a3, a3, a4
	neg	a3, a3
	srli	a3, a3, 63
	add	a5, a5, a3
	not	a4, a5
	and	a4, a4, a2
	sd	a4, 48(a0)
	ld	a4, 56(a1)
	sltu	a3, a5, a3
	neg	a3, a3
	srli	a3, a3, 63
	add	a4, a4, a3
	sltu	a3, a4, a3
	not	a4, a4
	and	a4, a4, a2
	sd	a4, 56(a0)
	ld	a1, 64(a1)
	neg	a3, a3
	srli	a3, a3, 63
	li	a4, 511
	sub	a4, a4, a1
	sub	a4, a4, a3
	and	a2, a2, a4
	sd	a2, 64(a0)
	addi	sp, sp, 16
	ret
.Lfunc_end10:
	.size	p521_scalar_negate, .Lfunc_end10-p521_scalar_negate
                                        # -- End function
	.globl	w1435_cmov                      # -- Begin function w1435_cmov
	.p2align	1
	.type	w1435_cmov,@function
w1435_cmov:                             # @w1435_cmov
# %bb.0:
	addi	sp, sp, -16
	sw	a2, 12(sp)
	lw	a3, 12(sp)
	ld	a4, 0(a0)
	ld	a5, 0(a1)
	addi	a2, a3, -1
	neg	a3, a3
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 0(a0)
	ld	a4, 8(a0)
	ld	a5, 8(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 8(a0)
	ld	a4, 16(a0)
	ld	a5, 16(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 16(a0)
	ld	a4, 24(a0)
	ld	a5, 24(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 24(a0)
	ld	a4, 32(a0)
	ld	a5, 32(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 32(a0)
	ld	a4, 40(a0)
	ld	a5, 40(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 40(a0)
	ld	a4, 48(a0)
	ld	a5, 48(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 48(a0)
	ld	a4, 56(a0)
	ld	a5, 56(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 56(a0)
	ld	a4, 64(a0)
	ld	a1, 64(a1)
	and	a2, a2, a4
	and	a1, a1, a3
	or	a1, a1, a2
	sd	a1, 64(a0)
	addi	sp, sp, 16
	ret
.Lfunc_end11:
	.size	w1435_cmov, .Lfunc_end11-w1435_cmov
                                        # -- End function
	.globl	w1435_set_b66                   # -- Begin function w1435_set_b66
	.p2align	1
	.type	w1435_set_b66,@function
w1435_set_b66:                          # @w1435_set_b66
# %bb.0:
	tail	p521_scalar_set_b66
.Lfunc_end12:
	.size	w1435_set_b66, .Lfunc_end12-w1435_set_b66
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function p521_scalar_set_b66
.LCPI13_0:
	.quad	-4940528924288850935            # 0xbb6fb71e91386409
.LCPI13_1:
	.quad	4302566813442262958             # 0x3bb5c9b8899c47ae
.LCPI13_2:
	.quad	9208736750959699408             # 0x7fcc0148f709a5d0
.LCPI13_3:
	.quad	5874531763869423211             # 0x51868783bf2f966b
.LCPI13_4:
	.quad	4940528924288850935             # 0x449048e16ec79bf7
.LCPI13_5:
	.quad	-4302566813442262959            # 0xc44a36477663b851
.LCPI13_6:
	.quad	-9208736750959699409            # 0x8033feb708f65a2f
.LCPI13_7:
	.quad	-5874531763869423212            # 0xae79787c40d06994
.LCPI13_8:
	.quad	-4302566813442262958            # 0xc44a36477663b852
.LCPI13_9:
	.quad	-9208736750959699408            # 0x8033feb708f65a30
.LCPI13_10:
	.quad	-5874531763869423211            # 0xae79787c40d06995
	.text
	.p2align	1
	.type	p521_scalar_set_b66,@function
p521_scalar_set_b66:                    # @p521_scalar_set_b66
# %bb.0:
	addi	sp, sp, -192
	sd	ra, 184(sp)                     # 8-byte Folded Spill
	sd	s0, 176(sp)                     # 8-byte Folded Spill
	sd	s1, 168(sp)                     # 8-byte Folded Spill
	sd	s2, 160(sp)                     # 8-byte Folded Spill
	sd	s3, 152(sp)                     # 8-byte Folded Spill
	li	a3, 0
	addi	t2, a1, 2
	mv	a6, sp
	li	a7, 64
.LBB13_1:                               # =>This Inner Loop Header: Depth=1
	xori	a5, a3, 56
	add	a5, a5, t2
	lbu	s0, 0(a5)
	lbu	t0, 1(a5)
	slli	t1, s0, 56
	lbu	a4, 2(a5)
	lbu	s0, 3(a5)
	slli	t0, t0, 48
	or	t0, t0, t1
	slli	a4, a4, 40
	slli	s0, s0, 32
	lbu	t1, 4(a5)
	or	a4, a4, s0
	lbu	s0, 5(a5)
	or	t0, t0, a4
	slli	t1, t1, 24
	lbu	a4, 6(a5)
	slli	s0, s0, 16
	or	s0, t1, s0
	lbu	a5, 7(a5)
	slli	a4, a4, 8
	or	a4, a4, s0
	or	a4, t0, a4
	or	a4, a4, a5
	add	a5, a6, a3
	addi	a3, a3, 8
	sd	a4, 0(a5)
	bne	a3, a7, .LBB13_1
# %bb.2:
	lbu	t3, 0(a1)
	lbu	a4, 1(a1)
	slli	a5, t3, 8
	or	t4, a5, a4
	sd	t4, 64(sp)
.Lpcrel_hi8:
	auipc	t1, %pcrel_hi(.LCPI13_0)
.Lpcrel_hi9:
	auipc	t0, %pcrel_hi(.LCPI13_1)
.Lpcrel_hi10:
	auipc	a7, %pcrel_hi(.LCPI13_2)
.Lpcrel_hi11:
	auipc	a6, %pcrel_hi(.LCPI13_3)
	beqz	a2, .LBB13_4
# %bb.3:
	ld	a4, 0(sp)
	ld	s0, %pcrel_lo(.Lpcrel_hi8)(t1)
	ld	a3, %pcrel_lo(.Lpcrel_hi9)(t0)
	ld	a5, 8(sp)
	sltu	a4, a4, s0
	or	a3, a3, a4
	ld	a4, %pcrel_lo(.Lpcrel_hi10)(a7)
	sltu	a3, a5, a3
	ld	a5, 16(sp)
	ld	s0, %pcrel_lo(.Lpcrel_hi11)(a6)
	or	a3, a3, a4
	ld	a4, 24(sp)
	sltu	a3, a5, a3
	add	s0, s0, a3
	sltu	a3, s0, a3
	sltu	a4, a4, s0
	or	t5, a4, a3
	ld	a4, 32(sp)
	ld	a5, 40(sp)
	ld	s0, 48(sp)
	ld	a3, 56(sp)
	addi	t5, t5, -6
	sltu	a4, a4, t5
	and	a5, a5, s0
	and	a3, a3, a5
	sltiu	a3, a3, -1
	or	a3, a3, a4
	addi	a4, a3, 511
	sltu	a3, a4, a3
	sltu	a4, t4, a4
	or	a3, a3, a4
	sltiu	a4, t3, 2
	and	a3, a3, a4
	xori	a3, a3, 1
	sw	a3, 0(a2)
.LBB13_4:
	li	a2, 0
	addi	t3, sp, 72
	li	t4, 64
.LBB13_5:                               # =>This Inner Loop Header: Depth=1
	xori	a4, a2, 56
	add	a4, a4, t2
	lbu	s0, 0(a4)
	lbu	t5, 1(a4)
	slli	s0, s0, 56
	lbu	a5, 2(a4)
	lbu	a3, 3(a4)
	slli	t5, t5, 48
	or	t5, t5, s0
	slli	a5, a5, 40
	slli	a3, a3, 32
	lbu	s0, 4(a4)
	or	a3, a3, a5
	lbu	a5, 5(a4)
	or	t5, t5, a3
	slli	s0, s0, 24
	lbu	a3, 6(a4)
	slli	a5, a5, 16
	or	a5, a5, s0
	lbu	a4, 7(a4)
	slli	a3, a3, 8
	or	a3, a3, a5
	or	a3, t5, a3
	or	a3, a3, a4
	add	a4, t3, a2
	addi	a2, a2, 8
	sd	a3, 0(a4)
	bne	a2, t4, .LBB13_5
# %bb.6:
	lbu	a2, 0(a1)
	lbu	a1, 1(a1)
	srli	a3, a2, 1
	slli	a2, a2, 63
.Lpcrel_hi12:
	auipc	a4, %pcrel_hi(.LCPI13_4)
	ld	t2, %pcrel_lo(.Lpcrel_hi12)(a4)
	srli	a2, a2, 55
	ld	a4, 72(sp)
	or	s1, a2, a1
	mul	a5, a3, t2
	mulhu	s0, a3, t2
	add	a2, a5, a4
	sltu	a4, a2, a5
.Lpcrel_hi13:
	auipc	a5, %pcrel_hi(.LCPI13_5)
	ld	a5, %pcrel_lo(.Lpcrel_hi13)(a5)
	sd	a2, 72(sp)
	ld	a1, 80(sp)
	add	a4, a4, s0
	mul	s0, a3, a5
	mulhu	a5, a3, a5
	add	a1, a1, s0
	sltu	s0, a1, s0
	add	t5, a1, a4
	sltu	a1, t5, a1
	sd	t5, 80(sp)
.Lpcrel_hi14:
	auipc	a4, %pcrel_hi(.LCPI13_6)
	ld	a4, %pcrel_lo(.Lpcrel_hi14)(a4)
	add	a5, a5, s0
	ld	s0, 88(sp)
	add	a1, a1, a5
	mul	a5, a3, a4
	mulhu	a4, a3, a4
	add	s0, s0, a5
	sltu	a5, s0, a5
	add	t4, s0, a1
	sltu	a1, t4, s0
	sd	t4, 88(sp)
.Lpcrel_hi15:
	auipc	s0, %pcrel_hi(.LCPI13_7)
	ld	s0, %pcrel_lo(.Lpcrel_hi15)(s0)
	add	a4, a4, a5
	ld	a5, 96(sp)
	add	a1, a1, a4
	mul	a4, a3, s0
	mulhu	s0, a3, s0
	add	a5, a5, a4
	sltu	a4, a5, a4
	add	t3, a5, a1
	sltu	a1, t3, a5
	sd	t3, 96(sp)
	add	a4, a4, s0
	ld	a5, 104(sp)
	add	a1, a1, a4
	slli	a4, a3, 2
	add	a3, a3, a4
	add	a5, a5, a3
	sltu	a3, a5, a3
	ld	a4, 112(sp)
	add	t6, a5, a1
	sltu	a5, t6, a5
	sd	t6, 104(sp)
	add	a3, a3, a4
	add	a5, a5, a3
	ld	a1, 120(sp)
	sltu	a4, a5, a4
	sd	a5, 112(sp)
	ld	a3, 128(sp)
	add	s3, a1, a4
	sltu	s0, s3, a1
	sd	s3, 120(sp)
	add	s2, a3, s0
	sltu	a1, s2, a3
	sd	s2, 128(sp)
	ld	a3, %pcrel_lo(.Lpcrel_hi8)(t1)
	add	t1, s1, a1
	ld	a1, %pcrel_lo(.Lpcrel_hi9)(t0)
	sd	t1, 136(sp)
	sltu	a3, a2, a3
	ld	s1, %pcrel_lo(.Lpcrel_hi10)(a7)
	or	a1, a1, a3
	ld	a3, %pcrel_lo(.Lpcrel_hi11)(a6)
	sltu	a1, t5, a1
	or	a1, a1, s1
	sltu	a1, t4, a1
	add	a3, a3, a1
	sltu	a1, a3, a1
	sltu	a3, t3, a3
	or	a1, a1, a3
	addi	a1, a1, -6
	sltu	a1, t6, a1
	and	a3, a5, s3
	and	a3, a3, s2
	sltiu	a3, a3, -1
	or	a1, a1, a3
	addi	a3, a1, 511
	sltu	a1, a3, a1
	sltu	a3, t1, a3
	or	a1, a1, a3
	xori	a1, a1, 1
	sw	a1, 148(sp)
	lw	a1, 148(sp)
	neg	a3, a1
	addi	a1, a1, -1
	add	t2, t2, a2
	sltu	s1, t2, a2
	addi	a4, s1, -1
	and	a2, a2, a1
	and	s0, a3, t2
	or	a2, a2, s0
	sd	a2, 0(a0)
.Lpcrel_hi16:
	auipc	a2, %pcrel_hi(.LCPI13_8)
	ld	a2, %pcrel_lo(.Lpcrel_hi16)(a2)
	add	s1, a4, t5
	sltu	s0, s1, a4
	add	a4, a4, s0
	add	a2, a2, s1
	sltu	s1, a2, s1
	add	a4, a4, s1
	addi	a4, a4, -1
	srai	s0, a4, 63
	and	s1, a1, t5
	and	a2, a2, a3
	or	a2, a2, s1
	sd	a2, 8(a0)
.Lpcrel_hi17:
	auipc	a2, %pcrel_hi(.LCPI13_9)
	ld	a2, %pcrel_lo(.Lpcrel_hi17)(a2)
	add	a4, s0, t4
	sltu	s1, a4, s0
	add	s0, s0, s1
	add	a2, a2, a4
	sltu	a4, a2, a4
	add	a4, a4, s0
	addi	a4, a4, -1
	srai	s0, a4, 63
	and	s1, a1, t4
	and	a2, a2, a3
	or	a2, a2, s1
	sd	a2, 16(a0)
.Lpcrel_hi18:
	auipc	a2, %pcrel_hi(.LCPI13_10)
	ld	a2, %pcrel_lo(.Lpcrel_hi18)(a2)
	add	a4, s0, t3
	sltu	s1, a4, s0
	add	s0, s0, s1
	add	a2, a2, a4
	sltu	a4, a2, a4
	add	a4, a4, s0
	addi	a4, a4, -1
	srai	a4, a4, 63
	and	s1, a1, t3
	and	a2, a2, a3
	or	a2, a2, s1
	sd	a2, 24(a0)
	add	a2, a4, t6
	sltu	s1, a2, a4
	add	a4, a4, s1
	addi	s1, a2, 6
	sltu	a2, s1, a2
	add	a2, a2, a4
	addi	a2, a2, -1
	srai	a2, a2, 63
	and	a4, a1, t6
	and	s1, s1, a3
	or	a4, a4, s1
	sd	a4, 32(a0)
	add	a4, a5, a2
	sltu	s1, a4, a5
	add	a2, a2, s1
	addi	a4, a4, 1
	seqz	s1, a4
	add	a2, a2, s1
	addi	a2, a2, -1
	srai	a2, a2, 63
	and	a5, a5, a1
	and	a4, a4, a3
	or	a4, a4, a5
	sd	a4, 40(a0)
	add	a4, s3, a2
	sltu	a5, a4, s3
	add	a2, a2, a5
	addi	a4, a4, 1
	seqz	a5, a4
	add	a2, a2, a5
	addi	a2, a2, -1
	srai	a2, a2, 63
	and	a5, s3, a1
	and	a4, a4, a3
	or	a4, a4, a5
	sd	a4, 48(a0)
	add	a4, s2, a2
	sltu	a5, a4, s2
	add	a2, a2, a5
	addi	a4, a4, 1
	seqz	a5, a4
	add	a2, a2, a5
	addi	a2, a2, -1
	srai	a2, a2, 63
	and	a5, s2, a1
	and	a4, a4, a3
	or	a4, a4, a5
	sd	a4, 56(a0)
	add	a2, a2, t1
	addi	a2, a2, -511
	and	a1, t1, a1
	and	a2, a2, a3
	or	a1, a1, a2
	sd	a1, 64(a0)
	addi	a0, sp, 72
	li	a2, 72
	addi	s0, sp, 72
	li	a1, 0
	call	memset
	#APP
	#NO_APP
	mv	a0, sp
	li	a2, 72
	mv	s0, sp
	li	a1, 0
	call	memset
	#APP
	#NO_APP
	ld	ra, 184(sp)                     # 8-byte Folded Reload
	ld	s0, 176(sp)                     # 8-byte Folded Reload
	ld	s1, 168(sp)                     # 8-byte Folded Reload
	ld	s2, 160(sp)                     # 8-byte Folded Reload
	ld	s3, 152(sp)                     # 8-byte Folded Reload
	addi	sp, sp, 192
	ret
.Lfunc_end13:
	.size	p521_scalar_set_b66, .Lfunc_end13-p521_scalar_set_b66
                                        # -- End function
	.globl	w1435_set_b66_sk                # -- Begin function w1435_set_b66_sk
	.p2align	1
	.type	w1435_set_b66_sk,@function
w1435_set_b66_sk:                       # @w1435_set_b66_sk
# %bb.0:
	addi	sp, sp, -32
	sd	ra, 24(sp)                      # 8-byte Folded Spill
	sd	s0, 16(sp)                      # 8-byte Folded Spill
	mv	s0, a0
	sw	zero, 8(sp)
	addi	a2, sp, 8
	call	p521_scalar_set_b66
	lw	a0, 8(sp)
	ld	t1, 0(s0)
	ld	a7, 8(s0)
	ld	t0, 16(s0)
	ld	a6, 24(s0)
	seqz	a0, a0
	or	a5, a7, t1
	or	a3, t0, a6
	or	a3, a3, a5
	ld	a5, 32(s0)
	ld	t3, 40(s0)
	ld	a4, 48(s0)
	ld	a1, 56(s0)
	ld	t2, 64(s0)
	or	a2, a5, t3
	or	a2, a2, a4
	or	a2, a2, a3
	or	a3, a1, t2
	or	a2, a2, a3
	srli	a3, a2, 32
	slli	a2, a2, 32
	srli	a2, a2, 32
	or	a2, a2, a3
	snez	a2, a2
	and	a0, a0, a2
	xori	a2, a0, 1
	sw	a2, 12(sp)
	lw	a2, 12(sp)
	addi	a2, a2, -1
	and	a3, a2, t1
	sd	a3, 0(s0)
	and	a3, a2, a7
	sd	a3, 8(s0)
	and	a3, a2, t0
	sd	a3, 16(s0)
	and	a3, a2, a6
	sd	a3, 24(s0)
	and	a5, a5, a2
	sd	a5, 32(s0)
	and	a3, a2, t3
	sd	a3, 40(s0)
	and	a4, a4, a2
	sd	a4, 48(s0)
	and	a1, a1, a2
	sd	a1, 56(s0)
	and	a1, a2, t2
	sd	a1, 64(s0)
	ld	ra, 24(sp)                      # 8-byte Folded Reload
	ld	s0, 16(sp)                      # 8-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end14:
	.size	w1435_set_b66_sk, .Lfunc_end14-w1435_set_b66_sk
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function w1435_sc_add
.LCPI15_0:
	.quad	-4940528924288850935            # 0xbb6fb71e91386409
.LCPI15_1:
	.quad	4302566813442262958             # 0x3bb5c9b8899c47ae
.LCPI15_2:
	.quad	9208736750959699408             # 0x7fcc0148f709a5d0
.LCPI15_3:
	.quad	5874531763869423211             # 0x51868783bf2f966b
.LCPI15_4:
	.quad	4940528924288850935             # 0x449048e16ec79bf7
.LCPI15_5:
	.quad	-4302566813442262958            # 0xc44a36477663b852
.LCPI15_6:
	.quad	-9208736750959699408            # 0x8033feb708f65a30
.LCPI15_7:
	.quad	-5874531763869423211            # 0xae79787c40d06995
	.text
	.globl	w1435_sc_add
	.p2align	1
	.type	w1435_sc_add,@function
w1435_sc_add:                           # @w1435_sc_add
# %bb.0:
	addi	sp, sp, -96
	sd	ra, 88(sp)                      # 8-byte Folded Spill
	sd	s0, 80(sp)                      # 8-byte Folded Spill
	ld	a3, 0(a1)
	ld	a4, 0(a2)
	add	t4, a4, a3
	ld	a5, 8(a1)
	sltu	a4, t4, a4
	ld	t1, 8(a2)
	sd	t4, 0(sp)
	add	a4, a4, a5
	sltu	a5, a4, a5
	add	t1, t1, a4
	sltu	a4, t1, a4
	ld	a3, 16(a1)
	add	a4, a4, a5
	ld	a5, 16(a2)
	sd	t1, 8(sp)
	add	a3, a3, a4
	sltu	a4, a3, a4
	add	t5, a3, a5
	sltu	a3, t5, a3
	ld	a5, 24(a1)
	add	a3, a3, a4
	ld	a4, 24(a2)
	sd	t5, 16(sp)
	add	a5, a5, a3
	sltu	a3, a5, a3
	add	t6, a5, a4
	sltu	a5, t6, a5
	ld	a4, 32(a1)
	add	a3, a3, a5
	ld	t2, 32(a2)
	sd	t6, 24(sp)
	add	a4, a4, a3
	sltu	a3, a4, a3
	add	t2, t2, a4
	sltu	a4, t2, a4
	ld	a5, 40(a1)
	add	a3, a3, a4
	ld	t0, 40(a2)
	sd	t2, 32(sp)
	add	a5, a5, a3
	sltu	a3, a5, a3
	add	t0, t0, a5
	sltu	a4, t0, a5
	ld	a5, 48(a1)
	add	a3, a3, a4
	ld	a7, 48(a2)
	sd	t0, 40(sp)
	add	a5, a5, a3
	sltu	a3, a5, a3
	add	a7, a7, a5
	sltu	a4, a7, a5
	ld	a5, 56(a1)
	add	a3, a3, a4
	ld	a6, 56(a2)
	sd	a7, 48(sp)
	add	a5, a5, a3
	sltu	a3, a5, a3
	add	a6, a6, a5
	ld	a1, 64(a1)
	ld	a2, 64(a2)
	sltu	a4, a6, a5
	add	a3, a3, a4
	sd	a6, 56(sp)
	add	a1, a1, a2
.Lpcrel_hi19:
	auipc	a2, %pcrel_hi(.LCPI15_0)
	ld	a2, %pcrel_lo(.Lpcrel_hi19)(a2)
.Lpcrel_hi20:
	auipc	a4, %pcrel_hi(.LCPI15_1)
	ld	a4, %pcrel_lo(.Lpcrel_hi20)(a4)
	add	t3, a1, a3
	sd	t3, 64(sp)
	sltu	a1, t4, a2
	or	a1, a1, a4
.Lpcrel_hi21:
	auipc	a2, %pcrel_hi(.LCPI15_2)
	ld	a2, %pcrel_lo(.Lpcrel_hi21)(a2)
.Lpcrel_hi22:
	auipc	a3, %pcrel_hi(.LCPI15_3)
	ld	a3, %pcrel_lo(.Lpcrel_hi22)(a3)
	sltu	a1, t1, a1
	or	a1, a1, a2
	sltu	a1, t5, a1
	add	a3, a3, a1
	sltu	a1, a3, a1
	sltu	a2, t6, a3
	or	a1, a1, a2
	addi	a1, a1, -6
	sltu	a1, t2, a1
	and	a2, t0, a7
	and	a2, a2, a6
	sltiu	a2, a2, -1
	or	a1, a1, a2
	addi	a2, a1, 511
	sltu	a3, t3, a2
	sltu	a1, a2, a1
	or	a1, a1, a3
	xori	a1, a1, 1
	sw	a1, 76(sp)
	lw	a1, 76(sp)
.Lpcrel_hi23:
	auipc	a2, %pcrel_hi(.LCPI15_4)
	ld	a3, %pcrel_lo(.Lpcrel_hi23)(a2)
	neg	a2, a1
	addi	a1, a1, -1
	add	a3, a3, t4
	sltu	a4, a3, t4
	addi	a4, a4, -1
	and	a5, a1, t4
	and	a3, a3, a2
	or	a3, a3, a5
	sd	a3, 0(a0)
.Lpcrel_hi24:
	auipc	a3, %pcrel_hi(.LCPI15_5)
	ld	t4, %pcrel_lo(.Lpcrel_hi24)(a3)
	add	a5, a4, t1
	sltu	a3, a5, a4
	add	a3, a3, a4
	add	t4, t4, a5
	sltu	a4, t4, a5
	add	a3, a3, a4
	addi	a3, a3, -1
	srai	a3, a3, 63
	and	a4, a1, t1
	and	a5, a2, t4
	or	a4, a4, a5
	sd	a4, 8(a0)
.Lpcrel_hi25:
	auipc	a4, %pcrel_hi(.LCPI15_6)
	ld	t1, %pcrel_lo(.Lpcrel_hi25)(a4)
	add	a5, t5, a3
	sltu	a4, a5, t5
	add	a3, a3, a4
	add	t1, t1, a5
	sltu	a4, t1, a5
	add	a3, a3, a4
	addi	a3, a3, -1
	srai	a3, a3, 63
	and	a4, a1, t5
	and	a5, a2, t1
	or	a4, a4, a5
	sd	a4, 16(a0)
.Lpcrel_hi26:
	auipc	a4, %pcrel_hi(.LCPI15_7)
	ld	t1, %pcrel_lo(.Lpcrel_hi26)(a4)
	add	a5, t6, a3
	sltu	a4, a5, t6
	add	a3, a3, a4
	add	t1, t1, a5
	sltu	a4, t1, a5
	add	a3, a3, a4
	addi	a3, a3, -1
	srai	a3, a3, 63
	and	a4, a1, t6
	and	a5, a2, t1
	or	a4, a4, a5
	sd	a4, 24(a0)
	add	a4, t2, a3
	sltu	a5, a4, t2
	add	a3, a3, a5
	addi	a5, a4, 6
	sltu	a4, a5, a4
	add	a3, a3, a4
	addi	a3, a3, -1
	srai	a3, a3, 63
	and	a4, a1, t2
	and	a5, a5, a2
	or	a4, a4, a5
	sd	a4, 32(a0)
	add	a4, t0, a3
	sltu	a5, a4, t0
	add	a3, a3, a5
	addi	a4, a4, 1
	seqz	a5, a4
	add	a3, a3, a5
	addi	a3, a3, -1
	srai	a3, a3, 63
	and	a5, a1, t0
	and	a4, a4, a2
	or	a4, a4, a5
	sd	a4, 40(a0)
	add	a4, a7, a3
	sltu	a5, a4, a7
	add	a3, a3, a5
	addi	a4, a4, 1
	seqz	a5, a4
	add	a3, a3, a5
	addi	a3, a3, -1
	srai	a3, a3, 63
	and	a5, a1, a7
	and	a4, a4, a2
	or	a4, a4, a5
	sd	a4, 48(a0)
	add	a4, a6, a3
	sltu	a5, a4, a6
	add	a3, a3, a5
	addi	a4, a4, 1
	seqz	a5, a4
	add	a3, a3, a5
	addi	a3, a3, -1
	srai	a3, a3, 63
	and	a5, a1, a6
	and	a4, a4, a2
	or	a4, a4, a5
	sd	a4, 56(a0)
	add	a3, a3, t3
	addi	a3, a3, -511
	and	a1, a1, t3
	and	a2, a2, a3
	or	a1, a1, a2
	sd	a1, 64(a0)
	mv	a0, sp
	li	a2, 72
	mv	s0, sp
	li	a1, 0
	call	memset
	#APP
	#NO_APP
	ld	ra, 88(sp)                      # 8-byte Folded Reload
	ld	s0, 80(sp)                      # 8-byte Folded Reload
	addi	sp, sp, 96
	ret
.Lfunc_end15:
	.size	w1435_sc_add, .Lfunc_end15-w1435_sc_add
                                        # -- End function
	.globl	w1435_fe_equal                  # -- Begin function w1435_fe_equal
	.p2align	1
	.type	w1435_fe_equal,@function
w1435_fe_equal:                         # @w1435_fe_equal
# %bb.0:
	addi	sp, sp, -80
	sd	s0, 72(sp)                      # 8-byte Folded Spill
	sd	s1, 64(sp)                      # 8-byte Folded Spill
	sd	s2, 56(sp)                      # 8-byte Folded Spill
	sd	s3, 48(sp)                      # 8-byte Folded Spill
	sd	s4, 40(sp)                      # 8-byte Folded Spill
	sd	s5, 32(sp)                      # 8-byte Folded Spill
	sd	s6, 24(sp)                      # 8-byte Folded Spill
	sd	s7, 16(sp)                      # 8-byte Folded Spill
	sd	s8, 8(sp)                       # 8-byte Folded Spill
	ld	a3, 0(a0)
	ld	t4, 8(a0)
	ld	t3, 16(a0)
	ld	t2, 24(a0)
	ld	a7, 32(a0)
	ld	t0, 40(a0)
	ld	t1, 48(a0)
	ld	a6, 56(a0)
	ld	a0, 64(a0)
	ld	a2, 0(a1)
	ld	a5, 8(a1)
	ld	a4, 16(a1)
	ld	t5, 24(a1)
	ld	t6, 32(a1)
	ld	s0, 64(a1)
	ld	s6, 40(a1)
	ld	s2, 48(a1)
	ld	s3, 56(a1)
	sub	s0, s0, a0
	li	a0, -97
	srli	a0, a0, 5
	add	s0, s0, a0
	srli	a1, s0, 57
	li	s4, -1
	srli	s7, s4, 7
	and	s5, s0, s7
	sub	a2, a2, a3
	li	a3, -49
	srli	a3, a3, 4
	add	a2, a2, a3
	add	s8, a2, a1
	srli	a2, s8, 58
	sub	a5, a5, t4
	add	a5, a5, a3
	add	t4, a5, a2
	srli	a5, t4, 58
	sub	a4, a4, t3
	add	a4, a4, a3
	add	t3, a4, a5
	or	a1, t4, s8
	srli	a4, t3, 58
	sub	s1, t5, t2
	add	s1, s1, a3
	add	a4, a4, s1
	or	a1, a1, t3
	srli	s1, a4, 58
	sub	a0, t6, a7
	add	a0, a0, a3
	add	a0, a0, s1
	or	a1, a1, a4
	srli	s1, a0, 58
	sub	s0, s6, t0
	add	s0, s0, a3
	add	s0, s0, s1
	or	a1, a1, a0
	srli	s1, s0, 58
	sub	a2, s2, t1
	add	a2, a2, a3
	add	a2, a2, s1
	or	a7, a1, s0
	srli	s1, a2, 58
	sub	a1, s3, a6
	add	a1, a1, a3
	add	s1, s1, a1
	or	a3, a7, a2
	srli	a1, s1, 58
	add	a1, a1, s5
	or	a3, a3, s1
	srli	a5, s4, 6
	and	a6, a3, a5
	and	a3, s8, t4
	and	a3, a3, t3
	and	a3, a3, a4
	and	a0, a0, a3
	and	a0, a0, s0
	and	a0, a0, a2
	and	a0, a0, a5
	and	a0, a0, s1
	or	a2, a6, a1
	seqz	a2, a2
	xor	a0, a0, a5
	xor	a1, a1, s7
	or	a0, a0, a1
	seqz	a0, a0
	or	a0, a0, a2
	ld	s0, 72(sp)                      # 8-byte Folded Reload
	ld	s1, 64(sp)                      # 8-byte Folded Reload
	ld	s2, 56(sp)                      # 8-byte Folded Reload
	ld	s3, 48(sp)                      # 8-byte Folded Reload
	ld	s4, 40(sp)                      # 8-byte Folded Reload
	ld	s5, 32(sp)                      # 8-byte Folded Reload
	ld	s6, 24(sp)                      # 8-byte Folded Reload
	ld	s7, 16(sp)                      # 8-byte Folded Reload
	ld	s8, 8(sp)                       # 8-byte Folded Reload
	addi	sp, sp, 80
	ret
.Lfunc_end16:
	.size	w1435_fe_equal, .Lfunc_end16-w1435_fe_equal
                                        # -- End function
	.globl	w1435_fe_cmov                   # -- Begin function w1435_fe_cmov
	.p2align	1
	.type	w1435_fe_cmov,@function
w1435_fe_cmov:                          # @w1435_fe_cmov
# %bb.0:
	addi	sp, sp, -16
	sw	a2, 12(sp)
	lw	a3, 12(sp)
	ld	a4, 0(a0)
	ld	a5, 0(a1)
	addi	a2, a3, -1
	neg	a3, a3
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 0(a0)
	ld	a4, 8(a0)
	ld	a5, 8(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 8(a0)
	ld	a4, 16(a0)
	ld	a5, 16(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 16(a0)
	ld	a4, 24(a0)
	ld	a5, 24(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 24(a0)
	ld	a4, 32(a0)
	ld	a5, 32(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 32(a0)
	ld	a4, 40(a0)
	ld	a5, 40(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 40(a0)
	ld	a4, 48(a0)
	ld	a5, 48(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 48(a0)
	ld	a4, 56(a0)
	ld	a5, 56(a1)
	and	a4, a4, a2
	and	a5, a5, a3
	or	a4, a4, a5
	sd	a4, 56(a0)
	ld	a4, 64(a0)
	ld	a1, 64(a1)
	and	a2, a2, a4
	and	a1, a1, a3
	or	a1, a1, a2
	sd	a1, 64(a0)
	addi	sp, sp, 16
	ret
.Lfunc_end17:
	.size	w1435_fe_cmov, .Lfunc_end17-w1435_fe_cmov
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
