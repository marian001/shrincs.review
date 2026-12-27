	.file	"probe_eg.c"
	.text
	.p2align 4
	.type	p521_fe_mul_inner, @function
p521_fe_mul_inner:
.LFB101:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rdi, %rcx
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	addq	$-128, %rsp
	.cfi_def_cfa_offset 184
	movq	32(%rsi), %rdi
	movq	40(%rsi), %rbx
	movq	48(%rsi), %r11
	movq	56(%rsi), %r14
	movq	64(%rsi), %r10
	movq	24(%rsi), %rax
	movq	%rdi, -8(%rsp)
	movq	16(%rdx), %rbp
	movq	8(%rsi), %r8
	movq	%rbx, (%rsp)
	movq	(%rsi), %r15
	movq	16(%rsi), %r9
	movq	%r11, 8(%rsp)
	movq	%r14, 16(%rsp)
	movq	(%rdx), %r14
	movq	%r10, 56(%rsp)
	movq	8(%rdx), %r10
	movq	%rax, -56(%rsp)
	movq	24(%rdx), %rax
	movq	-56(%rsp), %rsi
	movq	48(%rdx), %r11
	movq	%r9, -64(%rsp)
	addq	%r9, %r9
	movq	64(%rdx), %r13
	movq	32(%rdx), %rdi
	movq	%rax, -112(%rsp)
	movq	40(%rdx), %r12
	movq	56(%rdx), %rbx
	leaq	(%rsi,%rsi), %rdx
	movq	%r11, -80(%rsp)
	movq	%rdx, 24(%rsp)
	movq	-8(%rsp), %rdx
	movq	%rdi, -104(%rsp)
	movq	16(%rsp), %rax
	leaq	(%rdx,%rdx), %rdi
	movq	%rbx, -88(%rsp)
	movq	8(%rsp), %rdx
	movq	(%rsp), %rbx
	movq	%r12, -96(%rsp)
	movq	56(%rsp), %r12
	movq	%r13, -32(%rsp)
	leaq	(%rbx,%rbx), %rsi
	leaq	(%rdx,%rdx), %rbx
	movq	%r14, -48(%rsp)
	leaq	(%rax,%rax), %rdx
	movq	%rdx, -24(%rsp)
	leaq	(%r12,%r12), %rdx
	leaq	(%r8,%r8), %r12
	movq	%r12, %rax
	movq	%rdx, -72(%rsp)
	mulq	%r13
	movq	%rax, %r12
	movq	24(%rsp), %rax
	movq	%rdx, %r13
	mulq	%r11
	movq	%r15, %r11
	addq	%rax, %r12
	movq	%r15, %rax
	adcq	%rdx, %r13
	mulq	%r14
	addq	%rax, %r12
	movq	-88(%rsp), %rax
	adcq	%rdx, %r13
	mulq	%r9
	addq	%rax, %r12
	movq	-104(%rsp), %rax
	adcq	%rdx, %r13
	mulq	%rsi
	addq	%rax, %r12
	movq	-96(%rsp), %rax
	adcq	%rdx, %r13
	mulq	%rdi
	addq	%rax, %r12
	movq	-24(%rsp), %rax
	adcq	%rdx, %r13
	mulq	%rbp
	addq	%rax, %r12
	movq	-112(%rsp), %rax
	adcq	%rdx, %r13
	mulq	%rbx
	addq	%rax, %r12
	movq	-72(%rsp), %rax
	adcq	%rdx, %r13
	mulq	%r10
	addq	%rax, %r12
	movq	%r11, %rax
	adcq	%rdx, %r13
	mulq	%r10
	movq	%r12, 40(%rsp)
	movq	%r12, %r14
	movq	%r13, 48(%rsp)
	shrdq	$58, %r13, %r14
	movq	%r13, %r15
	movq	%r11, %r13
	movq	%r10, -40(%rsp)
	movq	-48(%rsp), %r12
	shrq	$58, %r15
	movq	%rax, %r10
	movq	%rdx, %r11
	movq	%r12, %rax
	mulq	%r8
	addq	%rax, %r10
	movq	24(%rsp), %rax
	adcq	%rdx, %r11
	mulq	-88(%rsp)
	addq	%rax, %r10
	movq	%r9, %rax
	movabsq	$288230376151711743, %r9
	adcq	%rdx, %r11
	mulq	-32(%rsp)
	addq	%rax, %r10
	movq	-96(%rsp), %rax
	adcq	%rdx, %r11
	mulq	%rsi
	addq	%rax, %r10
	movq	-80(%rsp), %rax
	adcq	%rdx, %r11
	mulq	%rdi
	addq	%rax, %r10
	movq	-24(%rsp), %rax
	adcq	%rdx, %r11
	mulq	-112(%rsp)
	addq	%rax, %r10
	movq	-104(%rsp), %rax
	adcq	%rdx, %r11
	mulq	%rbx
	addq	%rax, %r10
	movq	-72(%rsp), %rax
	adcq	%rdx, %r11
	mulq	%rbp
	addq	%rax, %r10
	movq	%r13, %rax
	adcq	%rdx, %r11
	addq	%r10, %r14
	adcq	%r11, %r15
	mulq	%rbp
	movq	%r14, %r11
	andq	%r9, %r11
	shrdq	$58, %r15, %r14
	movq	%r11, 64(%rsp)
	shrq	$58, %r15
	movq	%rax, %r10
	movq	-40(%rsp), %rax
	movq	%rdx, %r11
	mulq	%r8
	addq	%rax, %r10
	movq	%r12, %rax
	adcq	%rdx, %r11
	mulq	-64(%rsp)
	addq	%rax, %r10
	movq	24(%rsp), %rax
	adcq	%rdx, %r11
	mulq	-32(%rsp)
	addq	%rax, %r10
	movq	-80(%rsp), %rax
	adcq	%rdx, %r11
	mulq	%rsi
	addq	%rax, %r10
	movq	-88(%rsp), %rax
	adcq	%rdx, %r11
	mulq	%rdi
	addq	%rax, %r10
	movq	-104(%rsp), %rax
	adcq	%rdx, %r11
	mulq	-24(%rsp)
	addq	%rax, %r10
	movq	-96(%rsp), %rax
	adcq	%rdx, %r11
	mulq	%rbx
	addq	%rax, %r10
	movq	-112(%rsp), %rax
	adcq	%rdx, %r11
	mulq	-72(%rsp)
	addq	%rax, %r10
	adcq	%rdx, %r11
	addq	%r14, %r10
	adcq	%r15, %r11
	movq	%r10, %rax
	movq	%r10, 72(%rsp)
	movq	%r11, %rdx
	shrdq	$58, %r11, %rax
	movq	%r11, 80(%rsp)
	shrq	$58, %rdx
	movq	%rax, %r14
	movq	%r13, %rax
	movq	%rdx, %r15
	mulq	-112(%rsp)
	movq	%rax, %r10
	movq	%rbp, %rax
	movq	%rdx, %r11
	mulq	%r8
	addq	%rax, %r10
	movq	%r12, %rax
	adcq	%rdx, %r11
	mulq	-56(%rsp)
	addq	%rax, %r10
	movq	-40(%rsp), %rax
	adcq	%rdx, %r11
	mulq	-64(%rsp)
	addq	%rax, %r10
	movq	-88(%rsp), %rax
	adcq	%rdx, %r11
	mulq	%rsi
	addq	%rax, %r10
	movq	%rdi, %rax
	adcq	%rdx, %r11
	mulq	-32(%rsp)
	addq	%rax, %r10
	movq	-96(%rsp), %rax
	adcq	%rdx, %r11
	mulq	-24(%rsp)
	addq	%rax, %r10
	movq	-80(%rsp), %rax
	movq	-104(%rsp), %rdi
	movq	%r13, 24(%rsp)
	adcq	%rdx, %r11
	mulq	%rbx
	addq	%rax, %r10
	movq	%rdi, %rax
	adcq	%rdx, %r11
	mulq	-72(%rsp)
	addq	%rax, %r10
	movq	%r13, %rax
	adcq	%rdx, %r11
	movq	%r11, %r12
	movq	%r10, %r11
	addq	%r14, %r11
	adcq	%r15, %r12
	mulq	%rdi
	movq	%r11, %r14
	movq	%r11, 88(%rsp)
	shrdq	$58, %r12, %r14
	movq	%r12, 96(%rsp)
	movq	%r12, %r15
	shrq	$58, %r15
	movq	%rax, %r12
	movq	-112(%rsp), %rax
	movq	%rdx, %r13
	mulq	%r8
	addq	%rax, %r12
	movq	-40(%rsp), %rax
	adcq	%rdx, %r13
	mulq	-56(%rsp)
	addq	%rax, %r12
	movq	-64(%rsp), %rax
	adcq	%rdx, %r13
	mulq	%rbp
	addq	%rax, %r12
	movq	-48(%rsp), %rax
	adcq	%rdx, %r13
	mulq	-8(%rsp)
	addq	%rax, %r12
	movq	%rsi, %rax
	adcq	%rdx, %r13
	mulq	-32(%rsp)
	movq	%rax, %rsi
	movq	%rdx, %rdi
	movq	-80(%rsp), %rax
	addq	%r12, %rsi
	movq	-96(%rsp), %r12
	adcq	%r13, %rdi
	mulq	-24(%rsp)
	addq	%rax, %rsi
	movq	-88(%rsp), %rax
	adcq	%rdx, %rdi
	mulq	%rbx
	addq	%rax, %rsi
	movq	%r12, %rax
	adcq	%rdx, %rdi
	mulq	-72(%rsp)
	addq	%rax, %rsi
	adcq	%rdx, %rdi
	addq	%r14, %rsi
	adcq	%r15, %rdi
	movq	24(%rsp), %r15
	movq	%rsi, 104(%rsp)
	movq	%rsi, %r13
	shrdq	$58, %rdi, %r13
	movq	%rdi, 112(%rsp)
	movq	%rdi, %r14
	movq	%r15, %rax
	shrq	$58, %r14
	mulq	%r12
	movq	%r14, %r11
	movq	-48(%rsp), %r14
	movq	%rax, %rsi
	movq	-104(%rsp), %rax
	movq	%rdx, %rdi
	mulq	%r8
	addq	%rax, %rsi
	movq	-56(%rsp), %rax
	adcq	%rdx, %rdi
	mulq	%rbp
	addq	%rax, %rsi
	movq	-112(%rsp), %rax
	adcq	%rdx, %rdi
	mulq	-64(%rsp)
	addq	%rax, %rsi
	movq	%r14, %rax
	adcq	%rdx, %rdi
	mulq	(%rsp)
	addq	%rax, %rsi
	movq	-40(%rsp), %rax
	adcq	%rdx, %rdi
	mulq	-8(%rsp)
	addq	%rax, %rsi
	movq	-88(%rsp), %rax
	adcq	%rdx, %rdi
	mulq	-24(%rsp)
	addq	%rax, %rsi
	movq	%rbx, %rax
	adcq	%rdx, %rdi
	mulq	-32(%rsp)
	addq	%rax, %rsi
	movq	-80(%rsp), %rax
	adcq	%rdx, %rdi
	mulq	-72(%rsp)
	addq	%rax, %rsi
	movq	%r15, %rax
	adcq	%rdx, %rdi
	movq	%rsi, %rbx
	addq	%r13, %rbx
	movq	%rdi, %rsi
	adcq	%r11, %rsi
	mulq	-80(%rsp)
	movq	%rbx, 24(%rsp)
	movq	%rsi, 32(%rsp)
	shrdq	$58, %rsi, %rbx
	shrq	$58, %rsi
	movq	%rsi, %r13
	movq	%rax, %r10
	movq	-96(%rsp), %rax
	movq	%rdx, %r11
	mulq	%r8
	addq	%rax, %r10
	movq	-112(%rsp), %rax
	adcq	%rdx, %r11
	mulq	-56(%rsp)
	addq	%rax, %r10
	movq	-104(%rsp), %rax
	adcq	%rdx, %r11
	mulq	-64(%rsp)
	addq	%rax, %r10
	movq	-40(%rsp), %rax
	adcq	%rdx, %r11
	mulq	(%rsp)
	addq	%rax, %r10
	movq	-8(%rsp), %rax
	adcq	%rdx, %r11
	mulq	%rbp
	addq	%rax, %r10
	movq	%r14, %rax
	adcq	%rdx, %r11
	mulq	8(%rsp)
	addq	%rax, %r10
	movq	-24(%rsp), %rax
	adcq	%rdx, %r11
	mulq	-32(%rsp)
	movq	%rax, %rsi
	movq	%rdx, %rdi
	addq	%r10, %rsi
	movq	-88(%rsp), %r10
	adcq	%r11, %rdi
	movq	%r10, %rax
	mulq	-72(%rsp)
	addq	%rax, %rsi
	movq	%r15, %rax
	adcq	%rdx, %rdi
	addq	%rbx, %rsi
	adcq	%r13, %rdi
	mulq	%r10
	movq	%rsi, %rbx
	movq	%rsi, -24(%rsp)
	shrdq	$58, %rdi, %rbx
	movq	%rdi, -16(%rsp)
	movq	%rdi, %rsi
	movq	%r15, %rdi
	shrq	$58, %rsi
	movq	%rax, %r14
	movq	-80(%rsp), %rax
	movq	%rdx, %r15
	mulq	%r8
	addq	%rax, %r14
	movq	-104(%rsp), %rax
	adcq	%rdx, %r15
	mulq	-56(%rsp)
	addq	%rax, %r14
	movq	-96(%rsp), %rax
	adcq	%rdx, %r15
	mulq	-64(%rsp)
	addq	%rax, %r14
	movq	(%rsp), %rax
	adcq	%rdx, %r15
	mulq	%rbp
	addq	%rax, %r14
	movq	-112(%rsp), %rax
	adcq	%rdx, %r15
	mulq	-8(%rsp)
	addq	%rax, %r14
	movq	-48(%rsp), %rax
	adcq	%rdx, %r15
	mulq	16(%rsp)
	addq	%rax, %r14
	movq	-40(%rsp), %rax
	adcq	%rdx, %r15
	mulq	8(%rsp)
	movq	%rax, %r10
	movq	%rdx, %r11
	movq	-72(%rsp), %rax
	addq	%r14, %r10
	adcq	%r15, %r11
	movq	-32(%rsp), %r15
	mulq	%r15
	addq	%rax, %r10
	movq	%rdi, %rax
	movq	40(%rsp), %rdi
	adcq	%rdx, %r11
	addq	%rbx, %r10
	adcq	%rsi, %r11
	mulq	%r15
	movq	%r10, %rbx
	movq	%r11, %rsi
	shrdq	$58, %r11, %rbx
	shrq	$58, %rsi
	movq	%rax, %r14
	movq	-88(%rsp), %rax
	movq	%rdx, %r15
	mulq	%r8
	addq	%rax, %r14
	movq	-96(%rsp), %rax
	adcq	%rdx, %r15
	mulq	-56(%rsp)
	addq	%rax, %r14
	movq	-80(%rsp), %rax
	adcq	%rdx, %r15
	mulq	-64(%rsp)
	addq	%rax, %r14
	movq	-112(%rsp), %rax
	adcq	%rdx, %r15
	mulq	(%rsp)
	addq	%rax, %r14
	movq	-104(%rsp), %rax
	adcq	%rdx, %r15
	mulq	-8(%rsp)
	addq	%rax, %r14
	movq	-40(%rsp), %rax
	adcq	%rdx, %r15
	mulq	16(%rsp)
	addq	%rax, %r14
	movq	8(%rsp), %rax
	adcq	%rdx, %r15
	mulq	%rbp
	addq	%rax, %r14
	movq	-48(%rsp), %rax
	adcq	%rdx, %r15
	mulq	56(%rsp)
	addq	%rax, %r14
	adcq	%rdx, %r15
	addq	%rbx, %r14
	adcq	%rsi, %r15
	movq	%r14, %rax
	andq	%r9, %rdi
	movq	-24(%rsp), %rsi
	movq	%r15, %rdx
	shrdq	$57, %r15, %rax
	shrq	$57, %rdx
	addq	%rdi, %rax
	movq	64(%rsp), %rdi
	adcq	$0, %rdx
	movq	%rax, %rbx
	andq	%r9, %rsi
	andq	%r9, %r10
	shrdq	$58, %rdx, %rax
	andq	%r9, %rbx
	movq	%rsi, 48(%rcx)
	addq	%rdi, %rax
	movq	%rbx, (%rcx)
	movq	24(%rsp), %rbx
	movq	%rax, 8(%rcx)
	movq	72(%rsp), %rax
	andq	%r9, %rbx
	movq	%r10, 56(%rcx)
	andq	%r9, %rax
	movq	%rbx, 40(%rcx)
	movq	%rax, 16(%rcx)
	movq	88(%rsp), %rax
	andq	%r9, %rax
	movq	%rax, 24(%rcx)
	movq	104(%rsp), %rax
	andq	%r9, %rax
	movq	%rax, 32(%rcx)
	movabsq	$144115188075855871, %rax
	andq	%rax, %r14
	movq	%r14, 64(%rcx)
	subq	$-128, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE101:
	.size	p521_fe_mul_inner, .-p521_fe_mul_inner
	.p2align 4
	.type	p521_fe_sqr_inner, @function
