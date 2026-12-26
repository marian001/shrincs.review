	.file	"probe_caller.c"
.text
	.balign 2
	.type	p521_sc_gte_n, @function
p521_sc_gte_n:
; start of function
; framesize_regs:     14
; framesize_locals:   24
; framesize_outgoing: 0
; framesize:          38
; elim ap -> fp       16
; elim fp -> sp       24
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#24, R1
	; end of prologue
	MOV.W	R12, R7
	MOV.W	#p521_sc_n, R4
	MOV.B	#0, R12
	MOV.B	#0, R13
	MOV.B	#0, R10
	MOV.B	#1, R5
	MOV.W	R4, R6
	MOV.W	R10, R14
	BR	#.L22
.L21:
	BIS.W	R14, R13
	ADD.W	22(R1), R11
	ADD.W	R13, R11
	MOV.B	#63, R12
	CALL	#__mspabi_srlll
	MOV.W	R15, R10
	CMP.W	#p521_sc_n+72, R6 { JEQ	.L24
.L22:
	MOV.W	@R7, @R1
	MOV.W	2(R7), 2(R1)
	MOV.W	4(R7), 4(R1)
	MOV.W	6(R7), 16(R1)
	ADD.W	#8, R7
	MOV.W	@R6, 6(R1)
	MOV.W	2(R6), 8(R1)
	MOV.W	4(R6), 18(R1)
	MOV.W	6(R6), 20(R1)
	ADD.W	#8, R6
	MOV.W	2(R1), R15
	MOV.W	@R1, R4
	SUB.W	R12, R4
	MOV.W	R5, R12
	CMP.W	R4, @R1 { JLO	.L2
	MOV.B	#0, R12
.L2:
	MOV.W	2(R1), R9
	SUB.W	R13, R9
	MOV.B	#1, R8
	CMP.W	R9, R15 { JLO	.L3
	MOV.B	#0, R8
.L3:
	MOV.W	R9, R13 { SUB.W	R12, R13
	MOV.W	R5, R12
	CMP.W	R13, R9 { JLO	.L4
	MOV.B	#0, R12
.L4:
	BIS.W	R12, R8
	MOV.W	R13, R9
	MOV.W	#0, R15 { SUB.W	R14, R15
	MOV.B	#1, R14
	MOV.B	#0, R12
	CMP.W	R15, R12 { JLO	.L5
	MOV.B	#0, R14
.L5:
	MOV.W	R15, R12 { SUB.W	R8, R12
	MOV.W	R5, R8
	CMP.W	R12, R15 { JLO	.L6
	MOV.B	#0, R8
.L6:
	BIS.W	R8, R14
	MOV.W	R12, R15
	MOV.W	#0, R11 { SUB.W	R10, R11
	SUB.W	R14, R11
	MOV.W	R4, R8 { SUB.W	6(R1), R8
	MOV.W	R5, R10
	CMP.W	R8, R4 { JLO	.L7
	MOV.B	#0, R10
.L7:
	SUB.W	8(R1), R13
	MOV.B	#1, R14
	CMP.W	R13, R9 { JLO	.L8
	MOV.B	#0, R14
.L8:
	MOV.W	R13, R9 { SUB.W	R10, R9
	MOV.W	R5, R10
	CMP.W	R9, R13 { JLO	.L9
	MOV.B	#0, R10
.L9:
	BIS.W	R10, R14
	MOV.B	#1, R13
	CMP.W	R12, R15 { JLO	.L10
	MOV.B	#0, R13
.L10:
	MOV.W	R12, R10 { SUB.W	R14, R10
	MOV.W	R5, R14
	CMP.W	R10, R12 { JLO	.L11
	MOV.B	#0, R14
.L11:
	BIS.W	R14, R13
	SUB.W	R13, R11
	MOV.B	#63, R12
	CALL	#__mspabi_srall
	MOV.W	R12, 10(R1)
	MOV.W	R13, 12(R1)
	MOV.W	R14, 14(R1)
	MOV.W	R15, 22(R1)
	MOV.W	@R1, R8
	MOV.W	2(R1), R9
	MOV.W	4(R1), R10
	MOV.W	16(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R4
	MOV.W	R13, @R1
	MOV.W	R14, 2(R1)
	MOV.W	R15, 4(R1)
	MOV.W	6(R1), R8
	MOV.W	8(R1), R9
	MOV.W	18(R1), R10
	MOV.W	20(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R4, R8 { SUB.W	R12, R8
	MOV.W	R5, R9
	CMP.W	R8, R4 { JLO	.L12
	MOV.B	#0, R9
.L12:
	MOV.W	@R1, R12
	SUB.W	R13, R12
	MOV.B	#1, R10
	CMP.W	R12, @R1 { JLO	.L13
	MOV.B	#0, R10
.L13:
	MOV.W	R12, R13 { SUB.W	R9, R13
	MOV.W	R5, R9
	CMP.W	R13, R12 { JLO	.L14
	MOV.B	#0, R9
.L14:
	BIS.W	R9, R10
	MOV.W	2(R1), R9
	SUB.W	R14, R9
	MOV.B	#1, R14
	CMP.W	R9, 2(R1) { JLO	.L15
	MOV.B	#0, R14
.L15:
	MOV.W	R9, R12 { SUB.W	R10, R12
	MOV.W	R5, R10
	CMP.W	R12, R9 { JLO	.L16
	MOV.B	#0, R10
.L16:
	BIS.W	R10, R14
	MOV.W	4(R1), R11
	SUB.W	R15, R11
	SUB.W	R14, R11
	ADD.W	10(R1), R8
	MOV.W	R5, R9
	CMP.W	10(R1), R8 { JLO	.L17
	MOV.B	#0, R9
.L17:
	ADD.W	12(R1), R13
	MOV.B	#1, R10
	CMP.W	12(R1), R13 { JLO	.L18
	MOV.B	#0, R10
.L18:
	ADD.W	R13, R9
	MOV.W	R5, R14
	CMP.W	R13, R9 { JLO	.L19
	MOV.B	#0, R14
.L19:
	BIS.W	R14, R10
	ADD.W	14(R1), R12
	MOV.B	#1, R13
	CMP.W	14(R1), R12 { JLO	.L20
	MOV.B	#0, R13
.L20:
	ADD.W	R12, R10
	MOV.W	R5, R14
	CMP.W	R12, R10 { JLO	.L21
	MOV.B	#0, R14
	BR	#.L21
.L24:
	MOV.B	#1, R13
	SUB.W	R12, R13
	MOV.W	R13, R12
	; start of epilogue
	ADD.W	#24, R1
	BR	#__mspabi_func_epilog_7
	.size	p521_sc_gte_n, .-p521_sc_gte_n
	.balign 2
	.global	w1435_caller_add
	.type	w1435_caller_add, @function
w1435_caller_add:
; start of function
; attributes: 
; framesize_regs:     14
; framesize_locals:   130
; framesize_outgoing: 0
; framesize:          144
; elim ap -> fp       16
; elim fp -> sp       130
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#130, R1
	; end of prologue
	MOV.W	R12, 18(R1)
	MOV.W	R13, 10(R1)
	MOV.W	R14, 12(R1)
	MOV.W	R1, R5
	ADD.W	#58, R5
	MOV.W	R5, 30(R1)
	MOV.W	R1, R6
	ADD.W	#130, R6
	MOV.W	R6, 32(R1)
	MOV.W	R5, 2(R1)
	MOV.W	#0, 4(R1)
	MOV.B	#0, R5
	MOV.W	#0, 6(R1)
	MOV.B	#0, R4
	MOV.W	R5, R10
	MOV.W	R4, 8(R1)
	BR	#.L46
.L45:
	BIS.W	R12, R7
	ADD.W	R4, R15
	ADD.W	R15, R7
	MOV.W	@R1, R8
	MOV.W	R5, R9
	MOV.W	R6, R10
	MOV.W	R7, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	4(R1), R12
	MOV.W	2(R1), R10
	MOV.W	R12, @R10
	BIS.W	8(R1), R13
	MOV.W	R13, 2(R10)
	MOV.W	R14, 4(R10)
	MOV.W	R15, 6(R10)
	ADD.W	#8, R10
	MOV.W	R10, 2(R1)
	MOV.W	R6, R10
	MOV.W	R7, R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, 4(R1)
	MOV.W	R13, R10
	MOV.W	R14, 6(R1)
	MOV.W	R15, 8(R1)
	CMP.W	32(R1), 2(R1) { JEQ	.L80
.L46:
	MOV.W	10(R1), R5
	MOV.W	@R5, R8
	MOV.W	2(R5), R9
	MOV.W	4(R5), 16(R1)
	MOV.W	6(R5), R11
	ADD.W	#8, R5
	MOV.W	R5, 10(R1)
	MOV.W	12(R1), R6
	MOV.W	@R6, R5
	MOV.W	2(R6), 14(R1)
	MOV.W	4(R6), 22(R1)
	MOV.W	6(R6), 24(R1)
	ADD.W	#8, R6
	MOV.W	R6, 12(R1)
	MOV.W	R9, R15
	MOV.W	R8, R4
	ADD.W	R5, R4
	MOV.B	#1, R13
	CMP.W	R8, R4 { JLO	.L26
	MOV.B	#0, R13
.L26:
	MOV.W	14(R1), R12
	ADD.W	R9, R12
	MOV.B	#1, R14
	CMP.W	R15, R12 { JLO	.L27
	MOV.B	#0, R14
.L27:
	ADD.W	R12, R13
	MOV.B	#1, R15
	CMP.W	R12, R13 { JLO	.L28
	MOV.B	#0, R15
.L28:
	BIS.W	R15, R14
	MOV.W	R13, R12
	MOV.B	#0, R15
	MOV.B	#1, R6
	CMP.W	#0, R14 { JLO	.L30
	MOV.B	#0, R6
.L30:
	MOV.W	R14, R7
	BIS.W	R6, R15
	MOV.W	4(R1), R6
	ADD.W	R4, R6
	MOV.W	R6, 4(R1)
	MOV.B	#1, R6
	CMP.W	R4, 4(R1) { JLO	.L31
	MOV.B	#0, R6
.L31:
	ADD.W	R10, R13
	MOV.B	#1, R10
	CMP.W	R12, R13 { JLO	.L32
	MOV.B	#0, R10
.L32:
	MOV.W	R6, R12
	ADD.W	R13, R12
	MOV.B	#1, R6
	CMP.W	R13, R12 { JLO	.L33
	MOV.B	#0, R6
.L33:
	BIS.W	R6, R10
	ADD.W	6(R1), R14
	MOV.B	#1, R13
	CMP.W	R7, R14 { JLO	.L34
	MOV.B	#0, R13
.L34:
	ADD.W	R14, R10
	MOV.W	R10, @R1
	MOV.B	#1, R10
	CMP.W	R14, @R1 { JLO	.L35
	MOV.B	#0, R10
.L35:
	BIS.W	R10, R13
	ADD.W	8(R1), R15
	ADD.W	R15, R13
	MOV.W	R13, 20(R1)
	MOV.W	R12, 8(R1)
	MOV.W	16(R1), R10
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R6
	MOV.W	R13, R7
	MOV.W	R14, 16(R1)
	MOV.W	R15, R4
	MOV.W	R5, R8
	MOV.W	14(R1), R9
	MOV.W	22(R1), R10
	MOV.W	24(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R13, R5
	ADD.W	R6, R12
	MOV.W	R12, 6(R1)
	MOV.B	#1, R13
	CMP.W	R6, R12 { JLO	.L36
	MOV.B	#0, R13
.L36:
	ADD.W	R7, R5
	MOV.B	#1, R10
	CMP.W	R7, R5 { JLO	.L37
	MOV.B	#0, R10
.L37:
	ADD.W	R5, R13
	MOV.W	R13, 14(R1)
	MOV.B	#1, R12
	CMP.W	R5, R13 { JLO	.L38
	MOV.B	#0, R12
.L38:
	BIS.W	R12, R10
	MOV.W	14(R1), R5
	MOV.W	16(R1), R6
	ADD.W	R14, R6
	MOV.B	#1, R12
	CMP.W	16(R1), R6 { JLO	.L39
	MOV.B	#0, R12
.L39:
	MOV.W	R10, R7
	ADD.W	R6, R7
	MOV.B	#1, R13
	CMP.W	R6, R7 { JLO	.L40
	MOV.B	#0, R13
.L40:
	BIS.W	R13, R12
	MOV.W	R7, R6
	ADD.W	R15, R4
	ADD.W	R12, R4
	MOV.W	4(R1), R8
	MOV.W	8(R1), R9
	MOV.W	@R1, R10
	MOV.W	20(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	ADD.W	6(R1), R12
	MOV.W	R12, @R1
	MOV.B	#1, R10
	CMP.W	6(R1), R12 { JLO	.L41
	MOV.B	#0, R10
.L41:
	ADD.W	14(R1), R13
	MOV.B	#1, R12
	CMP.W	R5, R13 { JLO	.L42
	MOV.B	#0, R12
.L42:
	MOV.W	R10, R5
	ADD.W	R13, R5
	MOV.B	#1, R10
	CMP.W	R13, R5 { JLO	.L43
	MOV.B	#0, R10
.L43:
	BIS.W	R10, R12
	ADD.W	R7, R14
	MOV.B	#1, R7
	CMP.W	R6, R14 { JLO	.L44
	MOV.B	#0, R7
.L44:
	MOV.W	R12, R6
	ADD.W	R14, R6
	MOV.B	#1, R12
	CMP.W	R14, R6 { JLO	.L45
	MOV.B	#0, R12
	BR	#.L45
.L80:
	MOV.W	R1, R12
	ADD.W	#58, R12
	CALL	#p521_sc_gte_n
	MOV.W	R12, 56(R1)
	MOV.W	56(R1), 42(R1)
	MOV.W	42(R1), R12
	CALL	#__mspabi_srai_15
	MOV.W	R12, 40(R1)
	MOV.W	R12, 44(R1)
	MOV.W	R12, R15
	MOV.B	#0, R12
	MOV.B	#0, R10
	MOV.W	R12, R9 { SUB.W	42(R1), R9
	MOV.B	#1, R7
	CMP.W	42(R1), R12 { JNE	.L47
	MOV.B	#0, R7
.L47:
	MOV.W	R12, R14 { SUB.W	40(R1), R14
	MOV.B	#1, R13
	CMP.W	R14, R12 { JLO	.L48
	MOV.B	#0, R13
.L48:
	MOV.W	R14, R8 { SUB.W	R7, R8
	MOV.B	#1, R12
	CMP.W	R8, R14 { JLO	.L49
	MOV.B	#0, R12
.L49:
	BIS.W	R12, R13
	MOV.W	R10, R14 { SUB.W	40(R1), R14
	MOV.B	#1, R12
	CMP.W	R14, R10 { JLO	.L50
	MOV.B	#0, R12
.L50:
	MOV.W	R14, R10 { SUB.W	R13, R10
	MOV.B	#1, R13
	CMP.W	R10, R14 { JLO	.L51
	MOV.B	#0, R13
.L51:
	BIS.W	R13, R12
	MOV.W	R9, 46(R1)
	MOV.W	R8, 48(R1)
	MOV.W	R10, 50(R1)
	MOV.B	#0, R13
	SUB.W	40(R1), R13
	SUB.W	R12, R13
	MOV.W	R13, 52(R1)
	MOV.W	#p521_sc_n, 2(R1)
	MOV.W	#0, 6(R1)
	MOV.W	#0, @R1
	MOV.W	#0, 26(R1)
	MOV.W	#0, 28(R1)
	MOV.W	#-1, R12
	MOV.W	42(R1), R5
	ADD.W	R12, R5
	MOV.W	R5, 34(R1)
	MOV.W	40(R1), R6
	ADD.W	R12, R6
	MOV.W	R6, 16(R1)
	MOV.W	44(R1), R5
	ADD.W	R12, R5
	MOV.W	R5, 20(R1)
	ADD.W	R12, R15
	MOV.W	R15, 54(R1)
	MOV.W	30(R1), R6
	BR	#.L77
.L76:
	BIS.W	R7, R10
	ADD.W	54(R1), R10
	MOV.W	34(R1), R7
	AND.W	10(R1), R7
	AND.W	12(R1), R8
	AND.W	22(R1), R9
	AND.W	24(R1), R10
	BIS.W	R7, R12
	MOV.W	18(R1), R5
	MOV.W	R12, @R5
	BIS.W	R8, R13
	MOV.W	R13, 2(R5)
	BIS.W	R9, R14
	MOV.W	R14, 4(R5)
	BIS.W	R10, R15
	MOV.W	R15, 6(R5)
	ADD.W	#8, R5
	MOV.W	R5, 18(R1)
	CMP.W	32(R1), R6 { JEQ	.L81
.L77:
	MOV.W	@R6, 10(R1)
	MOV.W	2(R6), 12(R1)
	MOV.W	4(R6), 22(R1)
	MOV.W	6(R6), 24(R1)
	ADD.W	#8, R6
	MOV.W	2(R1), R5
	MOV.W	@R5, R4
	MOV.W	2(R5), 4(R1)
	MOV.W	4(R5), 36(R1)
	MOV.W	6(R5), 38(R1)
	ADD.W	#8, R5
	MOV.W	R5, 2(R1)
	MOV.W	12(R1), R13
	MOV.W	10(R1), R8
	SUB.W	6(R1), R8
	MOV.B	#1, R12
	CMP.W	R8, 10(R1) { JLO	.L52
	MOV.B	#0, R12
.L52:
	MOV.W	12(R1), R14
	SUB.W	@R1, R14
	MOV.B	#1, R9
	CMP.W	R14, R13 { JLO	.L53
	MOV.B	#0, R9
.L53:
	MOV.W	R14, R13 { SUB.W	R12, R13
	MOV.B	#1, R12
	CMP.W	R13, R14 { JLO	.L54
	MOV.B	#0, R12
.L54:
	BIS.W	R12, R9
	MOV.W	R13, R14
	MOV.B	#0, R15
	SUB.W	26(R1), R15
	MOV.B	#1, R10
	MOV.B	#0, R12
	CMP.W	R15, R12 { JLO	.L55
	MOV.B	#0, R10
.L55:
	MOV.W	R15, R12 { SUB.W	R9, R12
	MOV.B	#1, R9
	CMP.W	R12, R15 { JLO	.L56
	MOV.B	#0, R9
.L56:
	BIS.W	R9, R10
	MOV.W	R12, R15
	MOV.B	#0, R9
	SUB.W	28(R1), R9
	SUB.W	R10, R9
	MOV.W	R8, R5
	SUB.W	R4, R5
	MOV.W	R5, 14(R1)
	MOV.B	#1, R7
	CMP.W	R5, R8 { JLO	.L57
	MOV.B	#0, R7
.L57:
	SUB.W	4(R1), R13
	MOV.B	#1, R10
	CMP.W	R13, R14 { JLO	.L58
	MOV.B	#0, R10
.L58:
	MOV.W	R13, R8 { SUB.W	R7, R8
	MOV.B	#1, R14
	CMP.W	R8, R13 { JLO	.L59
	MOV.B	#0, R14
.L59:
	BIS.W	R14, R10
	MOV.B	#1, R14
	CMP.W	R12, R15 { JLO	.L60
	MOV.B	#0, R14
.L60:
	MOV.W	R12, R5
	SUB.W	R10, R5
	MOV.W	R5, 8(R1)
	MOV.B	#1, R13
	CMP.W	R5, R12 { JLO	.L61
	MOV.B	#0, R13
.L61:
	BIS.W	R13, R14
	SUB.W	R14, R9
	MOV.W	R9, 26(R1)
	MOV.W	R8, 30(R1)
	MOV.W	10(R1), R8
	MOV.W	12(R1), R9
	MOV.W	22(R1), R10
	MOV.W	24(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R5
	MOV.W	R13, @R1
	MOV.W	R14, R7
	MOV.W	R15, 28(R1)
	MOV.W	R4, R8
	MOV.W	4(R1), R9
	MOV.W	36(R1), R10
	MOV.W	38(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R5, R10
	SUB.W	R12, R10
	MOV.W	R10, 6(R1)
	MOV.B	#1, R12
	CMP.W	R10, R5 { JLO	.L62
	MOV.B	#0, R12
.L62:
	MOV.W	@R1, R4
	SUB.W	R13, R4
	MOV.B	#1, R13
	CMP.W	R4, @R1 { JLO	.L63
	MOV.B	#0, R13
.L63:
	MOV.W	R4, R5
	SUB.W	R12, R5
	MOV.W	R5, 4(R1)
	MOV.B	#1, R12
	CMP.W	R5, R4 { JLO	.L64
	MOV.B	#0, R12
.L64:
	BIS.W	R12, R13
	MOV.W	4(R1), R4
	MOV.W	R7, R5 { SUB.W	R14, R5
	MOV.B	#1, R12
	CMP.W	R5, R7 { JLO	.L65
	MOV.B	#0, R12
.L65:
	MOV.W	R5, R7 { SUB.W	R13, R7
	MOV.B	#1, R13
	CMP.W	R7, R5 { JLO	.L66
	MOV.B	#0, R13
.L66:
	BIS.W	R13, R12
	MOV.W	R7, R5
	MOV.W	28(R1), R10
	SUB.W	R15, R10
	SUB.W	R12, R10
	MOV.W	R10, @R1
	MOV.W	14(R1), R8
	MOV.W	30(R1), R9
	MOV.W	8(R1), R10
	MOV.W	26(R1), R11
	MOV.B	#63, R12
	CALL	#__mspabi_srall
	ADD.W	6(R1), R12
	MOV.W	R12, 8(R1)
	MOV.B	#1, R10
	CMP.W	6(R1), R12 { JLO	.L67
	MOV.B	#0, R10
.L67:
	ADD.W	4(R1), R13
	MOV.B	#1, R12
	CMP.W	R4, R13 { JLO	.L68
	MOV.B	#0, R12
.L68:
	MOV.W	R10, R4
	ADD.W	R13, R4
	MOV.B	#1, R10
	CMP.W	R13, R4 { JLO	.L69
	MOV.B	#0, R10
.L69:
	BIS.W	R10, R12
	ADD.W	R7, R14
	MOV.B	#1, R7
	CMP.W	R5, R14 { JLO	.L70
	MOV.B	#0, R7
.L70:
	MOV.W	R12, R5
	ADD.W	R14, R5
	MOV.B	#1, R12
	CMP.W	R14, R5 { JLO	.L71
	MOV.B	#0, R12
.L71:
	BIS.W	R12, R7
	ADD.W	@R1, R15
	ADD.W	R15, R7
	MOV.W	8(R1), R8
	MOV.W	R4, R9
	MOV.W	R5, R10
	MOV.W	R7, R11
	MOV.B	#63, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, 6(R1)
	MOV.W	R13, @R1
	MOV.W	R14, 26(R1)
	MOV.W	R15, 28(R1)
	MOV.W	R7, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	14(R1), R12
	BIS.W	30(R1), R13
	AND.W	46(R1), R12
	AND.W	48(R1), R13
	AND.W	50(R1), R14
	AND.W	52(R1), R15
	MOV.B	#1, R8
	CMP.W	42(R1), 34(R1) { JLO	.L72
	MOV.B	#0, R8
.L72:
	MOV.B	#1, R9
	CMP.W	40(R1), 16(R1) { JLO	.L73
	MOV.B	#0, R9
.L73:
	ADD.W	16(R1), R8
	MOV.B	#1, R10
	CMP.W	16(R1), R8 { JLO	.L74
	MOV.B	#0, R10
.L74:
	BIS.W	R10, R9
	MOV.B	#1, R10
	CMP.W	44(R1), 20(R1) { JLO	.L75
	MOV.B	#0, R10
.L75:
	ADD.W	20(R1), R9
	MOV.B	#1, R7
	CMP.W	20(R1), R9 { JLO	.L76
	MOV.B	#0, R7
	BR	#.L76
.L81:
	MOV.W	R1, R10
	ADD.W	#58, R10
	MOV.B	#72, R14
	MOV.B	#0, R13
	MOV.W	R10, R12
	CALL	#memset
	; start of epilogue
	ADD.W	#130, R1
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
	MOV.W	R13, 6(R1)
	MOV.W	R13, R8
	ADD.W	#72, R8
	MOV.W	R13, R12
	MOV.B	#0, R5
	MOV.B	#0, R6
	MOV.B	#0, R10
	MOV.B	#0, R11
.L83:
	MOV.W	@R12, R9
	MOV.W	2(R12), R15
	MOV.W	4(R12), R14
	MOV.W	6(R12), R13
	ADD.W	#8, R12
	BIS.W	R9, R5
	BIS.W	R15, R6
	BIS.W	R14, R10
	BIS.W	R13, R11
	CMP.W	R8, R12 { JNE	.L83
	MOV.W	R5, R8
	MOV.W	R6, R9
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	BIS.W	R5, R12
	BIS.W	R13, R6
	BIS.W	R12, R6
	MOV.W	#0, R12 { SUB.W	R6, R12
	BIS.W	R6, R12
	CALL	#__mspabi_srli_15
	MOV.W	R12, 32(R1)
	MOV.W	32(R1), R10
	MOV.W	R10, R12
	CALL	#__mspabi_srai_15
	MOV.B	#0, R13
	MOV.B	#0, R6
	MOV.W	R13, R8 { SUB.W	R10, R8
	MOV.B	#1, R5
	CMP.W	R10, R13 { JNE	.L84
	MOV.B	#0, R5
.L84:
	MOV.W	R13, R15 { SUB.W	R12, R15
	MOV.B	#1, R14
	CMP.W	R15, R13 { JLO	.L85
	MOV.B	#0, R14
.L85:
	MOV.W	R15, R9 { SUB.W	R5, R9
	MOV.B	#1, R13
	CMP.W	R9, R15 { JLO	.L86
	MOV.B	#0, R13
.L86:
	BIS.W	R13, R14
	MOV.W	R6, R15 { SUB.W	R12, R15
	MOV.B	#1, R13
	CMP.W	R15, R6 { JLO	.L87
	MOV.B	#0, R13
.L87:
	MOV.W	R15, R10 { SUB.W	R14, R10
	MOV.B	#1, R14
	CMP.W	R10, R15 { JLO	.L88
	MOV.B	#0, R14
.L88:
	BIS.W	R14, R13
	MOV.W	#0, R14 { SUB.W	R12, R14
	MOV.W	R8, 24(R1)
	MOV.W	R9, 26(R1)
	MOV.W	R10, 28(R1)
	SUB.W	R13, R14
	MOV.W	R14, 30(R1)
	MOV.W	#p521_sc_n, @R1
	MOV.W	R7, 8(R1)
	MOV.B	#0, R6
	MOV.W	#0, 10(R1)
	MOV.W	#0, 12(R1)
	MOV.W	#0, 14(R1)
	BR	#.L109
.L108:
	BIS.W	R13, R12
	ADD.W	R15, R7
	ADD.W	R12, R7
	MOV.W	4(R1), R8
	MOV.W	R4, R9
	MOV.W	R5, R10
	MOV.W	R7, R11
	MOV.B	#63, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R6
	MOV.W	R13, 10(R1)
	MOV.W	R14, 12(R1)
	MOV.W	R15, 14(R1)
	MOV.W	R7, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	16(R1), R12
	BIS.W	18(R1), R13
	AND.W	24(R1), R12
	MOV.W	8(R1), R5
	MOV.W	R12, @R5
	AND.W	26(R1), R13
	MOV.W	R13, 2(R5)
	AND.W	28(R1), R14
	MOV.W	R14, 4(R5)
	AND.W	30(R1), R15
	MOV.W	R15, 6(R5)
	ADD.W	#8, R5
	MOV.W	R5, 8(R1)
	CMP.W	#p521_sc_n+72, @R1 { JEQ	.L112
.L109:
	MOV.W	@R1, R5
	MOV.W	@R5, R8
	MOV.W	2(R5), R9
	MOV.W	4(R5), R10
	MOV.W	6(R5), R11
	ADD.W	#8, R5
	MOV.W	R5, @R1
	MOV.W	6(R1), R5
	MOV.W	@R5, R4
	MOV.W	2(R5), 2(R1)
	MOV.W	4(R5), 20(R1)
	MOV.W	6(R5), 22(R1)
	ADD.W	#8, R5
	MOV.W	R5, 6(R1)
	MOV.W	R9, R14
	MOV.W	R8, R15 { SUB.W	R6, R15
	MOV.B	#1, R12
	CMP.W	R15, R8 { JLO	.L89
	MOV.B	#0, R12
.L89:
	MOV.W	R9, R13 { SUB.W	10(R1), R13
	MOV.B	#1, R7
	CMP.W	R13, R14 { JLO	.L90
	MOV.B	#0, R7
.L90:
	MOV.W	R13, R14 { SUB.W	R12, R14
	MOV.B	#1, R12
	CMP.W	R14, R13 { JLO	.L91
	MOV.B	#0, R12
.L91:
	BIS.W	R12, R7
	MOV.W	R14, R13
	MOV.B	#0, R6
	SUB.W	12(R1), R6
	MOV.B	#1, R5
	MOV.B	#0, R12
	CMP.W	R6, R12 { JLO	.L92
	MOV.B	#0, R5
.L92:
	MOV.W	R6, R12 { SUB.W	R7, R12
	MOV.B	#1, R7
	CMP.W	R12, R6 { JLO	.L93
	MOV.B	#0, R7
.L93:
	BIS.W	R7, R5
	MOV.W	R12, R6
	MOV.B	#0, R7
	SUB.W	14(R1), R7
	SUB.W	R5, R7
	MOV.W	R15, R5
	SUB.W	R4, R5
	MOV.W	R5, 16(R1)
	MOV.B	#1, R5
	CMP.W	16(R1), R15 { JLO	.L94
	MOV.B	#0, R5
.L94:
	SUB.W	2(R1), R14
	MOV.B	#1, R15
	CMP.W	R14, R13 { JLO	.L95
	MOV.B	#0, R15
.L95:
	MOV.W	R14, R13 { SUB.W	R5, R13
	MOV.B	#1, R5
	CMP.W	R13, R14 { JLO	.L96
	MOV.B	#0, R5
.L96:
	BIS.W	R5, R15
	MOV.B	#1, R14
	CMP.W	R12, R6 { JLO	.L97
	MOV.B	#0, R14
.L97:
	MOV.W	R12, R6
	SUB.W	R15, R6
	MOV.W	R6, 4(R1)
	MOV.B	#1, R15
	CMP.W	R6, R12 { JLO	.L98
	MOV.B	#0, R15
.L98:
	BIS.W	R15, R14
	SUB.W	R14, R7
	MOV.W	R7, 12(R1)
	MOV.W	R13, 18(R1)
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R5
	MOV.W	R13, R6
	MOV.W	R14, R7
	MOV.W	R15, 14(R1)
	MOV.W	R4, R8
	MOV.W	2(R1), R9
	MOV.W	20(R1), R10
	MOV.W	22(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R5, R10
	SUB.W	R12, R10
	MOV.W	R10, 10(R1)
	MOV.B	#1, R12
	CMP.W	R10, R5 { JLO	.L99
	MOV.B	#0, R12
.L99:
	MOV.W	R6, R4 { SUB.W	R13, R4
	MOV.B	#1, R13
	CMP.W	R4, R6 { JLO	.L100
	MOV.B	#0, R13
.L100:
	MOV.W	R4, R5
	SUB.W	R12, R5
	MOV.W	R5, 2(R1)
	MOV.B	#1, R12
	CMP.W	R5, R4 { JLO	.L101
	MOV.B	#0, R12
.L101:
	BIS.W	R12, R13
	MOV.W	2(R1), R4
	MOV.W	R7, R5 { SUB.W	R14, R5
	MOV.B	#1, R12
	CMP.W	R5, R7 { JLO	.L102
	MOV.B	#0, R12
.L102:
	MOV.W	R5, R6 { SUB.W	R13, R6
	MOV.B	#1, R13
	CMP.W	R6, R5 { JLO	.L103
	MOV.B	#0, R13
.L103:
	BIS.W	R13, R12
	MOV.W	R6, R5
	MOV.W	14(R1), R7
	SUB.W	R15, R7
	SUB.W	R12, R7
	MOV.W	16(R1), R8
	MOV.W	18(R1), R9
	MOV.W	4(R1), R10
	MOV.W	12(R1), R11
	MOV.B	#63, R12
	CALL	#__mspabi_srall
	ADD.W	10(R1), R12
	MOV.W	R12, 4(R1)
	MOV.B	#1, R12
	CMP.W	10(R1), 4(R1) { JLO	.L104
	MOV.B	#0, R12
.L104:
	ADD.W	2(R1), R13
	MOV.B	#1, R10
	CMP.W	R4, R13 { JLO	.L105
	MOV.B	#0, R10
.L105:
	MOV.W	R12, R4
	ADD.W	R13, R4
	MOV.B	#1, R12
	CMP.W	R13, R4 { JLO	.L106
	MOV.B	#0, R12
.L106:
	BIS.W	R12, R10
	ADD.W	R6, R14
	MOV.B	#1, R12
	CMP.W	R5, R14 { JLO	.L107
	MOV.B	#0, R12
.L107:
	MOV.W	R10, R5
	ADD.W	R14, R5
	MOV.B	#1, R13
	CMP.W	R14, R5 { JLO	.L108
	MOV.B	#0, R13
	BR	#.L108
.L112:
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
