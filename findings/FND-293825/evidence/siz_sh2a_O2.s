	.file	"probe.c"
	.text
	.text
	.align 1
	.align 2
	.global	_w1635_siz
	.type	_w1635_siz, @function
_w1635_siz:
	mov	#0,r2
	mov	#0,r3
	mov	#9,r1
	.align 2
.L2:
	mov.l	@r4,r6
	dt	r1
	mov.l	@(4,r4),r7
	add	#8,r4
	or	r6,r2
	bf.s	.L2
	or	r7,r3
	or	r3,r2
	tst	r2,r2
	rts	
	movt	r0
	.size	_w1635_siz, .-_w1635_siz
	.ident	"GCC: (GCC 13.2.0-3ubuntu1 Debian 8ubuntu1) 13.2.0"