p521_fe_sqr_inner:
.LFB102:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%rdi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$48, %rsp
	.cfi_def_cfa_offset 104
	movq	(%rsi), %r10
	movq	24(%rsi), %r12
	movq	8(%rsi), %r8
	movq	16(%rsi), %rdi
	movq	40(%rsi), %r13
	movq	48(%rsi), %rax
	leaq	(%r10,%r10), %r9
	leaq	(%r12,%r12), %r14
	movq	64(%rsi), %rcx
	movq	32(%rsi), %rdx
	movq	%r9, -120(%rsp)
	leaq	(%rdi,%rdi), %r15
	leaq	0(,%rdi,4), %r9
	movq	%r14, -24(%rsp)
	leaq	0(,%r8,4), %r11
	movq	56(%rsi), %rbx
	movq	%rdi, -72(%rsp)
	leaq	0(,%r13,4), %r14
	leaq	0(,%r12,4), %rdi
	movq	%r12, -56(%rsp)
	movq	%r13, %r12
	movq	%rax, %r13
	leaq	(%r8,%r8), %rsi
	leaq	0(,%rax,4), %rax
	movq	%rsi, -104(%rsp)
	leaq	0(,%rdx,4), %rsi
	movq	%rax, -16(%rsp)
	movq	%r11, %rax
	movq	%rdx, -96(%rsp)
	mulq	%rcx
	movq	%r14, -40(%rsp)
	movq	%r15, -80(%rsp)
	movq	%rax, %r14
	movq	%r13, %rax
	movq	%rdx, %r15
	mulq	%rdi
	addq	%rax, %r14
	movq	%r10, %rax
	adcq	%rdx, %r15
	mulq	%r10
	movq	%rax, %r10
	movq	%rdx, %r11
	movq	%r9, %rax
	addq	%r14, %r10
	adcq	%r15, %r11
	mulq	%rbx
	addq	%rax, %r10
	movq	%r12, %rax
	adcq	%rdx, %r11
	mulq	%rsi
	addq	%rax, %r10
	movq	%r10, -8(%rsp)
	movq	-120(%rsp), %rax
	adcq	%rdx, %r11
	movq	%r10, %r14
	shrdq	$58, %r11, %r14
	movq	%r11, (%rsp)
	movq	%r11, %r15
	mulq	%r8
	shrq	$58, %r15
	movq	%r12, -88(%rsp)
	movq	%r13, -112(%rsp)
	movq	%rax, %r10
	movq	%r9, %rax
	movq	%rdx, %r11
	mulq	%rcx
	addq	%rax, %r10
	movq	%r13, %rax
	adcq	%rdx, %r11
	mulq	%rsi
	addq	%rax, %r10
	movq	%rdi, %rax
	adcq	%rdx, %r11
	mulq	%rbx
	addq	%rax, %r10
	leaq	(%r12,%r12), %rax
	adcq	%rdx, %r11
	mulq	%r12
	addq	%rax, %r10
	movq	-120(%rsp), %rax
	adcq	%rdx, %r11
	addq	%r14, %r10
	movabsq	$288230376151711743, %r14
	adcq	%r15, %r11
	mulq	-72(%rsp)
	movq	%r10, %r15
	andq	%r14, %r15
	shrdq	$58, %r11, %r10
	shrq	$58, %r11
	movq	%rax, %r12
	movq	%rbx, %rax
	movq	%rdx, %r13
	mulq	%rsi
	addq	%rax, %r12
	movq	%r8, %rax
	adcq	%rdx, %r13
	mulq	%r8
	movq	%rax, %r8
	movq	%rdx, %r9
	movq	%rdi, %rax
	movq	-40(%rsp), %rdi
	addq	%r12, %r8
	adcq	%r13, %r9
	mulq	%rcx
	addq	%rax, %r8
	movq	-112(%rsp), %rax
	adcq	%rdx, %r9
	mulq	%rdi
	addq	%rax, %r8
	movq	-120(%rsp), %rax
	adcq	%rdx, %r9
	addq	%r10, %r8
	adcq	%r11, %r9
	mulq	-56(%rsp)
	movq	%r8, %r12
	movq	%r8, 8(%rsp)
	movq	%r9, %r13
	shrdq	$58, %r9, %r12
	movq	%r9, 16(%rsp)
	shrq	$58, %r13
	movq	%rax, %r10
	movq	%rdx, %r11
	movq	-72(%rsp), %rax
	mulq	-104(%rsp)
	addq	%rax, %r10
	movq	%rdi, %rax
	adcq	%rdx, %r11
	mulq	%rbx
	addq	%rax, %r10
	movq	%rsi, %rax
	adcq	%rdx, %r11
	mulq	%rcx
	movq	%rdx, %rdi
	movq	-112(%rsp), %rdx
	movq	%rax, %rsi
	addq	%r10, %rsi
	leaq	(%rdx,%rdx), %rax
	adcq	%r11, %rdi
	movq	-72(%rsp), %r11
	mulq	%rdx
	addq	%rax, %rsi
	adcq	%rdx, %rdi
	addq	%r12, %rsi
	adcq	%r13, %rdi
	movq	%rsi, %rax
	movq	%rsi, 24(%rsp)
	movq	-88(%rsp), %r13
	movq	%rdi, %rdx
	shrdq	$58, %rdi, %rax
	movq	%rdi, 32(%rsp)
	shrq	$58, %rdx
	movq	%rax, %r8
	movq	-120(%rsp), %rax
	movq	%rdx, %r9
	mulq	-96(%rsp)
	movq	%rax, %rsi
	movq	%rdx, %rdi
	movq	-56(%rsp), %rax
	mulq	-104(%rsp)
	addq	%rax, %rsi
	movq	%r11, %rax
	adcq	%rdx, %rdi
	mulq	%r11
	addq	%rax, %rsi
	movq	-40(%rsp), %rax
	adcq	%rdx, %rdi
	mulq	%rcx
	addq	%rax, %rsi
	movq	-16(%rsp), %rax
	adcq	%rdx, %rdi
	mulq	%rbx
	addq	%rax, %rsi
	movq	%r13, %rax
	adcq	%rdx, %rdi
	movq	%rsi, %r11
	addq	%r8, %r11
	movq	%rdi, %r12
	movq	-96(%rsp), %r8
	adcq	%r9, %r12
	movq	%r11, %r9
	movq	%r11, -72(%rsp)
	movq	%r12, %r10
	shrdq	$58, %r12, %r9
	movq	%r12, -64(%rsp)
	movq	-56(%rsp), %r12
	shrq	$58, %r10
	movq	%r10, %r11
	movq	%r9, %r10
	movq	-120(%rsp), %r9
	mulq	%r9
	movq	%rax, %rsi
	movq	-104(%rsp), %rax
	movq	%rdx, %rdi
	mulq	%r8
	addq	%rax, %rsi
	movq	-16(%rsp), %rax
	adcq	%rdx, %rdi
	mulq	%rcx
	addq	%rax, %rsi
	movq	%r12, %rax
	adcq	%rdx, %rdi
	mulq	-80(%rsp)
	addq	%rax, %rsi
	leaq	(%rbx,%rbx), %rax
	adcq	%rdx, %rdi
	mulq	%rbx
	addq	%rax, %rsi
	movq	-112(%rsp), %rax
	adcq	%rdx, %rdi
	addq	%r10, %rsi
	adcq	%r11, %rdi
	mulq	%r9
	movq	%rsi, %r10
	movq	%rsi, -56(%rsp)
	shrdq	$58, %rdi, %r10
	movq	%rdi, -48(%rsp)
	movq	%rdi, %r11
	shrq	$58, %r11
	movq	%rax, %rsi
	movq	%rdx, %rdi
	movq	%r13, %rax
	mulq	-104(%rsp)
	addq	%rax, %rsi
	movq	%r12, %rax
	adcq	%rdx, %rdi
	mulq	%r12
	addq	%rax, %rsi
	movq	%r8, %rax
	adcq	%rdx, %rdi
	mulq	-80(%rsp)
	movq	%rax, %r8
	movq	%rdx, %r9
	leaq	0(,%rbx,4), %rax
	addq	%rsi, %r8
	adcq	%rdi, %r9
	mulq	%rcx
	addq	%rax, %r8
	movq	-120(%rsp), %rax
	adcq	%rdx, %r9
	addq	%r10, %r8
	adcq	%r11, %r9
	mulq	%rbx
	movq	%r8, %r12
	movq	%r9, %r13
	shrdq	$58, %r9, %r12
	shrq	$58, %r13
	movq	%rax, %r10
	movq	%rdx, %r11
	movq	-112(%rsp), %rax
	mulq	-104(%rsp)
	addq	%rax, %r10
	movq	-96(%rsp), %rax
	adcq	%rdx, %r11
	mulq	-24(%rsp)
	addq	%rax, %r10
	movq	-88(%rsp), %rax
	adcq	%rdx, %r11
	mulq	-80(%rsp)
	movq	%rax, %rsi
	movq	%rdx, %rdi
	leaq	(%rcx,%rcx), %rax
	addq	%r10, %rsi
	adcq	%r11, %rdi
	mulq	%rcx
	addq	%rax, %rsi
	adcq	%rdx, %rdi
	addq	%r12, %rsi
	adcq	%r13, %rdi
	movq	%rsi, %rax
	movq	%rsi, -40(%rsp)
	shrdq	$58, %rdi, %rax
	movq	%rdi, %rdx
	movq	%rdi, -32(%rsp)
	movq	-96(%rsp), %rdi
	movq	%rax, %r10
	movq	-120(%rsp), %rax
	shrq	$58, %rdx
	movq	%rdx, %r11
	mulq	%rcx
	movq	%rax, %r12
	movq	-104(%rsp), %rax
	movq	%rdx, %r13
	movq	%r12, %rcx
	mulq	%rbx
	movq	%r13, %rbx
	addq	%rax, %rcx
	movq	%rdi, %rax
	adcq	%rdx, %rbx
	mulq	%rdi
	movq	-8(%rsp), %rdi
	addq	%rax, %rcx
	movq	-88(%rsp), %rax
	adcq	%rdx, %rbx
	mulq	-24(%rsp)
	addq	%rax, %rcx
	movq	-112(%rsp), %rax
	adcq	%rdx, %rbx
	mulq	-80(%rsp)
	addq	%rax, %rcx
	adcq	%rdx, %rbx
	addq	%r10, %rcx
	adcq	%r11, %rbx
	movq	%rcx, %rax
	andq	%r14, %rdi
	movq	%rbx, %rdx
	shrdq	$57, %rbx, %rax
	shrq	$57, %rdx
	addq	%rdi, %rax
	adcq	$0, %rdx
	movq	%rax, %rdi
	andq	%r14, %r8
	shrdq	$58, %rdx, %rax
	andq	%r14, %rdi
	addq	%rax, %r15
	movq	8(%rsp), %rax
	movq	%rdi, 0(%rbp)
	movq	%r15, 8(%rbp)
	andq	%r14, %rax
	movq	%rax, 16(%rbp)
	movq	24(%rsp), %rax
	andq	%r14, %rax
	movq	%rax, 24(%rbp)
	movq	-72(%rsp), %rax
	andq	%r14, %rax
	movq	%rax, 32(%rbp)
	movq	-56(%rsp), %rax
	andq	%r14, %rax
	movq	%rax, 40(%rbp)
	movq	-40(%rsp), %rsi
	movabsq	$144115188075855871, %rax
	andq	%rax, %rcx
	movq	%r8, 48(%rbp)
	andq	%r14, %rsi
	movq	%rcx, 64(%rbp)
	movq	%rsi, 56(%rbp)
	addq	$48, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE102:
	.size	p521_fe_sqr_inner, .-p521_fe_sqr_inner
	.p2align 4
	.type	p521_fe_impl_normalizes_to_zero, @function
