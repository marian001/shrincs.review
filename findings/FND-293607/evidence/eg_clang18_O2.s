	.text
	.file	"probe_eg.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function w1625_eg
.LCPI0_0:
	.quad	1152921504606846972             # 0xffffffffffffffc
	.quad	1152921504606846972             # 0xffffffffffffffc
.LCPI0_1:
	.quad	1729382256910270458             # 0x17fffffffffffffa
	.quad	1729382256910270458             # 0x17fffffffffffffa
.LCPI0_2:
	.quad	2882303761517117430             # 0x27fffffffffffff6
	.quad	2882303761517117430             # 0x27fffffffffffff6
	.text
	.globl	w1625_eg
	.p2align	4, 0x90
	.type	w1625_eg,@function
w1625_eg:                               # @w1625_eg
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$1320, %rsp                     # imm = 0x528
	.cfi_def_cfa_offset 1376
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rdi, %r9
	pxor	%xmm0, %xmm0
	movdqa	%xmm0, 448(%rsp)
	movdqa	%xmm0, 464(%rsp)
	movdqa	%xmm0, 480(%rsp)
	movdqa	%xmm0, 496(%rsp)
	movdqa	%xmm0, 512(%rsp)
	movdqa	%xmm0, 528(%rsp)
	movdqa	%xmm0, 544(%rsp)
	movdqa	%xmm0, 560(%rsp)
	movdqa	%xmm0, 576(%rsp)
	movq	(%rdx), %r12
	addq	(%rdi), %r12
	movq	8(%rdi), %r13
	adcq	$0, %r13
	setb	%al
	addq	8(%rdx), %r13
	movzbl	%al, %r14d
	adcq	16(%rdi), %r14
	setb	%al
	addq	16(%rdx), %r14
	movzbl	%al, %ebx
	adcq	24(%rdi), %rbx
	movq	32(%rdx), %r8
	setb	8(%rsp)                         # 1-byte Folded Spill
	xorl	%edi, %edi
	addq	32(%r9), %r8
	setb	%dil
	movq	40(%rdx), %r11
	xorl	%ecx, %ecx
	addq	40(%r9), %r11
	setb	%cl
	movq	48(%rdx), %r15
	xorl	%eax, %eax
	addq	48(%r9), %r15
	setb	%al
	movq	56(%rdx), %rbp
	xorl	%r10d, %r10d
	addq	56(%r9), %rbp
	movq	%r9, 696(%rsp)                  # 8-byte Spill
	setb	%r10b
	movq	%r10, 16(%rsp)                  # 8-byte Spill
	movq	64(%rdx), %r10
	addq	64(%r9), %r10
	addq	24(%rdx), %rbx
	movzbl	8(%rsp), %edx                   # 1-byte Folded Reload
	adcq	%rdx, %r8
	adcq	%r11, %rdi
	adcq	%r15, %rcx
	adcq	%rbp, %rax
	movq	16(%rsp), %rbp                  # 8-byte Reload
	adcq	%r10, %rbp
	xorl	%r10d, %r10d
	movabsq	$-4940528924288850935, %rdx     # imm = 0xBB6FB71E91386409
	cmpq	%rdx, %r12
	movabsq	$4302566813442262958, %rdx      # imm = 0x3BB5C9B8899C47AE
	adcq	$0, %rdx
	cmpq	%rdx, %r13
	movabsq	$9208736750959699408, %rdx      # imm = 0x7FCC0148F709A5D0
	adcq	$0, %rdx
	cmpq	%rdx, %r14
	movabsq	$5874531763869423211, %rdx      # imm = 0x51868783BF2F966B
	adcq	$0, %rdx
	cmpq	%rdx, %rbx
	movl	$0, %edx
	sbbq	%rdx, %rdx
	setb	%dl
	movzbl	%dl, %edx
	orq	$-6, %rdx
	cmpq	%r8, %rdx
	seta	%dl
	movq	%rdi, %r9
	andq	%rcx, %r9
	andq	%rax, %r9
	cmpq	$-1, %r9
	setne	%r9b
	orb	%dl, %r9b
	movzbl	%r9b, %edx
	addq	$511, %rdx                      # imm = 0x1FF
	cmpq	%rdx, %rbp
	movl	$0, %edx
	sbbq	%rdx, %rdx
	setae	%dl
	movzbl	%dl, %edx
	movl	%edx, 720(%rsp)
	movslq	720(%rsp), %r15
	movq	%r15, %rdx
	negq	%rdx
	decq	%r15
	movabsq	$4940528924288850935, %r11      # imm = 0x449048E16EC79BF7
	addq	%r12, %r11
	adcq	$-1, %r10
	sarq	$63, %r10
	andq	%r15, %r12
	andq	%rdx, %r11
	orq	%r12, %r11
	movq	%r10, %r9
	addq	%r13, %r9
	adcq	$0, %r10
	movabsq	$-4302566813442262958, %r12     # imm = 0xC44A36477663B852
	addq	%r9, %r12
	adcq	$-1, %r10
	sarq	$63, %r10
	andq	%r15, %r13
	andq	%rdx, %r12
	orq	%r13, %r12
	movq	%r10, %r9
	addq	%r14, %r9
	adcq	$0, %r10
	movabsq	$-9208736750959699408, %r13     # imm = 0x8033FEB708F65A30
	addq	%r9, %r13
	adcq	$-1, %r10
	sarq	$63, %r10
	andq	%r15, %r14
	andq	%rdx, %r13
	orq	%r14, %r13
	movq	%r15, %r9
	andq	%rbx, %r9
	addq	%r10, %rbx
	adcq	$0, %r10
	movabsq	$-5874531763869423211, %r14     # imm = 0xAE79787C40D06995
	addq	%rbx, %r14
	adcq	$-1, %r10
	sarq	$63, %r10
	andq	%rdx, %r14
	orq	%r9, %r14
	movq	%r15, %r9
	andq	%r8, %r9
	addq	%r10, %r8
	adcq	$0, %r10
	addq	$6, %r8
	adcq	$-1, %r10
	sarq	$63, %r10
	andq	%rdx, %r8
	orq	%r9, %r8
	movq	%r15, %r9
	andq	%rdi, %r9
	addq	%r10, %rdi
	adcq	$0, %r10
	addq	$1, %rdi
	adcq	$-1, %r10
	sarq	$63, %r10
	andq	%rdx, %rdi
	orq	%r9, %rdi
	movq	%r15, %r9
	andq	%rcx, %r9
	addq	%r10, %rcx
	adcq	$0, %r10
	addq	$1, %rcx
	adcq	$-1, %r10
	sarq	$63, %r10
	andq	%rdx, %rcx
	orq	%r9, %rcx
	movq	%r15, %r9
	andq	%rax, %r9
	addq	%r10, %rax
	adcq	$0, %r10
	addq	$1, %rax
	adcq	$-1, %r10
	andq	%rdx, %rax
	orq	%r9, %rax
	sarq	$63, %r10
	movq	%rbp, %rbx
	leal	(%r10,%rbp), %r9d
	addl	$-511, %r9d                     # imm = 0xFE01
	andl	%ebx, %r15d
	andl	%r9d, %edx
	orl	%r15d, %edx
	movdqa	%xmm0, 720(%rsp)
	movdqa	%xmm0, 736(%rsp)
	movdqa	%xmm0, 752(%rsp)
	movdqa	%xmm0, 768(%rsp)
	movq	$0, 784(%rsp)
	leaq	720(%rsp), %r9
	#APP
	#NO_APP
	movl	%r11d, 368(%rsp)
	shrq	$32, %r11
	movl	%r11d, 372(%rsp)
	movl	%r12d, 376(%rsp)
	shrq	$32, %r12
	movl	%r12d, 380(%rsp)
	movl	%r13d, 384(%rsp)
	shrq	$32, %r13
	movl	%r13d, 388(%rsp)
	movl	%r14d, 392(%rsp)
	shrq	$32, %r14
	movl	%r14d, 396(%rsp)
	movl	%r8d, 400(%rsp)
	shrq	$32, %r8
	movl	%r8d, 404(%rsp)
	movl	%edi, 408(%rsp)
	shrq	$32, %rdi
	movl	%edi, 412(%rsp)
	movl	%ecx, 416(%rsp)
	shrq	$32, %rcx
	movl	%ecx, 420(%rsp)
	movl	%eax, 424(%rsp)
	shrq	$32, %rax
	movl	%eax, 428(%rsp)
	movl	%edx, 432(%rsp)
	movdqa	%xmm0, 1168(%rsp)
	movdqa	%xmm0, 1184(%rsp)
	movdqa	%xmm0, 1200(%rsp)
	movdqa	%xmm0, 1216(%rsp)
	movq	$0, 1232(%rsp)
	leaq	1168(%rsp), %rax
	#APP
	#NO_APP
	leaq	72(%rsi), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	leaq	144(%rsi), %rax
	movq	%rax, 168(%rsp)                 # 8-byte Spill
	movq	%rsi, 56(%rsp)                  # 8-byte Spill
	leaq	152(%rsi), %rax
	movq	%rax, 952(%rsp)                 # 8-byte Spill
	movq	696(%rsp), %rax                 # 8-byte Reload
	addq	$224, %rax
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	movl	$7, 68(%rsp)                    # 4-byte Folded Spill
	movl	$1, %edx
	.p2align	4, 0x90
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
                                        #       Child Loop BB0_3 Depth 3
	movq	448(%rsp), %r11
	movq	456(%rsp), %rax
	movq	%rax, 184(%rsp)                 # 8-byte Spill
	movq	464(%rsp), %rax
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	movq	472(%rsp), %rax
	movq	%rax, 200(%rsp)                 # 8-byte Spill
	movq	480(%rsp), %rax
	movq	%rax, 208(%rsp)                 # 8-byte Spill
	movq	488(%rsp), %rax
	movq	%rax, 216(%rsp)                 # 8-byte Spill
	movq	496(%rsp), %rax
	movq	%rax, 224(%rsp)                 # 8-byte Spill
	movq	504(%rsp), %rax
	movq	%rax, 272(%rsp)                 # 8-byte Spill
	movq	512(%rsp), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movq	520(%rsp), %rax
	movq	%rax, 232(%rsp)                 # 8-byte Spill
	movq	528(%rsp), %r9
	movq	536(%rsp), %rbp
	movq	544(%rsp), %rax
	movq	%rax, 256(%rsp)                 # 8-byte Spill
	movq	552(%rsp), %r13
	movq	560(%rsp), %rdi
	movq	568(%rsp), %r14
	movq	576(%rsp), %r15
	movq	584(%rsp), %rsi
	leaq	p521_ecmult_gen_prec_table+136(%rip), %rbx
	movl	$0, %ecx
	movl	68(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %r8d
	.p2align	4, 0x90
.LBB0_2:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_3 Depth 3
	movq	%rbx, 712(%rsp)                 # 8-byte Spill
	movq	%rdi, 8(%rsp)                   # 8-byte Spill
	movq	%rsi, 32(%rsp)                  # 8-byte Spill
	movq	%rbp, 40(%rsp)                  # 8-byte Spill
	movq	%r15, 592(%rsp)                 # 8-byte Spill
	movq	%r13, 48(%rsp)                  # 8-byte Spill
	movq	%r14, 16(%rsp)                  # 8-byte Spill
	movl	%edx, 252(%rsp)                 # 4-byte Spill
	movq	%rcx, 704(%rsp)                 # 8-byte Spill
	movl	%r8d, %eax
	shrl	$5, %eax
	movl	368(%rsp,%rax,4), %eax
	movl	%r8d, %ecx
	rorl	%cl, %eax
	movl	$-2, 288(%rsp)
	movl	288(%rsp), %ecx
	leal	8(%r8), %ecx
	movl	%ecx, %edx
	shrl	$5, %edx
	movl	368(%rsp,%rdx,4), %edx
                                        # kill: def $cl killed $cl killed $ecx
	rorl	%cl, %edx
	movl	$-3, 288(%rsp)
	andl	288(%rsp), %eax
	addl	%edx, %edx
	leal	16(%r8), %ecx
	movl	%ecx, %esi
	shrl	$5, %esi
	movl	368(%rsp,%rsi,4), %esi
                                        # kill: def $cl killed $cl killed $ecx
	rorl	%cl, %esi
	xorl	%eax, %edx
	movl	$-5, 288(%rsp)
	andl	288(%rsp), %edx
	shll	$2, %esi
	xorl	%edx, %esi
	leal	24(%r8), %ecx
	movl	%ecx, %eax
	shrl	$5, %eax
	movl	368(%rsp,%rax,4), %eax
                                        # kill: def $cl killed $cl killed $ecx
	rorl	%cl, %eax
	movl	$-9, 288(%rsp)
	andl	288(%rsp), %esi
	shll	$3, %eax
	xorl	%esi, %eax
	leal	32(%r8), %ecx
	movl	%ecx, %edx
	shrl	$5, %edx
	movl	368(%rsp,%rdx,4), %esi
                                        # kill: def $cl killed $cl killed $ecx
	rorl	%cl, %esi
	movl	$-17, 288(%rsp)
	andl	288(%rsp), %eax
	shll	$4, %esi
	movq	%r8, 1016(%rsp)                 # 8-byte Spill
	leal	40(%r8), %ecx
	movl	%ecx, %edx
	shrl	$5, %edx
	movl	368(%rsp,%rdx,4), %edx
                                        # kill: def $cl killed $cl killed $ecx
	rorl	%cl, %edx
	xorl	%eax, %esi
	movl	$-33, 288(%rsp)
	andl	288(%rsp), %esi
	shll	$5, %edx
	xorl	%esi, %edx
	shrl	$5, %edx
	andl	$1, %edx
	movl	%edx, 176(%rsp)                 # 4-byte Spill
	movl	%edx, %eax
	negl	%eax
	xorl	%esi, %eax
	andl	$31, %eax
	shll	$4, %eax
	leaq	(%rax,%rax,8), %rax
	movq	%rax, 240(%rsp)                 # 8-byte Spill
	xorl	%esi, %esi
	movq	232(%rsp), %r10                 # 8-byte Reload
	movq	272(%rsp), %rcx                 # 8-byte Reload
	movq	224(%rsp), %r14                 # 8-byte Reload
	movq	216(%rsp), %rbx                 # 8-byte Reload
	movq	208(%rsp), %rbp                 # 8-byte Reload
	movq	200(%rsp), %r15                 # 8-byte Reload
	movq	192(%rsp), %r13                 # 8-byte Reload
	movq	%r11, %r12
	movq	184(%rsp), %r11                 # 8-byte Reload
	.p2align	4, 0x90
.LBB0_3:                                #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movq	%r9, 608(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpq	%rsi, 240(%rsp)                 # 8-byte Folded Reload
	sete	%al
	movl	%eax, 288(%rsp)
	movslq	288(%rsp), %rdi
	leaq	-1(%rdi), %r8
	negq	%rdi
	movq	%r12, %r9
	andq	%r8, %r9
	movq	712(%rsp), %rdx                 # 8-byte Reload
	movq	-136(%rdx,%rsi), %r12
	andq	%rdi, %r12
	orq	%r9, %r12
	movq	%r11, %r9
	andq	%r8, %r9
	movq	-128(%rdx,%rsi), %r11
	andq	%rdi, %r11
	orq	%r9, %r11
	movq	%r13, %r9
	andq	%r8, %r9
	movq	-120(%rdx,%rsi), %r13
	andq	%rdi, %r13
	orq	%r9, %r13
	movq	%r15, %r9
	andq	%r8, %r9
	movq	-112(%rdx,%rsi), %r15
	andq	%rdi, %r15
	orq	%r9, %r15
	movq	%rbp, %r9
	andq	%r8, %r9
	movq	-104(%rdx,%rsi), %rbp
	andq	%rdi, %rbp
	orq	%r9, %rbp
	movq	%rbx, %r9
	andq	%r8, %r9
	movq	-96(%rdx,%rsi), %rbx
	andq	%rdi, %rbx
	orq	%r9, %rbx
	movq	%r14, %r9
	andq	%r8, %r9
	movq	-88(%rdx,%rsi), %r14
	andq	%rdi, %r14
	orq	%r9, %r14
	movq	%rcx, %r9
	andq	%r8, %r9
	movq	-80(%rdx,%rsi), %rcx
	andq	%rdi, %rcx
	orq	%r9, %rcx
	movq	%rcx, 272(%rsp)                 # 8-byte Spill
	movq	72(%rsp), %r9                   # 8-byte Reload
	andq	%r8, %r9
	andq	-72(%rdx,%rsi), %rdi
	orq	%r9, %rdi
	movq	%rdi, 72(%rsp)                  # 8-byte Spill
	movl	%eax, 288(%rsp)
	movslq	288(%rsp), %rax
	leaq	-1(%rax), %rdi
	negq	%rax
	movq	%r10, %r8
	andq	%rdi, %r8
	movq	-64(%rdx,%rsi), %rcx
	andq	%rax, %rcx
	orq	%r8, %rcx
	movq	608(%rsp), %r8                  # 8-byte Reload
	andq	%rdi, %r8
	movq	-56(%rdx,%rsi), %r10
	andq	%rax, %r10
	orq	%r8, %r10
	movq	40(%rsp), %r8                   # 8-byte Reload
	andq	%rdi, %r8
	movq	-48(%rdx,%rsi), %r9
	andq	%rax, %r9
	orq	%r8, %r9
	movq	%r9, 40(%rsp)                   # 8-byte Spill
	movq	256(%rsp), %r8                  # 8-byte Reload
	andq	%rdi, %r8
	movq	-40(%rdx,%rsi), %r9
	andq	%rax, %r9
	orq	%r8, %r9
	movq	%r9, 256(%rsp)                  # 8-byte Spill
	movq	48(%rsp), %r8                   # 8-byte Reload
	andq	%rdi, %r8
	movq	-32(%rdx,%rsi), %r9
	andq	%rax, %r9
	orq	%r8, %r9
	movq	%r9, 48(%rsp)                   # 8-byte Spill
	movq	8(%rsp), %r8                    # 8-byte Reload
	andq	%rdi, %r8
	movq	-24(%rdx,%rsi), %r9
	andq	%rax, %r9
	orq	%r8, %r9
	movq	%r9, 8(%rsp)                    # 8-byte Spill
	movq	16(%rsp), %r8                   # 8-byte Reload
	andq	%rdi, %r8
	movq	-16(%rdx,%rsi), %r9
	andq	%rax, %r9
	orq	%r8, %r9
	movq	%r9, 16(%rsp)                   # 8-byte Spill
	movq	592(%rsp), %r8                  # 8-byte Reload
	andq	%rdi, %r8
	movq	-8(%rdx,%rsi), %r9
	andq	%rax, %r9
	orq	%r8, %r9
	movq	%r9, 592(%rsp)                  # 8-byte Spill
	movq	%r10, %r9
	movq	%rcx, %r10
	movq	272(%rsp), %rcx                 # 8-byte Reload
	movq	32(%rsp), %r8                   # 8-byte Reload
	andq	%rdi, %r8
	andq	(%rdx,%rsi), %rax
	orq	%r8, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	addq	$144, %rsi
	cmpq	$4608, %rsi                     # imm = 0x1200
	jne	.LBB0_3
# %bb.4:                                #   in Loop: Header=BB0_2 Depth=2
	movq	%r12, %rax
	movabsq	$288230376151711743, %rdi       # imm = 0x3FFFFFFFFFFFFFF
	andq	%rdi, %rax
	movq	%r11, %rsi
	movq	%r12, 240(%rsp)                 # 8-byte Spill
	shldq	$6, %r12, %rsi
	movq	%rax, 720(%rsp)
	andq	%rdi, %rsi
	movq	%rsi, 728(%rsp)
	movq	%r13, %rax
	movq	%r11, 184(%rsp)                 # 8-byte Spill
	shldq	$12, %r11, %rax
	andq	%rdi, %rax
	movq	%rax, 736(%rsp)
	movq	%r15, %rax
	movq	%r13, 192(%rsp)                 # 8-byte Spill
	shldq	$18, %r13, %rax
	andq	%rdi, %rax
	movq	%rax, 744(%rsp)
	movq	%rbp, %rax
	movq	%r15, 200(%rsp)                 # 8-byte Spill
	shldq	$24, %r15, %rax
	andq	%rdi, %rax
	movq	%rbx, %rsi
	movq	%rbp, 208(%rsp)                 # 8-byte Spill
	shldq	$30, %rbp, %rsi
	movq	%rax, 752(%rsp)
	andq	%rdi, %rsi
	movq	%rsi, 760(%rsp)
	movq	%r14, %rax
	movq	%rbx, 216(%rsp)                 # 8-byte Spill
	shldq	$36, %rbx, %rax
	andq	%rdi, %rax
	movq	%rax, 768(%rsp)
	movq	%rcx, %rax
	movq	%r14, 224(%rsp)                 # 8-byte Spill
	shldq	$42, %r14, %rax
	andq	%rdi, %rax
	movq	%rax, 776(%rsp)
	movq	%rcx, %rax
	shrq	$16, %rax
	movq	72(%rsp), %rcx                  # 8-byte Reload
	shlq	$48, %rcx
	movabsq	$143833713099145216, %r11       # imm = 0x1FF000000000000
	andq	%r11, %rcx
	orq	%rax, %rcx
	movq	%rcx, 784(%rsp)
	movq	%r10, %rax
	movq	%r9, %rsi
	movq	%r10, 232(%rsp)                 # 8-byte Spill
	shldq	$6, %r10, %rsi
	andq	%rdi, %rax
	movq	%rax, %r10
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, %r14
	movq	%r9, 608(%rsp)                  # 8-byte Spill
	shldq	$12, %r9, %r14
	andq	%rdi, %rsi
	movq	256(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, %rbp
	shldq	$18, %rdx, %rbp
	andq	%rdi, %r14
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, %r9
	shldq	$24, %rcx, %r9
	andq	%rdi, %rbp
	movq	%rax, %r8
	shldq	$30, %rdx, %r8
	andq	%rdi, %r9
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, %r15
	shldq	$36, %rax, %r15
	andq	%rdi, %r8
	movq	592(%rsp), %r13                 # 8-byte Reload
	movq	%r13, %rbx
	shldq	$42, %rcx, %rbx
	andq	%rdi, %r15
	andq	%rdi, %rbx
	movq	%r13, %rax
	shrq	$16, %rax
	movq	32(%rsp), %rdi                  # 8-byte Reload
	shlq	$48, %rdi
	andq	%r11, %rdi
	orq	%rax, %rdi
	movl	$0, 864(%rsp)
	movabsq	$1152921504606846972, %r11      # imm = 0xFFFFFFFFFFFFFFC
	movq	%r11, %r12
	subq	%r10, %r12
	movl	176(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 288(%rsp)
	movslq	288(%rsp), %rdx
	leaq	-1(%rdx), %rcx
	negq	%rdx
	andq	%rcx, %r10
	movq	%r12, 1008(%rsp)                # 8-byte Spill
	movq	%r12, %rax
	andq	%rdx, %rax
	orq	%r10, %rax
	movq	%r11, %r12
	subq	%rsi, %r12
	movq	%rax, 792(%rsp)
	andq	%rcx, %rsi
	movq	%r12, 176(%rsp)                 # 8-byte Spill
	movq	%r12, %rax
	andq	%rdx, %rax
	orq	%rsi, %rax
	movq	%r11, %r12
	subq	%r14, %r12
	movq	%rax, 800(%rsp)
	andq	%rcx, %r14
	movq	%r12, %rax
	andq	%rdx, %rax
	orq	%r14, %rax
	movq	%r11, %rsi
	subq	%rbp, %rsi
	movq	%rax, 808(%rsp)
	andq	%rcx, %rbp
	movq	%rsi, 1000(%rsp)                # 8-byte Spill
	movq	%rsi, %rax
	andq	%rdx, %rax
	orq	%rbp, %rax
	movq	%r11, %rsi
	subq	%r9, %rsi
	movq	%rax, 816(%rsp)
	andq	%rcx, %r9
	movq	%rsi, 992(%rsp)                 # 8-byte Spill
	movq	%rsi, %rax
	andq	%rdx, %rax
	orq	%r9, %rax
	movq	%r11, %rsi
	subq	%r8, %rsi
	movq	%rax, 824(%rsp)
	andq	%rcx, %r8
	movq	%rsi, 984(%rsp)                 # 8-byte Spill
	movq	%rsi, %rax
	andq	%rdx, %rax
	orq	%r8, %rax
	movq	%r11, %rsi
	subq	%r15, %rsi
	movq	%rax, 832(%rsp)
	andq	%rcx, %r15
	movq	%rsi, 976(%rsp)                 # 8-byte Spill
	movq	%rsi, %rax
	andq	%rdx, %rax
	orq	%r15, %rax
	subq	%rbx, %r11
	movq	%rax, 840(%rsp)
	andq	%rcx, %rbx
	movq	%r11, 968(%rsp)                 # 8-byte Spill
	andq	%rdx, %r11
	orq	%rbx, %r11
	movq	%r11, 848(%rsp)
	movabsq	$576460752303423484, %rax       # imm = 0x7FFFFFFFFFFFFFC
	subq	%rdi, %rax
	andq	%rcx, %rdi
	movq	%rax, 960(%rsp)                 # 8-byte Spill
	andq	%rax, %rdx
	orq	%rdi, %rdx
	movq	%rdx, 856(%rsp)
	cmpl	$0, 252(%rsp)                   # 4-byte Folded Reload
	movq	16(%rsp), %r14                  # 8-byte Reload
	movq	%r13, %r15
	movq	48(%rsp), %r13                  # 8-byte Reload
	movq	40(%rsp), %rbp                  # 8-byte Reload
	movq	32(%rsp), %rbx                  # 8-byte Reload
	jne	.LBB0_5
# %bb.6:                                #   in Loop: Header=BB0_2 Depth=2
	movq	56(%rsp), %rdi                  # 8-byte Reload
	movq	%rdi, %rsi
	leaq	720(%rsp), %rdx
	callq	p521_gej_add_ge
.LBB0_7:                                #   in Loop: Header=BB0_2 Depth=2
	movq	704(%rsp), %rax                 # 8-byte Reload
	movq	%rbx, %rsi
	movq	1016(%rsp), %r8                 # 8-byte Reload
	addl	$48, %r8d
	incq	%rax
	movq	712(%rsp), %rbx                 # 8-byte Reload
	addq	$4608, %rbx                     # imm = 0x1200
	xorl	%edx, %edx
	cmpq	$11, %rax
	movq	240(%rsp), %r11                 # 8-byte Reload
	movq	8(%rsp), %rdi                   # 8-byte Reload
	movq	608(%rsp), %r9                  # 8-byte Reload
	movq	%rax, %rcx
	jne	.LBB0_2
	jmp	.LBB0_8
.LBB0_5:                                #   in Loop: Header=BB0_2 Depth=2
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	$0, 216(%rcx)
	movq	784(%rsp), %rax
	movq	%rax, 64(%rcx)
	movups	720(%rsp), %xmm0
	movups	736(%rsp), %xmm1
	movups	752(%rsp), %xmm2
	movups	768(%rsp), %xmm3
	movups	%xmm3, 48(%rcx)
	movups	%xmm2, 32(%rcx)
	movups	%xmm1, 16(%rcx)
	movups	%xmm0, (%rcx)
	movq	%rcx, %rdx
	leaq	720(%rsp), %rax
	movdqu	72(%rax), %xmm0
	movdqu	88(%rax), %xmm1
	movdqu	104(%rax), %xmm2
	movdqu	120(%rax), %xmm3
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movdqu	%xmm0, (%rcx)
	movdqu	%xmm1, 16(%rcx)
	movdqu	%xmm2, 32(%rcx)
	movdqu	%xmm3, 48(%rcx)
	movq	136(%rax), %rax
	movq	%rax, 64(%rcx)
	movq	$1, 144(%rdx)
	pxor	%xmm0, %xmm0
	movq	952(%rsp), %rax                 # 8-byte Reload
	movdqu	%xmm0, 48(%rax)
	movdqu	%xmm0, 32(%rax)
	movdqu	%xmm0, 16(%rax)
	movdqu	%xmm0, (%rax)
	leaq	288(%rsp), %rdi
	movq	160(%rsp), %rsi                 # 8-byte Reload
	callq	p521_fe_impl_sqr
	movq	56(%rsp), %rdi                  # 8-byte Reload
	movq	%rdi, %rsi
	leaq	288(%rsp), %rdx
	callq	p521_fe_impl_mul
	movq	24(%rsp), %rdi                  # 8-byte Reload
	movq	%rdi, %rsi
	leaq	288(%rsp), %rdx
	callq	p521_fe_impl_mul
	movq	24(%rsp), %rdi                  # 8-byte Reload
	movq	%rdi, %rsi
	movq	160(%rsp), %rdx                 # 8-byte Reload
	callq	p521_fe_impl_mul
	movq	168(%rsp), %rdi                 # 8-byte Reload
	movq	%rdi, %rsi
	movq	160(%rsp), %rdx                 # 8-byte Reload
	callq	p521_fe_impl_mul
	jmp	.LBB0_7
	.p2align	4, 0x90
.LBB0_8:                                #   in Loop: Header=BB0_1 Depth=1
	movq	184(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 456(%rsp)
	movq	192(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 464(%rsp)
	movq	200(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 472(%rsp)
	movq	208(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 480(%rsp)
	movq	216(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 488(%rsp)
	movq	224(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 496(%rsp)
	movq	272(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 504(%rsp)
	movq	72(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 512(%rsp)
	movq	232(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 520(%rsp)
	movq	%r9, 528(%rsp)
	movq	%rbp, 536(%rsp)
	movq	256(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 544(%rsp)
	movq	%r13, 552(%rsp)
	movq	%rdi, 560(%rsp)
	movq	%r14, 568(%rsp)
	movq	%r15, 576(%rsp)
	movq	%rsi, 584(%rsp)
	movq	176(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 1032(%rsp)
	movq	%r12, 1040(%rsp)
	movq	1000(%rsp), %rax                # 8-byte Reload
	movq	%rax, 1048(%rsp)
	movq	992(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 1056(%rsp)
	movq	984(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 1064(%rsp)
	movq	976(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 1072(%rsp)
	movq	968(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 1080(%rsp)
	movq	960(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 1088(%rsp)
	movq	%r11, 448(%rsp)
	movq	1008(%rsp), %rax                # 8-byte Reload
	movq	%rax, 1024(%rsp)
	subl	$1, 68(%rsp)                    # 4-byte Folded Spill
	jb	.LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_1 Depth=1
	leaq	288(%rsp), %rdi
	movq	168(%rsp), %rsi                 # 8-byte Reload
	callq	p521_fe_impl_sqr
	leaq	1096(%rsp), %rbx
	movq	%rbx, %rdi
	movq	24(%rsp), %rsi                  # 8-byte Reload
	callq	p521_fe_impl_sqr
	leaq	1248(%rsp), %rdi
	movq	56(%rsp), %r15                  # 8-byte Reload
	movq	%r15, %rsi
	movq	%rbx, %rdx
	callq	p521_fe_impl_mul
	movdqu	(%r15), %xmm0
	movq	288(%rsp), %rbp
	movdqa	288(%rsp), %xmm1
	movdqa	304(%rsp), %xmm3
	movdqa	320(%rsp), %xmm2
	psubq	%xmm1, %xmm0
	movdqa	%xmm1, %xmm7
	movdqa	%xmm1, 256(%rsp)                # 16-byte Spill
	movdqa	.LCPI0_0(%rip), %xmm1           # xmm1 = [1152921504606846972,1152921504606846972]
	paddq	%xmm1, %xmm0
	movdqa	%xmm0, 624(%rsp)
	movdqu	16(%r15), %xmm0
	movq	304(%rsp), %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	psubq	%xmm3, %xmm0
	movdqa	%xmm3, %xmm6
	movdqa	%xmm3, 272(%rsp)                # 16-byte Spill
	paddq	%xmm1, %xmm0
	movdqa	%xmm0, 640(%rsp)
	movdqu	32(%r15), %xmm0
	movq	320(%rsp), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	psubq	%xmm2, %xmm0
	movdqa	%xmm2, %xmm4
	movdqa	%xmm2, 592(%rsp)                # 16-byte Spill
	paddq	%xmm1, %xmm0
	movdqa	%xmm0, 656(%rsp)
	movdqu	48(%r15), %xmm0
	movq	336(%rsp), %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movdqa	336(%rsp), %xmm2
	psubq	%xmm2, %xmm0
	movdqa	%xmm2, %xmm5
	movdqa	%xmm2, 608(%rsp)                # 16-byte Spill
	paddq	%xmm1, %xmm0
	movdqa	%xmm0, 672(%rsp)
	movq	64(%r15), %rax
	movabsq	$576460752303423484, %rcx       # imm = 0x7FFFFFFFFFFFFFC
	addq	%rcx, %rax
	movq	352(%rsp), %rcx
	subq	%rcx, %rax
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 688(%rsp)
	movq	64(%r15), %rax
	movq	%rax, 144(%rsp)
	movups	(%r15), %xmm0
	movups	16(%r15), %xmm1
	movups	32(%r15), %xmm2
	movups	48(%r15), %xmm3
	movaps	%xmm3, 128(%rsp)
	movaps	%xmm2, 112(%rsp)
	movaps	%xmm1, 96(%rsp)
	movaps	%xmm0, 80(%rsp)
	movdqa	80(%rsp), %xmm0
	paddq	%xmm7, %xmm0
	movdqa	%xmm0, 80(%rsp)
	movdqa	96(%rsp), %xmm0
	paddq	%xmm6, %xmm0
	movdqa	%xmm0, 96(%rsp)
	movdqa	112(%rsp), %xmm0
	paddq	%xmm4, %xmm0
	movdqa	%xmm0, 112(%rsp)
	movdqa	128(%rsp), %xmm0
	paddq	%xmm5, %xmm0
	movdqa	%xmm0, 128(%rsp)
	addq	%rcx, 144(%rsp)
	leaq	880(%rsp), %rdi
	leaq	624(%rsp), %rsi
	leaq	80(%rsp), %rdx
	callq	p521_fe_impl_mul
	movq	880(%rsp), %rax
	movq	888(%rsp), %rcx
	leaq	(%rax,%rax,2), %r11
	leaq	(%rcx,%rcx,2), %r10
	movq	896(%rsp), %rax
	leaq	(%rax,%rax,2), %r9
	movq	904(%rsp), %rax
	leaq	(%rax,%rax,2), %r8
	movq	912(%rsp), %rax
	leaq	(%rax,%rax,2), %rdi
	movq	920(%rsp), %rax
	leaq	(%rax,%rax,2), %rsi
	movq	928(%rsp), %rax
	leaq	(%rax,%rax,2), %r12
	movq	936(%rsp), %rax
	leaq	(%rax,%rax,2), %rbx
	movq	944(%rsp), %rax
	leaq	(%rax,%rax,2), %r14
	movl	%r11d, %eax
	andl	$1, %eax
	negq	%rax
	movq	%rax, %rdx
	movabsq	$288230376151711743, %r13       # imm = 0x3FFFFFFFFFFFFFF
	andq	%r13, %rdx
	addq	%rdx, %r11
	addq	%rdx, %r10
	addq	%rdx, %r9
	addq	%rdx, %r8
	addq	%rdx, %rdi
	addq	%rdx, %rsi
	addq	%rdx, %r12
	addq	%rbx, %rdx
	movabsq	$144115188075855872, %rbx       # imm = 0x200000000000000
	leaq	-1(%rbx), %rcx
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	andq	%rcx, %rax
	addq	%r14, %rax
	shrq	%r11
	movq	%r10, %r14
	shlq	$57, %r14
	andq	%rbx, %r14
	addq	%r11, %r14
	movq	%r14, 880(%rsp)
	shrq	%r10
	movq	%r9, %r11
	shlq	$57, %r11
	andq	%rbx, %r11
	addq	%r10, %r11
	movq	%r11, 888(%rsp)
	shrq	%r9
	movq	%r8, %r10
	shlq	$57, %r10
	andq	%rbx, %r10
	addq	%r9, %r10
	movq	%r10, 896(%rsp)
	shrq	%r8
	movq	%rdi, %r9
	shlq	$57, %r9
	andq	%rbx, %r9
	addq	%r8, %r9
	movq	%r9, 904(%rsp)
	shrq	%rdi
	movq	%rsi, %r8
	shlq	$57, %r8
	andq	%rbx, %r8
	addq	%rdi, %r8
	movq	%r8, 912(%rsp)
	shrq	%rsi
	movq	%r12, %rdi
	shlq	$57, %rdi
	andq	%rbx, %rdi
	addq	%rsi, %rdi
	movq	%rdi, 920(%rsp)
	shrq	%r12
	movq	%rdx, %rsi
	shlq	$57, %rsi
	andq	%rbx, %rsi
	addq	%r12, %rsi
	movq	%rsi, 928(%rsp)
	shrq	%rdx
	movq	%rax, %rcx
	shlq	$57, %rcx
	andq	%rbx, %rcx
	addq	%rdx, %rcx
	movq	%rcx, 936(%rsp)
	shrq	%rax
	movq	%rax, 944(%rsp)
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movq	64(%rcx), %rax
	movq	%rax, 688(%rsp)
	movups	(%rcx), %xmm0
	movups	16(%rcx), %xmm1
	movups	32(%rcx), %xmm2
	movups	48(%rcx), %xmm3
	movaps	%xmm3, 672(%rsp)
	movaps	%xmm2, 656(%rsp)
	movaps	%xmm1, 640(%rsp)
	movaps	%xmm0, 624(%rsp)
	movdqu	144(%r15), %xmm0
	paddq	624(%rsp), %xmm0
	movdqa	%xmm0, 624(%rsp)
	movdqu	160(%r15), %xmm0
	paddq	640(%rsp), %xmm0
	movdqa	%xmm0, 640(%rsp)
	movdqu	176(%r15), %xmm0
	paddq	656(%rsp), %xmm0
	movdqa	%xmm0, 656(%rsp)
	movdqu	192(%r15), %xmm0
	paddq	672(%rsp), %xmm0
	movdqa	%xmm0, 672(%rsp)
	movq	208(%r15), %rax
	addq	%rax, 688(%rsp)
	movq	168(%rsp), %rdi                 # 8-byte Reload
	leaq	624(%rsp), %rsi
	callq	p521_fe_impl_sqr
	movups	1096(%rsp), %xmm0
	movups	1112(%rsp), %xmm1
	movups	1128(%rsp), %xmm2
	movups	1144(%rsp), %xmm3
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm1, 96(%rsp)
	movaps	%xmm2, 112(%rsp)
	movq	1160(%rsp), %rax
	movq	%rax, 144(%rsp)
	movaps	%xmm3, 128(%rsp)
	addq	80(%rsp), %rbp
	movq	%rbp, 80(%rsp)
	pshufd	$238, 256(%rsp), %xmm0          # 16-byte Folded Reload
                                        # xmm0 = mem[2,3,2,3]
	movq	%xmm0, %rsi
	addq	88(%rsp), %rsi
	movq	%rsi, 88(%rsp)
	movq	40(%rsp), %r11                  # 8-byte Reload
	addq	96(%rsp), %r11
	movq	%r11, 96(%rsp)
	pshufd	$238, 272(%rsp), %xmm0          # 16-byte Folded Reload
                                        # xmm0 = mem[2,3,2,3]
	movq	%xmm0, %rdi
	addq	104(%rsp), %rdi
	movq	%rdi, 104(%rsp)
	movq	8(%rsp), %rax                   # 8-byte Reload
	addq	112(%rsp), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	%rax, 112(%rsp)
	pshufd	$238, 592(%rsp), %xmm0          # 16-byte Folded Reload
                                        # xmm0 = mem[2,3,2,3]
	movq	%xmm0, %r9
	addq	120(%rsp), %r9
	movq	%r9, 120(%rsp)
	movq	48(%rsp), %r12                  # 8-byte Reload
	addq	128(%rsp), %r12
	movq	%r12, 128(%rsp)
	pshufd	$238, 608(%rsp), %xmm0          # 16-byte Folded Reload
                                        # xmm0 = mem[2,3,2,3]
	movq	%xmm0, %r8
	addq	136(%rsp), %r8
	movq	%r8, 136(%rsp)
	movq	32(%rsp), %r14                  # 8-byte Reload
	addq	144(%rsp), %r14
	movq	%r14, 144(%rsp)
	movq	144(%r15), %rcx
	subq	%rbp, %rcx
	movl	%ecx, %eax
	andl	$1, %eax
	negq	%rax
	movq	%rax, %rdx
	andq	%r13, %rdx
	movabsq	$1729382256910270458, %r10      # imm = 0x17FFFFFFFFFFFFFA
	addq	%r10, %rdx
	movq	%rdx, %r10
	subq	%rsi, %r10
	movq	%rdx, %rbp
	subq	%r11, %rbp
	movq	%rdx, %r13
	subq	%rdi, %r13
	movq	%rdx, %r11
	subq	8(%rsp), %r11                   # 8-byte Folded Reload
	movq	%rdx, %rdi
	subq	%r9, %rdi
	movq	%rdx, %rsi
	subq	%r12, %rsi
	addq	152(%r15), %r10
	addq	160(%r15), %rbp
	addq	168(%r15), %r13
	addq	176(%r15), %r11
	addq	184(%r15), %rdi
	addq	192(%r15), %rsi
	addq	%rdx, %rcx
	subq	%r8, %rdx
	addq	200(%r15), %rdx
	andq	16(%rsp), %rax                  # 8-byte Folded Reload
	subq	%r14, %rax
	movabsq	$864691128455135226, %r8        # imm = 0xBFFFFFFFFFFFFFA
	addq	%r8, %rax
	addq	208(%r15), %rax
	shrq	%rcx
	movq	%r10, %r9
	shrq	%r10
	movq	%rbp, %r8
	shlq	$57, %r8
	andq	%rbx, %r8
	addq	%r10, %r8
	shrq	%rbp
	movq	%r13, %r10
	shlq	$57, %r10
	andq	%rbx, %r10
	addq	%rbp, %r10
	shrq	%r13
	movq	%r11, %r14
	shlq	$57, %r14
	andq	%rbx, %r14
	addq	%r13, %r14
	shrq	%r11
	movq	%rdi, %r12
	shlq	$57, %r12
	andq	%rbx, %r12
	addq	%r11, %r12
	shrq	%rdi
	movq	%rsi, %r11
	shlq	$57, %r11
	andq	%rbx, %r11
	addq	%rdi, %r11
	shrq	%rsi
	movq	%rdx, %rdi
	shlq	$57, %rdi
	andq	%rbx, %rdi
	addq	%rsi, %rdi
	shrq	%rdx
	movq	%rax, %rsi
	shlq	$57, %rsi
	andq	%rbx, %rsi
	addq	%rdx, %rsi
	movq	%rax, %rdx
	shrq	$58, %rax
	addq	%rcx, %rax
	shlq	$57, %r9
	andq	%rbx, %r9
	addq	%r9, %rax
	shrq	%rdx
	andq	16(%rsp), %rdx                  # 8-byte Folded Reload
	movq	%rax, %rcx
	shrq	$58, %rcx
	addq	%r8, %rcx
	movq	%rcx, %r8
	shrq	$58, %r8
	addq	%r10, %r8
	movq	%r8, %r9
	shrq	$58, %r9
	addq	%r14, %r9
	movq	%r9, %r10
	shrq	$58, %r10
	addq	%r12, %r10
	movq	%r10, %rbx
	shrq	$58, %rbx
	addq	%r11, %rbx
	movq	%rbx, %r11
	shrq	$58, %r11
	addq	%rdi, %r11
	movq	%r11, %rdi
	shrq	$58, %rdi
	addq	%rsi, %rdi
	movq	%rdi, %rsi
	shrq	$58, %rsi
	addq	%rdx, %rsi
	movabsq	$288230376151711743, %rdx       # imm = 0x3FFFFFFFFFFFFFF
	andq	%rdx, %rax
	movq	%rax, 144(%r15)
	andq	%rdx, %rcx
	movq	%rcx, 152(%r15)
	andq	%rdx, %r8
	movq	%r8, 160(%r15)
	andq	%rdx, %r9
	movq	%r9, 168(%r15)
	andq	%rdx, %r10
	movq	%r10, 176(%r15)
	andq	%rdx, %rbx
	movq	%rbx, 184(%r15)
	andq	%rdx, %r11
	movq	%r11, 192(%r15)
	andq	%rdx, %rdi
	movq	%rdi, 200(%r15)
	movq	%rsi, 208(%r15)
	movq	%r15, %rdi
	leaq	880(%rsp), %rbx
	movq	%rbx, %rsi
	callq	p521_fe_impl_sqr
	movq	64(%r15), %rax
	movabsq	$864691128455135226, %rcx       # imm = 0xBFFFFFFFFFFFFFA
	addq	%rcx, %rax
	movq	1312(%rsp), %rcx
	subq	%rcx, %rax
	subq	%rcx, %rax
	movq	%rax, 64(%r15)
	movdqu	(%r15), %xmm0
	movdqa	1248(%rsp), %xmm1
	movdqa	%xmm1, %xmm2
	paddq	%xmm1, %xmm2
	psubq	%xmm2, %xmm0
	movdqa	.LCPI0_1(%rip), %xmm3           # xmm3 = [1729382256910270458,1729382256910270458]
	paddq	%xmm3, %xmm0
	movdqu	%xmm0, (%r15)
	psubq	%xmm0, %xmm1
	movdqa	.LCPI0_2(%rip), %xmm4           # xmm4 = [2882303761517117430,2882303761517117430]
	paddq	%xmm4, %xmm1
	movdqa	%xmm1, 624(%rsp)
	movdqu	16(%r15), %xmm0
	movdqa	1264(%rsp), %xmm1
	movdqa	%xmm1, %xmm2
	paddq	%xmm1, %xmm2
	psubq	%xmm2, %xmm0
	paddq	%xmm3, %xmm0
	movdqu	%xmm0, 16(%r15)
	psubq	%xmm0, %xmm1
	paddq	%xmm4, %xmm1
	movdqa	%xmm1, 640(%rsp)
	movdqu	32(%r15), %xmm0
	movdqa	1280(%rsp), %xmm1
	movdqa	%xmm1, %xmm2
	paddq	%xmm1, %xmm2
	psubq	%xmm2, %xmm0
	paddq	%xmm3, %xmm0
	movdqu	%xmm0, 32(%r15)
	psubq	%xmm0, %xmm1
	paddq	%xmm4, %xmm1
	movdqa	%xmm1, 656(%rsp)
	movdqu	48(%r15), %xmm0
	movdqa	1296(%rsp), %xmm1
	movdqa	%xmm1, %xmm2
	paddq	%xmm1, %xmm2
	psubq	%xmm2, %xmm0
	paddq	%xmm3, %xmm0
	movdqu	%xmm0, 48(%r15)
	psubq	%xmm0, %xmm1
	paddq	%xmm4, %xmm1
	movdqa	%xmm1, 672(%rsp)
	subq	%rax, %rcx
	movabsq	$1441151880758558710, %rax      # imm = 0x13FFFFFFFFFFFFF6
	addq	%rax, %rcx
	movq	%rcx, 688(%rsp)
	movq	24(%rsp), %rdi                  # 8-byte Reload
	movq	%rbx, %rsi
	leaq	624(%rsp), %rdx
	callq	p521_fe_impl_mul
	leaq	80(%rsp), %rdi
	leaq	1096(%rsp), %rsi
	callq	p521_fe_impl_sqr
	movdqu	72(%r15), %xmm0
	movdqu	88(%r15), %xmm1
	movdqu	104(%r15), %xmm2
	movdqu	120(%r15), %xmm3
	psubq	80(%rsp), %xmm0
	movdqa	.LCPI0_0(%rip), %xmm4           # xmm4 = [1152921504606846972,1152921504606846972]
	paddq	%xmm4, %xmm0
	movdqu	%xmm0, 72(%r15)
	psubq	96(%rsp), %xmm1
	paddq	%xmm4, %xmm1
	movdqu	%xmm1, 88(%r15)
	psubq	112(%rsp), %xmm2
	paddq	%xmm4, %xmm2
	movdqu	%xmm2, 104(%r15)
	psubq	128(%rsp), %xmm3
	paddq	%xmm4, %xmm3
	movdqu	%xmm3, 120(%r15)
	movq	136(%r15), %rax
	movabsq	$576460752303423484, %rcx       # imm = 0x7FFFFFFFFFFFFFC
	addq	%rcx, %rax
	subq	144(%rsp), %rax
	movq	%rax, 136(%r15)
	xorl	%edx, %edx
	jmp	.LBB0_1
.LBB0_10:
	movq	696(%rsp), %rdx                 # 8-byte Reload
	addq	$72, %rdx
	movq	56(%rsp), %rdi                  # 8-byte Reload
	movq	%rdi, %rsi
	callq	p521_gej_add_ge
	pxor	%xmm0, %xmm0
	movdqa	%xmm0, 416(%rsp)
	movdqa	%xmm0, 400(%rsp)
	movdqa	%xmm0, 384(%rsp)
	movdqa	%xmm0, 368(%rsp)
	movl	$0, 432(%rsp)
	leaq	368(%rsp), %rax
	#APP
	#NO_APP
	movdqa	%xmm0, 576(%rsp)
	movdqa	%xmm0, 560(%rsp)
	movdqa	%xmm0, 544(%rsp)
	movdqa	%xmm0, 528(%rsp)
	movdqa	%xmm0, 512(%rsp)
	movdqa	%xmm0, 496(%rsp)
	movdqa	%xmm0, 480(%rsp)
	movdqa	%xmm0, 464(%rsp)
	movdqa	%xmm0, 448(%rsp)
	leaq	448(%rsp), %rax
	#APP
	#NO_APP
	movdqa	%xmm0, 848(%rsp)
	movdqa	%xmm0, 832(%rsp)
	movdqa	%xmm0, 816(%rsp)
	movdqa	%xmm0, 800(%rsp)
	movdqa	%xmm0, 784(%rsp)
	movdqa	%xmm0, 768(%rsp)
	movdqa	%xmm0, 752(%rsp)
	movdqa	%xmm0, 736(%rsp)
	movdqa	%xmm0, 720(%rsp)
	movq	$0, 864(%rsp)
	leaq	720(%rsp), %rax
	#APP
	#NO_APP
	movdqa	%xmm0, 1072(%rsp)
	movdqa	%xmm0, 1056(%rsp)
	movdqa	%xmm0, 1040(%rsp)
	movdqa	%xmm0, 1024(%rsp)
	movq	$0, 1088(%rsp)
	leaq	1024(%rsp), %rax
	#APP
	#NO_APP
	addq	$1320, %rsp                     # imm = 0x528
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	w1625_eg, .Lfunc_end0-w1625_eg
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function p521_gej_add_ge
	.type	p521_gej_add_ge,@function
p521_gej_add_ge:                        # @p521_gej_add_ge
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$1240, %rsp                     # imm = 0x4D8
	.cfi_def_cfa_offset 1296
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rdx, %rbx
	movq	%rdx, 712(%rsp)                 # 8-byte Spill
	movq	%rsi, %r14
	movq	%rdi, %rbp
	leaq	144(%rsi), %r15
	leaq	1168(%rsp), %r12
	movq	%r12, %rdi
	movq	%r15, %rsi
	movq	%r15, 696(%rsp)                 # 8-byte Spill
	callq	p521_fe_impl_sqr
	movq	64(%r14), %rax
	movq	%rax, 864(%rsp)
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movups	32(%r14), %xmm2
	movups	48(%r14), %xmm3
	movaps	%xmm3, 848(%rsp)
	movaps	%xmm2, 832(%rsp)
	movaps	%xmm1, 816(%rsp)
	movaps	%xmm0, 800(%rsp)
	leaq	1096(%rsp), %rdi
	movq	%rbx, %rsi
	movq	%r12, %rdx
	callq	p521_fe_impl_mul
	movq	72(%r14), %rax
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	movq	80(%r14), %rax
	movq	%rax, 216(%rsp)                 # 8-byte Spill
	movq	88(%r14), %rax
	movq	%rax, 224(%rsp)                 # 8-byte Spill
	movq	96(%r14), %rax
	movq	%rax, 240(%rsp)                 # 8-byte Spill
	movq	104(%r14), %rax
	movq	%rax, 248(%rsp)                 # 8-byte Spill
	movq	112(%r14), %rax
	movq	%rax, 256(%rsp)                 # 8-byte Spill
	movq	120(%r14), %rax
	movq	%rax, 264(%rsp)                 # 8-byte Spill
	movq	128(%r14), %rax
	movq	%rax, 272(%rsp)                 # 8-byte Spill
	movq	136(%r14), %rax
	movq	%rax, 280(%rsp)                 # 8-byte Spill
	leaq	72(%rbx), %rsi
	leaq	1024(%rsp), %r13
	movq	%r13, %rdi
	movq	%r12, %rdx
	callq	p521_fe_impl_mul
	movq	%r13, %rdi
	movq	%r13, %rsi
	movq	%r15, %rdx
	callq	p521_fe_impl_mul
	movq	%r14, 704(%rsp)                 # 8-byte Spill
	movups	(%r14), %xmm0
	movups	16(%r14), %xmm1
	movups	32(%r14), %xmm2
	movups	48(%r14), %xmm3
	movaps	%xmm0, 64(%rsp)
	movaps	%xmm1, 80(%rsp)
	movq	64(%r14), %rax
	movq	%rax, 128(%rsp)
	movaps	%xmm3, 112(%rsp)
	movaps	%xmm2, 96(%rsp)
	movq	1096(%rsp), %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	1104(%rsp), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	64(%rsp), %rax
	addq	%rdx, %rax
	movq	%rax, 688(%rsp)                 # 8-byte Spill
	movq	%rax, 64(%rsp)
	movq	72(%rsp), %rax
	addq	%rcx, %rax
	movq	%rax, 680(%rsp)                 # 8-byte Spill
	movq	%rax, 72(%rsp)
	movq	1112(%rsp), %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	80(%rsp), %rax
	addq	%rcx, %rax
	movq	%rax, 672(%rsp)                 # 8-byte Spill
	movq	%rax, 80(%rsp)
	movq	1120(%rsp), %rcx
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	88(%rsp), %rax
	addq	%rcx, %rax
	movq	%rax, 664(%rsp)                 # 8-byte Spill
	movq	%rax, 88(%rsp)
	movq	1128(%rsp), %rbx
	movq	96(%rsp), %rax
	addq	%rbx, %rax
	movq	%rax, 656(%rsp)                 # 8-byte Spill
	movq	%rax, 96(%rsp)
	movq	1136(%rsp), %r14
	movq	104(%rsp), %rax
	addq	%r14, %rax
	movq	%rax, 648(%rsp)                 # 8-byte Spill
	movq	%rax, 104(%rsp)
	movq	1144(%rsp), %r15
	movq	112(%rsp), %rax
	addq	%r15, %rax
	movq	%rax, 640(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)
	movq	1152(%rsp), %r12
	movq	120(%rsp), %rax
	addq	%r12, %rax
	movq	%rax, 632(%rsp)                 # 8-byte Spill
	movq	%rax, 120(%rsp)
	movq	1160(%rsp), %r13
	movq	128(%rsp), %rax
	addq	%r13, %rax
	movq	%rax, 624(%rsp)                 # 8-byte Spill
	movq	%rax, 128(%rsp)
	movq	1024(%rsp), %rax
	addq	136(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	movq	1032(%rsp), %rax
	addq	216(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	movq	1040(%rsp), %rax
	addq	224(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	1048(%rsp), %rax
	addq	240(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	1056(%rsp), %rax
	addq	248(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	1064(%rsp), %rax
	addq	256(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 232(%rsp)                 # 8-byte Spill
	movq	1072(%rsp), %rax
	addq	264(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 200(%rsp)                 # 8-byte Spill
	movq	1080(%rsp), %rax
	addq	272(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 208(%rsp)                 # 8-byte Spill
	movq	1088(%rsp), %rax
	addq	280(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 176(%rsp)                 # 8-byte Spill
	leaq	440(%rsp), %rdi
	leaq	64(%rsp), %rsi
	callq	p521_fe_impl_sqr
	movabsq	$1152921504606846972, %rcx      # imm = 0xFFFFFFFFFFFFFFC
	movq	%rcx, %rax
	subq	16(%rsp), %rax                  # 8-byte Folded Reload
	movq	%rax, 184(%rsp)                 # 8-byte Spill
	movq	%rax, 368(%rsp)
	movq	%rcx, %rax
	subq	40(%rsp), %rax                  # 8-byte Folded Reload
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	movq	%rax, 376(%rsp)
	movq	%rcx, %rax
	subq	32(%rsp), %rax                  # 8-byte Folded Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 384(%rsp)
	movq	%rcx, %rax
	subq	24(%rsp), %rax                  # 8-byte Folded Reload
	movq	%rax, 616(%rsp)                 # 8-byte Spill
	movq	%rax, 392(%rsp)
	movq	%rcx, %rax
	subq	%rbx, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 400(%rsp)
	movq	%rcx, %rax
	subq	%r14, %rax
	movq	%rax, 608(%rsp)                 # 8-byte Spill
	movq	%rax, 408(%rsp)
	movq	%rcx, %rax
	subq	%r15, %rax
	movq	%rax, 600(%rsp)                 # 8-byte Spill
	movq	%rax, 416(%rsp)
	movq	%rcx, %rax
	subq	%r12, %rax
	movq	%rax, 592(%rsp)                 # 8-byte Spill
	movq	%rax, 424(%rsp)
	movabsq	$576460752303423484, %rax       # imm = 0x7FFFFFFFFFFFFFC
	subq	%r13, %rax
	movq	%rax, 584(%rsp)                 # 8-byte Spill
	movq	%rax, 432(%rsp)
	leaq	952(%rsp), %rdi
	leaq	800(%rsp), %rsi
	leaq	368(%rsp), %rdx
	callq	p521_fe_impl_mul
	movq	952(%rsp), %rbx
	movq	960(%rsp), %r14
	movq	968(%rsp), %r13
	movq	976(%rsp), %r12
	movq	984(%rsp), %r15
	movq	992(%rsp), %rsi
	movq	1000(%rsp), %rdx
	movq	1008(%rsp), %rcx
	movq	1016(%rsp), %rax
	addq	440(%rsp), %rbx
	addq	448(%rsp), %r14
	addq	456(%rsp), %r13
	addq	464(%rsp), %r12
	addq	472(%rsp), %r15
	addq	480(%rsp), %rsi
	movq	%rsi, 16(%rsp)                  # 8-byte Spill
	addq	488(%rsp), %rdx
	movq	%rdx, 160(%rsp)                 # 8-byte Spill
	addq	496(%rsp), %rcx
	movq	%rcx, 168(%rsp)                 # 8-byte Spill
	addq	504(%rsp), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	leaq	512(%rsp), %rdi
	leaq	1168(%rsp), %rsi
	callq	p521_fe_impl_sqr
	movq	512(%rsp), %rax
	leaq	(%rax,%rax,2), %rcx
	movq	520(%rsp), %rdx
	movq	%rcx, 512(%rsp)
	movabsq	$2305843009213693944, %rax      # imm = 0x1FFFFFFFFFFFFFF8
	addq	%rax, %rbx
	subq	%rcx, %rbx
	leaq	(%rdx,%rdx,2), %rcx
	movq	%rcx, 520(%rsp)
	addq	%rax, %r14
	subq	%rcx, %r14
	movq	528(%rsp), %rcx
	leaq	(%rcx,%rcx,2), %rcx
	movq	%rcx, 528(%rsp)
	addq	%rax, %r13
	subq	%rcx, %r13
	movq	536(%rsp), %rcx
	leaq	(%rcx,%rcx,2), %rcx
	movq	%rcx, 536(%rsp)
	addq	%rax, %r12
	subq	%rcx, %r12
	movq	544(%rsp), %rcx
	leaq	(%rcx,%rcx,2), %rcx
	movq	%rcx, 544(%rsp)
	addq	%rax, %r15
	subq	%rcx, %r15
	movq	552(%rsp), %rcx
	leaq	(%rcx,%rcx,2), %rcx
	movq	%rcx, 552(%rsp)
	movq	16(%rsp), %rdx                  # 8-byte Reload
	addq	%rax, %rdx
	subq	%rcx, %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	560(%rsp), %rcx
	leaq	(%rcx,%rcx,2), %rcx
	movq	%rcx, 560(%rsp)
	movq	160(%rsp), %r11                 # 8-byte Reload
	addq	%rax, %r11
	subq	%rcx, %r11
	movq	%r11, 160(%rsp)                 # 8-byte Spill
	movq	168(%rsp), %r10                 # 8-byte Reload
	addq	%rax, %r10
	movq	568(%rsp), %rax
	leaq	(%rax,%rax,2), %rax
	movq	%rax, 568(%rsp)
	subq	%rax, %r10
	movq	%r10, 168(%rsp)                 # 8-byte Spill
	movq	24(%rsp), %r9                   # 8-byte Reload
	movabsq	$1152921504606846972, %rax      # imm = 0xFFFFFFFFFFFFFFC
	addq	%rax, %r9
	movq	176(%rsp), %r8                  # 8-byte Reload
	movq	%r8, %rdx
	shrq	$57, %rdx
	addq	144(%rsp), %rdx                 # 8-byte Folded Reload
	movq	%rdx, %rax
	shrq	$58, %rax
	addq	152(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, %rcx
	orq	%rdx, %rcx
	movq	%rax, %rsi
	andq	%rdx, %rax
	movabsq	$144115188075855872, %rdi       # imm = 0x200000000000000
	decq	%rdi
	movq	%r8, %rdx
	andq	%rdi, %rdx
	movq	%rdi, 288(%rsp)                 # 8-byte Spill
	shrq	$58, %rsi
	addq	48(%rsp), %rsi                  # 8-byte Folded Reload
	orq	%rsi, %rcx
	andq	%rsi, %rax
	shrq	$58, %rsi
	addq	56(%rsp), %rsi                  # 8-byte Folded Reload
	orq	%rsi, %rcx
	andq	%rsi, %rax
	shrq	$58, %rsi
	addq	8(%rsp), %rsi                   # 8-byte Folded Reload
	orq	%rsi, %rcx
	andq	%rsi, %rax
	shrq	$58, %rsi
	addq	232(%rsp), %rsi                 # 8-byte Folded Reload
	orq	%rsi, %rcx
	andq	%rsi, %rax
	shrq	$58, %rsi
	addq	200(%rsp), %rsi                 # 8-byte Folded Reload
	orq	%rsi, %rcx
	andq	%rsi, %rax
	shrq	$58, %rsi
	addq	208(%rsp), %rsi                 # 8-byte Folded Reload
	orq	%rsi, %rcx
	andq	%rsi, %rax
	shrq	$58, %rsi
	addq	%rdx, %rsi
	movq	576(%rsp), %rdx
	leaq	(%rdx,%rdx,2), %rdx
	subq	%rdx, %r9
	addq	$-4, %r9
	movq	%r9, 24(%rsp)                   # 8-byte Spill
	movabsq	$288230376151711743, %r8        # imm = 0x3FFFFFFFFFFFFFF
	andq	%r8, %rcx
	orq	%rsi, %rcx
	notq	%rax
	sete	%cl
	andq	%r8, %rax
	xorq	%rdi, %rsi
	orq	%rax, %rsi
	movq	%rdx, 576(%rsp)
	sete	%al
	orb	%cl, %al
	movq	%rbx, 440(%rsp)
	movq	%r14, 448(%rsp)
	movq	%r13, 456(%rsp)
	movq	%r12, 464(%rsp)
	movq	%r15, 472(%rsp)
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	%rcx, 480(%rsp)
	movq	%r11, 488(%rsp)
	movq	%r10, 496(%rsp)
	movq	%r9, 504(%rsp)
	movq	184(%rsp), %rcx                 # 8-byte Reload
	addq	800(%rsp), %rcx
	movq	%rcx, 184(%rsp)                 # 8-byte Spill
	movq	192(%rsp), %rcx                 # 8-byte Reload
	addq	808(%rsp), %rcx
	movq	%rcx, 192(%rsp)                 # 8-byte Spill
	movq	32(%rsp), %rcx                  # 8-byte Reload
	addq	816(%rsp), %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	616(%rsp), %r10                 # 8-byte Reload
	addq	824(%rsp), %r10
	movq	40(%rsp), %rcx                  # 8-byte Reload
	addq	832(%rsp), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	608(%rsp), %rdi                 # 8-byte Reload
	addq	840(%rsp), %rdi
	movq	600(%rsp), %r8                  # 8-byte Reload
	addq	848(%rsp), %r8
	movq	592(%rsp), %r9                  # 8-byte Reload
	addq	856(%rsp), %r9
	movq	584(%rsp), %r11                 # 8-byte Reload
	addq	864(%rsp), %r11
	movq	136(%rsp), %rsi                 # 8-byte Reload
	addq	%rsi, %rsi
	movzbl	%al, %eax
	movl	%eax, 136(%rsp)                 # 4-byte Spill
	xorl	$1, %eax
	movl	%eax, 296(%rsp)
	movslq	296(%rsp), %rcx
	leaq	-1(%rcx), %rdx
	negq	%rcx
	andq	%rdx, %rsi
	andq	%rcx, %rbx
	orq	%rsi, %rbx
	movq	%rbx, 880(%rsp)
	movq	216(%rsp), %rsi                 # 8-byte Reload
	addq	%rsi, %rsi
	andq	%rdx, %rsi
	andq	%rcx, %r14
	orq	%rsi, %r14
	movq	%r14, 888(%rsp)
	movq	224(%rsp), %rsi                 # 8-byte Reload
	addq	%rsi, %rsi
	andq	%rdx, %rsi
	andq	%rcx, %r13
	orq	%rsi, %r13
	movq	%r13, 896(%rsp)
	movq	240(%rsp), %rsi                 # 8-byte Reload
	addq	%rsi, %rsi
	andq	%rdx, %rsi
	andq	%rcx, %r12
	orq	%rsi, %r12
	movq	%r12, 904(%rsp)
	movq	248(%rsp), %rsi                 # 8-byte Reload
	addq	%rsi, %rsi
	andq	%rdx, %rsi
	andq	%rcx, %r15
	orq	%rsi, %r15
	movq	%r15, 912(%rsp)
	movq	256(%rsp), %rsi                 # 8-byte Reload
	addq	%rsi, %rsi
	andq	%rdx, %rsi
	movq	16(%rsp), %rbx                  # 8-byte Reload
	andq	%rcx, %rbx
	orq	%rsi, %rbx
	movq	%rbx, 920(%rsp)
	movq	264(%rsp), %rsi                 # 8-byte Reload
	addq	%rsi, %rsi
	andq	%rdx, %rsi
	movq	160(%rsp), %rbx                 # 8-byte Reload
	andq	%rcx, %rbx
	orq	%rsi, %rbx
	movq	%rbx, 928(%rsp)
	movq	272(%rsp), %rsi                 # 8-byte Reload
	addq	%rsi, %rsi
	andq	%rdx, %rsi
	movq	168(%rsp), %rbx                 # 8-byte Reload
	andq	%rcx, %rbx
	orq	%rsi, %rbx
	movq	%rbx, 936(%rsp)
	movq	280(%rsp), %rsi                 # 8-byte Reload
	addq	%rsi, %rsi
	andq	%rdx, %rsi
	andq	24(%rsp), %rcx                  # 8-byte Folded Reload
	orq	%rsi, %rcx
	movq	%rcx, 944(%rsp)
	movl	%eax, 296(%rsp)
	movslq	296(%rsp), %rax
	leaq	-1(%rax), %rcx
	negq	%rax
	movq	184(%rsp), %rsi                 # 8-byte Reload
	andq	%rcx, %rsi
	movq	144(%rsp), %r13                 # 8-byte Reload
	movq	%r13, %rdx
	andq	%rax, %rdx
	orq	%rsi, %rdx
	movq	%rdx, 368(%rsp)
	movq	192(%rsp), %rsi                 # 8-byte Reload
	andq	%rcx, %rsi
	movq	152(%rsp), %r12                 # 8-byte Reload
	movq	%r12, %rdx
	andq	%rax, %rdx
	orq	%rsi, %rdx
	movq	%rdx, 376(%rsp)
	movq	32(%rsp), %rsi                  # 8-byte Reload
	andq	%rcx, %rsi
	movq	48(%rsp), %rdx                  # 8-byte Reload
	andq	%rax, %rdx
	orq	%rsi, %rdx
	movq	%rdx, 384(%rsp)
	andq	%rcx, %r10
	movq	56(%rsp), %rdx                  # 8-byte Reload
	andq	%rax, %rdx
	orq	%r10, %rdx
	movq	%rdx, 392(%rsp)
	movq	40(%rsp), %r10                  # 8-byte Reload
	andq	%rcx, %r10
	movq	8(%rsp), %rdx                   # 8-byte Reload
	andq	%rax, %rdx
	orq	%r10, %rdx
	movq	%rdx, 400(%rsp)
	andq	%rcx, %rdi
	movq	232(%rsp), %r15                 # 8-byte Reload
	movq	%r15, %rdx
	andq	%rax, %rdx
	orq	%rdi, %rdx
	movq	%rdx, 408(%rsp)
	andq	%rcx, %r8
	movq	200(%rsp), %rdx                 # 8-byte Reload
	andq	%rax, %rdx
	orq	%r8, %rdx
	movq	%rdx, 416(%rsp)
	andq	%rcx, %r9
	movq	208(%rsp), %rdx                 # 8-byte Reload
	andq	%rax, %rdx
	orq	%r9, %rdx
	movq	%rdx, 424(%rsp)
	andq	%rcx, %r11
	andq	176(%rsp), %rax                 # 8-byte Folded Reload
	orq	%r11, %rax
	movq	%rax, 432(%rsp)
	leaq	296(%rsp), %rbx
	movq	%rbx, %rdi
	leaq	368(%rsp), %rsi
	callq	p521_fe_impl_sqr
	movabsq	$3458764513820540916, %rax      # imm = 0x2FFFFFFFFFFFFFF4
	movq	%rax, %rcx
	subq	688(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rcx, 720(%rsp)
	movq	%rax, %rcx
	subq	680(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rcx, 728(%rsp)
	movq	%rax, %rcx
	subq	672(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rcx, 736(%rsp)
	movq	%rax, %rcx
	subq	664(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rcx, 744(%rsp)
	movq	%rax, %rcx
	subq	656(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rcx, 752(%rsp)
	movq	%rax, %rcx
	subq	648(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rcx, 760(%rsp)
	movq	%rax, %rcx
	subq	640(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rcx, 768(%rsp)
	subq	632(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 776(%rsp)
	movabsq	$1729382256910270452, %rax      # imm = 0x17FFFFFFFFFFFFF4
	subq	624(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 784(%rsp)
	leaq	720(%rsp), %rdi
	movq	%rdi, %rsi
	movq	%rbx, %rdx
	callq	p521_fe_impl_mul
	movq	%rbx, %rdi
	movq	%rbx, %rsi
	callq	p521_fe_impl_sqr
	movl	136(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 4(%rsp)
	movslq	4(%rsp), %r14
	leaq	-1(%r14), %rax
	negq	%r14
	movq	296(%rsp), %rcx
	andq	%rax, %rcx
	andq	%r14, %r13
	orq	%rcx, %r13
	movq	%r13, 144(%rsp)                 # 8-byte Spill
	movq	%r13, 296(%rsp)
	movq	304(%rsp), %rcx
	andq	%rax, %rcx
	andq	%r14, %r12
	orq	%rcx, %r12
	movq	%r12, 152(%rsp)                 # 8-byte Spill
	movq	%r12, 304(%rsp)
	movq	312(%rsp), %rcx
	andq	%rax, %rcx
	movq	48(%rsp), %rdx                  # 8-byte Reload
	andq	%r14, %rdx
	orq	%rcx, %rdx
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	movq	%rdx, 312(%rsp)
	movq	320(%rsp), %rcx
	andq	%rax, %rcx
	movq	56(%rsp), %rdx                  # 8-byte Reload
	andq	%r14, %rdx
	orq	%rcx, %rdx
	movq	%rdx, 56(%rsp)                  # 8-byte Spill
	movq	%rdx, 320(%rsp)
	movq	328(%rsp), %rcx
	andq	%rax, %rcx
	movq	8(%rsp), %rdx                   # 8-byte Reload
	andq	%r14, %rdx
	orq	%rcx, %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movq	%rdx, 328(%rsp)
	movq	336(%rsp), %rcx
	andq	%rax, %rcx
	movq	%r15, %rbx
	andq	%r14, %rbx
	orq	%rcx, %rbx
	movq	%rbx, 336(%rsp)
	movq	344(%rsp), %rcx
	andq	%rax, %rcx
	movq	200(%rsp), %r13                 # 8-byte Reload
	andq	%r14, %r13
	orq	%rcx, %r13
	movq	%r13, 344(%rsp)
	movq	352(%rsp), %rcx
	andq	%rax, %rcx
	movq	208(%rsp), %r12                 # 8-byte Reload
	andq	%r14, %r12
	orq	%rcx, %r12
	movq	%r12, 352(%rsp)
	andq	360(%rsp), %rax
	andq	176(%rsp), %r14                 # 8-byte Folded Reload
	orq	%rax, %r14
	leaq	880(%rsp), %rsi
	leaq	64(%rsp), %r15
	movq	%r15, %rdi
	callq	p521_fe_impl_sqr
	leaq	144(%rbp), %rdi
	movq	696(%rsp), %rsi                 # 8-byte Reload
	leaq	368(%rsp), %rdx
	callq	p521_fe_impl_mul
	movq	784(%rsp), %rax
	movq	128(%rsp), %rcx
	addq	%rax, %rcx
	movq	%rcx, 128(%rsp)
	movdqa	720(%rsp), %xmm2
	movdqa	736(%rsp), %xmm3
	movdqa	752(%rsp), %xmm4
	movdqa	768(%rsp), %xmm0
	movdqa	64(%rsp), %xmm1
	paddq	%xmm2, %xmm1
	movdqa	%xmm1, 64(%rsp)
	paddq	%xmm1, %xmm1
	paddq	%xmm2, %xmm1
	movdqa	80(%rsp), %xmm2
	paddq	%xmm3, %xmm2
	movdqa	%xmm2, 80(%rsp)
	paddq	%xmm2, %xmm2
	paddq	%xmm3, %xmm2
	movdqa	96(%rsp), %xmm3
	paddq	%xmm4, %xmm3
	movdqa	%xmm3, 96(%rsp)
	paddq	%xmm3, %xmm3
	paddq	%xmm4, %xmm3
	movdqa	112(%rsp), %xmm4
	paddq	%xmm0, %xmm4
	movdqa	%xmm4, 112(%rsp)
	paddq	%xmm4, %xmm4
	movq	%rcx, 64(%rbp)
	movaps	112(%rsp), %xmm5
	movups	%xmm5, 48(%rbp)
	movaps	96(%rsp), %xmm5
	movups	%xmm5, 32(%rbp)
	movaps	80(%rsp), %xmm5
	movups	%xmm5, 16(%rbp)
	movaps	64(%rsp), %xmm5
	movups	%xmm5, (%rbp)
	movdqa	%xmm1, 64(%rsp)
	movdqa	%xmm2, 80(%rsp)
	movdqa	%xmm3, 96(%rsp)
	paddq	%xmm0, %xmm4
	movdqa	%xmm4, 112(%rsp)
	leaq	(%rax,%rcx,2), %rax
	movq	%rax, 128(%rsp)
	movq	%r15, %rdi
	movq	%r15, %rsi
	leaq	880(%rsp), %rdx
	callq	p521_fe_impl_mul
	movq	144(%rsp), %rax                 # 8-byte Reload
	addq	64(%rsp), %rax
	movabsq	$4035225266123964402, %r15      # imm = 0x37FFFFFFFFFFFFF2
	movq	%r15, %r11
	subq	%rax, %r11
	movl	%r11d, %eax
	andl	$1, %eax
	negq	%rax
	movq	%rax, %rcx
	movabsq	$288230376151711743, %rdx       # imm = 0x3FFFFFFFFFFFFFF
	andq	%rdx, %rcx
	movq	152(%rsp), %rdx                 # 8-byte Reload
	addq	72(%rsp), %rdx
	movq	%rcx, %r10
	subq	%rdx, %r10
	movq	48(%rsp), %rdx                  # 8-byte Reload
	addq	80(%rsp), %rdx
	movq	%rcx, %r9
	subq	%rdx, %r9
	movq	56(%rsp), %rdx                  # 8-byte Reload
	addq	88(%rsp), %rdx
	movq	%rcx, %r8
	subq	%rdx, %r8
	movq	8(%rsp), %rdx                   # 8-byte Reload
	addq	96(%rsp), %rdx
	movq	%rcx, %rdi
	subq	%rdx, %rdi
	addq	104(%rsp), %rbx
	movq	%rcx, %rsi
	subq	%rbx, %rsi
	addq	112(%rsp), %r13
	movq	%rcx, %rbx
	subq	%r13, %rbx
	addq	120(%rsp), %r12
	addq	%rcx, %r11
	subq	%r12, %rcx
	addq	128(%rsp), %r14
	andq	288(%rsp), %rax                 # 8-byte Folded Reload
	subq	%r14, %rax
	shrq	%r11
	leaq	(%r10,%r15), %r14
	andl	$1, %r10d
	shlq	$57, %r10
	addq	%r11, %r10
	shrq	%r14
	leaq	(%r9,%r15), %r11
	andl	$1, %r9d
	shlq	$57, %r9
	addq	%r14, %r9
	shrq	%r11
	leaq	(%r8,%r15), %r14
	andl	$1, %r8d
	shlq	$57, %r8
	addq	%r11, %r8
	shrq	%r14
	leaq	(%rdi,%r15), %r11
	andl	$1, %edi
	shlq	$57, %rdi
	addq	%r14, %rdi
	shrq	%r11
	leaq	(%rsi,%r15), %r14
	andl	$1, %esi
	shlq	$57, %rsi
	addq	%r11, %rsi
	shrq	%r14
	leaq	(%rbx,%r15), %r11
	andl	$1, %ebx
	shlq	$57, %rbx
	addq	%r14, %rbx
	addq	%rcx, %r15
	shrq	%r11
	andl	$1, %ecx
	shlq	$57, %rcx
	addq	%r11, %rcx
	movabsq	$2017612633061982194, %r11      # imm = 0x1BFFFFFFFFFFFFF2
	addq	%rax, %r11
	movq	%r10, 72(%rbp)
	movq	%r9, 80(%rbp)
	movq	%r8, 88(%rbp)
	movq	%rdi, 96(%rbp)
	movq	%rsi, 104(%rbp)
	movq	%rbx, 112(%rbp)
	movq	%rcx, 120(%rbp)
	shrq	%r15
	andl	$1, %eax
	shlq	$57, %rax
	addq	%r15, %rax
	movq	%rax, 128(%rbp)
	shrq	%r11
	movq	%r11, 136(%rbp)
	movq	704(%rsp), %rdx                 # 8-byte Reload
	movl	216(%rdx), %edx
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	movl	%edx, 4(%rsp)
	movslq	4(%rsp), %r14
	leaq	-1(%r14), %r15
	negq	%r14
	movq	(%rbp), %r12
	andq	%r15, %r12
	movq	712(%rsp), %rdx                 # 8-byte Reload
	movq	(%rdx), %r13
	andq	%r14, %r13
	orq	%r12, %r13
	movq	%r13, (%rbp)
	movq	8(%rbp), %r12
	andq	%r15, %r12
	movq	8(%rdx), %r13
	andq	%r14, %r13
	orq	%r12, %r13
	movq	%r13, 8(%rbp)
	movq	16(%rbp), %r12
	andq	%r15, %r12
	movq	16(%rdx), %r13
	andq	%r14, %r13
	orq	%r12, %r13
	movq	%r13, 16(%rbp)
	movq	24(%rbp), %r12
	andq	%r15, %r12
	movq	24(%rdx), %r13
	andq	%r14, %r13
	orq	%r12, %r13
	movq	%r13, 24(%rbp)
	movq	32(%rbp), %r12
	andq	%r15, %r12
	movq	32(%rdx), %r13
	andq	%r14, %r13
	orq	%r12, %r13
	movq	%r13, 32(%rbp)
	movq	40(%rbp), %r12
	andq	%r15, %r12
	movq	40(%rdx), %r13
	andq	%r14, %r13
	orq	%r12, %r13
	movq	%r13, 40(%rbp)
	movq	48(%rbp), %r12
	andq	%r15, %r12
	movq	48(%rdx), %r13
	andq	%r14, %r13
	orq	%r12, %r13
	movq	%r13, 48(%rbp)
	movq	56(%rbp), %r12
	andq	%r15, %r12
	movq	56(%rdx), %r13
	andq	%r14, %r13
	orq	%r12, %r13
	movq	%r13, 56(%rbp)
	andq	64(%rbp), %r15
	movq	%rdx, %r13
	andq	64(%rdx), %r14
	orq	%r15, %r14
	movq	%r14, 64(%rbp)
	movl	8(%rsp), %edx                   # 4-byte Reload
	movl	%edx, 4(%rsp)
	movslq	4(%rsp), %r14
	leaq	-1(%r14), %r15
	negq	%r14
	andq	%r15, %r10
	movq	72(%r13), %r12
	andq	%r14, %r12
	orq	%r10, %r12
	movq	%r12, 72(%rbp)
	andq	%r15, %r9
	movq	80(%r13), %r10
	andq	%r14, %r10
	orq	%r9, %r10
	movq	%r10, 80(%rbp)
	andq	%r15, %r8
	movq	88(%r13), %r9
	andq	%r14, %r9
	orq	%r8, %r9
	movq	%r9, 88(%rbp)
	andq	%r15, %rdi
	movq	96(%r13), %r8
	andq	%r14, %r8
	orq	%rdi, %r8
	movq	%r8, 96(%rbp)
	andq	%r15, %rsi
	movq	104(%r13), %rdi
	andq	%r14, %rdi
	orq	%rsi, %rdi
	movq	%rdi, 104(%rbp)
	andq	%r15, %rbx
	movq	112(%r13), %rsi
	andq	%r14, %rsi
	orq	%rbx, %rsi
	movq	%rsi, 112(%rbp)
	andq	%r15, %rcx
	movq	120(%r13), %rdx
	andq	%r14, %rdx
	orq	%rcx, %rdx
	movq	%rdx, 120(%rbp)
	andq	%r15, %rax
	movq	128(%r13), %rcx
	andq	%r14, %rcx
	orq	%rax, %rcx
	movq	%rcx, 128(%rbp)
	andq	%r15, %r11
	andq	136(%r13), %r14
	orq	%r11, %r14
	movq	%r14, 136(%rbp)
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	%eax, 4(%rsp)
	movslq	4(%rsp), %rcx
	leaq	-1(%rcx), %rax
	movq	144(%rbp), %rdx
	andq	%rax, %rdx
	andl	$1, %ecx
	orq	%rdx, %rcx
	movq	%rcx, 144(%rbp)
	movq	152(%rbp), %r9
	andq	%rax, %r9
	movq	%r9, 152(%rbp)
	movq	160(%rbp), %r15
	andq	%rax, %r15
	movq	%r15, 160(%rbp)
	movq	168(%rbp), %r10
	andq	%rax, %r10
	movq	%r10, 168(%rbp)
	movq	176(%rbp), %r8
	andq	%rax, %r8
	movq	%r8, 176(%rbp)
	movq	184(%rbp), %rdi
	andq	%rax, %rdi
	movq	%rdi, 184(%rbp)
	movq	192(%rbp), %rsi
	andq	%rax, %rsi
	movq	%rsi, 192(%rbp)
	movq	200(%rbp), %rdx
	andq	%rax, %rdx
	movq	%rdx, 200(%rbp)
	andq	208(%rbp), %rax
	movq	%rax, %r11
	shrq	$57, %r11
	addq	%rcx, %r11
	movq	%r11, %rcx
	shrq	$58, %rcx
	addq	%r9, %rcx
	movq	%rcx, %r14
	shrq	$58, %r14
	addq	%r15, %r14
	movq	%rcx, %r9
	orq	%r11, %r9
	andq	%r11, %rcx
	orq	%r14, %r9
	andq	%r14, %rcx
	shrq	$58, %r14
	addq	%r10, %r14
	orq	%r14, %r9
	andq	%r14, %rcx
	shrq	$58, %r14
	addq	%r8, %r14
	orq	%r14, %r9
	andq	%r14, %rcx
	shrq	$58, %r14
	addq	%rdi, %r14
	orq	%r14, %r9
	andq	%r14, %rcx
	shrq	$58, %r14
	addq	%rsi, %r14
	orq	%r14, %r9
	andq	%r14, %rcx
	shrq	$58, %r14
	addq	%rdx, %r14
	movq	%rax, 208(%rbp)
	movq	288(%rsp), %rdx                 # 8-byte Reload
	andq	%rdx, %rax
	orq	%r14, %r9
	andq	%r14, %rcx
	shrq	$58, %r14
	addq	%rax, %r14
	movabsq	$288230376151711743, %rsi       # imm = 0x3FFFFFFFFFFFFFF
	andq	%rsi, %r9
	orq	%r14, %r9
	notq	%rcx
	sete	%al
	andq	%rsi, %rcx
	xorq	%rdx, %r14
	orq	%rcx, %r14
	sete	%cl
	orb	%al, %cl
	movzbl	%cl, %eax
	movl	%eax, 216(%rbp)
	addq	$1240, %rsp                     # imm = 0x4D8
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	p521_gej_add_ge, .Lfunc_end1-p521_gej_add_ge
	.cfi_endproc
                                        # -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function p521_fe_impl_sqr
.LCPI2_0:
	.quad	288230376151711743              # 0x3ffffffffffffff
	.quad	288230376151711743              # 0x3ffffffffffffff
	.text
	.p2align	4, 0x90
	.type	p521_fe_impl_sqr,@function
p521_fe_impl_sqr:                       # @p521_fe_impl_sqr
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$64, %rsp
	.cfi_def_cfa_offset 120
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	(%rsi), %rcx
	movq	8(%rsi), %rdx
	movq	%rdx, -120(%rsp)                # 8-byte Spill
	movq	16(%rsi), %rax
	movq	%rax, -112(%rsp)                # 8-byte Spill
	movq	24(%rsi), %r10
	movq	%r10, -96(%rsp)                 # 8-byte Spill
	movq	56(%rsi), %r14
	movq	64(%rsi), %rbx
	leaq	(,%rdx,4), %r8
	leaq	(,%rax,4), %r11
	movq	%r11, -80(%rsp)                 # 8-byte Spill
	movq	%rcx, %rax
	mulq	%rcx
	movq	%rdx, -16(%rsp)                 # 8-byte Spill
	movq	%rax, -24(%rsp)                 # 8-byte Spill
	movq	%rbx, %rax
	movq	%rbx, (%rsp)                    # 8-byte Spill
	mulq	%r8
	movq	%rdx, -104(%rsp)                # 8-byte Spill
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	movq	%r14, %rax
	movq	%r14, -64(%rsp)                 # 8-byte Spill
	mulq	%r11
	movq	%rax, %r13
	movq	%rdx, %r12
	movq	48(%rsi), %r11
	leaq	(,%r10,4), %r15
	movq	%r11, %rax
	movq	%r11, 8(%rsp)                   # 8-byte Spill
	mulq	%r15
	movq	%r15, -128(%rsp)                # 8-byte Spill
	movq	%rax, %rbp
	movq	%rdx, %r8
	movq	32(%rsi), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	40(%rsi), %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	leaq	(,%rax,4), %r10
	movq	%r10, %rax
	movq	%r10, -72(%rsp)                 # 8-byte Spill
	mulq	%rdx
	movq	%rdx, %r9
	addq	-24(%rsp), %rax                 # 8-byte Folded Reload
	adcq	-16(%rsp), %r9                  # 8-byte Folded Reload
	addq	%rbp, %rax
	adcq	%r8, %r9
	addq	%r13, %rax
	adcq	%r12, %r9
	addq	-8(%rsp), %rax                  # 8-byte Folded Reload
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	adcq	-104(%rsp), %r9                 # 8-byte Folded Reload
	addq	%rcx, %rcx
	movq	%rcx, -104(%rsp)                # 8-byte Spill
	movq	%r9, %r12
	shldq	$6, %rax, %r9
	movq	%rcx, %rax
	mulq	-120(%rsp)                      # 8-byte Folded Reload
	movq	%rdx, %rcx
	movq	%rax, %r8
	movq	%rbx, %rax
	mulq	-80(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, -80(%rsp)                 # 8-byte Spill
	movq	%rax, %rsi
	movq	%r14, %rax
	mulq	%r15
	movq	%rax, %rbx
	movq	%rdx, %r14
	shrq	$58, %r12
	movq	%r11, %rax
	mulq	%r10
	movq	%rax, %r10
	movq	%rdx, %r13
	movq	16(%rsp), %rbp                  # 8-byte Reload
	leaq	(,%rbp,2), %rax
	mulq	%rbp
	addq	%r8, %r10
	adcq	%rcx, %r13
	addq	%rax, %r10
	adcq	%rdx, %r13
	addq	%rbx, %r10
	adcq	%r14, %r13
	addq	%rsi, %r10
	adcq	-80(%rsp), %r13                 # 8-byte Folded Reload
	addq	%r9, %r10
	adcq	%r12, %r13
	movq	%r13, %rax
	shldq	$6, %r10, %r13
	movq	%r13, -24(%rsp)                 # 8-byte Spill
	shrq	$58, %rax
	movq	%rax, -16(%rsp)                 # 8-byte Spill
	movabsq	$288230376151711743, %rax       # imm = 0x3FFFFFFFFFFFFFF
	andq	%rax, %r10
	movq	%r10, -80(%rsp)                 # 8-byte Spill
	movq	-112(%rsp), %r12                # 8-byte Reload
	movq	%r12, %rax
	movq	-104(%rsp), %r10                # 8-byte Reload
	mulq	%r10
	movq	%rdx, %rsi
	movq	%rax, %r8
	movq	-120(%rsp), %rax                # 8-byte Reload
	mulq	%rax
	movq	%rdx, %rcx
	movq	%rax, %r11
	addq	%r8, %r11
	adcq	%rsi, %rcx
	movq	(%rsp), %r15                    # 8-byte Reload
	movq	%r15, %rax
	mulq	-128(%rsp)                      # 8-byte Folded Reload
	movq	%rdx, %rsi
	movq	%rax, %r8
	movq	-64(%rsp), %r13                 # 8-byte Reload
	movq	%r13, %rax
	mulq	-72(%rsp)                       # 8-byte Folded Reload
	movq	%rax, %rbx
	movq	%rdx, %r14
	leaq	(,%rbp,4), %rax
	movq	%rax, -128(%rsp)                # 8-byte Spill
	movq	8(%rsp), %r9                    # 8-byte Reload
	mulq	%r9
	movq	%rdx, %rbp
	addq	%r11, %rax
	adcq	%rcx, %rbp
	addq	%rbx, %rax
	adcq	%r14, %rbp
	addq	%r8, %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	adcq	%rsi, %rbp
	movq	-120(%rsp), %rax                # 8-byte Reload
	leaq	(%rax,%rax), %rcx
	movq	%rcx, -120(%rsp)                # 8-byte Spill
	movq	-96(%rsp), %rbx                 # 8-byte Reload
	movq	%rbx, %rax
	mulq	%r10
	movq	%rdx, %rsi
	movq	%rax, %r8
	movq	%rcx, %rax
	mulq	%r12
	movq	%rdx, %rcx
	movq	%rax, %r10
	addq	%r8, %r10
	adcq	%rsi, %rcx
	movq	%r15, %rax
	mulq	-72(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, %rsi
	movq	%rax, %r8
	movq	%r13, %rax
	mulq	-128(%rsp)                      # 8-byte Folded Reload
	movq	%rax, %r15
	movq	%rdx, %r14
	movq	%r9, %r12
	leaq	(%r9,%r9), %rax
	mulq	%r9
	addq	%r10, %r15
	adcq	%rcx, %r14
	addq	%rax, %r15
	adcq	%rdx, %r14
	addq	%r8, %r15
	movq	%r15, 48(%rsp)                  # 8-byte Spill
	adcq	%rsi, %r14
	movq	%r14, -72(%rsp)                 # 8-byte Spill
	movq	24(%rsp), %r11                  # 8-byte Reload
	movq	%r11, %rax
	movq	-104(%rsp), %r8                 # 8-byte Reload
	mulq	%r8
	movq	%rdx, -32(%rsp)                 # 8-byte Spill
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	movq	%rbx, %rax
	mulq	-120(%rsp)                      # 8-byte Folded Reload
	movq	%rdx, %rbx
	movq	%rax, %r14
	movq	-112(%rsp), %rax                # 8-byte Reload
	mulq	%rax
	movq	%rdx, %r15
	movq	%rax, %rsi
	movq	(%rsp), %r13                    # 8-byte Reload
	movq	%r13, %rax
	mulq	-128(%rsp)                      # 8-byte Folded Reload
	movq	%rax, %r9
	movq	%rdx, -128(%rsp)                # 8-byte Spill
	leaq	(,%r12,4), %rcx
	movq	%rcx, %rax
	movq	-64(%rsp), %r10                 # 8-byte Reload
	mulq	%r10
	addq	%r14, %rsi
	adcq	%rbx, %r15
	addq	-88(%rsp), %rsi                 # 8-byte Folded Reload
	adcq	-32(%rsp), %r15                 # 8-byte Folded Reload
	addq	%rax, %rsi
	adcq	%rdx, %r15
	addq	%r9, %rsi
	movq	%rsi, -32(%rsp)                 # 8-byte Spill
	adcq	-128(%rsp), %r15                # 8-byte Folded Reload
	movq	%r15, -128(%rsp)                # 8-byte Spill
	movq	-112(%rsp), %rax                # 8-byte Reload
	leaq	(%rax,%rax), %rsi
	movq	%rsi, -112(%rsp)                # 8-byte Spill
	movq	16(%rsp), %r9                   # 8-byte Reload
	movq	%r9, %rax
	mulq	%r8
	movq	%rdx, -88(%rsp)                 # 8-byte Spill
	movq	%rax, %rbx
	movq	%r11, %rax
	movq	-120(%rsp), %r15                # 8-byte Reload
	mulq	%r15
	movq	%rdx, %r14
	movq	%rax, %r12
	movq	%rsi, %rax
	mulq	-96(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, %rsi
	movq	%rax, %r8
	movq	%r13, %rax
	mulq	%rcx
	movq	%rax, %rcx
	movq	%rdx, %r13
	leaq	(%r10,%r10), %rax
	mulq	%r10
	addq	%r12, %r8
	adcq	%r14, %rsi
	addq	%rbx, %r8
	adcq	-88(%rsp), %rsi                 # 8-byte Folded Reload
	addq	%rcx, %r8
	adcq	%r13, %rsi
	addq	%rax, %r8
	movq	%r8, 40(%rsp)                   # 8-byte Spill
	adcq	%rdx, %rsi
	movq	%rsi, -88(%rsp)                 # 8-byte Spill
	movq	8(%rsp), %r14                   # 8-byte Reload
	movq	%r14, %rax
	movq	-104(%rsp), %r10                # 8-byte Reload
	mulq	%r10
	movq	%rdx, -40(%rsp)                 # 8-byte Spill
	movq	%rax, -48(%rsp)                 # 8-byte Spill
	movq	%r9, %r11
	movq	%r9, %rax
	mulq	%r15
	movq	%rdx, -56(%rsp)                 # 8-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	24(%rsp), %r15                  # 8-byte Reload
	movq	%r15, %rax
	movq	-112(%rsp), %r13                # 8-byte Reload
	mulq	%r13
	movq	%rdx, %rsi
	movq	%rax, %rbx
	movq	-96(%rsp), %rax                 # 8-byte Reload
	mulq	%rax
	movq	%rax, %r12
	movq	%rdx, %r9
	movq	-64(%rsp), %rcx                 # 8-byte Reload
	leaq	(,%rcx,4), %rax
	movq	(%rsp), %r8                     # 8-byte Reload
	mulq	%r8
	addq	%rbx, %r12
	adcq	%rsi, %r9
	addq	32(%rsp), %r12                  # 8-byte Folded Reload
	adcq	-56(%rsp), %r9                  # 8-byte Folded Reload
	addq	-48(%rsp), %r12                 # 8-byte Folded Reload
	adcq	-40(%rsp), %r9                  # 8-byte Folded Reload
	addq	%rax, %r12
	adcq	%rdx, %r9
	movq	%rcx, %rax
	mulq	%r10
	movq	%rdx, -40(%rsp)                 # 8-byte Spill
	movq	%rax, -48(%rsp)                 # 8-byte Spill
	movq	%r14, %rax
	movq	-120(%rsp), %rsi                # 8-byte Reload
	mulq	%rsi
	movq	%rdx, -56(%rsp)                 # 8-byte Spill
	movq	%rax, %r10
	movq	%r11, %rax
	mulq	%r13
	movq	%rax, %r13
	movq	%rdx, %r11
	movq	-96(%rsp), %rax                 # 8-byte Reload
	leaq	(%rax,%rax), %rcx
	movq	%rcx, %rax
	mulq	%r15
	movq	%rax, %r14
	movq	%rdx, %rbx
	leaq	(%r8,%r8), %rax
	mulq	%r8
	addq	%r13, %r14
	adcq	%r11, %rbx
	addq	%r10, %r14
	adcq	-56(%rsp), %rbx                 # 8-byte Folded Reload
	addq	-48(%rsp), %r14                 # 8-byte Folded Reload
	adcq	-40(%rsp), %rbx                 # 8-byte Folded Reload
	addq	%rax, %r14
	adcq	%rdx, %rbx
	movq	%r8, %rax
	mulq	-104(%rsp)                      # 8-byte Folded Reload
	movq	%rdx, %r8
	movq	%rax, %r15
	movq	-64(%rsp), %rax                 # 8-byte Reload
	mulq	%rsi
	movq	%rdx, %rsi
	movq	%rax, -96(%rsp)                 # 8-byte Spill
	movq	8(%rsp), %rax                   # 8-byte Reload
	mulq	-112(%rsp)                      # 8-byte Folded Reload
	movq	%rdx, %r10
	movq	%rax, %r11
	movq	16(%rsp), %rax                  # 8-byte Reload
	mulq	%rcx
	movq	%rdx, %rcx
	movq	%rax, %r13
	movq	24(%rsp), %rax                  # 8-byte Reload
	mulq	%rax
	addq	%r13, %rax
	adcq	%rcx, %rdx
	addq	%r11, %rax
	adcq	%r10, %rdx
	addq	-96(%rsp), %rax                 # 8-byte Folded Reload
	adcq	%rsi, %rdx
	addq	%r15, %rax
	adcq	%r8, %rdx
	movabsq	$288230376151711741, %rcx       # imm = 0x3FFFFFFFFFFFFFD
	andq	-8(%rsp), %rcx                  # 8-byte Folded Reload
	movq	56(%rsp), %r13                  # 8-byte Reload
	addq	-24(%rsp), %r13                 # 8-byte Folded Reload
	adcq	-16(%rsp), %rbp                 # 8-byte Folded Reload
	movq	%rbp, %r10
	shldq	$6, %r13, %rbp
	shrq	$58, %r10
	addq	48(%rsp), %rbp                  # 8-byte Folded Reload
	adcq	-72(%rsp), %r10                 # 8-byte Folded Reload
	movq	%r10, %r15
	shldq	$6, %rbp, %r10
	shrq	$58, %r15
	addq	-32(%rsp), %r10                 # 8-byte Folded Reload
	adcq	-128(%rsp), %r15                # 8-byte Folded Reload
	movq	%rbp, %xmm0
	movq	%r15, %r11
	shldq	$6, %r10, %r15
	shrq	$58, %r11
	addq	40(%rsp), %r15                  # 8-byte Folded Reload
	adcq	-88(%rsp), %r11                 # 8-byte Folded Reload
	movq	%r13, %xmm1
	movq	%r11, %r8
	shldq	$6, %r15, %r11
	shrq	$58, %r8
	addq	%r12, %r11
	adcq	%r9, %r8
	movq	%r15, %xmm2
	movq	%r8, %rsi
	shldq	$6, %r11, %r8
	shrq	$58, %rsi
	addq	%r14, %r8
	adcq	%rbx, %rsi
	movq	%r10, %xmm5
	movq	%r8, %xmm4
	movq	%r11, %xmm3
	movq	%rsi, %r9
	shldq	$6, %r8, %rsi
	shrq	$58, %r9
	addq	%rax, %rsi
	adcq	%rdx, %r9
	movabsq	$144115188075855871, %rax       # imm = 0x1FFFFFFFFFFFFFF
	andq	%rsi, %rax
	movq	%r9, %rdx
	shldq	$7, %rsi, %r9
	shrq	$57, %rdx
	addq	%rcx, %r9
	adcq	$0, %rdx
	movabsq	$288230376151711743, %rcx       # imm = 0x3FFFFFFFFFFFFFF
	andq	%r9, %rcx
	shldq	$6, %r9, %rdx
	addq	-80(%rsp), %rdx                 # 8-byte Folded Reload
	punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
	movdqa	.LCPI2_0(%rip), %xmm0           # xmm0 = [288230376151711743,288230376151711743]
	pand	%xmm0, %xmm1
	movdqu	%xmm1, 16(%rdi)
	punpcklqdq	%xmm2, %xmm5            # xmm5 = xmm5[0],xmm2[0]
	pand	%xmm0, %xmm5
	movdqu	%xmm5, 32(%rdi)
	movq	%rcx, (%rdi)
	movq	%rdx, 8(%rdi)
	punpcklqdq	%xmm4, %xmm3            # xmm3 = xmm3[0],xmm4[0]
	pand	%xmm0, %xmm3
	movdqu	%xmm3, 48(%rdi)
	movq	%rax, 64(%rdi)
	addq	$64, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	p521_fe_impl_sqr, .Lfunc_end2-p521_fe_impl_sqr
	.cfi_endproc
                                        # -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function p521_fe_impl_mul
.LCPI3_0:
	.quad	288230376151711743              # 0x3ffffffffffffff
	.quad	288230376151711743              # 0x3ffffffffffffff
	.text
	.p2align	4, 0x90
	.type	p521_fe_impl_mul,@function
p521_fe_impl_mul:                       # @p521_fe_impl_mul
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$192, %rsp
	.cfi_def_cfa_offset 248
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rdx, %rcx
	movq	(%rsi), %r15
	movq	8(%rsi), %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movq	16(%rsi), %r9
	movq	%r9, 56(%rsp)                   # 8-byte Spill
	movq	(%rcx), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	56(%rcx), %r11
	movq	%r11, 16(%rsp)                  # 8-byte Spill
	movq	64(%rcx), %rbx
	movq	%rbx, -24(%rsp)                 # 8-byte Spill
	leaq	(%rdx,%rdx), %r8
	mulq	%r15
	movq	%r15, 48(%rsp)                  # 8-byte Spill
	movq	%rax, -120(%rsp)                # 8-byte Spill
	movq	%rdx, -112(%rsp)                # 8-byte Spill
	addq	%r9, %r9
	movq	%r9, 32(%rsp)                   # 8-byte Spill
	movq	%rbx, %rax
	mulq	%r8
	movq	%rdx, 128(%rsp)                 # 8-byte Spill
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	movq	%r11, %rax
	mulq	%r9
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	movq	%rdx, 120(%rsp)                 # 8-byte Spill
	movq	24(%rsi), %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movq	48(%rcx), %rax
	movq	%rax, -40(%rsp)                 # 8-byte Spill
	addq	%rdx, %rdx
	movq	%rdx, -8(%rsp)                  # 8-byte Spill
	mulq	%rdx
	movq	%rax, -104(%rsp)                # 8-byte Spill
	movq	%rdx, -128(%rsp)                # 8-byte Spill
	movq	32(%rsi), %rdx
	movq	%rdx, 144(%rsp)                 # 8-byte Spill
	movq	40(%rcx), %rax
	movq	%rax, -32(%rsp)                 # 8-byte Spill
	addq	%rdx, %rdx
	movq	%rdx, 80(%rsp)                  # 8-byte Spill
	mulq	%rdx
	movq	%rax, %rbp
	movq	%rdx, %r13
	movq	40(%rsi), %rdx
	movq	%rdx, 152(%rsp)                 # 8-byte Spill
	movq	32(%rcx), %rax
	movq	%rax, -16(%rsp)                 # 8-byte Spill
	leaq	(%rdx,%rdx), %r12
	mulq	%r12
	movq	%r12, 72(%rsp)                  # 8-byte Spill
	movq	%rax, %r8
	movq	%rdx, %r11
	movq	48(%rsi), %rdx
	movq	%rdx, 160(%rsp)                 # 8-byte Spill
	movq	24(%rcx), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	addq	%rdx, %rdx
	movq	%rdx, -48(%rsp)                 # 8-byte Spill
	mulq	%rdx
	movq	%rax, %r10
	movq	%rdx, %r9
	movq	56(%rsi), %rdx
	movq	%rdx, 168(%rsp)                 # 8-byte Spill
	movq	64(%rsi), %r14
	movq	%r14, 184(%rsp)                 # 8-byte Spill
	movq	16(%rcx), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	addq	%rdx, %rdx
	movq	%rdx, -56(%rsp)                 # 8-byte Spill
	mulq	%rdx
	movq	%rax, %rsi
	movq	%rdx, %rbx
	movq	8(%rcx), %rax
	leaq	(%r14,%r14), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, %r14
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	mulq	%rcx
	movq	%rdx, %rcx
	addq	-120(%rsp), %rax                # 8-byte Folded Reload
	adcq	-112(%rsp), %rcx                # 8-byte Folded Reload
	addq	%rsi, %rax
	adcq	%rbx, %rcx
	addq	%r10, %rax
	adcq	%r9, %rcx
	addq	%r8, %rax
	adcq	%r11, %rcx
	addq	%rbp, %rax
	adcq	%r13, %rcx
	addq	-104(%rsp), %rax                # 8-byte Folded Reload
	adcq	-128(%rsp), %rcx                # 8-byte Folded Reload
	addq	112(%rsp), %rax                 # 8-byte Folded Reload
	adcq	120(%rsp), %rcx                 # 8-byte Folded Reload
	addq	136(%rsp), %rax                 # 8-byte Folded Reload
	movq	%rax, 136(%rsp)                 # 8-byte Spill
	adcq	128(%rsp), %rcx                 # 8-byte Folded Reload
	movq	%rcx, %r11
	shrq	$58, %r11
	shldq	$6, %rax, %rcx
	movq	%r14, %rax
	mulq	%r15
	movq	%rdx, %rsi
	movq	%rax, %r8
	movq	24(%rsp), %rax                  # 8-byte Reload
	mulq	8(%rsp)                         # 8-byte Folded Reload
	movq	%rdx, %r10
	movq	%rax, %rbx
	addq	%r8, %rbx
	adcq	%rsi, %r10
	movq	-24(%rsp), %rax                 # 8-byte Reload
	mulq	32(%rsp)                        # 8-byte Folded Reload
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	mulq	-8(%rsp)                        # 8-byte Folded Reload
	movq	%rdx, 120(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	movq	-40(%rsp), %rax                 # 8-byte Reload
	movq	80(%rsp), %r15                  # 8-byte Reload
	mulq	%r15
	movq	%rdx, -112(%rsp)                # 8-byte Spill
	movq	%rax, -120(%rsp)                # 8-byte Spill
	movq	-32(%rsp), %rax                 # 8-byte Reload
	mulq	%r12
	movq	%rdx, -128(%rsp)                # 8-byte Spill
	movq	%rax, %r13
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movq	-48(%rsp), %r12                 # 8-byte Reload
	mulq	%r12
	movq	%rdx, %rbp
	movq	%rax, %rsi
	movq	(%rsp), %rax                    # 8-byte Reload
	mulq	-56(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, %r8
	movq	%rax, %r9
	movq	64(%rsp), %r14                  # 8-byte Reload
	movq	%r14, %rax
	mulq	40(%rsp)                        # 8-byte Folded Reload
	addq	%rbx, %rax
	adcq	%r10, %rdx
	addq	%r9, %rax
	adcq	%r8, %rdx
	addq	%rsi, %rax
	adcq	%rbp, %rdx
	addq	%r13, %rax
	adcq	-128(%rsp), %rdx                # 8-byte Folded Reload
	addq	-120(%rsp), %rax                # 8-byte Folded Reload
	adcq	-112(%rsp), %rdx                # 8-byte Folded Reload
	addq	112(%rsp), %rax                 # 8-byte Folded Reload
	adcq	120(%rsp), %rdx                 # 8-byte Folded Reload
	addq	128(%rsp), %rax                 # 8-byte Folded Reload
	adcq	32(%rsp), %rdx                  # 8-byte Folded Reload
	addq	%rcx, %rax
	adcq	%r11, %rdx
	movq	%rdx, %rsi
	shldq	$6, %rax, %rdx
	movq	%rdx, 120(%rsp)                 # 8-byte Spill
	movq	%rax, %r11
	movq	%r14, %rax
	movq	48(%rsp), %r14                  # 8-byte Reload
	mulq	%r14
	movq	%rdx, -120(%rsp)                # 8-byte Spill
	movq	%rax, -104(%rsp)                # 8-byte Spill
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	mulq	%rcx
	movq	%rdx, -72(%rsp)                 # 8-byte Spill
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	movq	24(%rsp), %rax                  # 8-byte Reload
	mulq	56(%rsp)                        # 8-byte Folded Reload
	movq	%rdx, %rbx
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	-24(%rsp), %rax                 # 8-byte Reload
	mulq	-8(%rsp)                        # 8-byte Folded Reload
	movq	%rdx, -8(%rsp)                  # 8-byte Spill
	movq	%rax, -112(%rsp)                # 8-byte Spill
	movq	16(%rsp), %rbp                  # 8-byte Reload
	movq	%rbp, %rax
	mulq	%r15
	movq	%rdx, -128(%rsp)                # 8-byte Spill
	movq	%rax, -64(%rsp)                 # 8-byte Spill
	movq	-40(%rsp), %rax                 # 8-byte Reload
	movq	72(%rsp), %r8                   # 8-byte Reload
	mulq	%r8
	movq	%rdx, -80(%rsp)                 # 8-byte Spill
	movq	%rax, -96(%rsp)                 # 8-byte Spill
	movq	-32(%rsp), %rax                 # 8-byte Reload
	mulq	%r12
	movq	%rax, 176(%rsp)                 # 8-byte Spill
	movq	%rdx, 104(%rsp)                 # 8-byte Spill
	shrq	$58, %rsi
	movq	%rsi, 112(%rsp)                 # 8-byte Spill
	movq	-16(%rsp), %rax                 # 8-byte Reload
	mulq	-56(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, %rsi
	movq	%rax, %r10
	movq	(%rsp), %r9                     # 8-byte Reload
	movq	%r9, %rax
	movq	40(%rsp), %r13                  # 8-byte Reload
	mulq	%r13
	movabsq	$288230376151711743, %r15       # imm = 0x3FFFFFFFFFFFFFF
	andq	%r15, %r11
	movq	%r11, 128(%rsp)                 # 8-byte Spill
	movq	32(%rsp), %r12                  # 8-byte Reload
	addq	-88(%rsp), %r12                 # 8-byte Folded Reload
	adcq	-72(%rsp), %rbx                 # 8-byte Folded Reload
	addq	-104(%rsp), %r12                # 8-byte Folded Reload
	adcq	-120(%rsp), %rbx                # 8-byte Folded Reload
	addq	%rax, %r12
	adcq	%rdx, %rbx
	addq	%r10, %r12
	adcq	%rsi, %rbx
	addq	176(%rsp), %r12                 # 8-byte Folded Reload
	adcq	104(%rsp), %rbx                 # 8-byte Folded Reload
	addq	-96(%rsp), %r12                 # 8-byte Folded Reload
	adcq	-80(%rsp), %rbx                 # 8-byte Folded Reload
	addq	-64(%rsp), %r12                 # 8-byte Folded Reload
	adcq	-128(%rsp), %rbx                # 8-byte Folded Reload
	addq	-112(%rsp), %r12                # 8-byte Folded Reload
	movq	%r12, 32(%rsp)                  # 8-byte Spill
	adcq	-8(%rsp), %rbx                  # 8-byte Folded Reload
	movq	%r9, %rax
	mulq	%r14
	movq	%rdx, -112(%rsp)                # 8-byte Spill
	movq	%rax, -128(%rsp)                # 8-byte Spill
	movq	64(%rsp), %rax                  # 8-byte Reload
	mulq	%rcx
	movq	%rdx, -104(%rsp)                # 8-byte Spill
	movq	%rax, -72(%rsp)                 # 8-byte Spill
	movq	96(%rsp), %r12                  # 8-byte Reload
	movq	%r12, %rax
	movq	56(%rsp), %r14                  # 8-byte Reload
	mulq	%r14
	movq	%rdx, -88(%rsp)                 # 8-byte Spill
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	movq	24(%rsp), %rax                  # 8-byte Reload
	mulq	88(%rsp)                        # 8-byte Folded Reload
	movq	%rdx, -8(%rsp)                  # 8-byte Spill
	movq	%rax, %r9
	movq	-24(%rsp), %rax                 # 8-byte Reload
	mulq	80(%rsp)                        # 8-byte Folded Reload
	movq	%rdx, -120(%rsp)                # 8-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	movq	%rbp, %rax
	mulq	%r8
	movq	%rdx, -64(%rsp)                 # 8-byte Spill
	movq	%rax, -80(%rsp)                 # 8-byte Spill
	movq	-40(%rsp), %rax                 # 8-byte Reload
	movq	-48(%rsp), %r11                 # 8-byte Reload
	mulq	%r11
	movq	%rdx, -96(%rsp)                 # 8-byte Spill
	movq	%rax, %rbp
	movq	-32(%rsp), %rax                 # 8-byte Reload
	movq	-56(%rsp), %rcx                 # 8-byte Reload
	mulq	%rcx
	movq	%rdx, %rsi
	movq	%rax, %r10
	movq	-16(%rsp), %r15                 # 8-byte Reload
	movq	%r15, %rax
	mulq	%r13
	addq	104(%rsp), %r9                  # 8-byte Folded Reload
	movq	-8(%rsp), %r8                   # 8-byte Reload
	adcq	-88(%rsp), %r8                  # 8-byte Folded Reload
	addq	-72(%rsp), %r9                  # 8-byte Folded Reload
	adcq	-104(%rsp), %r8                 # 8-byte Folded Reload
	addq	-128(%rsp), %r9                 # 8-byte Folded Reload
	adcq	-112(%rsp), %r8                 # 8-byte Folded Reload
	addq	%rax, %r9
	adcq	%rdx, %r8
	addq	%r10, %r9
	adcq	%rsi, %r8
	addq	%rbp, %r9
	adcq	-96(%rsp), %r8                  # 8-byte Folded Reload
	addq	-80(%rsp), %r9                  # 8-byte Folded Reload
	adcq	-64(%rsp), %r8                  # 8-byte Folded Reload
	addq	80(%rsp), %r9                   # 8-byte Folded Reload
	movq	%r9, 80(%rsp)                   # 8-byte Spill
	adcq	-120(%rsp), %r8                 # 8-byte Folded Reload
	movq	%r8, -8(%rsp)                   # 8-byte Spill
	movq	%r15, %rax
	movq	48(%rsp), %r9                   # 8-byte Reload
	mulq	%r9
	movq	%rdx, -112(%rsp)                # 8-byte Spill
	movq	%rax, -120(%rsp)                # 8-byte Spill
	movq	(%rsp), %rax                    # 8-byte Reload
	mulq	8(%rsp)                         # 8-byte Folded Reload
	movq	%rdx, -128(%rsp)                # 8-byte Spill
	movq	%rax, -104(%rsp)                # 8-byte Spill
	movq	64(%rsp), %rax                  # 8-byte Reload
	mulq	%r14
	movq	%rdx, -72(%rsp)                 # 8-byte Spill
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	movq	%r12, %rax
	movq	88(%rsp), %r15                  # 8-byte Reload
	mulq	%r15
	movq	%rdx, %r13
	movq	%rax, %rbp
	movq	24(%rsp), %rax                  # 8-byte Reload
	movq	144(%rsp), %r10                 # 8-byte Reload
	mulq	%r10
	movq	%rdx, %r12
	movq	%rax, %r14
	movq	-24(%rsp), %rax                 # 8-byte Reload
	mulq	72(%rsp)                        # 8-byte Folded Reload
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	movq	%rax, -64(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	mulq	%r11
	movq	%rdx, -80(%rsp)                 # 8-byte Spill
	movq	%rax, -96(%rsp)                 # 8-byte Spill
	movq	-40(%rsp), %rax                 # 8-byte Reload
	mulq	%rcx
	movq	%rdx, %rsi
	movq	%rax, %rcx
	movq	-32(%rsp), %r11                 # 8-byte Reload
	movq	%r11, %rax
	movq	40(%rsp), %r8                   # 8-byte Reload
	mulq	%r8
	addq	%rbp, %r14
	adcq	%r13, %r12
	addq	-88(%rsp), %r14                 # 8-byte Folded Reload
	adcq	-72(%rsp), %r12                 # 8-byte Folded Reload
	addq	-104(%rsp), %r14                # 8-byte Folded Reload
	adcq	-128(%rsp), %r12                # 8-byte Folded Reload
	addq	-120(%rsp), %r14                # 8-byte Folded Reload
	adcq	-112(%rsp), %r12                # 8-byte Folded Reload
	addq	%rax, %r14
	adcq	%rdx, %r12
	addq	%rcx, %r14
	adcq	%rsi, %r12
	addq	-96(%rsp), %r14                 # 8-byte Folded Reload
	adcq	-80(%rsp), %r12                 # 8-byte Folded Reload
	addq	-64(%rsp), %r14                 # 8-byte Folded Reload
	adcq	72(%rsp), %r12                  # 8-byte Folded Reload
	movq	%r12, 72(%rsp)                  # 8-byte Spill
	movq	%r11, %rax
	mulq	%r9
	movq	%rdx, -112(%rsp)                # 8-byte Spill
	movq	%rax, -120(%rsp)                # 8-byte Spill
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movq	8(%rsp), %r9                    # 8-byte Reload
	mulq	%r9
	movq	%rdx, -128(%rsp)                # 8-byte Spill
	movq	%rax, -104(%rsp)                # 8-byte Spill
	movq	(%rsp), %r13                    # 8-byte Reload
	movq	%r13, %rax
	movq	56(%rsp), %r11                  # 8-byte Reload
	mulq	%r11
	movq	%rdx, -64(%rsp)                 # 8-byte Spill
	movq	%rax, -72(%rsp)                 # 8-byte Spill
	movq	64(%rsp), %rax                  # 8-byte Reload
	mulq	%r15
	movq	%rdx, -88(%rsp)                 # 8-byte Spill
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	movq	96(%rsp), %rax                  # 8-byte Reload
	mulq	%r10
	movq	%rdx, %rsi
	movq	%rax, %r10
	movq	24(%rsp), %rax                  # 8-byte Reload
	mulq	152(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, %r15
	movq	%rax, %r12
	movq	-24(%rsp), %rax                 # 8-byte Reload
	mulq	-48(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, -48(%rsp)                 # 8-byte Spill
	movq	%rax, -80(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	mulq	-56(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, -96(%rsp)                 # 8-byte Spill
	movq	%rax, %rbp
	movq	-40(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, %rax
	mulq	%r8
	addq	%r10, %r12
	adcq	%rsi, %r15
	addq	104(%rsp), %r12                 # 8-byte Folded Reload
	adcq	-88(%rsp), %r15                 # 8-byte Folded Reload
	addq	-72(%rsp), %r12                 # 8-byte Folded Reload
	adcq	-64(%rsp), %r15                 # 8-byte Folded Reload
	addq	-104(%rsp), %r12                # 8-byte Folded Reload
	adcq	-128(%rsp), %r15                # 8-byte Folded Reload
	addq	-120(%rsp), %r12                # 8-byte Folded Reload
	adcq	-112(%rsp), %r15                # 8-byte Folded Reload
	addq	%rax, %r12
	adcq	%rdx, %r15
	addq	%rbp, %r12
	adcq	-96(%rsp), %r15                 # 8-byte Folded Reload
	addq	-80(%rsp), %r12                 # 8-byte Folded Reload
	adcq	-48(%rsp), %r15                 # 8-byte Folded Reload
	movq	%rcx, %rax
	mulq	48(%rsp)                        # 8-byte Folded Reload
	movq	%rdx, -48(%rsp)                 # 8-byte Spill
	movq	%rax, -112(%rsp)                # 8-byte Spill
	movq	-32(%rsp), %rax                 # 8-byte Reload
	mulq	%r9
	movq	%rdx, -120(%rsp)                # 8-byte Spill
	movq	%rax, -128(%rsp)                # 8-byte Spill
	movq	-16(%rsp), %rax                 # 8-byte Reload
	mulq	%r11
	movq	%rdx, -104(%rsp)                # 8-byte Spill
	movq	%rax, -64(%rsp)                 # 8-byte Spill
	movq	%r13, %rax
	movq	88(%rsp), %r11                  # 8-byte Reload
	mulq	%r11
	movq	%rdx, -72(%rsp)                 # 8-byte Spill
	movq	%rax, -80(%rsp)                 # 8-byte Spill
	movq	64(%rsp), %rax                  # 8-byte Reload
	mulq	144(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, -96(%rsp)                 # 8-byte Spill
	movq	%rax, %r8
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	152(%rsp), %r9                  # 8-byte Reload
	mulq	%r9
	movq	%rdx, %r10
	movq	%rax, %rbp
	movq	24(%rsp), %rax                  # 8-byte Reload
	mulq	160(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, %r13
	movq	%rax, %rcx
	movq	-24(%rsp), %rax                 # 8-byte Reload
	mulq	-56(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, -56(%rsp)                 # 8-byte Spill
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %rsi                  # 8-byte Reload
	movq	%rsi, %rax
	mulq	40(%rsp)                        # 8-byte Folded Reload
	addq	%rbp, %rcx
	adcq	%r10, %r13
	addq	%r8, %rcx
	adcq	-96(%rsp), %r13                 # 8-byte Folded Reload
	addq	-80(%rsp), %rcx                 # 8-byte Folded Reload
	adcq	-72(%rsp), %r13                 # 8-byte Folded Reload
	addq	-64(%rsp), %rcx                 # 8-byte Folded Reload
	adcq	-104(%rsp), %r13                # 8-byte Folded Reload
	addq	-128(%rsp), %rcx                # 8-byte Folded Reload
	adcq	-120(%rsp), %r13                # 8-byte Folded Reload
	addq	-112(%rsp), %rcx                # 8-byte Folded Reload
	adcq	-48(%rsp), %r13                 # 8-byte Folded Reload
	addq	%rax, %rcx
	adcq	%rdx, %r13
	addq	-88(%rsp), %rcx                 # 8-byte Folded Reload
	adcq	-56(%rsp), %r13                 # 8-byte Folded Reload
	movq	%rsi, %rax
	mulq	48(%rsp)                        # 8-byte Folded Reload
	movq	%rdx, -56(%rsp)                 # 8-byte Spill
	movq	%rax, -48(%rsp)                 # 8-byte Spill
	movq	-40(%rsp), %rax                 # 8-byte Reload
	mulq	8(%rsp)                         # 8-byte Folded Reload
	movq	%rdx, -112(%rsp)                # 8-byte Spill
	movq	%rax, -120(%rsp)                # 8-byte Spill
	movq	-32(%rsp), %rax                 # 8-byte Reload
	mulq	56(%rsp)                        # 8-byte Folded Reload
	movq	%rdx, -128(%rsp)                # 8-byte Spill
	movq	%rax, -104(%rsp)                # 8-byte Spill
	movq	-16(%rsp), %rax                 # 8-byte Reload
	mulq	%r11
	movq	%rdx, -64(%rsp)                 # 8-byte Spill
	movq	%rax, -72(%rsp)                 # 8-byte Spill
	movq	(%rsp), %rax                    # 8-byte Reload
	mulq	144(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, -80(%rsp)                 # 8-byte Spill
	movq	%rax, -88(%rsp)                 # 8-byte Spill
	movq	64(%rsp), %rax                  # 8-byte Reload
	mulq	%r9
	movq	%rdx, -96(%rsp)                 # 8-byte Spill
	movq	%rax, %r9
	movq	96(%rsp), %rax                  # 8-byte Reload
	mulq	160(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, %r11
	movq	%rax, %r10
	movq	24(%rsp), %rax                  # 8-byte Reload
	mulq	168(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, %r8
	movq	%rax, %rbp
	movq	-24(%rsp), %rsi                 # 8-byte Reload
	movq	%rsi, %rax
	mulq	40(%rsp)                        # 8-byte Folded Reload
	addq	%r10, %rbp
	adcq	%r11, %r8
	addq	%r9, %rbp
	adcq	-96(%rsp), %r8                  # 8-byte Folded Reload
	addq	-88(%rsp), %rbp                 # 8-byte Folded Reload
	adcq	-80(%rsp), %r8                  # 8-byte Folded Reload
	addq	-72(%rsp), %rbp                 # 8-byte Folded Reload
	adcq	-64(%rsp), %r8                  # 8-byte Folded Reload
	addq	-104(%rsp), %rbp                # 8-byte Folded Reload
	adcq	-128(%rsp), %r8                 # 8-byte Folded Reload
	addq	-120(%rsp), %rbp                # 8-byte Folded Reload
	adcq	-112(%rsp), %r8                 # 8-byte Folded Reload
	addq	-48(%rsp), %rbp                 # 8-byte Folded Reload
	adcq	-56(%rsp), %r8                  # 8-byte Folded Reload
	addq	%rax, %rbp
	adcq	%rdx, %r8
	movq	%rsi, %rax
	mulq	48(%rsp)                        # 8-byte Folded Reload
	movq	%rdx, -24(%rsp)                 # 8-byte Spill
	movq	%rax, -56(%rsp)                 # 8-byte Spill
	movq	16(%rsp), %rax                  # 8-byte Reload
	mulq	8(%rsp)                         # 8-byte Folded Reload
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	-40(%rsp), %rax                 # 8-byte Reload
	mulq	56(%rsp)                        # 8-byte Folded Reload
	movq	%rdx, -40(%rsp)                 # 8-byte Spill
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	-32(%rsp), %rax                 # 8-byte Reload
	mulq	88(%rsp)                        # 8-byte Folded Reload
	movq	%rdx, -32(%rsp)                 # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	-16(%rsp), %rax                 # 8-byte Reload
	mulq	144(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, -16(%rsp)                 # 8-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movq	(%rsp), %rax                    # 8-byte Reload
	mulq	152(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, (%rsp)                    # 8-byte Spill
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	64(%rsp), %rax                  # 8-byte Reload
	mulq	160(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, %r9
	movq	%rax, %rsi
	movq	96(%rsp), %rax                  # 8-byte Reload
	mulq	168(%rsp)                       # 8-byte Folded Reload
	movq	%rdx, %r10
	movq	%rax, %r11
	movq	24(%rsp), %rax                  # 8-byte Reload
	mulq	184(%rsp)                       # 8-byte Folded Reload
	addq	%r11, %rax
	adcq	%r10, %rdx
	addq	%rsi, %rax
	adcq	%r9, %rdx
	addq	88(%rsp), %rax                  # 8-byte Folded Reload
	adcq	(%rsp), %rdx                    # 8-byte Folded Reload
	addq	40(%rsp), %rax                  # 8-byte Folded Reload
	adcq	-16(%rsp), %rdx                 # 8-byte Folded Reload
	addq	48(%rsp), %rax                  # 8-byte Folded Reload
	adcq	-32(%rsp), %rdx                 # 8-byte Folded Reload
	addq	56(%rsp), %rax                  # 8-byte Folded Reload
	adcq	-40(%rsp), %rdx                 # 8-byte Folded Reload
	addq	8(%rsp), %rax                   # 8-byte Folded Reload
	adcq	16(%rsp), %rdx                  # 8-byte Folded Reload
	addq	-56(%rsp), %rax                 # 8-byte Folded Reload
	adcq	-24(%rsp), %rdx                 # 8-byte Folded Reload
	movabsq	$288230376151711743, %rsi       # imm = 0x3FFFFFFFFFFFFFF
	andq	%rsi, 136(%rsp)                 # 8-byte Folded Spill
	movq	32(%rsp), %r11                  # 8-byte Reload
	addq	120(%rsp), %r11                 # 8-byte Folded Reload
	adcq	112(%rsp), %rbx                 # 8-byte Folded Reload
	movq	%rbx, %rsi
	shldq	$6, %r11, %rbx
	shrq	$58, %rsi
	addq	80(%rsp), %rbx                  # 8-byte Folded Reload
	adcq	-8(%rsp), %rsi                  # 8-byte Folded Reload
	movq	%rsi, %r10
	shldq	$6, %rbx, %rsi
	shrq	$58, %r10
	addq	%r14, %rsi
	adcq	72(%rsp), %r10                  # 8-byte Folded Reload
	movq	%rbx, %xmm0
	movq	%r10, %r9
	shldq	$6, %rsi, %r10
	shrq	$58, %r9
	addq	%r12, %r10
	adcq	%r15, %r9
	movq	%r11, %xmm1
	movq	%r9, %r11
	shldq	$6, %r10, %r9
	shrq	$58, %r11
	addq	%rcx, %r9
	adcq	%r13, %r11
	movq	%r10, %xmm2
	movq	%r11, %rcx
	shldq	$6, %r9, %r11
	shrq	$58, %rcx
	addq	%rbp, %r11
	adcq	%r8, %rcx
	movq	%rsi, %xmm5
	movq	%r11, %xmm4
	movq	%r9, %xmm3
	movq	%rcx, %rsi
	shldq	$6, %r11, %rcx
	shrq	$58, %rsi
	addq	%rax, %rcx
	adcq	%rdx, %rsi
	movabsq	$144115188075855871, %rax       # imm = 0x1FFFFFFFFFFFFFF
	andq	%rcx, %rax
	movq	%rsi, %rdx
	shldq	$7, %rcx, %rsi
	shrq	$57, %rdx
	addq	136(%rsp), %rsi                 # 8-byte Folded Reload
	adcq	$0, %rdx
	movabsq	$288230376151711743, %rcx       # imm = 0x3FFFFFFFFFFFFFF
	andq	%rsi, %rcx
	shldq	$6, %rsi, %rdx
	addq	128(%rsp), %rdx                 # 8-byte Folded Reload
	punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
	movdqa	.LCPI3_0(%rip), %xmm0           # xmm0 = [288230376151711743,288230376151711743]
	pand	%xmm0, %xmm1
	movdqu	%xmm1, 16(%rdi)
	punpcklqdq	%xmm2, %xmm5            # xmm5 = xmm5[0],xmm2[0]
	pand	%xmm0, %xmm5
	movdqu	%xmm5, 32(%rdi)
	movq	%rcx, (%rdi)
	movq	%rdx, 8(%rdi)
	punpcklqdq	%xmm4, %xmm3            # xmm3 = xmm3[0],xmm4[0]
	pand	%xmm0, %xmm3
	movdqu	%xmm3, 48(%rdi)
	movq	%rax, 64(%rdi)
	addq	$192, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end3:
	.size	p521_fe_impl_mul, .Lfunc_end3-p521_fe_impl_mul
	.cfi_endproc
                                        # -- End function
	.hidden	p521_ecmult_gen_prec_table
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
