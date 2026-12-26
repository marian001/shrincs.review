// x86_64_gcc_13.3_O2
// compiler: gcc-13 (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0
// cmd: gcc-13 -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/include -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/src -I/home/marian/.hermes/cache/scratch/w1373/repo/src -S -o - /home/marian/.hermes/cache/scratch/w1435/probe_full.c -O2
// source: rbitcoin-org/libsecp521r1 @ 5576d1da62415864b2046e0e208ad63f89d95258, unmodified p521/src/scalar_impl.h + field_impl.h
// rc=0
	.file	"probe_full.c"
	.text
	.p2align 4
	.type	p521_sc_csub_n, @function
p521_sc_csub_n:
.LFB146:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %r9
	movq	%rsi, %r8
	xorl	%ebx, %ebx
	leaq	p521_sc_n(%rip), %r10
	movl	%edx, -4(%rsp)
	movslq	-4(%rsp), %rcx
	xorl	%edx, %edx
	movq	%rcx, %r11
	subq	$1, %rcx
	negq	%r11
	.p2align 4,,10
	.p2align 3
.L2:
	movq	(%r8,%rdx), %rax
	xorl	%edi, %edi
	movq	%rax, %rsi
	subq	%rbx, %rsi
	sbbq	$0, %rdi
	subq	(%r10,%rdx), %rsi
	sbbq	$0, %rdi
	andq	%rcx, %rax
	andq	%r11, %rsi
	orq	%rsi, %rax
	movq	%rdi, %rbx
	movq	%rax, (%r9,%rdx)
	addq	$8, %rdx
	shrq	$63, %rbx
	cmpq	$72, %rdx
	jne	.L2
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE146:
	.size	p521_sc_csub_n, .-p521_sc_csub_n
	.p2align 4
	.type	p521_scalar_negate, @function
p521_scalar_negate:
.LFB169:
	.cfi_startproc
	movq	%rdi, %r9
	movq	%rsi, %rdx
	movq	%rsi, %rdi
	xorl	%eax, %eax
	leaq	72(%rsi), %rcx
.L7:
	orq	(%rdx), %rax
	addq	$24, %rdx
	orq	-16(%rdx), %rax
	orq	-8(%rdx), %rax
	cmpq	%rdx, %rcx
	jne	.L7
	movq	%rax, %rdx
	leaq	p521_sc_n(%rip), %r10
	shrq	$32, %rdx
	orl	%eax, %edx
	setne	%al
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	movzbl	%al, %eax
	movl	%eax, -12(%rsp)
	movslq	-12(%rsp), %r8
	negq	%r8
	.p2align 4,,10
	.p2align 3
.L8:
	movq	(%r10,%rcx), %rax
	xorl	%edx, %edx
	subq	(%rdi,%rcx), %rax
	sbbq	$0, %rdx
	subq	%rsi, %rax
	sbbq	$0, %rdx
	andq	%r8, %rax
	movq	%rax, (%r9,%rcx)
	movq	%rdx, %rsi
	addq	$8, %rcx
	shrq	$63, %rsi
	cmpq	$72, %rcx
	jne	.L8
	ret
	.cfi_endproc
.LFE169:
	.size	p521_scalar_negate, .-p521_scalar_negate
	.p2align 4
	.type	p521_scalar_set_b66, @function
p521_scalar_set_b66:
.LFB153:
	.cfi_startproc
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	movq	%rdx, %r8
	leaq	58(%rsi), %rdx
	movq	%rdi, %r14
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	movq	%rsi, %rdi
	movq	%rdx, %rsi
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	subq	$160, %rsp
	.cfi_def_cfa_offset 208
	movq	%fs:40, %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rbp
	leaq	64(%rsp), %r9
	movq	%rbp, %rax
	.p2align 4,,10
	.p2align 3