p521_fe_impl_normalizes_to_zero:
.LFB107:
	.cfi_startproc
	movabsq	$144115188075855871, %rsi
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %rdx
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	movq	64(%rdi), %rax
	movq	%rax, %r8
	shrq	$57, %rax
	addq	(%rdi), %rax
	movq	%rax, %rbp
	andq	%rsi, %r8
	shrq	$58, %rbp
	addq	8(%rdi), %rbp
	movq	%rbp, %rbx
	shrq	$58, %rbx
	addq	16(%rdi), %rbx
	movq	%rbx, %r11
	shrq	$58, %r11
	addq	24(%rdi), %r11
	movq	%r11, %r10
	shrq	$58, %r10
	addq	32(%rdi), %r10
	movq	%r10, %r9
	shrq	$58, %r9
	addq	40(%rdi), %r9
	movq	%r9, %rdi
	shrq	$58, %rdi
	addq	48(%rdx), %rdi
	movq	%rdi, %r12
	shrq	$58, %r12
	addq	56(%rdx), %r12
	movq	%rax, %rdx
	orq	%rbp, %rdx
	andq	%r12, %rax
	movq	%r12, %rcx
	orq	%rbx, %rdx
	andq	%rbp, %rax
	shrq	$58, %rcx
	orq	%r11, %rdx
	andq	%rbx, %rax
	addq	%r8, %rcx
	popq	%rbx
	.cfi_def_cfa_offset 24
	orq	%r10, %rdx
	andq	%r11, %rax
	popq	%rbp
	.cfi_def_cfa_offset 16
	movabsq	$288230376151711743, %r8
	orq	%r9, %rdx
	andq	%r10, %rax
	orq	%rdi, %rdx
	orq	%r12, %rdx
	popq	%r12
	.cfi_def_cfa_offset 8
	andq	%r8, %rdx
	andq	%r9, %rax
	andq	%rdi, %rax
	notq	%rax
	testq	%r8, %rax
	sete	%al
	cmpq	%rsi, %rcx
	sete	%sil
	andl	%esi, %eax
	orq	%rcx, %rdx
	sete	%dl
	orl	%edx, %eax
	movzbl	%al, %eax
	ret
	.cfi_endproc
