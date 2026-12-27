	.file	"probe.c"
	.section	.text
	.align 4
	.global	w1635_siz
	.type	w1635_siz, @function
w1635_siz:
	l.addi	r25, r3, 72
	l.movhi	r23, hi(0)
	l.movhi	r21, hi(0)
.L2:
	l.lwz	r17, 0(r3)
	l.or	r17, r17, r23
	l.lwz	r19, 4(r3)
	l.or	r19, r19, r21
	l.or	r23, r17, r17
	l.addi	r3, r3, 8
	l.sfne	r3, r25
	l.bf	.L2
	l.or	r21, r19, r19
	l.or	r17, r17, r19
	l.movhi	r19, hi(0)
	l.sfeq	r17, r19
	l.bf	.L4
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L4:
	l.jr	r9
	 l.nop

	.size	w1635_siz, .-w1635_siz
	.ident	"GCC: (GCC 13.2.0-6ubuntu1 Debian 1.0.6) 13.2.0"
