	.file	"probe_caller.c"
.text
	.balign 2
	.type	p521_u64_subb, @function
p521_u64_subb:
; start of function
; framesize_regs:     14
; framesize_locals:   20
; framesize_outgoing: 0
; framesize:          34
; elim ap -> fp       16
; elim fp -> sp       20
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#20, R1
	; end of prologue
	MOV.W	R12, @R1
	MOV.W	R13, 2(R1)
	MOV.W	36(R1), R8
	MOV.W	38(R1), R9
	MOV.W	40(R1), R10
	MOV.W	42(R1), R11
	MOV.W	44(R1), R4
	MOV.W	46(R1), 12(R1)
	MOV.W	48(R1), 14(R1)
	MOV.W	50(R1), 16(R1)
	MOV.W	52(R1), R6
	MOV.W	54(R1), R5
	MOV.W	56(R1), 4(R1)
	MOV.W	58(R1), 10(R1)
	MOV.W	R8, R14 { SUB.W	R4, R14
	MOV.B	#1, R7
	CMP.W	R14, R8 { JLO	.L2
	MOV.B	#0, R7
.L2:
	MOV.W	R9, R15 { SUB.W	12(R1), R15
	MOV.B	#1, R12
	CMP.W	R15, R9 { JLO	.L3
	MOV.B	#0, R12
.L3:
	MOV.W	R15, R13 { SUB.W	R7, R13
	MOV.B	#1, R7
	CMP.W	R13, R15 { JLO	.L4
	MOV.B	#0, R7
.L4:
	BIS.W	R7, R12
	MOV.W	#0, R15 { SUB.W	R12, R15
	MOV.B	#1, R7
	CMP.W	#0, R12 { JNE	.L6
	MOV.B	#0, R7
.L6:
	MOV.W	#0, R12 { SUB.W	R7, R12
	MOV.W	R14, R7
	SUB.W	R6, R7
	MOV.W	R7, 8(R1)
	MOV.B	#1, R7
	CMP.W	8(R1), R14 { JLO	.L7
	MOV.B	#0, R7
.L7:
	MOV.W	R13, R6 { SUB.W	R5, R6
	MOV.B	#1, R14
	CMP.W	R6, R13 { JLO	.L8
	MOV.B	#0, R14
.L8:
	MOV.W	R6, R13
	SUB.W	R7, R13
	MOV.W	R13, 6(R1)
	MOV.B	#1, R13
	CMP.W	6(R1), R6 { JLO	.L9
	MOV.B	#0, R13
.L9:
	BIS.W	R13, R14
	MOV.W	R15, R7 { SUB.W	4(R1), R7
	MOV.B	#1, R13
	CMP.W	R7, R15 { JLO	.L10
	MOV.B	#0, R13
.L10:
	MOV.W	R7, R6
	SUB.W	R14, R6
	MOV.W	R6, 4(R1)
	MOV.B	#1, R14
	CMP.W	R6, R7 { JLO	.L11
	MOV.B	#0, R14
.L11:
	BIS.W	R14, R13
	SUB.W	10(R1), R12
	SUB.W	R13, R12
	MOV.W	R12, 10(R1)
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R5
	MOV.W	R13, R6
	MOV.W	R14, R7
	MOV.W	R15, 18(R1)
	MOV.W	R4, R8
	MOV.W	12(R1), R9
	MOV.W	14(R1), R10
	MOV.W	16(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R5, R4 { SUB.W	R12, R4
	MOV.B	#1, R10
	CMP.W	R4, R5 { JLO	.L12
	MOV.B	#0, R10
.L12:
	MOV.W	R6, R12 { SUB.W	R13, R12
	MOV.B	#1, R13
	CMP.W	R12, R6 { JLO	.L13
	MOV.B	#0, R13
.L13:
	MOV.W	R12, R5 { SUB.W	R10, R5
	MOV.B	#1, R10
	CMP.W	R5, R12 { JLO	.L14
	MOV.B	#0, R10
.L14:
	BIS.W	R10, R13
	MOV.W	R7, R10 { SUB.W	R14, R10
	MOV.B	#1, R12
	CMP.W	R10, R7 { JLO	.L15
	MOV.B	#0, R12
.L15:
	MOV.W	R10, R6 { SUB.W	R13, R6
	MOV.B	#1, R13
	CMP.W	R6, R10 { JLO	.L16
	MOV.B	#0, R13
.L16:
	BIS.W	R13, R12
	MOV.W	18(R1), R7
	SUB.W	R15, R7
	SUB.W	R12, R7
	MOV.W	8(R1), R8
	MOV.W	6(R1), R9
	MOV.W	4(R1), R10
	MOV.W	10(R1), R11
	MOV.B	#63, R12
	CALL	#__mspabi_srall
	MOV.W	R4, R8
	ADD.W	R12, R8
	MOV.B	#1, R9
	CMP.W	R4, R8 { JLO	.L17
	MOV.B	#0, R9
.L17:
	ADD.W	R5, R13
	MOV.B	#1, R10
	CMP.W	R5, R13 { JLO	.L18
	MOV.B	#0, R10
.L18:
	ADD.W	R13, R9
	MOV.B	#1, R12
	CMP.W	R13, R9 { JLO	.L19
	MOV.B	#0, R12
.L19:
	BIS.W	R12, R10
	ADD.W	R6, R14
	MOV.B	#1, R12
	CMP.W	R6, R14 { JLO	.L20
	MOV.B	#0, R12
.L20:
	ADD.W	R14, R10
	MOV.B	#1, R13
	CMP.W	R14, R10 { JLO	.L21
	MOV.B	#0, R13
.L21:
	BIS.W	R13, R12
	ADD.W	R15, R7
	ADD.W	R12, R7
	MOV.W	R7, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	8(R1), R12
	MOV.W	@R1, R6
	MOV.W	R12, @R6
	BIS.W	6(R1), R13
	MOV.W	R13, 2(R6)
	MOV.W	R14, 4(R6)
	MOV.W	R15, 6(R6)
	MOV.W	R7, R11
	MOV.B	#63, R12
	CALL	#__mspabi_srlll
	MOV.W	2(R1), R7
	MOV.W	R12, @R7
	MOV.W	R13, 2(R7)
	MOV.W	R14, 4(R7)
	MOV.W	R15, 6(R7)
	; start of epilogue
	ADD.W	#20, R1
	BR	#__mspabi_func_epilog_7
	.size	p521_u64_subb, .-p521_u64_subb
	.balign 2
	.type	p521_sc_gte_n, @function
p521_sc_gte_n:
; start of function
; framesize_regs:     12
; framesize_locals:   16
; framesize_outgoing: 24
; framesize:          52
; elim ap -> fp       14
; elim fp -> sp       40
; saved regs: R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	SUB.W	#40, R1
	; end of prologue
	MOV.W	#0, 24(R1)
	MOV.W	#0, 26(R1)
	MOV.W	#0, 28(R1)
	MOV.W	#0, 30(R1)
	MOV.W	R12, R10
	MOV.W	#p521_sc_n, R9
	MOV.W	R12, R8
	ADD.W	#72, R8
.L23:
	MOV.W	@R10, R15
	MOV.W	2(R10), R14
	MOV.W	4(R10), R13
	MOV.W	6(R10), R12
	ADD.W	#8, R10
	MOV.W	@R9, R5
	MOV.W	2(R9), R6
	MOV.W	4(R9), R7
	MOV.W	6(R9), R11
	ADD.W	#8, R9
	MOV.W	24(R1), 16(R1)
	MOV.W	26(R1), 18(R1)
	MOV.W	28(R1), 20(R1)
	MOV.W	30(R1), 22(R1)
	MOV.W	R5, 8(R1)
	MOV.W	R6, 10(R1)
	MOV.W	R7, 12(R1)
	MOV.W	R11, 14(R1)
	MOV.W	R15, @R1
	MOV.W	R14, 2(R1)
	MOV.W	R13, 4(R1)
	MOV.W	R12, 6(R1)
	MOV.W	R1, R13
	ADD.W	#24, R13
	MOV.W	R1, R12
	ADD.W	#32, R12
	CALL	#p521_u64_subb
	CMP.W	R8, R10 { JNE	.L23
	MOV.B	#1, R12
	SUB.W	24(R1), R12
	; start of epilogue
	ADD.W	#40, R1
	BR	#__mspabi_func_epilog_6
	.size	p521_sc_gte_n, .-p521_sc_gte_n
	.balign 2
	.global	w1435_caller_add
	.type	w1435_caller_add, @function
w1435_caller_add:
; start of function
; attributes: 
; framesize_regs:     14
; framesize_locals:   120
; framesize_outgoing: 24
; framesize:          158
; elim ap -> fp       16
; elim fp -> sp       144
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#144, R1
	; end of prologue
	MOV.W	R12, 46(R1)
	MOV.W	R13, 24(R1)
	MOV.W	R14, 28(R1)
	MOV.W	R1, R6
	ADD.W	#72, R6
	MOV.W	R6, 34(R1)
	MOV.W	R13, R6
	ADD.W	#72, R6
	MOV.W	R6, 44(R1)
	MOV.W	34(R1), 26(R1)
	MOV.B	#0, R12
	MOV.B	#0, R13
	MOV.B	#0, R14
	MOV.B	#0, R6
.L46:
	MOV.W	24(R1), R15
	MOV.W	@R15, R8
	MOV.W	2(R15), R9
	MOV.W	4(R15), R10
	MOV.W	6(R15), R11
	ADD.W	#8, R15
	MOV.W	R15, 24(R1)
	MOV.W	28(R1), R15
	MOV.W	@R15, 32(R1)
	MOV.W	2(R15), 38(R1)
	MOV.W	4(R15), 50(R1)
	MOV.W	6(R15), 52(R1)
	ADD.W	#8, R15
	MOV.W	R15, 28(R1)
	MOV.W	32(R1), R15
	ADD.W	R8, R15
	MOV.W	R15, 30(R1)
	MOV.B	#1, R15
	CMP.W	R8, 30(R1) { JLO	.L26
	MOV.B	#0, R15
.L26:
	MOV.W	38(R1), R5
	ADD.W	R9, R5
	MOV.B	#1, R7
	CMP.W	R9, R5 { JLO	.L27
	MOV.B	#0, R7
.L27:
	ADD.W	R5, R15
	MOV.B	#1, R4
	CMP.W	R5, R15 { JLO	.L28
	MOV.B	#0, R4
.L28:
	BIS.W	R4, R7
	ADD.W	30(R1), R12
	MOV.W	R12, 36(R1)
	MOV.B	#1, R12
	CMP.W	30(R1), 36(R1) { JLO	.L31
	MOV.B	#0, R12
.L31:
	ADD.W	R15, R13
	MOV.B	#1, R5
	CMP.W	R15, R13 { JLO	.L32
	MOV.B	#0, R5
.L32:
	ADD.W	R13, R12
	MOV.W	R12, 30(R1)
	MOV.B	#1, R12
	CMP.W	R13, 30(R1) { JLO	.L33
	MOV.B	#0, R12
.L33:
	BIS.W	R12, R5
	ADD.W	R7, R14
	MOV.B	#1, R15
	CMP.W	R7, R14 { JLO	.L34
	MOV.B	#0, R15
.L34:
	ADD.W	R14, R5
	MOV.B	#1, R12
	CMP.W	R14, R5 { JLO	.L35
	MOV.B	#0, R12
.L35:
	BIS.W	R12, R15
	ADD.W	R6, R15
	MOV.W	R15, 48(R1)
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R6
	MOV.W	R13, 40(R1)
	MOV.W	R14, 42(R1)
	MOV.W	R15, R7
	MOV.W	32(R1), R8
	MOV.W	38(R1), R9
	MOV.W	50(R1), R10
	MOV.W	52(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	ADD.W	R6, R12
	MOV.W	R12, 32(R1)
	MOV.B	#1, R4
	CMP.W	R6, R12 { JLO	.L36
	MOV.B	#0, R4
.L36:
	ADD.W	40(R1), R13
	MOV.B	#1, R6
	CMP.W	40(R1), R13 { JLO	.L37
	MOV.B	#0, R6
.L37:
	ADD.W	R13, R4
	MOV.B	#1, R12
	CMP.W	R13, R4 { JLO	.L38
	MOV.B	#0, R12
.L38:
	BIS.W	R12, R6
	ADD.W	42(R1), R14
	MOV.B	#1, R12
	CMP.W	42(R1), R14 { JLO	.L39
	MOV.B	#0, R12
.L39:
	ADD.W	R14, R6
	MOV.B	#1, R13
	CMP.W	R14, R6 { JLO	.L40
	MOV.B	#0, R13
.L40:
	BIS.W	R13, R12
	ADD.W	R15, R7
	ADD.W	R12, R7
	MOV.W	36(R1), R8
	MOV.W	30(R1), R9
	MOV.W	R5, R10
	MOV.W	48(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	32(R1), R8
	ADD.W	R12, R8
	MOV.B	#1, R9
	CMP.W	32(R1), R8 { JLO	.L41
	MOV.B	#0, R9
.L41:
	ADD.W	R4, R13
	MOV.B	#1, R10
	CMP.W	R4, R13 { JLO	.L42
	MOV.B	#0, R10
.L42:
	ADD.W	R13, R9
	MOV.B	#1, R12
	CMP.W	R13, R9 { JLO	.L43
	MOV.B	#0, R12
.L43:
	BIS.W	R12, R10
	ADD.W	R6, R14
	MOV.B	#1, R12
	CMP.W	R6, R14 { JLO	.L44
	MOV.B	#0, R12
.L44:
	ADD.W	R14, R10
	MOV.B	#1, R13
	CMP.W	R14, R10 { JLO	.L45
	MOV.B	#0, R13
.L45:
	BIS.W	R13, R12
	ADD.W	R15, R7
	ADD.W	R12, R7
	MOV.W	R7, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	36(R1), R12
	MOV.W	26(R1), R6
	MOV.W	R12, @R6
	BIS.W	30(R1), R13
	MOV.W	R13, 2(R6)
	MOV.W	R14, 4(R6)
	MOV.W	R15, 6(R6)
	ADD.W	#8, R6
	MOV.W	R6, 26(R1)
	MOV.W	R7, R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R15, R6
	CMP.W	24(R1), 44(R1) { JNE	.L46
	MOV.W	R1, R12
	ADD.W	#72, R12
	CALL	#p521_sc_gte_n
	MOV.W	R12, 54(R1)
	MOV.W	54(R1), R8
	MOV.W	R8, R12
	MOV.B	#15, R13
	CALL	#__mspabi_srai
	MOV.W	R12, R10
	MOV.B	#0, R15
	SUB.W	R8, R15
	MOV.W	R15, 32(R1)
	MOV.B	#1, R12
	CMP.W	#0, R8 { JNE	.L47
	MOV.B	#0, R12
.L47:
	MOV.W	#0, R14 { SUB.W	R10, R14
	MOV.B	#1, R13
	CMP.W	#0, R10 { JNE	.L48
	MOV.B	#0, R13
.L48:
	MOV.W	R14, R6
	SUB.W	R12, R6
	MOV.W	R6, 24(R1)
	MOV.B	#1, R12
	CMP.W	R6, R14 { JLO	.L49
	MOV.B	#0, R12
.L49:
	BIS.W	R12, R13
	MOV.W	#0, R14 { SUB.W	R10, R14
	MOV.B	#1, R12
	CMP.W	#0, R10 { JNE	.L50
	MOV.B	#0, R12
.L50:
	MOV.W	R14, R15
	SUB.W	R13, R15
	MOV.W	R15, 26(R1)
	MOV.B	#1, R13
	CMP.W	R15, R14 { JLO	.L51
	MOV.B	#0, R13
.L51:
	BIS.W	R13, R12
	MOV.W	#0, R13 { SUB.W	R10, R13
	SUB.W	R12, R13
	MOV.W	R13, 36(R1)
	MOV.W	#0, 56(R1)
	MOV.W	#0, 58(R1)
	MOV.W	#0, 60(R1)
	MOV.W	#0, 62(R1)
	MOV.W	#p521_sc_n, R5
	MOV.W	46(R1), R9
	MOV.W	R9, R6
	ADD.W	#72, R6
	MOV.W	R6, 30(R1)
.L57:
	MOV.W	34(R1), R12
	MOV.W	@R12, R6
	MOV.W	2(R12), R7
	MOV.W	4(R12), 28(R1)
	MOV.W	6(R12), R4
	ADD.W	#8, R12
	MOV.W	R12, 34(R1)
	MOV.W	@R5, R15
	MOV.W	2(R5), R14
	MOV.W	4(R5), R13
	MOV.W	6(R5), R12
	ADD.W	#8, R5
	MOV.W	56(R1), 16(R1)
	MOV.W	58(R1), 18(R1)
	MOV.W	60(R1), 20(R1)
	MOV.W	62(R1), 22(R1)
	MOV.W	R15, 8(R1)
	MOV.W	R14, 10(R1)
	MOV.W	R13, 12(R1)
	MOV.W	R12, 14(R1)
	MOV.W	R6, @R1
	MOV.W	R7, 2(R1)
	MOV.W	28(R1), 4(R1)
	MOV.W	R4, 6(R1)
	MOV.W	R1, R13
	ADD.W	#56, R13
	MOV.W	R1, R12
	ADD.W	#64, R12
	CALL	#p521_u64_subb
	MOV.W	R8, R15
	ADD.W	#-1, R15
	MOV.W	R15, 38(R1)
	MOV.B	#1, R13
	CMP.W	#0, R8 { JNE	.L52
	MOV.B	#0, R13
.L52:
	MOV.W	R10, R14
	ADD.W	#-1, R14
	MOV.B	#1, R12
	CMP.W	#0, R10 { JNE	.L53
	MOV.B	#0, R12
.L53:
	ADD.W	R14, R13
	MOV.B	#1, R15
	CMP.W	R14, R13 { JLO	.L54
	MOV.B	#0, R15
.L54:
	BIS.W	R15, R12
	MOV.B	#1, R15
	CMP.W	R10, R14 { JLO	.L55
	MOV.B	#0, R15
.L55:
	ADD.W	R14, R12
	MOV.B	#1, R11
	CMP.W	R14, R12 { JLO	.L56
	MOV.B	#0, R11
.L56:
	BIS.W	R11, R15
	MOV.W	R10, R14
	ADD.W	#-1, R14
	ADD.W	R15, R14
	AND.W	38(R1), R6
	AND.W	R7, R13
	AND.W	28(R1), R12
	AND.W	R4, R14
	MOV.W	32(R1), R11
	AND.W	64(R1), R11
	MOV.W	24(R1), R4
	AND.W	66(R1), R4
	MOV.W	26(R1), R7
	AND.W	68(R1), R7
	MOV.W	36(R1), R15
	AND.W	70(R1), R15
	BIS.W	R11, R6
	MOV.W	R6, @R9
	BIS.W	R4, R13
	MOV.W	R13, 2(R9)
	BIS.W	R7, R12
	MOV.W	R12, 4(R9)
	BIS.W	R15, R14
	MOV.W	R14, 6(R9)
	ADD.W	#8, R9
	CMP.W	R9, 30(R1) { JNE	.L57
	MOV.W	R1, R15
	ADD.W	#72, R15
	MOV.B	#72, R14
	MOV.B	#0, R13
	MOV.W	R15, R12
	CALL	#memset
	; start of epilogue
	ADD.W	#144, R1
	BR	#__mspabi_func_epilog_7
	.size	w1435_caller_add, .-w1435_caller_add
	.balign 2
	.global	w1435_caller_neg
	.type	w1435_caller_neg, @function
w1435_caller_neg:
; start of function
; attributes: 
; framesize_regs:     14
; framesize_locals:   28
; framesize_outgoing: 24
; framesize:          66
; elim ap -> fp       16
; elim fp -> sp       52
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#52, R1
	; end of prologue
	MOV.W	R12, R6
	MOV.W	R13, R7
	MOV.W	R13, R5
	ADD.W	#72, R5
	MOV.W	R13, R12
	MOV.B	#0, R8
	MOV.B	#0, R9
	MOV.B	#0, R10
	MOV.B	#0, R11
.L61:
	MOV.W	@R12, R4
	MOV.W	2(R12), R15
	MOV.W	4(R12), R14
	MOV.W	6(R12), R13
	ADD.W	#8, R12
	BIS.W	R4, R8
	BIS.W	R15, R9
	BIS.W	R14, R10
	BIS.W	R13, R11
	CMP.W	R5, R12 { JNE	.L61
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	BIS.W	R8, R12
	BIS.W	R13, R9
	BIS.W	R12, R9
	MOV.W	#0, R12 { SUB.W	R9, R12
	BIS.W	R9, R12
	MOV.B	#15, R13
	CALL	#__mspabi_srli
	MOV.W	R12, 34(R1)
	MOV.W	34(R1), R10
	MOV.W	R10, R12
	MOV.B	#15, R13
	CALL	#__mspabi_srai
	MOV.W	#0, R4 { SUB.W	R10, R4
	MOV.B	#1, R13
	CMP.W	#0, R10 { JNE	.L62
	MOV.B	#0, R13
.L62:
	MOV.W	#0, R15 { SUB.W	R12, R15
	MOV.B	#1, R14
	CMP.W	#0, R12 { JNE	.L63
	MOV.B	#0, R14
.L63:
	MOV.W	R15, R8 { SUB.W	R13, R8
	MOV.B	#1, R13
	CMP.W	R8, R15 { JLO	.L64
	MOV.B	#0, R13
.L64:
	BIS.W	R13, R14
	MOV.W	#0, R15 { SUB.W	R12, R15
	MOV.B	#1, R13
	CMP.W	#0, R12 { JNE	.L65
	MOV.B	#0, R13
.L65:
	MOV.W	R15, R10
	SUB.W	R14, R10
	MOV.W	R10, 24(R1)
	MOV.B	#1, R14
	CMP.W	R10, R15 { JLO	.L66
	MOV.B	#0, R14
.L66:
	BIS.W	R14, R13
	MOV.W	#0, R14 { SUB.W	R12, R14
	SUB.W	R13, R14
	MOV.W	R14, 26(R1)
	MOV.W	#0, 36(R1)
	MOV.W	#0, 38(R1)
	MOV.W	#0, 40(R1)
	MOV.W	#0, 42(R1)
	MOV.W	#p521_sc_n, R9
	MOV.W	R6, R10
.L67:
	MOV.W	@R9, R12
	MOV.W	2(R9), 28(R1)
	MOV.W	4(R9), 30(R1)
	MOV.W	6(R9), 32(R1)
	ADD.W	#8, R9
	MOV.W	@R7, R11
	MOV.W	2(R7), R6
	MOV.W	4(R7), R15
	MOV.W	6(R7), R13
	ADD.W	#8, R7
	MOV.W	36(R1), 16(R1)
	MOV.W	38(R1), 18(R1)
	MOV.W	40(R1), 20(R1)
	MOV.W	42(R1), 22(R1)
	MOV.W	R11, 8(R1)
	MOV.W	R6, 10(R1)
	MOV.W	R15, 12(R1)
	MOV.W	R13, 14(R1)
	MOV.W	R12, @R1
	MOV.W	28(R1), 2(R1)
	MOV.W	30(R1), 4(R1)
	MOV.W	32(R1), 6(R1)
	MOV.W	R1, R13
	ADD.W	#36, R13
	MOV.W	R1, R12
	ADD.W	#44, R12
	CALL	#p521_u64_subb
	MOV.W	44(R1), R12
	AND.W	R4, R12
	MOV.W	R12, @R10
	MOV.W	46(R1), R12
	AND.W	R8, R12
	MOV.W	R12, 2(R10)
	MOV.W	24(R1), R12
	AND.W	48(R1), R12
	MOV.W	R12, 4(R10)
	MOV.W	26(R1), R12
	AND.W	50(R1), R12
	MOV.W	R12, 6(R10)
	ADD.W	#8, R10
	CMP.W	R5, R7 { JNE	.L67
	; start of epilogue
	ADD.W	#52, R1
	BR	#__mspabi_func_epilog_7
	.size	w1435_caller_neg, .-w1435_caller_neg
	.balign 2
	.global	w1435_caller_gte
	.type	w1435_caller_gte, @function
w1435_caller_gte:
; start of function
; attributes: 
; framesize_regs:     0
; framesize_locals:   0
; framesize_outgoing: 0
; framesize:          0
; elim ap -> fp       2
; elim fp -> sp       0
; saved regs:(none)
	; start of prologue
	; end of prologue
	CALL	#p521_sc_gte_n
	; start of epilogue
	RET
	.size	w1435_caller_gte, .-w1435_caller_gte
	.section	.rodata
	.balign 2
	.type	p521_sc_n, @object
	.size	p521_sc_n, 72
p521_sc_n:
	.short	25609
	.short	-28360
	.short	-18658
	.short	-17553
	.short	18350
	.short	-30308
	.short	-13896
	.short	15285
	.short	-23088
	.short	-2295
	.short	328
	.short	32716
	.short	-27029
	.short	-16593
	.short	-30845
	.short	20870
	.short	-6
	.short	-1
	.short	-1
	.short	-1
	.short	-1
	.short	-1
	.short	-1
	.short	-1
	.short	-1
	.short	-1
	.short	-1
	.short	-1
	.short	-1
	.short	-1
	.short	-1
	.short	-1
	.short	511
	.short	0
	.short	0
	.short	0
	.ident	"GCC: (Mitto Systems Limited - msp430-gcc 9.3.1.11) 9.3.1"
	.mspabi_attribute 4, 1
	.mspabi_attribute 6, 1
	.mspabi_attribute 8, 1
	.gnu_attribute 4, 1