.L14:
	movq	(%rsi), %rcx
	addq	$8, %rax
	subq	$8, %rsi
	bswap	%rcx
	movq	%rcx, -8(%rax)
	cmpq	%r9, %rax
	jne	.L14
	movzwl	(%rdi), %esi
	xorl	%eax, %eax
	xorl	%r9d, %r9d
	leaq	p521_sc_n(%rip), %r11
	rolw	$8, %si
	movzwl	%si, %esi
	movq	%rsi, 64(%rsp)
	movq	%rsi, %r12
	shrq	$9, %r12
	.p2align 4,,10
	.p2align 3
.L15:
	movq	0(%rbp,%rax), %rcx
	xorl	%ebx, %ebx
	subq	%r9, %rcx
	sbbq	$0, %rbx
	cmpq	(%r11,%rax), %rcx
	sbbq	$0, %rbx
	addq	$8, %rax
	movq	%rbx, %r9
	shrq	$63, %r9
	cmpq	$72, %rax
	jne	.L15
	testq	%r8, %r8
	je	.L16
	xorl	%eax, %eax
	testq	%r12, %r12
	setne	%al
	xorl	$1, %r9d
	orl	%r9d, %eax
	movl	%eax, (%r8)
	movzwl	(%rdi), %esi
	rolw	$8, %si
	movzwl	%si, %esi
	movq	%rsi, %r12
	shrq	$9, %r12
.L16:
	leaq	80(%rsp), %rbx
	leaq	144(%rsp), %rdi
	movq	%rbx, %r10
	movq	%rbx, %rax
	.p2align 4,,10
	.p2align 3
.L17:
	movq	(%rdx), %rcx
	addq	$8, %rax
	subq	$8, %rdx
	bswap	%rcx
	movq	%rcx, -8(%rax)
	cmpq	%rdi, %rax
	jne	.L17
	andl	$511, %esi
	leaq	p521_sc_nc(%rip), %r9
	movq	%rbx, %r8
	xorl	%ecx, %ecx
	movq	%rsi, 144(%rsp)
	leaq	40(%r9), %r13
	.p2align 4,,10
	.p2align 3
.L18:
	movq	%r12, %rax
	mulq	(%r9)
	xorl	%edi, %edi
	movq	%rax, %rsi
	addq	(%r8), %rsi
	adcq	$0, %rdi
	addq	%rcx, %rsi
	movq	%rdx, %rcx
	adcq	$0, %rdi
	addq	$8, %r9
	movq	%rsi, (%r8)
	addq	$8, %r8
	addq	%rdi, %rcx
	cmpq	%r13, %r9
	jne	.L18
	leaq	32(%rbx), %r8
.L19:
	movq	40(%r10), %rax
	movq	%rcx, %rsi
	xorl	%edi, %edi
	leaq	(%rax,%rcx), %rdx
	addq	%rax, %rsi
	adcq	$0, %rdi
	movq	%rdx, 40(%r10)
	addq	$8, %r10
	movq	%rdi, %rcx
	cmpq	%r10, %r8
	jne	.L19
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	.p2align 4,,10
	.p2align 3
.L20:
	movq	(%rbx,%rcx), %rax
	xorl	%edx, %edx
	subq	%rsi, %rax
	sbbq	$0, %rdx
	cmpq	(%r11,%rcx), %rax
	sbbq	$0, %rdx
	addq	$8, %rcx
	movq	%rdx, %rsi
	shrq	$63, %rsi
	cmpq	$72, %rcx
	jne	.L20
	movl	%esi, %edx
	pxor	%xmm0, %xmm0
	movq	%rbx, %rsi
	movq	%r14, %rdi
	xorl	$1, %edx
	call	p521_sc_csub_n
	movaps	%xmm0, 80(%rsp)
	movq	$0, 144(%rsp)
	movaps	%xmm0, 96(%rsp)
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm0, 128(%rsp)
	movq	$0, 64(%rsp)
	movaps	%xmm0, (%rsp)
	movaps	%xmm0, 16(%rsp)
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 48(%rsp)
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L32
	addq	$160, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 48
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	ret
.L32:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE153:
	.size	p521_scalar_set_b66, .-p521_scalar_set_b66
	.p2align 4
	.globl	w1435_subb
	.type	w1435_subb, @function
