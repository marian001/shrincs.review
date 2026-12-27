	.file	"probe.c"
	.section	.text
	.align 4
	.global	w1635_siz
	.type	w1635_siz, @function
w1635_siz:
	l.lwz	r17, 0(r3)
	l.lwz	r23, 8(r3)
	l.lwz	r21, 12(r3)
	l.or	r23, r23, r17
	l.lwz	r17, 4(r3)
	l.or	r21, r21, r17
	l.lwz	r19, 16(r3)
	l.lwz	r17, 20(r3)
	l.or	r19, r19, r23
	l.or	r17, r17, r21
	l.lwz	r23, 24(r3)
	l.lwz	r21, 28(r3)
	l.or	r23, r23, r19
	l.or	r21, r21, r17
	l.lwz	r19, 32(r3)
	l.lwz	r17, 36(r3)
	l.or	r19, r19, r23
	l.or	r17, r17, r21
	l.lwz	r23, 40(r3)
	l.lwz	r21, 44(r3)
	l.or	r23, r23, r19
	l.or	r21, r21, r17
	l.lwz	r19, 48(r3)
	l.lwz	r17, 52(r3)
	l.or	r19, r19, r23
	l.or	r17, r17, r21
	l.lwz	r23, 56(r3)
	l.lwz	r21, 60(r3)
	l.or	r23, r23, r19
	l.or	r21, r21, r17
	l.lwz	r19, 68(r3)
	l.lwz	r17, 64(r3)
	l.or	r19, r19, r21
	l.or	r17, r17, r23
	l.or	r17, r17, r19
	l.movhi	r19, hi(0)
	l.sfeq	r17, r19
	l.bf	.L2
	l.ori	r11, r0, 1
	l.movhi	r11, hi(0)
.L2:
	l.jr	r9
	 l.nop

	.size	w1635_siz, .-w1635_siz
	.ident	"GCC: (GCC 13.2.0-6ubuntu1 Debian 1.0.6) 13.2.0"
