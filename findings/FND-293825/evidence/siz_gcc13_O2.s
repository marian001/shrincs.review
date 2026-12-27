	.file	"probe.c"
	.text
	.p2align 4
	.globl	w1635_siz
	.type	w1635_siz, @function
w1635_siz:
.LFB144:
	.cfi_startproc
	endbr64
	leaq	72(%rdi), %rdx
	xorl	%eax, %eax
.L2:
	orq	(%rdi), %rax
	addq	$24, %rdi
	orq	-16(%rdi), %rax
	orq	-8(%rdi), %rax
	cmpq	%rdi, %rdx
	jne	.L2
	movq	%rax, %rdx
	shrq	$32, %rdx
	orl	%eax, %edx
	sete	%al
	movzbl	%al, %eax
	ret
	.cfi_endproc
.LFE144:
	.size	w1635_siz, .-w1635_siz
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