w1435_subb:
.LFB185:
	.cfi_startproc
	endbr64
	movq	%rdx, %rax
	xorl	%edx, %edx
	subq	%rcx, %rax
	sbbq	$0, %rdx
	subq	%r8, %rax
	sbbq	$0, %rdx
	movq	%rax, (%rdi)
	movq	%rdx, %rax
	shrq	$63, %rax
	movq	%rax, (%rsi)
	ret
	.cfi_endproc
.LFE185:
	.size	w1435_subb, .-w1435_subb
	.p2align 4
	.globl	w1435_addc
	.type	w1435_addc, @function
w1435_addc:
.LFB186:
	.cfi_startproc
	endbr64
	xorl	%r9d, %r9d
	addq	%rcx, %r8
	adcq	$0, %r9
	addq	%rdx, %r8
	adcq	$0, %r9
	movq	%r8, (%rdi)
	movq	%r9, (%rsi)
	ret
	.cfi_endproc
.LFE186:
	.size	w1435_addc, .-w1435_addc
	.p2align 4
	.globl	w1435_add3
	.type	w1435_add3, @function
w1435_add3:
.LFB187:
	.cfi_startproc
	endbr64
	xorl	%r9d, %r9d
	addq	%rcx, %r8
	adcq	$0, %r9
	addq	%rdx, %r8
	adcq	$0, %r9
	movq	%r8, (%rdi)
	movq	%r9, (%rsi)
	ret
	.cfi_endproc
.LFE187:
	.size	w1435_add3, .-w1435_add3
	.p2align 4
	.globl	w1435_is_zero
	.type	w1435_is_zero, @function
w1435_is_zero:
.LFB188:
	.cfi_startproc
	endbr64
	leaq	72(%rdi), %rdx
	xorl	%eax, %eax
.L37:
	orq	(%rdi), %rax
	addq	$24, %rdi
	orq	-16(%rdi), %rax
	orq	-8(%rdi), %rax
	cmpq	%rdi, %rdx
	jne	.L37
	movq	%rax, %rdx
	shrq	$32, %rdx
	orl	%eax, %edx
	sete	%al
	movzbl	%al, %eax
	ret
	.cfi_endproc
.LFE188:
	.size	w1435_is_zero, .-w1435_is_zero
	.p2align 4
	.globl	w1435_is_one
	.type	w1435_is_one, @function
w1435_is_one:
.LFB189:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rdx
	leaq	8(%rdi), %rax
	addq	$72, %rdi
	xorq	$1, %rdx
.L42:
	orq	(%rax), %rdx
	addq	$16, %rax
	orq	-8(%rax), %rdx
	cmpq	%rdi, %rax
	jne	.L42
	xorl	%eax, %eax
	testq	%rdx, %rdx
	sete	%al
	ret
	.cfi_endproc
.LFE189:
	.size	w1435_is_one, .-w1435_is_one
	.p2align 4
	.globl	w1435_is_even
	.type	w1435_is_even, @function
w1435_is_even:
.LFB190:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rax
	notq	%rax
	andl	$1, %eax
	ret
	.cfi_endproc
.LFE190:
	.size	w1435_is_even, .-w1435_is_even
	.p2align 4
	.globl	w1435_is_high
	.type	w1435_is_high, @function
w1435_is_high:
.LFB191:
	.cfi_startproc
	endbr64
	movq	%rdi, %rcx
	xorl	%edx, %edx
	leaq	p521_sc_half_n(%rip), %r8
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L47:
	movq	(%r8,%rdx), %rsi
	xorl	%edi, %edi
	subq	(%rcx,%rdx), %rsi
	sbbq	$0, %rdi
	cmpq	%rax, %rsi
	sbbq	$0, %rdi
	addq	$8, %rdx
	movq	%rdi, %rax
	shrq	$63, %rax
	cmpq	$72, %rdx
	jne	.L47
	ret
	.cfi_endproc
