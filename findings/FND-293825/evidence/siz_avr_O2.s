	.file	"probe.c"
__SP_H__ = 0x3e
__SP_L__ = 0x3d
__SREG__ = 0x3f
__tmp_reg__ = 0
__zero_reg__ = 1
	.text
.global	w1635_siz
	.type	w1635_siz, @function
w1635_siz:
	push r8
	push r9
	push r10
	push r11
	push r12
	push r13
	push r14
	push r15
	push r16
	push r28
	push r29
	in r28,__SP_L__
	in r29,__SP_H__
	sbiw r28,8
	in __tmp_reg__,__SREG__
	cli
	out __SP_H__,r29
	out __SREG__,__tmp_reg__
	out __SP_L__,r28
/* prologue: function */
/* frame size = 8 */
/* stack size = 19 */
.L__stack_usage = 19
	movw r30,r24
	movw r18,r24
	subi r18,-72
	sbci r19,-1
	mov r8,__zero_reg__
	mov r9,__zero_reg__
	mov r10,__zero_reg__
	mov r11,__zero_reg__
	mov r12,__zero_reg__
	mov r13,__zero_reg__
	mov r14,__zero_reg__
	mov r15,__zero_reg__
.L2:
	ld r27,Z
	ldd r26,Z+1
	ldd r23,Z+2
	ldd r22,Z+3
	ldd r21,Z+4
	ldd r20,Z+5
	ldd r24,Z+6
	ldd r25,Z+7
	adiw r30,8
	or r27,r8
	or r26,r9
	or r23,r10
	or r22,r11
	or r21,r12
	or r20,r13
	or r24,r14
	or r25,r15
	mov r8,r27
	mov r9,r26
	mov r10,r23
	mov r11,r22
	mov r12,r21
	mov r13,r20
	movw r14,r24
	cp r18,r30
	cpc r19,r31
	brne .L2
	movw r18,r8
	movw r20,r10
	movw r22,r12
	ldi r16,lo8(32)
	call __lshrdi3
	std Y+1,r18
	std Y+2,r19
	std Y+3,r20
	std Y+4,r21
	ldd r24,Y+1
	ldd r25,Y+2
	ldd r26,Y+3
	ldd r27,Y+4
	or r8,r24
	or r9,r25
	or r10,r26
	or r11,r27
	ldi r24,lo8(1)
	ldi r25,0
	or r8,r9
	or r8,r10
	or r8,r11
	breq .L3
	ldi r25,0
	ldi r24,0
.L3:
/* epilogue start */
	adiw r28,8
	in __tmp_reg__,__SREG__
	cli
	out __SP_H__,r29
	out __SREG__,__tmp_reg__
	out __SP_L__,r28
	pop r29
	pop r28
	pop r16
	pop r15
	pop r14
	pop r13
	pop r12
	pop r11
	pop r10
	pop r9
	pop r8
	ret
	.size	w1635_siz, .-w1635_siz
	.ident	"GCC: (GNU) 7.3.0"