.LFE107:
	.size	p521_fe_impl_normalizes_to_zero, .-p521_fe_impl_normalizes_to_zero
	.p2align 4
	.type	p521_fe_unpack_words, @function
p521_fe_unpack_words:
.LFB114:
	.cfi_startproc
	movabsq	$288230376151711743, %rcx
	movq	%rsi, %rax
	movq	(%rsi), %rsi
	movq	%rdi, %rdx
	andq	%rcx, %rsi
	movq	%rsi, (%rdi)
	movq	(%rax), %rdi
	movq	8(%rax), %rsi
	shldq	$6, %rdi, %rsi
	andq	%rcx, %rsi
	movq	%rsi, 8(%rdx)
	movq	8(%rax), %rdi
	movq	16(%rax), %rsi
	shldq	$12, %rdi, %rsi
	andq	%rcx, %rsi
	movq	%rsi, 16(%rdx)
	movq	16(%rax), %rdi
	movq	24(%rax), %rsi
	shldq	$18, %rdi, %rsi
	andq	%rcx, %rsi
	movq	%rsi, 24(%rdx)
	movq	24(%rax), %rdi
	movq	32(%rax), %rsi
	shldq	$24, %rdi, %rsi
	andq	%rcx, %rsi
	movq	%rsi, 32(%rdx)
	movq	32(%rax), %rdi
	movq	40(%rax), %rsi
	shldq	$30, %rdi, %rsi
	andq	%rcx, %rsi
	movq	%rsi, 40(%rdx)
	movq	40(%rax), %rdi
	movq	48(%rax), %rsi
	shldq	$36, %rdi, %rsi
	andq	%rcx, %rsi
	movq	%rsi, 48(%rdx)
	movq	48(%rax), %rdi
	movq	56(%rax), %rsi
	shldq	$42, %rdi, %rsi
	andq	%rcx, %rsi
	movq	%rsi, 56(%rdx)
	movq	64(%rax), %rcx
	movabsq	$143833713099145216, %rsi
	movq	56(%rax), %rax
	salq	$48, %rcx
	andq	%rsi, %rcx
	shrq	$16, %rax
	orq	%rcx, %rax
	movq	%rax, 64(%rdx)
	ret
	.cfi_endproc
.LFE114:
	.size	p521_fe_unpack_words, .-p521_fe_unpack_words
	.p2align 4
	.type	p521_fe_impl_half, @function
p521_fe_impl_half:
.LFB136:
	.cfi_startproc
	movq	(%rdi), %rax
	movdqu	56(%rdi), %xmm5
	movabsq	$288230376151711743, %rdx
	movdqu	24(%rdi), %xmm2
	movdqa	.LC1(%rip), %xmm6
	andl	$1, %eax
	movdqu	32(%rdi), %xmm3
	movdqu	48(%rdi), %xmm4
	negq	%rax
	movdqu	(%rdi), %xmm7
	movq	%rax, %xmm1
	andq	%rax, %rdx
	punpcklqdq	%xmm1, %xmm1
	pand	.LC0(%rip), %xmm1
	movq	%rdx, %xmm0
	punpcklqdq	%xmm0, %xmm0
	paddq	%xmm1, %xmm5
	movdqu	16(%rdi), %xmm1
	paddq	%xmm0, %xmm2
	psllq	$57, %xmm2
	paddq	%xmm0, %xmm3
	paddq	%xmm0, %xmm4
	paddq	%xmm0, %xmm1
	psrlq	$1, %xmm3
	pand	%xmm6, %xmm2
	psrlq	$1, %xmm1
	psrlq	$1, %xmm4
	paddq	%xmm1, %xmm2
	movdqu	40(%rdi), %xmm1
	paddq	%xmm0, %xmm1
	psllq	$57, %xmm1
	pand	%xmm6, %xmm1
	paddq	%xmm3, %xmm1
	movdqa	%xmm5, %xmm3
	psllq	$57, %xmm3
	psrldq	$8, %xmm5
	movups	%xmm1, 32(%rdi)
	pand	%xmm6, %xmm3
	psrlq	$1, %xmm5
	paddq	%xmm3, %xmm4
	movdqu	8(%rdi), %xmm3
	movq	%xmm5, 64(%rdi)
	movups	%xmm2, 16(%rdi)
	paddq	%xmm0, %xmm3
	paddq	%xmm7, %xmm0
	movups	%xmm4, 48(%rdi)
	psllq	$57, %xmm3
	psrlq	$1, %xmm0
	pand	%xmm6, %xmm3
	paddq	%xmm3, %xmm0
	movups	%xmm0, (%rdi)
	ret
	.cfi_endproc
.LFE136:
	.size	p521_fe_impl_half, .-p521_fe_impl_half
	.p2align 4
	.type	p521_gej_impl_add_ge, @function
p521_gej_impl_add_ge:
.LFB240:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rsi, %r15
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movq	%rdx, %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	144(%rsi), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	movq	%r12, %rsi
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	subq	$1160, %rsp
	.cfi_def_cfa_offset 1216
	movq	%fs:40, %rax
	movq	%rax, 1144(%rsp)
	xorl	%eax, %eax
	leaq	112(%rsp), %r14
	movq	%r12, 40(%rsp)
	movq	%r14, %rdi
	movq	%r14, 48(%rsp)
	movq	%r14, %rbp
	call	p521_fe_sqr_inner
	movdqu	(%r15), %xmm6
	movq	%r14, %rdx
	movq	%r13, %rsi
	movdqu	16(%r15), %xmm7
	leaq	352(%rsp), %rcx
	movq	64(%r15), %rax
	leaq	432(%rsp), %r14
	movaps	%xmm6, 272(%rsp)
	movdqu	32(%r15), %xmm6
	movq	%rcx, %rdi
	movaps	%xmm7, 288(%rsp)
	movdqu	48(%r15), %xmm7
	movq	%rcx, 8(%rsp)
	movq	%rax, 336(%rsp)
	movaps	%xmm6, 304(%rsp)
	movaps	%xmm7, 320(%rsp)
	call	p521_fe_mul_inner
	movq	%rbp, %rdx
	leaq	72(%r13), %rsi
	movq	%r14, %rdi
	movq	136(%r15), %rax
	movdqu	72(%r15), %xmm5
	movdqu	88(%r15), %xmm4
	movdqu	104(%r15), %xmm3
	movq	%rax, 24(%rsp)
	movdqu	120(%r15), %xmm2
	call	p521_fe_mul_inner
	movq	%r12, %rdx
	movq	%r14, %rsi
	movq	%r14, %rdi
	call	p521_fe_mul_inner
	movq	336(%rsp), %rax
	movdqa	272(%rsp), %xmm6
	leaq	584(%rsp), %r12
	movdqa	288(%rsp), %xmm7
	movq	8(%rsp), %rcx
	movq	%rax, 576(%rsp)
	leaq	512(%rsp), %rax
	movaps	%xmm6, 512(%rsp)
	movq	%rax, %rbp
	movq	%rcx, %rdx
	movdqa	304(%rsp), %xmm6
	movaps	%xmm7, 528(%rsp)
	movdqa	320(%rsp), %xmm7
	movq	%rax, (%rsp)
	movaps	%xmm6, 544(%rsp)
	movaps	%xmm7, 560(%rsp)
	.p2align 4,,10
	.p2align 3