.LFE191:
	.size	w1435_is_high, .-w1435_is_high
	.p2align 4
	.globl	w1435_eq
	.type	w1435_eq, @function
w1435_eq:
.LFB192:
	.cfi_startproc
	endbr64
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	.p2align 4,,10
	.p2align 3
.L50:
	movq	(%rdi,%rax), %rdx
	xorq	(%rsi,%rax), %rdx
	addq	$8, %rax
	orq	%rdx, %rcx
	cmpq	$72, %rax
	jne	.L50
	xorl	%eax, %eax
	testq	%rcx, %rcx
	sete	%al
	ret
	.cfi_endproc
.LFE192:
	.size	w1435_eq, .-w1435_eq
	.p2align 4
	.globl	w1435_cond_negate
	.type	w1435_cond_negate, @function
w1435_cond_negate:
.LFB193:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rdi, %r11
	movl	%esi, %ebp
	movq	%rdi, %rsi
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$104, %rsp
	.cfi_def_cfa_offset 128
	movq	%fs:40, %rax
	movq	%rax, 88(%rsp)
	xorl	%eax, %eax
	leaq	16(%rsp), %rbx
	movq	%rbx, %rdi
	call	p521_scalar_negate
	movl	%ebp, 12(%rsp)
	movslq	12(%rsp), %rdi
	xorl	%eax, %eax
	leaq	-1(%rdi), %r8
	negq	%rdi
	.p2align 4,,10
	.p2align 3
