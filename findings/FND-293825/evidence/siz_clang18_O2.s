	.text
	.file	"probe.c"
	.globl	w1635_siz                       # -- Begin function w1635_siz
	.p2align	4, 0x90
	.type	w1635_siz,@function
w1635_siz:                              # @w1635_siz
	.cfi_startproc
# %bb.0:
	movdqu	(%rdi), %xmm0
	movdqu	16(%rdi), %xmm1
	movdqu	32(%rdi), %xmm2
	por	%xmm0, %xmm2
	movdqu	48(%rdi), %xmm0
	por	%xmm1, %xmm0
	por	%xmm2, %xmm0
	pshufd	$238, %xmm0, %xmm1              # xmm1 = xmm0[2,3,2,3]
	por	%xmm0, %xmm1
	movq	%xmm1, %rax
	orq	64(%rdi), %rax
	movl	%eax, %ecx
	movq	%rax, %rdx
	shrq	$32, %rdx
	xorl	%eax, %eax
	orq	%rdx, %rcx
	sete	%al
	retq
.Lfunc_end0:
	.size	w1635_siz, .Lfunc_end0-w1635_siz
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