.L11:
	movq	(%rdx), %rsi
	addq	%rsi, (%rax)
	addq	$8, %rax
	addq	$8, %rdx
	cmpq	%r12, %rax
	jne	.L11
	movq	24(%rsp), %rax
	movaps	%xmm5, 672(%rsp)
	leaq	744(%rsp), %rsi
	movaps	%xmm4, 688(%rsp)
	movq	%rax, 736(%rsp)
	leaq	672(%rsp), %rax
	movq	%rax, 32(%rsp)
	movq	%rax, %r8
	movaps	%xmm3, 704(%rsp)
	movaps	%xmm2, 720(%rsp)
	.p2align 4,,10
	.p2align 3
.L12:
	movq	(%r14), %rdx
	addq	%rdx, (%rax)
	addq	$8, %rax
	addq	$8, %r14
	cmpq	%rsi, %rax
	jne	.L12
	leaq	912(%rsp), %rax
	movq	(%rsp), %rsi
	movq	%r8, 64(%rsp)
	movq	%rax, %rdi
	movq	%rcx, 56(%rsp)
	movq	%rax, 16(%rsp)
	call	p521_fe_sqr_inner
	leaq	992(%rsp), %rdx
	movq	64(%rsp), %r8
	xorl	%eax, %eax
	movq	%rdx, 8(%rsp)
	movdqa	.LC2(%rip), %xmm1
	movq	56(%rsp), %rcx
.L13:
	movdqa	%xmm1, %xmm0
	psubq	(%rcx,%rax), %xmm0
	movaps	%xmm0, (%rdx,%rax)
	addq	$16, %rax
	cmpq	$64, %rax
	jne	.L13
	movabsq	$576460752303423484, %rax
	movq	8(%rsp), %rdx
	movq	%r8, 64(%rsp)
	subq	416(%rsp), %rax
	movq	%rax, 1056(%rsp)
	leaq	272(%rsp), %rax
	movq	%rax, %rsi
	movq	%rax, 72(%rsp)
	leaq	592(%rsp), %rax
	movq	%rax, %rdi
	movq	%rax, 56(%rsp)
	call	p521_fe_mul_inner
	movq	16(%rsp), %rdi
	movq	56(%rsp), %rdx
	leaq	984(%rsp), %rsi
	movq	64(%rsp), %r8
	movq	%rdi, %r14
	movq	%rdi, %rax
	.p2align 4,,10
	.p2align 3
.L14:
	movq	(%rdx), %rcx
	addq	%rcx, (%rax)
	addq	$8, %rax
	addq	$8, %rdx
	cmpq	%rsi, %rax
	jne	.L14
	leaq	192(%rsp), %rcx
	movq	48(%rsp), %rsi
	movq	%r8, 56(%rsp)
	movq	%rcx, %rdi
	movq	%rcx, 48(%rsp)
	call	p521_fe_sqr_inner
	movq	48(%rsp), %rcx
	movq	56(%rsp), %r8
	leaq	264(%rsp), %rsi
	movq	%rcx, %rax
	.p2align 4,,10
	.p2align 3
.L15:
	movq	(%rax), %rdx
	addq	$8, %rax
	leaq	(%rdx,%rdx,2), %rdx
	movq	%rdx, -8(%rax)
	cmpq	%rsi, %rax
	jne	.L15
	movq	16(%rsp), %rax
	movdqa	.LC3(%rip), %xmm1
	leaq	64(%rax), %rdx
.L16:
	movdqa	(%rax), %xmm0
	addq	$16, %rax
	addq	$16, %rcx
	paddq	%xmm1, %xmm0
	psubq	-16(%rcx), %xmm0
	movaps	%xmm0, -16(%rax)
	cmpq	%rdx, %rax
	jne	.L16
	movq	32(%rsp), %rdi
	movq	%r8, 48(%rsp)
	movabsq	$1152921504606846968, %rax
	addq	976(%rsp), %rax
	subq	256(%rsp), %rax
	movq	%rax, 976(%rsp)
	call	p521_fe_impl_normalizes_to_zero
	movq	48(%rsp), %r8
	movaps	%xmm5, 1072(%rsp)
	leaq	1144(%rsp), %r10
	movl	%eax, 16(%rsp)
	movq	24(%rsp), %rax
	movaps	%xmm4, 1088(%rsp)
	movq	%rax, 1136(%rsp)
	leaq	1072(%rsp), %rax
	movq	%rax, 24(%rsp)
	movq	%rax, %rdx
	movaps	%xmm3, 1104(%rsp)
	movaps	%xmm2, 1120(%rsp)
.L17:
	salq	(%rdx)
	salq	8(%rdx)
	salq	16(%rdx)
	addq	$24, %rdx
	cmpq	%r10, %rdx
	jne	.L17
	movq	8(%rsp), %rcx
	movq	72(%rsp), %rdi
	leaq	1064(%rsp), %rsi
	movq	%rcx, 48(%rsp)
	.p2align 4,,10
	.p2align 3
.L18:
	movq	(%rdi), %rdx
	addq	%rdx, (%rcx)
	addq	$8, %rcx
	addq	$8, %rdi
	cmpq	%rsi, %rcx
	jne	.L18
	movl	16(%rsp), %ecx
	xorl	%edx, %edx
	testl	%ecx, %ecx
	sete	%dl
	movl	%edx, 92(%rsp)
	movslq	92(%rsp), %r9
	leaq	-1(%r9), %r11
	negq	%r9
	.p2align 4,,10
	.p2align 3
.L19:
	movq	(%rax), %rcx
	movq	(%r14), %rdi
	addq	$8, %rax
	addq	$8, %r14
	andq	%r11, %rcx
	andq	%r9, %rdi
	orq	%rdi, %rcx
	movq	%rcx, -8(%rax)
	cmpq	%r10, %rax
	jne	.L19
	movq	32(%rsp), %rcx
	movq	48(%rsp), %rax
	movl	%edx, 88(%rsp)
	movslq	88(%rsp), %r9
	leaq	-1(%r9), %r10
	negq	%r9
	.p2align 4,,10
	.p2align 3
.L20:
	movq	(%rax), %rdx
	movq	(%rcx), %rdi
	addq	$8, %rax
	addq	$8, %rcx
	andq	%r10, %rdx
	andq	%r9, %rdi
	orq	%rdi, %rdx
	movq	%rdx, -8(%rax)
	cmpq	%rsi, %rax
	jne	.L20
	movq	8(%rsp), %rsi
	leaq	752(%rsp), %r14
	movq	%r8, 32(%rsp)
	movq	%r14, %rdi
	call	p521_fe_sqr_inner
	movq	32(%rsp), %r8
	movq	(%rsp), %rdx
	xorl	%eax, %eax
	movdqa	.LC4(%rip), %xmm1
	leaq	832(%rsp), %rcx
.L21:
	movdqa	%xmm1, %xmm0
	psubq	(%rdx,%rax), %xmm0
	addq	$16, %rax
	movaps	%xmm0, -16(%rax,%rcx)
	cmpq	$64, %rax
	jne	.L21
	movq	%rcx, %rsi
	movq	%rcx, %rdi
	movq	%r14, %rdx
	movq	%r8, 48(%rsp)
	movabsq	$1729382256910270452, %rax
	movq	%rcx, 32(%rsp)
	subq	576(%rsp), %rax
	movq	%rax, 896(%rsp)
	call	p521_fe_mul_inner
	movq	%r14, %rdi
	movq	%r14, %rsi
	call	p521_fe_sqr_inner
	movl	16(%rsp), %eax
	movq	48(%rsp), %r8
	leaq	824(%rsp), %r10
	movq	32(%rsp), %rcx
	movl	%eax, 96(%rsp)
	movslq	96(%rsp), %rdi
	movq	%r14, %rax
	leaq	-1(%rdi), %r9
	negq	%rdi
	.p2align 4,,10
	.p2align 3
.L22:
	movq	(%rax), %rdx
	movq	(%r8), %rsi
	addq	$8, %rax
	addq	$8, %r8
	andq	%r9, %rdx
	andq	%rdi, %rsi
	orq	%rsi, %rdx
	movq	%rdx, -8(%rax)
	cmpq	%r10, %rax
	jne	.L22
	movq	24(%rsp), %rsi
	movq	(%rsp), %rdi
	movq	%rcx, 32(%rsp)
	call	p521_fe_sqr_inner
	leaq	144(%rbx), %rsi
	movq	8(%rsp), %rdx
	movq	%rsi, 16(%rsp)
	movq	%rsi, %rdi
	movq	40(%rsp), %rsi
	call	p521_fe_mul_inner
	movq	32(%rsp), %rcx
	movq	(%rsp), %rax
	movq	%rcx, %rdx
	.p2align 4,,10
	.p2align 3