.L53:
	movq	(%r11,%rax), %rdx
	movq	(%rbx,%rax), %rcx
	andq	%r8, %rdx
	andq	%rdi, %rcx
	orq	%rcx, %rdx
	movq	%rdx, (%r11,%rax)
	addq	$8, %rax
	cmpq	$72, %rax
	jne	.L53
	movq	$0, 80(%rsp)
	pxor	%xmm0, %xmm0
	movaps	%xmm0, 16(%rsp)
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 48(%rsp)
	movaps	%xmm0, 64(%rsp)
	negl	%ebp
	sbbl	%eax, %eax
	orl	$1, %eax
	movq	88(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L59
	addq	$104, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L59:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE193:
	.size	w1435_cond_negate, .-w1435_cond_negate
	.p2align 4
	.globl	w1435_negate
	.type	w1435_negate, @function
w1435_negate:
.LFB194:
	.cfi_startproc
	endbr64
	jmp	p521_scalar_negate
	.cfi_endproc
.LFE194:
	.size	w1435_negate, .-w1435_negate
	.p2align 4
	.globl	w1435_cmov
	.type	w1435_cmov, @function
w1435_cmov:
.LFB195:
	.cfi_startproc
	endbr64
	movl	%edx, -4(%rsp)
	movslq	-4(%rsp), %r8
	xorl	%eax, %eax
	leaq	-1(%r8), %r9
	negq	%r8
	.p2align 4,,10
	.p2align 3
.L62:
	movq	(%rdi,%rax), %rdx
	movq	(%rsi,%rax), %rcx
	andq	%r9, %rdx
	andq	%r8, %rcx
	orq	%rcx, %rdx
	movq	%rdx, (%rdi,%rax)
	addq	$8, %rax
	cmpq	$72, %rax
	jne	.L62
	ret
	.cfi_endproc
.LFE195:
	.size	w1435_cmov, .-w1435_cmov
	.p2align 4
	.globl	w1435_set_b66
	.type	w1435_set_b66, @function
w1435_set_b66:
.LFB196:
	.cfi_startproc
	endbr64
	jmp	p521_scalar_set_b66
	.cfi_endproc
.LFE196:
	.size	w1435_set_b66, .-w1435_set_b66
	.p2align 4
	.globl	w1435_set_b66_sk
	.type	w1435_set_b66_sk, @function
w1435_set_b66_sk:
.LFB197:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	subq	$16, %rsp
	.cfi_def_cfa_offset 32
	movq	%fs:40, %rax
	movq	%rax, 8(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rdx
	movl	$0, (%rsp)
	call	p521_scalar_set_b66
	movl	(%rsp), %eax
	movq	%rbx, %rdx
	leaq	72(%rbx), %rcx
	testl	%eax, %eax
	sete	%sil
	xorl	%eax, %eax
.L66:
	orq	(%rdx), %rax
	addq	$24, %rdx
	orq	-16(%rdx), %rax
	orq	-8(%rdx), %rax
	cmpq	%rdx, %rcx
	jne	.L66
	movq	%rax, %rdx
	leaq	p521_scalar_zero(%rip), %rdi
	shrq	$32, %rdx
	orl	%eax, %edx
	setne	%al
	andl	%esi, %eax
	movzbl	%al, %r9d
	xorl	$1, %eax
	movzbl	%al, %eax
	movl	%eax, 4(%rsp)
	movslq	4(%rsp), %rsi
	xorl	%eax, %eax
	leaq	-1(%rsi), %r8
	negq	%rsi
	.p2align 4,,10
	.p2align 3
.L67:
	movq	(%rbx,%rax), %rdx
	movq	(%rdi,%rax), %rcx
	andq	%r8, %rdx
	andq	%rsi, %rcx
	orq	%rcx, %rdx
	movq	%rdx, (%rbx,%rax)
	addq	$8, %rax
	cmpq	$72, %rax
	jne	.L67
	movq	8(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L74
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	movl	%r9d, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L74:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE197:
	.size	w1435_set_b66_sk, .-w1435_set_b66_sk
	.p2align 4
	.globl	w1435_sc_add
	.type	w1435_sc_add, @function
w1435_sc_add:
.LFB198:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdx, %r9
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
	subq	$80, %rsp
	.cfi_def_cfa_offset 96
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rbx
	.p2align 4,,10
	.p2align 3
.L76:
	movq	(%r9,%rcx), %rax
	xorl	%edx, %edx
	addq	(%rsi,%rcx), %rax
	adcq	$0, %rdx
	addq	%r8, %rax
	adcq	$0, %rdx
	movq	%rax, (%rbx,%rcx)
	addq	$8, %rcx
	movq	%rdx, %r8
	cmpq	$72, %rcx
	jne	.L76
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	leaq	p521_sc_n(%rip), %r8
	.p2align 4,,10
	.p2align 3
.L77:
	movq	(%rbx,%rcx), %rax
	xorl	%edx, %edx
	subq	%rsi, %rax
	sbbq	$0, %rdx
	cmpq	(%r8,%rcx), %rax
	sbbq	$0, %rdx
	addq	$8, %rcx
	movq	%rdx, %rsi
	shrq	$63, %rsi
	cmpq	$72, %rcx
	jne	.L77
	movl	%esi, %edx
	pxor	%xmm0, %xmm0
	movq	%rbx, %rsi
	xorl	$1, %edx
	call	p521_sc_csub_n
	movaps	%xmm0, (%rsp)
	movq	$0, 64(%rsp)
	movaps	%xmm0, 16(%rsp)
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 48(%rsp)
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L82
	addq	$80, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L82:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE198:
	.size	w1435_sc_add, .-w1435_sc_add
	.p2align 4
	.globl	w1435_fe_equal
	.type	w1435_fe_equal, @function
w1435_fe_equal:
.LFB199:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	xorl	%edx, %edx
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$80, %rsp
	.cfi_def_cfa_offset 112
	movdqa	.LC0(%rip), %xmm1
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rax
.L84:
	movdqu	(%rdi,%rdx), %xmm2
	movdqa	%xmm1, %xmm0
	psubq	%xmm2, %xmm0
	movaps	%xmm0, (%rax,%rdx)
	addq	$16, %rdx
	cmpq	$64, %rdx
	jne	.L84
	movabsq	$576460752303423484, %rdx
	subq	64(%rdi), %rdx
	leaq	72(%rsp), %rcx
	movq	%rdx, 64(%rsp)
	.p2align 4,,10
	.p2align 3
.L85:
	movq	(%rsi), %rdx
	addq	%rdx, (%rax)
	addq	$8, %rax
	addq	$8, %rsi
	cmpq	%rcx, %rax
	jne	.L85
	movabsq	$144115188075855871, %rsi
	movq	64(%rsp), %rax
	movabsq	$288230376151711743, %r8
	movq	%rax, %rdx
	shrq	$57, %rax
	addq	(%rsp), %rax
	movq	%rax, %rbp
	andq	%rsi, %rdx
	shrq	$58, %rbp
	addq	8(%rsp), %rbp
	movq	%rbp, %rbx
	shrq	$58, %rbx
	addq	16(%rsp), %rbx
	movq	%rbx, %r11
	shrq	$58, %r11
	addq	24(%rsp), %r11
	movq	%r11, %r10
	shrq	$58, %r10
	addq	32(%rsp), %r10
	movq	%r10, %r9
	shrq	$58, %r9
	addq	40(%rsp), %r9
	movq	%r9, %rdi
	shrq	$58, %rdi
	addq	48(%rsp), %rdi
	movq	%rdi, %r12
	shrq	$58, %r12
	addq	56(%rsp), %r12
	movq	%r12, %rcx
	shrq	$58, %rcx
	addq	%rdx, %rcx
	movq	%rax, %rdx
	andq	%r12, %rax
	orq	%rbp, %rdx
	andq	%rbp, %rax
	orq	%rbx, %rdx
	andq	%rbx, %rax
	orq	%r11, %rdx
	andq	%r11, %rax
	orq	%r10, %rdx
	andq	%r10, %rax
	orq	%r9, %rdx
	orq	%rdi, %rdx
	orq	%r12, %rdx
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
	movq	72(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L90
	addq	$80, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L90:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE199:
	.size	w1435_fe_equal, .-w1435_fe_equal
	.p2align 4
	.globl	w1435_fe_cmov
	.type	w1435_fe_cmov, @function
w1435_fe_cmov:
.LFB200:
	.cfi_startproc
	endbr64
	movl	%edx, -4(%rsp)
	movslq	-4(%rsp), %r8
	xorl	%eax, %eax
	leaq	-1(%r8), %r9
	negq	%r8
	.p2align 4,,10
	.p2align 3
.L92:
	movq	(%rdi,%rax), %rdx
	movq	(%rsi,%rax), %rcx
	andq	%r9, %rdx
	andq	%r8, %rcx
	orq	%rcx, %rdx
	movq	%rdx, (%rdi,%rax)
	addq	$8, %rax
	cmpq	$72, %rax
	jne	.L92
	ret
	.cfi_endproc
.LFE200:
	.size	w1435_fe_cmov, .-w1435_fe_cmov
	.section	.rodata
	.align 32
	.type	p521_sc_half_n, @object
	.size	p521_sc_half_n, 72
p521_sc_half_n:
	.quad	6753107574710350340
	.quad	2151283406721131479
	.quad	-4619003661374926104
	.quad	2937265881934711605
	.quad	-3
	.quad	-1
	.quad	-1
	.quad	-1
	.quad	255
	.align 32
	.type	p521_sc_nc, @object
	.size	p521_sc_nc, 40
p521_sc_nc:
	.quad	4940528924288850935
	.quad	-4302566813442262959
	.quad	-9208736750959699409
	.quad	-5874531763869423212
	.quad	5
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
	.type	p521_scalar_zero, @object
	.size	p521_scalar_zero, 72
p521_scalar_zero:
	.zero	72
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.quad	1152921504606846972
	.quad	1152921504606846972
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
