	.file	"probe_shift.c"
__SP_H__ = 0x3e
__SP_L__ = 0x3d
__SREG__ = 0x3f
__tmp_reg__ = 0
__zero_reg__ = 1
	.text
.global	w1435_hi_sub_borrow
	.type	w1435_hi_sub_borrow, @function
w1435_hi_sub_borrow:
	push r8
	push r9
	push r10
	push r11
	push r12
	push r13
	push r14
	push r15
	push r16
	push r17
	push r28
	push r29
/* prologue: function */
/* frame size = 0 */
/* stack size = 12 */
.L__stack_usage = 12
	movw r8,r18
	mov r29,r20
	mov r28,r21
	mov r27,r22
	mov r26,r23
	mov r31,r24
	mov r30,r25
	movw r18,r10
	movw r20,r12
	movw r22,r14
	movw r24,r16
	ldi r16,lo8(63)
	call __ashrdi3
	movw r10,r8
	mov r12,r29
	mov r13,r28
	mov r14,r27
	mov r15,r26
	mov r16,r31
	mov r17,r30
	call __adddi3
/* epilogue start */
	pop r29
	pop r28
	pop r17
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
	.size	w1435_hi_sub_borrow, .-w1435_hi_sub_borrow
	.ident	"GCC: (GNU) 7.3.0"