.L23:
	movq	(%rdx), %rsi
	addq	%rsi, (%rax)
	addq	$8, %rax
	addq	$8, %rdx
	cmpq	%r12, %rax
	jne	.L23
	movq	576(%rsp), %rax
	movdqa	512(%rsp), %xmm2
	movdqa	528(%rsp), %xmm3
	movdqa	544(%rsp), %xmm4
	movdqa	560(%rsp), %xmm5
	movq	%rax, 64(%rbx)
	movq	(%rsp), %rax
	movups	%xmm2, (%rbx)
	movups	%xmm3, 16(%rbx)
	movups	%xmm4, 32(%rbx)
	movups	%xmm5, 48(%rbx)
.L24:
	salq	(%rax)
	salq	8(%rax)
	salq	16(%rax)
	addq	$24, %rax
	cmpq	%r12, %rax
	jne	.L24
	movq	(%rsp), %rax
	.p2align 4,,10
	.p2align 3
.L25:
	movq	(%rcx), %rdx
	addq	%rdx, (%rax)
	addq	$8, %rax
	addq	$8, %rcx
	cmpq	%r12, %rax
	jne	.L25
	movq	(%rsp), %rdi
	movq	24(%rsp), %rdx
	movq	%rdi, %rsi
	call	p521_fe_mul_inner
	.p2align 4,,10
	.p2align 3
.L26:
	movq	(%r14), %rax
	addq	%rax, 0(%rbp)
	addq	$8, %rbp
	addq	$8, %r14
	cmpq	%r12, %rbp
	jne	.L26
	movdqa	.LC5(%rip), %xmm1
	movq	(%rsp), %rdx
	xorl	%eax, %eax
.L27:
	movdqa	%xmm1, %xmm0
	psubq	(%rdx,%rax), %xmm0
	movups	%xmm0, 72(%rbx,%rax)
	addq	$16, %rax
	cmpq	$64, %rax
	jne	.L27
	movabsq	$2017612633061982194, %rax
	leaq	72(%rbx), %rdi
	subq	576(%rsp), %rax
	movq	%rax, 136(%rbx)
	call	p521_fe_impl_half
	movl	216(%r15), %ecx
	xorl	%eax, %eax
	movl	%ecx, 108(%rsp)
	movslq	108(%rsp), %rsi
	leaq	-1(%rsi), %rdi
	negq	%rsi
	.p2align 4,,10
	.p2align 3
.L28:
	movq	(%rbx,%rax), %rdx
	movq	0(%r13,%rax), %r8
	andq	%rdi, %rdx
	andq	%rsi, %r8
	orq	%r8, %rdx
	movq	%rdx, (%rbx,%rax)
	addq	$8, %rax
	cmpq	$72, %rax
	jne	.L28
	movl	%ecx, 104(%rsp)
	movslq	104(%rsp), %rsi
	leaq	-1(%rsi), %rdi
	negq	%rsi
	.p2align 4,,10
	.p2align 3
.L29:
	movq	(%rbx,%rax), %rdx
	movq	0(%r13,%rax), %r8
	andq	%rdi, %rdx
	andq	%rsi, %r8
	orq	%r8, %rdx
	movq	%rdx, (%rbx,%rax)
	addq	$8, %rax
	cmpq	$144, %rax
	jne	.L29
	movl	%ecx, 100(%rsp)
	movslq	100(%rsp), %rsi
	xorl	%eax, %eax
	leaq	p521_fe_one(%rip), %rdi
	leaq	-1(%rsi), %r8
	negq	%rsi
	.p2align 4,,10
	.p2align 3
