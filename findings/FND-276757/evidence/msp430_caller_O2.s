	.file	"probe_caller.c"
.text
	.balign 2
	.type	p521_sc_gte_n, @function
p521_sc_gte_n:
; start of function
; framesize_regs:     14
; framesize_locals:   22
; framesize_outgoing: 0
; framesize:          36
; elim ap -> fp       16
; elim fp -> sp       22
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#22, R1
	; end of prologue
	MOV.W	R12, @R1
	MOV.W	#p521_sc_n+8, R5
	MOV.W	#25609, 4(R1)
	MOV.W	#-28360, 6(R1)
	MOV.W	#-18658, 16(R1)
	MOV.W	#-17553, 18(R1)
	MOV.B	#0, R12
	MOV.B	#0, R13
	MOV.B	#0, R14
	MOV.B	#0, R15
	MOV.B	#1, R4
	BR	#.L23
.L25:
	MOV.W	@R5, 4(R1)
	MOV.W	2(R5), 6(R1)
	MOV.W	4(R5), 16(R1)
	MOV.W	6(R5), 18(R1)
	ADD.W	#8, R5
.L23:
	MOV.W	@R1, R10
	MOV.W	@R10, R6
	MOV.W	2(R10), R7
	MOV.W	4(R10), 2(R1)
	MOV.W	6(R10), 8(R1)
	ADD.W	#8, R10
	MOV.W	R10, @R1
	ADD.W	4(R1), R12
	MOV.W	R4, R11
	CMP.W	4(R1), R12 { JLO	.L2
	MOV.B	#0, R11
.L2:
	MOV.W	6(R1), R9
	ADD.W	R13, R9
	MOV.B	#1, R13
	CMP.W	6(R1), R9 { JLO	.L3
	MOV.B	#0, R13
.L3:
	ADD.W	R9, R11
	MOV.W	R4, R10
	CMP.W	R9, R11 { JLO	.L4
	MOV.B	#0, R10
.L4:
	BIS.W	R10, R13
	MOV.B	#0, R10
	ADD.W	R14, R13
	MOV.W	R4, R9
	CMP.W	R14, R13 { JLO	.L6
	MOV.B	#0, R9
.L6:
	BIS.W	R9, R10
	ADD.W	R10, R15
	MOV.W	R6, R8 { SUB.W	R12, R8
	MOV.W	R4, R10
	CMP.W	R8, R6 { JLO	.L7
	MOV.B	#0, R10
.L7:
	MOV.W	R7, R12 { SUB.W	R11, R12
	MOV.B	#1, R14
	CMP.W	R12, R7 { JLO	.L8
	MOV.B	#0, R14
.L8:
	MOV.W	R12, R9 { SUB.W	R10, R9
	MOV.W	R4, R10
	CMP.W	R9, R12 { JLO	.L9
	MOV.B	#0, R10
.L9:
	BIS.W	R10, R14
	MOV.W	#0, R11 { SUB.W	R13, R11
	MOV.B	#1, R12
	CMP.W	#0, R13 { JNE	.L10
	MOV.B	#0, R12
.L10:
	MOV.W	R11, R10 { SUB.W	R14, R10
	MOV.W	R4, R13
	CMP.W	R10, R11 { JLO	.L11
	MOV.B	#0, R13
.L11:
	BIS.W	R13, R12
	MOV.W	#0, R11 { SUB.W	R15, R11
	SUB.W	R12, R11
	MOV.B	#63, R12
	CALL	#__mspabi_srall
	MOV.W	R12, 10(R1)
	MOV.W	R13, 12(R1)
	MOV.W	R14, 14(R1)
	MOV.W	R15, 20(R1)
	MOV.W	R6, R8
	MOV.W	R7, R9
	MOV.W	2(R1), R10
	MOV.W	8(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, 2(R1)
	MOV.W	R13, R6
	MOV.W	R14, R7
	MOV.W	R15, 8(R1)
	MOV.W	4(R1), R8
	MOV.W	6(R1), R9
	MOV.W	16(R1), R10
	MOV.W	18(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R15, R9
	MOV.W	2(R1), R8
	SUB.W	R12, R8
	MOV.W	R4, R15
	CMP.W	R8, 2(R1) { JLO	.L12
	MOV.B	#0, R15
.L12:
	MOV.W	R6, R12 { SUB.W	R13, R12
	MOV.B	#1, R10
	CMP.W	R12, R6 { JLO	.L13
	MOV.B	#0, R10
.L13:
	MOV.W	R12, R13 { SUB.W	R15, R13
	MOV.W	R4, R15
	CMP.W	R13, R12 { JLO	.L14
	MOV.B	#0, R15
.L14:
	BIS.W	R15, R10
	MOV.W	R7, R15 { SUB.W	R14, R15
	MOV.B	#1, R14
	CMP.W	R15, R7 { JLO	.L15
	MOV.B	#0, R14
.L15:
	MOV.W	R15, R12 { SUB.W	R10, R12
	MOV.W	R4, R10
	CMP.W	R12, R15 { JLO	.L16
	MOV.B	#0, R10
.L16:
	BIS.W	R10, R14
	MOV.W	8(R1), R15
	SUB.W	R9, R15
	SUB.W	R14, R15
	ADD.W	10(R1), R8
	MOV.W	R4, R9
	CMP.W	10(R1), R8 { JLO	.L17
	MOV.B	#0, R9
.L17:
	ADD.W	12(R1), R13
	MOV.B	#1, R10
	CMP.W	12(R1), R13 { JLO	.L18
	MOV.B	#0, R10
.L18:
	ADD.W	R13, R9
	MOV.W	R4, R14
	CMP.W	R13, R9 { JLO	.L19
	MOV.B	#0, R14
.L19:
	BIS.W	R14, R10
	ADD.W	14(R1), R12
	MOV.B	#1, R11
	CMP.W	14(R1), R12 { JLO	.L20
	MOV.B	#0, R11
.L20:
	ADD.W	R12, R10
	MOV.W	R4, R13
	CMP.W	R12, R10 { JLO	.L21
	MOV.B	#0, R13
.L21:
	BIS.W	R13, R11
	ADD.W	20(R1), R15
	ADD.W	R15, R11
	MOV.B	#63, R12
	CALL	#__mspabi_srlll
	MOV.W	#p521_sc_n+72, R10
	CMP.W	R5, R10 { JNE	.L25
	MOV.B	#1, R13
	SUB.W	R12, R13
	MOV.W	R13, R12
	; start of epilogue
	ADD.W	#22, R1
	BR	#__mspabi_func_epilog_7
	.size	p521_sc_gte_n, .-p521_sc_gte_n
	.balign 2
	.global	w1435_caller_add
	.type	w1435_caller_add, @function
w1435_caller_add:
; start of function
; attributes: 
; framesize_regs:     14
; framesize_locals:   126
; framesize_outgoing: 0
; framesize:          140
; elim ap -> fp       16
; elim fp -> sp       126
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#126, R1
	; end of prologue
	MOV.W	R12, 22(R1)
	MOV.W	R13, 10(R1)
	MOV.W	R14, 8(R1)
	MOV.W	R1, R7
	ADD.W	#54, R7
	MOV.W	R7, @R1
	MOV.W	R7, 18(R1)
	ADD.W	#72, R7
	MOV.W	R7, 30(R1)
	ADD.W	#-72, R7
	MOV.W	R7, 2(R1)
	MOV.B	#0, R6
	MOV.B	#0, R5
	MOV.W	#0, 14(R1)
	MOV.W	#0, 12(R1)
	MOV.B	#1, R4
.L47:
	MOV.W	10(R1), R7
	MOV.W	@R7, R8
	MOV.W	2(R7), R9
	MOV.W	4(R7), R10
	MOV.W	6(R7), R11
	ADD.W	#8, R7
	MOV.W	R7, 10(R1)
	MOV.W	8(R1), R7
	MOV.W	@R7, 4(R1)
	MOV.W	2(R7), 24(R1)
	MOV.W	4(R7), 20(R1)
	MOV.W	6(R7), 26(R1)
	ADD.W	#8, R7
	MOV.W	R7, 8(R1)
	MOV.W	4(R1), R13
	ADD.W	R8, R13
	MOV.W	R4, R12
	CMP.W	R8, R13 { JLO	.L27
	MOV.B	#0, R12
.L27:
	MOV.W	24(R1), R14
	ADD.W	R9, R14
	MOV.B	#1, R7
	CMP.W	R9, R14 { JLO	.L28
	MOV.B	#0, R7
.L28:
	ADD.W	R14, R12
	MOV.W	R4, R15
	CMP.W	R14, R12 { JLO	.L29
	MOV.B	#0, R15
.L29:
	BIS.W	R15, R7
	ADD.W	R13, R6
	MOV.W	R6, 16(R1)
	MOV.W	R4, R14
	CMP.W	R13, R6 { JLO	.L32
	MOV.B	#0, R14
.L32:
	MOV.W	R12, R13
	ADD.W	R5, R13
	MOV.B	#1, R6
	CMP.W	R12, R13 { JLO	.L33
	MOV.B	#0, R6
.L33:
	ADD.W	R13, R14
	MOV.W	R14, 6(R1)
	MOV.W	R4, R12
	CMP.W	R13, R14 { JLO	.L34
	MOV.B	#0, R12
.L34:
	BIS.W	R12, R6
	MOV.W	14(R1), R14
	ADD.W	R7, R14
	MOV.B	#1, R15
	CMP.W	R7, R14 { JLO	.L35
	MOV.B	#0, R15
.L35:
	ADD.W	R14, R6
	MOV.W	R6, 14(R1)
	MOV.W	R4, R12
	CMP.W	R14, R6 { JLO	.L36
	MOV.B	#0, R12
.L36:
	BIS.W	R12, R15
	ADD.W	12(R1), R15
	MOV.W	R15, 12(R1)
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R5
	MOV.W	R13, R6
	MOV.W	R14, R7
	MOV.W	R15, 28(R1)
	MOV.W	4(R1), R8
	MOV.W	24(R1), R9
	MOV.W	20(R1), R10
	MOV.W	26(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	ADD.W	R5, R12
	MOV.W	R12, 4(R1)
	MOV.W	R4, R12
	CMP.W	R5, 4(R1) { JLO	.L37
	MOV.B	#0, R12
.L37:
	ADD.W	R6, R13
	MOV.B	#1, R10
	CMP.W	R6, R13 { JLO	.L38
	MOV.B	#0, R10
.L38:
	MOV.W	R12, R6
	ADD.W	R13, R6
	MOV.W	R4, R12
	CMP.W	R13, R6 { JLO	.L39
	MOV.B	#0, R12
.L39:
	BIS.W	R12, R10
	ADD.W	R7, R14
	MOV.B	#1, R12
	CMP.W	R7, R14 { JLO	.L40
	MOV.B	#0, R12
.L40:
	MOV.W	R10, R7
	ADD.W	R14, R7
	MOV.W	R4, R13
	CMP.W	R14, R7 { JLO	.L41
	MOV.B	#0, R13
.L41:
	BIS.W	R13, R12
	MOV.W	28(R1), R5
	ADD.W	R15, R5
	ADD.W	R12, R5
	MOV.W	16(R1), R8
	MOV.W	6(R1), R9
	MOV.W	14(R1), R10
	MOV.W	12(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	4(R1), R8
	ADD.W	R12, R8
	MOV.W	R4, R9
	CMP.W	4(R1), R8 { JLO	.L42
	MOV.B	#0, R9
.L42:
	ADD.W	R6, R13
	MOV.B	#1, R10
	CMP.W	R6, R13 { JLO	.L43
	MOV.B	#0, R10
.L43:
	ADD.W	R13, R9
	MOV.W	R4, R12
	CMP.W	R13, R9 { JLO	.L44
	MOV.B	#0, R12
.L44:
	BIS.W	R12, R10
	ADD.W	R7, R14
	MOV.B	#1, R12
	CMP.W	R7, R14 { JLO	.L45
	MOV.B	#0, R12
.L45:
	ADD.W	R14, R10
	MOV.W	R4, R13
	CMP.W	R14, R10 { JLO	.L46
	MOV.B	#0, R13
.L46:
	BIS.W	R13, R12
	ADD.W	R15, R5
	ADD.W	R12, R5
	MOV.W	R5, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	16(R1), R12
	MOV.W	2(R1), R7
	MOV.W	R12, @R7
	BIS.W	6(R1), R13
	MOV.W	R13, 2(R7)
	MOV.W	R14, 4(R7)
	MOV.W	R15, 6(R7)
	ADD.W	#8, R7
	MOV.W	R7, 2(R1)
	MOV.W	R5, R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R6
	MOV.W	R13, R5
	MOV.W	R14, 14(R1)
	MOV.W	R15, 12(R1)
	CMP.W	R7, 30(R1) { JNE	.L47
	MOV.W	R1, R12
	ADD.W	#54, R12
	CALL	#p521_sc_gte_n
	MOV.W	R12, 52(R1)
	MOV.W	52(R1), R14
	MOV.W	R14, R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	MOV.B	#0, R7
	SUB.W	R14, R7
	MOV.W	R7, 48(R1)
	MOV.B	#1, R15
	CMP.W	#0, R14 { JNE	.L48
	MOV.B	#0, R15
.L48:
	MOV.W	#0, R12 { SUB.W	R13, R12
	MOV.B	#1, R10
	CMP.W	#0, R13 { JNE	.L49
	MOV.B	#0, R10
.L49:
	MOV.W	R12, R7
	SUB.W	R15, R7
	MOV.W	R7, 36(R1)
	MOV.B	#1, R15
	CMP.W	R7, R12 { JLO	.L50
	MOV.B	#0, R15
.L50:
	BIS.W	R15, R10
	MOV.B	#1, R15
	CMP.W	#0, R12 { JNE	.L51
	MOV.B	#0, R15
.L51:
	MOV.W	R12, R7
	SUB.W	R10, R7
	MOV.W	R7, 38(R1)
	MOV.B	#1, R10
	CMP.W	R7, R12 { JLO	.L52
	MOV.B	#0, R10
.L52:
	BIS.W	R10, R15
	SUB.W	R15, R12
	MOV.W	R12, 44(R1)
	MOV.W	R14, R7
	ADD.W	#-1, R7
	MOV.W	R7, 50(R1)
	MOV.B	#1, R10
	CMP.W	#0, R14 { JNE	.L53
	MOV.B	#0, R10
.L53:
	MOV.W	R13, R12
	ADD.W	#-1, R12
	MOV.B	#1, R15
	CMP.W	#0, R13 { JNE	.L54
	MOV.B	#0, R15
.L54:
	ADD.W	R12, R10
	MOV.W	R10, 40(R1)
	MOV.B	#1, R14
	CMP.W	R12, R10 { JLO	.L55
	MOV.B	#0, R14
.L55:
	BIS.W	R14, R15
	MOV.B	#1, R14
	CMP.W	R13, R12 { JLO	.L56
	MOV.B	#0, R14
.L56:
	ADD.W	R12, R15
	MOV.W	R15, 42(R1)
	MOV.B	#1, R13
	CMP.W	R12, R15 { JLO	.L57
	MOV.B	#0, R13
.L57:
	BIS.W	R13, R14
	ADD.W	R12, R14
	MOV.W	R14, 46(R1)
	MOV.W	#p521_sc_n+8, 2(R1)
	MOV.W	#25609, 6(R1)
	MOV.W	#-28360, R6
	MOV.W	#-18658, 28(R1)
	MOV.W	#-17553, 32(R1)
	MOV.B	#0, R10
	MOV.W	#0, 4(R1)
	MOV.B	#0, R7
	MOV.W	#0, 20(R1)
	MOV.B	#1, R5
	MOV.W	R6, R4
	MOV.W	R10, R6
	BR	#.L79
.L81:
	MOV.W	2(R1), R12
	MOV.W	@R12, 6(R1)
	MOV.W	2(R12), R4
	MOV.W	4(R12), 28(R1)
	MOV.W	6(R12), 32(R1)
	ADD.W	#8, R12
	MOV.W	R12, 2(R1)
.L79:
	MOV.W	18(R1), R8
	MOV.W	@R8, 8(R1)
	MOV.W	2(R8), 10(R1)
	MOV.W	4(R8), 14(R1)
	MOV.W	6(R8), 24(R1)
	ADD.W	#8, R8
	MOV.W	R8, 18(R1)
	ADD.W	6(R1), R6
	MOV.W	R5, R14
	CMP.W	6(R1), R6 { JLO	.L58
	MOV.B	#0, R14
.L58:
	MOV.W	4(R1), R13
	ADD.W	R4, R13
	MOV.B	#1, R10
	CMP.W	R4, R13 { JLO	.L59
	MOV.B	#0, R10
.L59:
	ADD.W	R13, R14
	MOV.W	R5, R12
	CMP.W	R13, R14 { JLO	.L60
	MOV.B	#0, R12
.L60:
	BIS.W	R12, R10
	MOV.B	#0, R15
	ADD.W	R7, R10
	MOV.W	R5, R12
	CMP.W	R7, R10 { JLO	.L62
	MOV.B	#0, R12
.L62:
	BIS.W	R12, R15
	ADD.W	20(R1), R15
	MOV.W	8(R1), R7
	SUB.W	R6, R7
	MOV.W	R7, 16(R1)
	MOV.W	R5, R9
	CMP.W	R7, 8(R1) { JLO	.L63
	MOV.B	#0, R9
.L63:
	MOV.W	10(R1), R12
	SUB.W	R14, R12
	MOV.B	#1, R13
	CMP.W	R12, 10(R1) { JLO	.L64
	MOV.B	#0, R13
.L64:
	MOV.W	R12, R7
	SUB.W	R9, R7
	MOV.W	R7, 12(R1)
	MOV.W	R5, R14
	CMP.W	R7, R12 { JLO	.L65
	MOV.B	#0, R14
.L65:
	BIS.W	R14, R13
	MOV.W	#0, R14 { SUB.W	R10, R14
	MOV.B	#1, R12
	CMP.W	#0, R10 { JNE	.L66
	MOV.B	#0, R12
.L66:
	MOV.W	R14, R7
	SUB.W	R13, R7
	MOV.W	R7, 4(R1)
	MOV.W	R5, R13
	CMP.W	R7, R14 { JLO	.L67
	MOV.B	#0, R13
.L67:
	BIS.W	R13, R12
	MOV.W	#0, R13 { SUB.W	R15, R13
	SUB.W	R12, R13
	MOV.W	R13, 26(R1)
	MOV.W	8(R1), R8
	MOV.W	10(R1), R9
	MOV.W	14(R1), R10
	MOV.W	24(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, 20(R1)
	MOV.W	R13, R6
	MOV.W	R14, R7
	MOV.W	R15, 34(R1)
	MOV.W	6(R1), R8
	MOV.W	R4, R9
	MOV.W	28(R1), R10
	MOV.W	32(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	20(R1), R8
	SUB.W	R12, R8
	MOV.W	R8, 6(R1)
	MOV.W	R5, R10
	CMP.W	R8, 20(R1) { JLO	.L68
	MOV.B	#0, R10
.L68:
	MOV.W	R6, R12 { SUB.W	R13, R12
	MOV.B	#1, R13
	CMP.W	R12, R6 { JLO	.L69
	MOV.B	#0, R13
.L69:
	MOV.W	R12, R6 { SUB.W	R10, R6
	MOV.W	R5, R10
	CMP.W	R6, R12 { JLO	.L70
	MOV.B	#0, R10
.L70:
	BIS.W	R10, R13
	MOV.W	R7, R10 { SUB.W	R14, R10
	MOV.B	#1, R12
	CMP.W	R10, R7 { JLO	.L71
	MOV.B	#0, R12
.L71:
	MOV.W	R10, R7 { SUB.W	R13, R7
	MOV.W	R5, R13
	CMP.W	R7, R10 { JLO	.L72
	MOV.B	#0, R13
.L72:
	BIS.W	R13, R12
	MOV.W	34(R1), R4
	SUB.W	R15, R4
	SUB.W	R12, R4
	MOV.W	16(R1), R8
	MOV.W	12(R1), R9
	MOV.W	4(R1), R10
	MOV.W	26(R1), R11
	MOV.B	#63, R12
	CALL	#__mspabi_srall
	MOV.W	6(R1), R8
	ADD.W	R12, R8
	MOV.W	R5, R9
	CMP.W	6(R1), R8 { JLO	.L73
	MOV.B	#0, R9
.L73:
	ADD.W	R6, R13
	MOV.B	#1, R10
	CMP.W	R6, R13 { JLO	.L74
	MOV.B	#0, R10
.L74:
	ADD.W	R13, R9
	MOV.W	R5, R12
	CMP.W	R13, R9 { JLO	.L75
	MOV.B	#0, R12
.L75:
	BIS.W	R12, R10
	ADD.W	R7, R14
	MOV.B	#1, R12
	CMP.W	R7, R14 { JLO	.L76
	MOV.B	#0, R12
.L76:
	ADD.W	R14, R10
	MOV.W	R5, R13
	CMP.W	R14, R10 { JLO	.L77
	MOV.B	#0, R13
.L77:
	BIS.W	R13, R12
	ADD.W	R15, R4
	ADD.W	R12, R4
	MOV.W	R4, R11
	MOV.B	#63, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R6
	MOV.W	R13, 4(R1)
	MOV.W	R14, R7
	MOV.W	R15, 20(R1)
	MOV.W	R4, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	16(R1), R12
	BIS.W	12(R1), R13
	AND.W	48(R1), R12
	AND.W	36(R1), R13
	AND.W	38(R1), R14
	AND.W	44(R1), R15
	MOV.W	8(R1), R9
	AND.W	50(R1), R9
	MOV.W	10(R1), R10
	AND.W	40(R1), R10
	MOV.W	14(R1), R11
	AND.W	42(R1), R11
	MOV.W	R11, R4
	MOV.W	24(R1), R8
	AND.W	46(R1), R8
	BIS.W	R9, R12
	MOV.W	22(R1), R11
	MOV.W	R12, @R11
	BIS.W	R10, R13
	MOV.W	R13, 2(R11)
	BIS.W	R4, R14
	MOV.W	R14, 4(R11)
	BIS.W	R8, R15
	MOV.W	R15, 6(R11)
	ADD.W	#8, R11
	MOV.W	R11, 22(R1)
	CMP.W	18(R1), 30(R1) { JNE	.L81
	MOV.B	#72, R14
	MOV.B	#0, R13
	MOV.W	R1, R12
	ADD.W	#54, R12
	CALL	#memset
	MOV.W	@R1, R7
	; start of epilogue
	ADD.W	#126, R1
	BR	#__mspabi_func_epilog_7
	.size	w1435_caller_add, .-w1435_caller_add
	.balign 2
	.global	w1435_caller_neg
	.type	w1435_caller_neg, @function
w1435_caller_neg:
; start of function
; attributes: 
; framesize_regs:     14
; framesize_locals:   34
; framesize_outgoing: 0
; framesize:          48
; elim ap -> fp       16
; elim fp -> sp       34
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#34, R1
	; end of prologue
	MOV.W	R12, R7
	MOV.W	R13, 4(R1)
	MOV.W	R13, R5
	ADD.W	#72, R5
	MOV.W	R13, R12
	MOV.B	#0, R8
	MOV.B	#0, R9
	MOV.B	#0, R10
	MOV.B	#0, R11
.L83:
	MOV.W	@R12, R6
	MOV.W	2(R12), R15
	MOV.W	4(R12), R14
	MOV.W	6(R12), R13
	ADD.W	#8, R12
	BIS.W	R6, R8
	BIS.W	R15, R9
	BIS.W	R14, R10
	BIS.W	R13, R11
	CMP.W	R12, R5 { JNE	.L83
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	BIS.W	R12, R8
	BIS.W	R13, R9
	BIS.W	R8, R9
	MOV.W	#0, R8 { SUB.W	R9, R8
	BIS.W	R8, R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	CLRC { RRC.W	R9
	MOV.W	R9, 32(R1)
	MOV.W	32(R1), R12
	MOV.W	R12, R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	RRA.W	R13
	MOV.B	#0, R10
	SUB.W	R12, R10
	MOV.W	R10, 30(R1)
	MOV.B	#1, R15
	CMP.W	#0, R12 { JNE	.L84
	MOV.B	#0, R15
.L84:
	MOV.W	#0, R12 { SUB.W	R13, R12
	MOV.B	#1, R14
	CMP.W	#0, R13 { JNE	.L85
	MOV.B	#0, R14
.L85:
	MOV.W	R12, R13
	SUB.W	R15, R13
	MOV.W	R13, 24(R1)
	MOV.B	#1, R13
	CMP.W	24(R1), R12 { JLO	.L86
	MOV.B	#0, R13
.L86:
	BIS.W	R13, R14
	MOV.B	#1, R13
	CMP.W	#0, R12 { JNE	.L87
	MOV.B	#0, R13
.L87:
	MOV.W	R12, R15
	SUB.W	R14, R15
	MOV.W	R15, 26(R1)
	MOV.B	#1, R14
	CMP.W	R15, R12 { JLO	.L88
	MOV.B	#0, R14
.L88:
	BIS.W	R14, R13
	SUB.W	R13, R12
	MOV.W	R12, 28(R1)
	MOV.W	R7, 6(R1)
	MOV.W	#p521_sc_n+8, 2(R1)
	MOV.W	#25609, R8
	MOV.W	#-28360, R9
	MOV.W	#-18658, R10
	MOV.W	#-17553, R11
	MOV.B	#0, R5
	MOV.W	#0, 8(R1)
	MOV.B	#0, R6
	MOV.W	#0, 10(R1)
	MOV.B	#1, R4
	BR	#.L110
.L112:
	MOV.W	2(R1), R7
	MOV.W	@R7, R8
	MOV.W	2(R7), R9
	MOV.W	4(R7), R10
	MOV.W	6(R7), R11
	ADD.W	#8, R7
	MOV.W	R7, 2(R1)
.L110:
	MOV.W	4(R1), R7
	MOV.W	@R7, @R1
	MOV.W	2(R7), 16(R1)
	MOV.W	4(R7), 18(R1)
	MOV.W	6(R7), 20(R1)
	ADD.W	#8, R7
	MOV.W	R7, 4(R1)
	MOV.W	R8, R7 { SUB.W	R5, R7
	MOV.W	R4, R14
	CMP.W	R7, R8 { JLO	.L89
	MOV.B	#0, R14
.L89:
	MOV.W	R9, R12 { SUB.W	8(R1), R12
	MOV.B	#1, R13
	CMP.W	R12, R9 { JLO	.L90
	MOV.B	#0, R13
.L90:
	MOV.W	R12, R15 { SUB.W	R14, R15
	MOV.W	R4, R14
	CMP.W	R15, R12 { JLO	.L91
	MOV.B	#0, R14
.L91:
	BIS.W	R14, R13
	MOV.W	#0, R5 { SUB.W	R6, R5
	MOV.B	#1, R12
	CMP.W	#0, R6 { JNE	.L92
	MOV.B	#0, R12
.L92:
	MOV.W	R5, R14 { SUB.W	R13, R14
	MOV.W	R4, R13
	CMP.W	R14, R5 { JLO	.L93
	MOV.B	#0, R13
.L93:
	BIS.W	R13, R12
	MOV.B	#0, R13
	SUB.W	10(R1), R13
	SUB.W	R12, R13
	MOV.W	R7, R12
	SUB.W	@R1, R12
	MOV.W	R12, 14(R1)
	MOV.W	R4, R6
	CMP.W	R12, R7 { JLO	.L94
	MOV.B	#0, R6
.L94:
	MOV.W	R15, R7 { SUB.W	16(R1), R7
	MOV.B	#1, R12
	CMP.W	R7, R15 { JLO	.L95
	MOV.B	#0, R12
.L95:
	MOV.W	R7, R15
	SUB.W	R6, R15
	MOV.W	R15, 12(R1)
	MOV.W	R4, R15
	CMP.W	12(R1), R7 { JLO	.L96
	MOV.B	#0, R15
.L96:
	BIS.W	R15, R12
	MOV.B	#0, R15
	MOV.W	R14, R7
	SUB.W	R12, R7
	MOV.W	R7, 8(R1)
	MOV.W	R4, R12
	CMP.W	R7, R14 { JLO	.L98
	MOV.B	#0, R12
.L98:
	BIS.W	R12, R15
	SUB.W	R15, R13
	MOV.W	R13, 10(R1)
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R5
	MOV.W	R13, R6
	MOV.W	R14, R7
	MOV.W	R15, 22(R1)
	MOV.W	@R1, R8
	MOV.W	16(R1), R9
	MOV.W	18(R1), R10
	MOV.W	20(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R5, R10
	SUB.W	R12, R10
	MOV.W	R10, @R1
	MOV.W	R4, R10
	CMP.W	@R1, R5 { JLO	.L99
	MOV.B	#0, R10
.L99:
	MOV.W	R6, R12 { SUB.W	R13, R12
	MOV.B	#1, R13
	CMP.W	R12, R6 { JLO	.L100
	MOV.B	#0, R13
.L100:
	MOV.W	R12, R6 { SUB.W	R10, R6
	MOV.W	R4, R10
	CMP.W	R6, R12 { JLO	.L101
	MOV.B	#0, R10
.L101:
	BIS.W	R10, R13
	MOV.W	R7, R10 { SUB.W	R14, R10
	MOV.B	#1, R12
	CMP.W	R10, R7 { JLO	.L102
	MOV.B	#0, R12
.L102:
	MOV.W	R10, R7 { SUB.W	R13, R7
	MOV.W	R4, R13
	CMP.W	R7, R10 { JLO	.L103
	MOV.B	#0, R13
.L103:
	BIS.W	R13, R12
	MOV.W	22(R1), R5
	SUB.W	R15, R5
	SUB.W	R12, R5
	MOV.W	14(R1), R8
	MOV.W	12(R1), R9
	MOV.W	8(R1), R10
	MOV.W	10(R1), R11
	MOV.B	#63, R12
	CALL	#__mspabi_srall
	MOV.W	@R1, R8
	ADD.W	R12, R8
	MOV.W	R4, R9
	CMP.W	@R1, R8 { JLO	.L104
	MOV.B	#0, R9
.L104:
	ADD.W	R6, R13
	MOV.B	#1, R10
	CMP.W	R6, R13 { JLO	.L105
	MOV.B	#0, R10
.L105:
	ADD.W	R13, R9
	MOV.W	R4, R12
	CMP.W	R13, R9 { JLO	.L106
	MOV.B	#0, R12
.L106:
	BIS.W	R12, R10
	ADD.W	R7, R14
	MOV.B	#1, R12
	CMP.W	R7, R14 { JLO	.L107
	MOV.B	#0, R12
.L107:
	ADD.W	R14, R10
	MOV.W	R4, R13
	CMP.W	R14, R10 { JLO	.L108
	MOV.B	#0, R13
.L108:
	BIS.W	R13, R12
	ADD.W	R15, R5
	MOV.W	R12, R7
	ADD.W	R5, R7
	MOV.W	R7, R11
	MOV.B	#63, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R5
	MOV.W	R13, 8(R1)
	MOV.W	R14, R6
	MOV.W	R15, 10(R1)
	MOV.W	R7, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	14(R1), R12
	BIS.W	12(R1), R13
	AND.W	30(R1), R12
	MOV.W	6(R1), R7
	MOV.W	R12, @R7
	AND.W	24(R1), R13
	MOV.W	R13, 2(R7)
	AND.W	26(R1), R14
	MOV.W	R14, 4(R7)
	AND.W	28(R1), R15
	MOV.W	R15, 6(R7)
	ADD.W	#8, R7
	MOV.W	R7, 6(R1)
	MOV.W	#p521_sc_n+72, R10
	CMP.W	2(R1), R10 { JNE	.L112
	; start of epilogue
	ADD.W	#34, R1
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