.L30:
	movq	144(%rbx,%rax), %rdx
	movq	(%rdi,%rax), %rcx
	andq	%r8, %rdx
	andq	%rsi, %rcx
	orq	%rcx, %rdx
	movq	%rdx, 144(%rbx,%rax)
	addq	$8, %rax
	cmpq	$72, %rax
	jne	.L30
	movq	16(%rsp), %rdi
	call	p521_fe_impl_normalizes_to_zero
	movl	%eax, 216(%rbx)
	movq	1144(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L57
	addq	$1160, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
.L57:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE240:
	.size	p521_gej_impl_add_ge, .-p521_gej_impl_add_ge
	.p2align 4
	.type	p521_ecmult_gen, @function
p521_ecmult_gen:
.LFB269:
	.cfi_startproc
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$18, %ecx
	pxor	%xmm0, %xmm0
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movq	%rsi, %r13
	xorl	%esi, %esi
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$1176, %rsp
	.cfi_def_cfa_offset 1232
	movq	%rdi, 64(%rsp)
	leaq	864(%rsp), %r15
	movq	%r15, %rdi
	movq	%fs:40, %rax
	movq	%rax, 1160(%rsp)
	xorl	%eax, %eax
	movaps	%xmm0, 144(%rsp)
	movl	$0, 208(%rsp)
	movaps	%xmm0, 160(%rsp)
	movaps	%xmm0, 176(%rsp)
	movaps	%xmm0, 192(%rsp)
	rep stosq
	leaq	1008(%rsp), %rdi
	movq	%rdi, 16(%rsp)
.L59:
	movq	64(%rsp), %rdi
	movq	(%rdx,%rax), %rcx
	xorl	%ebx, %ebx
	addq	(%rdi,%rax), %rcx
	movq	16(%rsp), %rdi
	adcq	$0, %rbx
	addq	%rsi, %rcx
	adcq	$0, %rbx
	movq	%rcx, (%rdi,%rax)
	addq	$8, %rax
	movq	%rbx, %rsi
	cmpq	$72, %rax
	jne	.L59
	xorl	%edx, %edx
	xorl	%eax, %eax
	leaq	p521_sc_n(%rip), %r9
	movq	%rdx, %rsi
.L60:
	movq	16(%rsp), %rdi
	xorl	%ebx, %ebx
	movq	(%rdi,%rsi), %rcx
	subq	%rax, %rcx
	sbbq	$0, %rbx
	cmpq	(%r9,%rsi), %rcx
	sbbq	$0, %rbx
	addq	$8, %rsi
	movq	%rbx, %rax
	shrq	$63, %rax
	cmpq	$72, %rsi
	jne	.L60
	xorl	$1, %eax
	xorl	%r11d, %r11d
	leaq	304(%rsp), %r8
	movq	%rdi, %rbx
	movl	%eax, 128(%rsp)
	movslq	128(%rsp), %rdx
	xorl	%eax, %eax
	movq	%rdx, %r10
	subq	$1, %rdx
	negq	%r10
.L61:
	movq	(%rbx,%rax), %rcx
	xorl	%edi, %edi
	movq	%rcx, %rsi
	subq	%r11, %rsi
	sbbq	$0, %rdi
	subq	(%r9,%rax), %rsi
	sbbq	$0, %rdi
	andq	%rdx, %rcx
	andq	%r10, %rsi
	orq	%rsi, %rcx
	movq	%rdi, %r11
	movq	%rcx, (%r8,%rax)
	addq	$8, %rax
	shrq	$63, %r11
	cmpq	$72, %rax
	jne	.L61
	pxor	%xmm0, %xmm0
	movq	16(%rsp), %rax
	movq	$0, 1072(%rsp)
	movaps	%xmm0, 1008(%rsp)
	movaps	%xmm0, 1024(%rsp)
	movaps	%xmm0, 1040(%rsp)
	movaps	%xmm0, 1056(%rsp)
	leaq	144(%rsp), %rbx
	xorl	%ecx, %ecx
	movq	%rbx, %rax
.L62:
	movl	%ecx, %edx
	addq	$4, %rax
	shrl	$6, %edx
	movq	304(%rsp,%rdx,8), %rdx
	shrq	%cl, %rdx
	addl	$32, %ecx
	movl	%edx, -4(%rax)
	cmpl	$544, %ecx
	jne	.L62
	movq	$0, 368(%rsp)
	pxor	%xmm0, %xmm0
	movaps	%xmm0, 304(%rsp)
	movaps	%xmm0, 320(%rsp)
	movaps	%xmm0, 336(%rsp)
	movaps	%xmm0, 352(%rsp)
	leaq	1080(%rsp), %rax
	movl	$7, 60(%rsp)
	movl	$1, %edi
	leaq	1152(%rsp), %rbp
	movq	%rax, 80(%rsp)
	leaq	224(%rsp), %rax
	leaq	936(%rsp), %r12
	movq	%rbp, %r14
	movq	%rax, 72(%rsp)
	movq	%rbx, 88(%rsp)
	movl	%edi, %ebx
.L83:
	movq	$0, 8(%rsp)
	movl	60(%rsp), %eax
	movl	%ebx, %r8d
	movq	80(%rsp), %rbx
	movl	%eax, 24(%rsp)
	movq	72(%rsp), %rax
.L63:
	movl	24(%rsp), %r9d
	xorl	%edi, %edi
	xorl	%r10d, %r10d
	.p2align 4,,10
	.p2align 3
.L64:
	movl	%r9d, %edx
	movl	%r9d, %ecx
	movl	$1, %esi
	addl	$8, %r9d
	shrl	$5, %edx
	movl	144(%rsp,%rdx,4), %edx
	rorl	%cl, %edx
	movl	%edi, %ecx
	sall	%cl, %esi
	movl	%esi, %ecx
	notl	%ecx
	movl	%ecx, 124(%rsp)
	movl	124(%rsp), %esi
	movl	%edi, %ecx
	addl	$1, %edi
	sall	%cl, %edx
	andl	%r10d, %esi
	xorl	%esi, %edx
	movl	%edx, %r10d
	cmpl	$6, %edi
	jne	.L64
	shrl	$5, %edx
	addl	$48, 24(%rsp)
	movq	8(%rsp), %rsi
	leaq	72+p521_ecmult_gen_prec_table(%rip), %rdi
	andl	$1, %edx
	movq	%r13, 40(%rsp)
	leaq	144(%r15), %r9
	movl	%edx, %ebp
	movl	%edx, 32(%rsp)
	leaq	(%rdi,%rsi), %r11
	movl	%r8d, %edi
	negl	%ebp
	movq	%rbx, 48(%rsp)
	xorl	%r10d, %ebp
	xorl	%r10d, %r10d
	andl	$31, %ebp
	.p2align 4,,10
	.p2align 3
.L67:
	xorl	%r13d, %r13d
	cmpl	%r10d, %ebp
	leaq	-72(%r11), %rsi
	movq	%r15, %rdx
	sete	%r13b
	movl	%r13d, 136(%rsp)
	movslq	136(%rsp), %r8
	movl	%r13d, (%rsp)
	leaq	-1(%r8), %rbx
	negq	%r8
	.p2align 4,,10
	.p2align 3
.L65:
	movq	(%rdx), %rcx
	movq	(%rsi), %r13
	addq	$8, %rdx
	addq	$8, %rsi
	andq	%rbx, %rcx
	andq	%r8, %r13
	orq	%r13, %rcx
	movq	%rcx, -8(%rdx)
	cmpq	%r12, %rdx
	jne	.L65
	movl	(%rsp), %r13d
	movq	%r12, %rdx
	movq	%r11, %rsi
	movl	%r13d, 132(%rsp)
	movslq	132(%rsp), %r8
	leaq	-1(%r8), %rbx
	negq	%r8
	.p2align 4,,10
	.p2align 3
.L66:
	movq	(%rdx), %rcx
	movq	(%rsi), %r13
	addq	$8, %rdx
	addq	$8, %rsi
	andq	%rbx, %rcx
	andq	%r8, %r13
	orq	%r13, %rcx
	movq	%rcx, -8(%rdx)
	cmpq	%r9, %rdx
	jne	.L66
	addl	$1, %r10d
	addq	$144, %r11
	cmpl	$32, %r10d
	jne	.L67
	movq	48(%rsp), %rbx
	movl	%edi, %r8d
	movq	16(%rsp), %rdi
	movq	%r15, %rsi
	movq	%rax, (%rsp)
	movq	40(%rsp), %r13
	call	p521_fe_unpack_words
	movq	%r12, %rsi
	movq	%rbx, %rdi
	call	p521_fe_unpack_words
	movl	32(%rsp), %edx
	movq	(%rsp), %rax
	xorl	%ecx, %ecx
	movl	$0, 1152(%rsp)
.L68:
	movdqu	(%rbx,%rcx), %xmm2
	movdqa	.LC2(%rip), %xmm0
	psubq	%xmm2, %xmm0
	movaps	%xmm0, (%rax,%rcx)
	addq	$16, %rcx
	cmpq	$64, %rcx
	jne	.L68
	movabsq	$576460752303423484, %rcx
	subq	1144(%rsp), %rcx
	movl	%edx, 140(%rsp)
	movq	%rax, %rsi
	movslq	140(%rsp), %r9
	movq	%rcx, 288(%rsp)
	movq	%rbx, %rdx
	leaq	-1(%r9), %r10
	negq	%r9
	.p2align 4,,10
	.p2align 3
.L69:
	movq	(%rdx), %rcx
	movq	(%rsi), %rdi
	addq	$8, %rdx
	addq	$8, %rsi
	andq	%r10, %rcx
	andq	%r9, %rdi
	orq	%rdi, %rcx
	movq	%rcx, -8(%rdx)
	cmpq	%r14, %rdx
	jne	.L69
	testl	%r8d, %r8d
	jne	.L105
	movq	16(%rsp), %rdx
	movq	%r13, %rsi
	movq	%r13, %rdi
	movq	%rax, (%rsp)
	call	p521_gej_impl_add_ge
	movq	(%rsp), %rax
.L71:
	addq	$4608, 8(%rsp)
	movq	8(%rsp), %rdi
	xorl	%r8d, %r8d
	cmpq	$50688, %rdi
	jne	.L63
	subl	$1, 60(%rsp)
	movl	60(%rsp), %eax
	cmpl	$-1, %eax
	je	.L73
	leaq	144(%r13), %rax
	leaq	464(%rsp), %rbx
	movq	%rax, %rsi
	movq	%rax, 24(%rsp)
	leaq	384(%rsp), %rax
	movq	%rax, %rdi
	movq	%rax, (%rsp)
	call	p521_fe_sqr_inner
	leaq	72(%r13), %rsi
	movq	%rbx, %rdi
	movq	%rbx, 48(%rsp)
	movq	%rsi, 40(%rsp)
	call	p521_fe_sqr_inner
	leaq	544(%rsp), %rax
	movq	%rbx, %rdx
	movq	%r13, %rsi
	movq	%rax, %rdi
	movq	%rax, 32(%rsp)
	leaq	704(%rsp), %rbx
	call	p521_fe_mul_inner
	movq	(%rsp), %rax
	xorl	%edx, %edx
.L74:
	movdqu	0(%r13,%rdx), %xmm0
	paddq	.LC2(%rip), %xmm0
	psubq	(%rax,%rdx), %xmm0
	movaps	%xmm0, (%rbx,%rdx)
	addq	$16, %rdx
	cmpq	$64, %rdx
	jne	.L74
	movq	64(%r13), %rcx
	movdqu	0(%r13), %xmm7
	movq	%rax, %rsi
	leaq	856(%rsp), %rdi
	movdqu	16(%r13), %xmm3
	movdqu	32(%r13), %xmm4
	movabsq	$576460752303423484, %rdx
	movq	%rdi, 8(%rsp)
	movdqu	48(%r13), %xmm5
	subq	448(%rsp), %rdx
	leaq	784(%rsp), %rbp
	movq	%rcx, 848(%rsp)
	addq	%rcx, %rdx
	movaps	%xmm7, 784(%rsp)
	movq	%rbp, %rcx
	movq	%rdx, 768(%rsp)
	movq	%rbp, %rdx
	movaps	%xmm3, 800(%rsp)
	movaps	%xmm4, 816(%rsp)
	movaps	%xmm5, 832(%rsp)
.L75:
	movq	(%rsi), %rdi
	addq	$8, %rsi
	addq	%rdi, (%rdx)
	addq	$8, %rdx
	cmpq	%rdx, 8(%rsp)
	jne	.L75
	movq	%rax, 96(%rsp)
	leaq	624(%rsp), %rax
	movq	%rbp, %rdx
	movq	%rbx, %rsi
	movq	%rax, %rdi
	movq	%rcx, 104(%rsp)
	movq	%rax, (%rsp)
	call	p521_fe_mul_inner
	movq	(%rsp), %rdx
	movq	104(%rsp), %rcx
	leaq	696(%rsp), %rdi
	movq	96(%rsp), %rax
.L76:
	movq	(%rdx), %rsi
	addq	$8, %rdx
	leaq	(%rsi,%rsi,2), %rsi
	movq	%rsi, -8(%rdx)
	cmpq	%rdi, %rdx
	jne	.L76
	movq	(%rsp), %rdi
	movq	%rax, 96(%rsp)
	leaq	776(%rsp), %r8
	call	p521_fe_impl_half
	movdqu	72(%r13), %xmm6
	movq	24(%rsp), %rsi
	movq	136(%r13), %rdx
	movdqu	88(%r13), %xmm7
	movdqu	104(%r13), %xmm1
	movdqu	120(%r13), %xmm3
	movaps	%xmm6, 704(%rsp)
	movq	96(%rsp), %rax
	movq	%rdx, 768(%rsp)
	movq	%rbx, %rdx
	movaps	%xmm7, 720(%rsp)
	movaps	%xmm1, 736(%rsp)
	movaps	%xmm3, 752(%rsp)
.L77:
	movq	(%rsi), %rdi
	addq	%rdi, (%rdx)
	addq	$8, %rdx
	addq	$8, %rsi
	cmpq	%r8, %rdx
	jne	.L77
	movq	24(%rsp), %rdi
	movq	%rbx, %rsi
	movq	%rcx, 104(%rsp)
	movq	%rax, 96(%rsp)
	call	p521_fe_sqr_inner
	movq	104(%rsp), %rcx
	movq	8(%rsp), %rsi
	movq	528(%rsp), %rdx
	movq	96(%rsp), %rax
	movdqa	464(%rsp), %xmm4
	movdqa	480(%rsp), %xmm5
	movdqa	496(%rsp), %xmm6
	movq	%rdx, 848(%rsp)
	movdqa	512(%rsp), %xmm7
	movaps	%xmm4, 784(%rsp)
	movaps	%xmm5, 800(%rsp)
	movaps	%xmm6, 816(%rsp)
	movaps	%xmm7, 832(%rsp)
.L78:
	movq	(%rax), %rdx
	addq	%rdx, (%rcx)
	addq	$8, %rcx
	addq	$8, %rax
	cmpq	%rsi, %rcx
	jne	.L78
	xorl	%eax, %eax
.L79:
	movdqu	144(%r13,%rax), %xmm0
	paddq	.LC7(%rip), %xmm0
	psubq	0(%rbp,%rax), %xmm0
	movups	%xmm0, 144(%r13,%rax)
	addq	$16, %rax
	cmpq	$64, %rax
	jne	.L79
	movabsq	$864691128455135226, %rax
	movq	24(%rsp), %rdi
	subq	848(%rsp), %rax
	addq	%rax, 208(%r13)
	call	p521_fe_impl_half
	movq	208(%r13), %rax
	movabsq	$144115188075855871, %rdx
	andq	%rax, %rdx
	shrq	$57, %rax
	addq	144(%r13), %rax
	movq	%rax, %rdi
	movq	%rdx, 8(%rsp)
	movq	%rax, %rdx
	shrq	$58, %rdi
	addq	152(%r13), %rdi
	movq	%rdi, %rsi
	shrq	$58, %rsi
	addq	160(%r13), %rsi
	movq	%rsi, %rax
	shrq	$58, %rax
	addq	168(%r13), %rax
	movq	%rax, %r8
	shrq	$58, %rax
	addq	176(%r13), %rax
	movq	%rax, %r9
	shrq	$58, %rax
	addq	184(%r13), %rax
	movq	%rax, %r10
	shrq	$58, %rax
	addq	192(%r13), %rax
	movq	%rax, %rcx
	movq	%rax, %r11
	movabsq	$288230376151711743, %rax
	shrq	$58, %rcx
	andq	%rax, %rdx
	andq	%rax, %rdi
	andq	%rax, %rsi
	addq	200(%r13), %rcx
	andq	%rax, %r8
	andq	%rax, %r9
	andq	%rax, %r10
	andq	%rax, %r11
	andq	%rcx, %rax
	movq	%rdx, 144(%r13)
	movq	8(%rsp), %rdx
	movq	%rax, 200(%r13)
	movq	%rcx, %rax
	shrq	$58, %rax
	movq	%rdi, 152(%r13)
	movq	%r13, %rdi
	addq	%rdx, %rax
	movq	%rsi, 160(%r13)
	movq	(%rsp), %rsi
	movq	%rax, 208(%r13)
	movq	%r8, 168(%r13)
	movq	%r9, 176(%r13)
	movq	%r10, 184(%r13)
	movq	%r11, 192(%r13)
	call	p521_fe_sqr_inner
	movq	32(%rsp), %rdx
	xorl	%eax, %eax
.L80:
	movdqa	(%rdx,%rax), %xmm1
	movdqu	0(%r13,%rax), %xmm0
	paddq	.LC7(%rip), %xmm0
	psllq	$1, %xmm1
	psubq	%xmm1, %xmm0
	movups	%xmm0, 0(%r13,%rax)
	addq	$16, %rax
	cmpq	$64, %rax
	jne	.L80
	movq	608(%rsp), %rax
	movabsq	$864691128455135226, %rdx
	addq	64(%r13), %rdx
	movq	%rdx, %rcx
	leaq	(%rax,%rax), %rsi
	subq	%rsi, %rcx
	movq	%rcx, 64(%r13)
	xorl	%ecx, %ecx
.L81:
	movq	32(%rsp), %rdi
	movdqu	0(%r13,%rcx), %xmm1
	movdqa	.LC8(%rip), %xmm0
	paddq	(%rdi,%rcx), %xmm0
	psubq	%xmm1, %xmm0
	movaps	%xmm0, (%rbx,%rcx)
	addq	$16, %rcx
	cmpq	$64, %rcx
	jne	.L81
	movabsq	$1441151880758558710, %rcx
	movq	40(%rsp), %rdi
	addq	%rcx, %rax
	addq	%rsi, %rax
	movq	(%rsp), %rsi
	subq	%rdx, %rax
	movq	%rbx, %rdx
	movq	%rax, 768(%rsp)
	call	p521_fe_mul_inner
	movq	48(%rsp), %rsi
	movq	%rbp, %rdi
	call	p521_fe_sqr_inner
	xorl	%eax, %eax
.L82:
	movdqu	72(%r13,%rax), %xmm0
	paddq	.LC2(%rip), %xmm0
	psubq	0(%rbp,%rax), %xmm0
	movups	%xmm0, 72(%r13,%rax)
	addq	$16, %rax
	cmpq	$64, %rax
	jne	.L82
	movabsq	$576460752303423484, %rax
	xorl	%ebx, %ebx
	subq	848(%rsp), %rax
	addq	%rax, 136(%r13)
	jmp	.L83
.L105:
	movq	1072(%rsp), %rdx
	movq	%rax, 48(%rsp)
	pxor	%xmm0, %xmm0
	leaq	144(%r13), %rcx
	movdqa	1008(%rsp), %xmm3
	movq	64(%rsp), %rax
	movl	$0, 216(%r13)
	movdqa	1024(%rsp), %xmm4
	movq	%rdx, 64(%r13)
	movdqa	1040(%rsp), %xmm5
	movups	%xmm3, 0(%r13)
	movdqa	1056(%rsp), %xmm6
	leaq	224(%rax), %rbp
	movq	1144(%rsp), %rdx
	movups	%xmm4, 16(%r13)
	movq	%rbp, %rax
	movdqu	1080(%rsp), %xmm7
	movdqu	1096(%rsp), %xmm3
	movups	%xmm5, 32(%r13)
	leaq	784(%rsp), %rbp
	movq	%rax, %rsi
	movdqu	1112(%rsp), %xmm4
	movq	%rdx, 136(%r13)
	movq	%rbp, %rdi
	movdqu	1128(%rsp), %xmm5
	movups	%xmm6, 48(%r13)
	movdqa	.LC6(%rip), %xmm6
	movq	$0, 208(%r13)
	movups	%xmm7, 72(%r13)
	movups	%xmm3, 88(%r13)
	movups	%xmm4, 104(%r13)
	movups	%xmm5, 120(%r13)
	movups	%xmm6, 144(%r13)
	movups	%xmm0, 160(%r13)
	movups	%xmm0, 176(%r13)
	movups	%xmm0, 192(%r13)
	movq	%rax, (%rsp)
	movq	%rcx, 40(%rsp)
	call	p521_fe_sqr_inner
	movq	%rbp, %rdx
	movq	%r13, %rsi
	movq	%r13, %rdi
	call	p521_fe_mul_inner
	leaq	72(%r13), %rdi
	movq	%rbp, %rdx
	movq	%rdi, %rsi
	movq	%rdi, 32(%rsp)
	call	p521_fe_mul_inner
	movq	(%rsp), %rbp
	movq	32(%rsp), %rdi
	movq	%rbp, %rdx
	movq	%rdi, %rsi
	call	p521_fe_mul_inner
	movq	40(%rsp), %rcx
	movq	%rbp, %rdx
	movq	%rcx, %rsi
	movq	%rcx, %rdi
	call	p521_fe_mul_inner
	movq	48(%rsp), %rax
	jmp	.L71
.L73:
	movq	64(%rsp), %rdx
	movq	%r13, %rsi
	movq	%r13, %rdi
	movq	88(%rsp), %rbx
	addq	$72, %rdx
	call	p521_gej_impl_add_ge
	pxor	%xmm0, %xmm0
	movl	$0, 208(%rsp)
	movaps	%xmm0, 144(%rsp)
	movaps	%xmm0, 160(%rsp)
	movaps	%xmm0, 176(%rsp)
	movaps	%xmm0, 192(%rsp)
	xorl	%eax, %eax
	movq	%r15, %rdi
	movl	$18, %ecx
	rep stosq
	movq	16(%rsp), %rdi
	movl	$19, %ecx
	rep stosq
	movq	16(%rsp), %rdi
	movq	72(%rsp), %rax
	movaps	%xmm0, 224(%rsp)
	movq	$0, 288(%rsp)
	movaps	%xmm0, 240(%rsp)
	movaps	%xmm0, 256(%rsp)
	movaps	%xmm0, 272(%rsp)
	movq	1160(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L106
	addq	$1176, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
.L106:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE269:
	.size	p521_ecmult_gen, .-p521_ecmult_gen
	.p2align 4
	.globl	w1625_eg
	.type	w1625_eg, @function
w1625_eg:
.LFB271:
	.cfi_startproc
	endbr64
	jmp	p521_ecmult_gen
	.cfi_endproc
.LFE271:
	.size	w1625_eg, .-w1625_eg
	.section	.rodata
	.align 32
	.type	p521_sc_n, @object
	.size	p521_sc_n, 72
p521_sc_n:
	.quad	-4940528924288850935
	.quad	4302566813442262958
	.quad	9208736750959699408
	.quad	5874531763869423211
	.quad	-6
	.quad	-1
	.quad	-1
	.quad	-1
	.quad	511
	.align 32
	.type	p521_fe_one, @object
	.size	p521_fe_one, 72
p521_fe_one:
	.quad	1
	.zero	64
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.quad	288230376151711743
	.quad	144115188075855871
	.align 16
.LC1:
	.quad	144115188075855872
	.quad	144115188075855872
	.align 16
.LC2:
	.quad	1152921504606846972
	.quad	1152921504606846972
	.align 16
.LC3:
	.quad	2305843009213693944
	.quad	2305843009213693944
	.align 16
.LC4:
	.quad	3458764513820540916
	.quad	3458764513820540916
	.align 16
.LC5:
	.quad	4035225266123964402
	.quad	4035225266123964402
	.align 16
.LC6:
	.quad	1
	.quad	0
	.align 16
.LC7:
	.quad	1729382256910270458
	.quad	1729382256910270458
	.align 16
.LC8:
	.quad	2882303761517117430
	.quad	2882303761517117430
	.hidden	p521_ecmult_gen_prec_table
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
