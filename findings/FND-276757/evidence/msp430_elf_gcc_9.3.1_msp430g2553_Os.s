// msp430_elf_gcc_9.3.1_msp430g2553_Os
// compiler: msp430-elf-gcc (Mitto Systems Limited - msp430-gcc 9.3.1.11) 9.3.1
// cmd: msp430-elf-gcc -mmcu=msp430g2553 -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/include -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/src -I/home/marian/.hermes/cache/scratch/w1373/repo/src -S -o - /home/marian/.hermes/cache/scratch/w1435/probe_full.c -Os
// source: rbitcoin-org/libsecp521r1 @ 5576d1da62415864b2046e0e208ad63f89d95258, unmodified p521/src/scalar_impl.h + field_impl.h
// rc=0
	.file	"probe_full.c"
.text
	.balign 2
	.type	secp256k1_read_be64, @function
secp256k1_read_be64:
; start of function
; framesize_regs:     14
; framesize_locals:   2
; framesize_outgoing: 0
; framesize:          16
; elim ap -> fp       16
; elim fp -> sp       2
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#2, R1
	; end of prologue
	MOV.W	R12, R7
	MOV.B	@R12, R8
	MOV.B	#0, R9
	MOV.B	#0, R10
	MOV.B	#0, R11
	MOV.B	#56, R12
	CALL	#__mspabi_sllll
	MOV.W	R12, R4
	MOV.W	R13, R5
	MOV.W	R14, R6
	MOV.W	R15, @R1
	MOV.B	1(R7), R8
	MOV.B	#0, R11
	MOV.B	#48, R12
	CALL	#__mspabi_sllll
	BIS.W	R12, R4
	BIS.W	R13, R5
	BIS.W	R14, R6
	BIS.W	@R1, R15
	MOV.W	R15, @R1
	MOV.B	7(R7), R12
	BIS.W	R12, R4
	MOV.B	2(R7), R8
	MOV.B	#0, R11
	MOV.B	#40, R12
	CALL	#__mspabi_sllll
	BIS.W	R12, R4
	BIS.W	R13, R5
	BIS.W	R14, R6
	BIS.W	@R1, R15
	MOV.W	R15, @R1
	MOV.B	3(R7), R8
	MOV.B	#0, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	R12, R4
	BIS.W	R13, R5
	BIS.W	R14, R6
	BIS.W	@R1, R15
	MOV.W	R15, @R1
	MOV.B	4(R7), R8
	MOV.B	#0, R11
	MOV.B	#24, R12
	CALL	#__mspabi_sllll
	BIS.W	R12, R4
	BIS.W	R13, R5
	BIS.W	R14, R6
	BIS.W	@R1, R15
	MOV.W	R15, @R1
	MOV.B	5(R7), R8
	MOV.B	#0, R11
	MOV.B	#16, R12
	CALL	#__mspabi_sllll
	BIS.W	R12, R4
	BIS.W	R13, R5
	BIS.W	R14, R6
	BIS.W	@R1, R15
	MOV.W	R15, @R1
	MOV.B	6(R7), R8
	MOV.B	#0, R11
	MOV.B	#8, R12
	CALL	#__mspabi_sllll
	BIS.W	R4, R12
	BIS.W	R5, R13
	BIS.W	R6, R14
	BIS.W	@R1, R15
	; start of epilogue
	ADD.W	#2, R1
	BR	#__mspabi_func_epilog_7
	.size	secp256k1_read_be64, .-secp256k1_read_be64
	.balign 2
	.type	p521_u64_add3, @function
p521_u64_add3:
; start of function
; framesize_regs:     14
; framesize_locals:   28
; framesize_outgoing: 0
; framesize:          42
; elim ap -> fp       16
; elim fp -> sp       28
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#28, R1
	; end of prologue
	MOV.W	R12, 2(R1)
	MOV.W	R13, 4(R1)
	MOV.W	44(R1), 12(R1)
	MOV.W	46(R1), 14(R1)
	MOV.W	48(R1), 22(R1)
	MOV.W	50(R1), 24(R1)
	MOV.W	52(R1), R8
	MOV.W	54(R1), R9
	MOV.W	56(R1), R10
	MOV.W	58(R1), R11
	MOV.W	60(R1), R4
	MOV.W	62(R1), R5
	MOV.W	64(R1), @R1
	MOV.W	66(R1), 26(R1)
	MOV.W	R8, R14
	ADD.W	R4, R14
	MOV.B	#1, R12
	CMP.W	R8, R14 { JLO	.L3
	MOV.B	#0, R12
.L3:
	MOV.W	R9, R15
	ADD.W	R5, R15
	MOV.B	#1, R13
	CMP.W	R9, R15 { JLO	.L4
	MOV.B	#0, R13
.L4:
	ADD.W	R15, R12
	MOV.B	#1, R7
	CMP.W	R15, R12 { JLO	.L5
	MOV.B	#0, R7
.L5:
	BIS.W	R7, R13
	MOV.W	12(R1), R7
	ADD.W	R14, R7
	MOV.W	R7, 8(R1)
	MOV.B	#1, R7
	CMP.W	R14, 8(R1) { JLO	.L8
	MOV.B	#0, R7
.L8:
	MOV.W	14(R1), R15
	ADD.W	R12, R15
	MOV.B	#1, R14
	CMP.W	R12, R15 { JLO	.L9
	MOV.B	#0, R14
.L9:
	ADD.W	R15, R7
	MOV.W	R7, 6(R1)
	MOV.B	#1, R12
	CMP.W	R15, R7 { JLO	.L10
	MOV.B	#0, R12
.L10:
	BIS.W	R12, R14
	ADD.W	R13, R14
	MOV.W	R14, 10(R1)
	MOV.B	#1, R12
	CMP.W	R13, R14 { JLO	.L12
	MOV.B	#0, R12
.L12:
	MOV.W	R12, 20(R1)
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, 16(R1)
	MOV.W	R13, R7
	MOV.W	R14, 18(R1)
	MOV.W	R15, R6
	MOV.W	R4, R8
	MOV.W	R5, R9
	MOV.W	@R1, R10
	MOV.W	26(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	ADD.W	16(R1), R12
	MOV.W	R12, @R1
	MOV.B	#1, R5
	CMP.W	16(R1), R12 { JLO	.L13
	MOV.B	#0, R5
.L13:
	ADD.W	R7, R13
	MOV.B	#1, R10
	CMP.W	R7, R13 { JLO	.L14
	MOV.B	#0, R10
.L14:
	ADD.W	R13, R5
	MOV.B	#1, R12
	CMP.W	R13, R5 { JLO	.L15
	MOV.B	#0, R12
.L15:
	BIS.W	R12, R10
	ADD.W	18(R1), R14
	MOV.B	#1, R12
	CMP.W	18(R1), R14 { JLO	.L16
	MOV.B	#0, R12
.L16:
	MOV.W	R10, R7
	ADD.W	R14, R7
	MOV.B	#1, R13
	CMP.W	R14, R7 { JLO	.L17
	MOV.B	#0, R13
.L17:
	BIS.W	R13, R12
	ADD.W	R15, R6
	ADD.W	R12, R6
	MOV.W	12(R1), R8
	MOV.W	14(R1), R9
	MOV.W	22(R1), R10
	MOV.W	24(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	@R1, R4
	ADD.W	R12, R4
	MOV.B	#1, R12
	CMP.W	@R1, R4 { JLO	.L18
	MOV.B	#0, R12
.L18:
	ADD.W	R5, R13
	MOV.B	#1, R10
	CMP.W	R5, R13 { JLO	.L19
	MOV.B	#0, R10
.L19:
	MOV.W	R12, R5
	ADD.W	R13, R5
	MOV.B	#1, R12
	CMP.W	R13, R5 { JLO	.L20
	MOV.B	#0, R12
.L20:
	BIS.W	R12, R10
	ADD.W	R7, R14
	MOV.B	#1, R12
	CMP.W	R7, R14 { JLO	.L21
	MOV.B	#0, R12
.L21:
	MOV.W	R10, R7
	ADD.W	R14, R7
	MOV.B	#1, R13
	CMP.W	R14, R7 { JLO	.L22
	MOV.B	#0, R13
.L22:
	BIS.W	R13, R12
	ADD.W	R15, R6
	ADD.W	R12, R6
	MOV.W	8(R1), R8
	MOV.W	6(R1), R9
	MOV.W	10(R1), R10
	MOV.W	20(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R4, R8
	ADD.W	R12, R8
	MOV.B	#1, R9
	CMP.W	R4, R8 { JLO	.L23
	MOV.B	#0, R9
.L23:
	ADD.W	R5, R13
	MOV.B	#1, R10
	CMP.W	R5, R13 { JLO	.L24
	MOV.B	#0, R10
.L24:
	ADD.W	R13, R9
	MOV.B	#1, R12
	CMP.W	R13, R9 { JLO	.L25
	MOV.B	#0, R12
.L25:
	BIS.W	R12, R10
	ADD.W	R7, R14
	MOV.B	#1, R12
	CMP.W	R7, R14 { JLO	.L26
	MOV.B	#0, R12
.L26:
	ADD.W	R14, R10
	MOV.B	#1, R13
	CMP.W	R14, R10 { JLO	.L27
	MOV.B	#0, R13
.L27:
	BIS.W	R13, R12
	ADD.W	R15, R6
	ADD.W	R12, R6
	MOV.W	R6, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	8(R1), R12
	MOV.W	2(R1), R7
	MOV.W	R12, @R7
	BIS.W	6(R1), R13
	MOV.W	R13, 2(R7)
	MOV.W	R14, 4(R7)
	MOV.W	R15, 6(R7)
	MOV.W	R6, R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	4(R1), R7
	MOV.W	R12, @R7
	MOV.W	R13, 2(R7)
	MOV.W	R14, 4(R7)
	MOV.W	R15, 6(R7)
	; start of epilogue
	ADD.W	#28, R1
	BR	#__mspabi_func_epilog_7
	.size	p521_u64_add3, .-p521_u64_add3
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
	CMP.W	R14, R8 { JLO	.L29
	MOV.B	#0, R7
.L29:
	MOV.W	R9, R15 { SUB.W	12(R1), R15
	MOV.B	#1, R12
	CMP.W	R15, R9 { JLO	.L30
	MOV.B	#0, R12
.L30:
	MOV.W	R15, R13 { SUB.W	R7, R13
	MOV.B	#1, R7
	CMP.W	R13, R15 { JLO	.L31
	MOV.B	#0, R7
.L31:
	BIS.W	R7, R12
	MOV.W	#0, R15 { SUB.W	R12, R15
	MOV.B	#1, R7
	CMP.W	#0, R12 { JNE	.L33
	MOV.B	#0, R7
.L33:
	MOV.W	#0, R12 { SUB.W	R7, R12
	MOV.W	R14, R7
	SUB.W	R6, R7
	MOV.W	R7, 8(R1)
	MOV.B	#1, R7
	CMP.W	8(R1), R14 { JLO	.L34
	MOV.B	#0, R7
.L34:
	MOV.W	R13, R6 { SUB.W	R5, R6
	MOV.B	#1, R14
	CMP.W	R6, R13 { JLO	.L35
	MOV.B	#0, R14
.L35:
	MOV.W	R6, R13
	SUB.W	R7, R13
	MOV.W	R13, 6(R1)
	MOV.B	#1, R13
	CMP.W	6(R1), R6 { JLO	.L36
	MOV.B	#0, R13
.L36:
	BIS.W	R13, R14
	MOV.W	R15, R7 { SUB.W	4(R1), R7
	MOV.B	#1, R13
	CMP.W	R7, R15 { JLO	.L37
	MOV.B	#0, R13
.L37:
	MOV.W	R7, R6
	SUB.W	R14, R6
	MOV.W	R6, 4(R1)
	MOV.B	#1, R14
	CMP.W	R6, R7 { JLO	.L38
	MOV.B	#0, R14
.L38:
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
	CMP.W	R4, R5 { JLO	.L39
	MOV.B	#0, R10
.L39:
	MOV.W	R6, R12 { SUB.W	R13, R12
	MOV.B	#1, R13
	CMP.W	R12, R6 { JLO	.L40
	MOV.B	#0, R13
.L40:
	MOV.W	R12, R5 { SUB.W	R10, R5
	MOV.B	#1, R10
	CMP.W	R5, R12 { JLO	.L41
	MOV.B	#0, R10
.L41:
	BIS.W	R10, R13
	MOV.W	R7, R10 { SUB.W	R14, R10
	MOV.B	#1, R12
	CMP.W	R10, R7 { JLO	.L42
	MOV.B	#0, R12
.L42:
	MOV.W	R10, R6 { SUB.W	R13, R6
	MOV.B	#1, R13
	CMP.W	R6, R10 { JLO	.L43
	MOV.B	#0, R13
.L43:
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
	CMP.W	R4, R8 { JLO	.L44
	MOV.B	#0, R9
.L44:
	ADD.W	R5, R13
	MOV.B	#1, R10
	CMP.W	R5, R13 { JLO	.L45
	MOV.B	#0, R10
.L45:
	ADD.W	R13, R9
	MOV.B	#1, R12
	CMP.W	R13, R9 { JLO	.L46
	MOV.B	#0, R12
.L46:
	BIS.W	R12, R10
	ADD.W	R6, R14
	MOV.B	#1, R12
	CMP.W	R6, R14 { JLO	.L47
	MOV.B	#0, R12
.L47:
	ADD.W	R14, R10
	MOV.B	#1, R13
	CMP.W	R14, R10 { JLO	.L48
	MOV.B	#0, R13
.L48:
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
.L50:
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
	CMP.W	R8, R10 { JNE	.L50
	MOV.B	#1, R12
	SUB.W	24(R1), R12
	; start of epilogue
	ADD.W	#40, R1
	BR	#__mspabi_func_epilog_6
	.size	p521_sc_gte_n, .-p521_sc_gte_n
	.balign 2
	.type	p521_sc_csub_n, @function
p521_sc_csub_n:
; start of function
; framesize_regs:     14
; framesize_locals:   36
; framesize_outgoing: 24
; framesize:          74
; elim ap -> fp       16
; elim fp -> sp       60
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#60, R1
	; end of prologue
	MOV.W	R12, R8
	MOV.W	R13, R10
	MOV.W	R14, 42(R1)
	MOV.W	42(R1), R6
	MOV.W	R6, R12
	MOV.B	#15, R13
	CALL	#__mspabi_srai
	MOV.W	R12, R9
	MOV.B	#0, R11
	SUB.W	R6, R11
	MOV.W	R11, 40(R1)
	MOV.B	#1, R12
	CMP.W	#0, R6 { JNE	.L53
	MOV.B	#0, R12
.L53:
	MOV.W	#0, R14 { SUB.W	R9, R14
	MOV.B	#1, R13
	CMP.W	#0, R9 { JNE	.L54
	MOV.B	#0, R13
.L54:
	MOV.W	R14, R15
	SUB.W	R12, R15
	MOV.W	R15, 26(R1)
	MOV.B	#1, R12
	CMP.W	R15, R14 { JLO	.L55
	MOV.B	#0, R12
.L55:
	BIS.W	R12, R13
	MOV.W	#0, R14 { SUB.W	R9, R14
	MOV.B	#1, R12
	CMP.W	#0, R9 { JNE	.L56
	MOV.B	#0, R12
.L56:
	MOV.W	R14, R11
	SUB.W	R13, R11
	MOV.W	R11, 28(R1)
	MOV.B	#1, R13
	CMP.W	R11, R14 { JLO	.L57
	MOV.B	#0, R13
.L57:
	BIS.W	R13, R12
	MOV.W	#0, R13 { SUB.W	R9, R13
	SUB.W	R12, R13
	MOV.W	R13, 38(R1)
	MOV.W	#0, 44(R1)
	MOV.W	#0, 46(R1)
	MOV.W	#0, 48(R1)
	MOV.W	#0, 50(R1)
	MOV.W	#p521_sc_n, R7
	MOV.W	R10, R15
	ADD.W	#72, R15
	MOV.W	R15, 36(R1)
.L63:
	MOV.W	@R10, 24(R1)
	MOV.W	2(R10), 30(R1)
	MOV.W	4(R10), 32(R1)
	MOV.W	6(R10), 34(R1)
	ADD.W	#8, R10
	MOV.W	@R7, R15
	MOV.W	2(R7), R14
	MOV.W	4(R7), R13
	MOV.W	6(R7), R12
	ADD.W	#8, R7
	MOV.W	44(R1), 16(R1)
	MOV.W	46(R1), 18(R1)
	MOV.W	48(R1), 20(R1)
	MOV.W	50(R1), 22(R1)
	MOV.W	R15, 8(R1)
	MOV.W	R14, 10(R1)
	MOV.W	R13, 12(R1)
	MOV.W	R12, 14(R1)
	MOV.W	24(R1), @R1
	MOV.W	30(R1), 2(R1)
	MOV.W	32(R1), 4(R1)
	MOV.W	34(R1), 6(R1)
	MOV.W	R1, R13
	ADD.W	#44, R13
	MOV.W	R1, R12
	ADD.W	#52, R12
	CALL	#p521_u64_subb
	MOV.W	R6, R15
	ADD.W	#-1, R15
	MOV.B	#1, R14
	CMP.W	#0, R6 { JNE	.L58
	MOV.B	#0, R14
.L58:
	MOV.W	R9, R5
	ADD.W	#-1, R5
	MOV.B	#1, R12
	CMP.W	#0, R9 { JNE	.L59
	MOV.B	#0, R12
.L59:
	ADD.W	R5, R14
	MOV.B	#1, R13
	CMP.W	R5, R14 { JLO	.L60
	MOV.B	#0, R13
.L60:
	BIS.W	R13, R12
	MOV.B	#1, R13
	CMP.W	R9, R5 { JLO	.L61
	MOV.B	#0, R13
.L61:
	ADD.W	R5, R12
	MOV.B	#1, R4
	CMP.W	R5, R12 { JLO	.L62
	MOV.B	#0, R4
.L62:
	BIS.W	R4, R13
	MOV.W	R9, R5
	ADD.W	#-1, R5
	ADD.W	R5, R13
	AND.W	24(R1), R15
	AND.W	30(R1), R14
	AND.W	32(R1), R12
	AND.W	34(R1), R13
	MOV.W	40(R1), R4
	AND.W	52(R1), R4
	MOV.W	26(R1), R5
	AND.W	54(R1), R5
	MOV.W	28(R1), R11
	AND.W	56(R1), R11
	MOV.W	R11, 24(R1)
	MOV.W	38(R1), R11
	AND.W	58(R1), R11
	BIS.W	R4, R15
	MOV.W	R15, @R8
	BIS.W	R5, R14
	MOV.W	R14, 2(R8)
	BIS.W	24(R1), R12
	MOV.W	R12, 4(R8)
	BIS.W	R11, R13
	MOV.W	R13, 6(R8)
	ADD.W	#8, R8
	CMP.W	36(R1), R10 { JNE	.L63
	; start of epilogue
	ADD.W	#60, R1
	BR	#__mspabi_func_epilog_7
	.size	p521_sc_csub_n, .-p521_sc_csub_n
	.balign 2
	.type	p521_scalar_is_zero, @function
p521_scalar_is_zero:
; start of function
; framesize_regs:     10
; framesize_locals:   0
; framesize_outgoing: 0
; framesize:          10
; elim ap -> fp       12
; elim fp -> sp       0
; saved regs: R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	; end of prologue
	MOV.W	R12, R13
	ADD.W	#72, R13
	MOV.B	#0, R8
	MOV.B	#0, R9
	MOV.B	#0, R10
	MOV.B	#0, R11
.L66:
	MOV.W	@R12, R6
	MOV.W	2(R12), R7
	MOV.W	4(R12), R15
	MOV.W	6(R12), R14
	ADD.W	#8, R12
	BIS.W	R6, R8
	BIS.W	R7, R9
	BIS.W	R15, R10
	BIS.W	R14, R11
	CMP.W	R12, R13 { JNE	.L66
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	BIS.W	R12, R8
	BIS.W	R13, R9
	BIS.W	R8, R9
	MOV.W	R9, R12
	ADD.W	#-1, R12
	BIC.W	R9, R12
	MOV.B	#15, R13
	CALL	#__mspabi_srli
	; start of epilogue
	BR	#__mspabi_func_epilog_5
	.size	p521_scalar_is_zero, .-p521_scalar_is_zero
	.balign 2
	.type	p521_scalar_negate, @function
p521_scalar_negate:
; start of function
; framesize_regs:     14
; framesize_locals:   26
; framesize_outgoing: 24
; framesize:          64
; elim ap -> fp       16
; elim fp -> sp       50
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#50, R1
	; end of prologue
	MOV.W	R12, R9
	MOV.W	R13, R10
	MOV.W	R13, R12
	CALL	#p521_scalar_is_zero
	MOV.W	R12, R13
	ADD.W	#-1, R13
	BIC.W	R12, R13
	MOV.W	R13, R12
	MOV.B	#15, R13
	CALL	#__mspabi_srli
	MOV.W	R12, 32(R1)
	MOV.W	32(R1), R8
	MOV.W	R8, R12
	MOV.B	#15, R13
	CALL	#__mspabi_srai
	MOV.W	#0, R5 { SUB.W	R8, R5
	MOV.B	#1, R13
	CMP.W	#0, R8 { JNE	.L69
	MOV.B	#0, R13
.L69:
	MOV.W	#0, R15 { SUB.W	R12, R15
	MOV.B	#1, R14
	CMP.W	#0, R12 { JNE	.L70
	MOV.B	#0, R14
.L70:
	MOV.W	R15, R6 { SUB.W	R13, R6
	MOV.B	#1, R13
	CMP.W	R6, R15 { JLO	.L71
	MOV.B	#0, R13
.L71:
	BIS.W	R13, R14
	MOV.W	#0, R15 { SUB.W	R12, R15
	MOV.B	#1, R13
	CMP.W	#0, R12 { JNE	.L72
	MOV.B	#0, R13
.L72:
	MOV.W	R15, R7 { SUB.W	R14, R7
	MOV.B	#1, R14
	CMP.W	R7, R15 { JLO	.L73
	MOV.B	#0, R14
.L73:
	BIS.W	R14, R13
	MOV.W	#0, R14 { SUB.W	R12, R14
	SUB.W	R13, R14
	MOV.W	R14, 26(R1)
	MOV.W	#0, 34(R1)
	MOV.W	#0, 36(R1)
	MOV.W	#0, 38(R1)
	MOV.W	#0, 40(R1)
	MOV.W	#p521_sc_n, R8
	MOV.W	R10, R12
	ADD.W	#72, R12
	MOV.W	R12, 24(R1)
.L74:
	MOV.W	@R8, R13
	MOV.W	2(R8), R12
	MOV.W	4(R8), 28(R1)
	MOV.W	6(R8), 30(R1)
	ADD.W	#8, R8
	MOV.W	@R10, R4
	MOV.W	2(R10), R11
	MOV.W	4(R10), R15
	MOV.W	6(R10), R14
	ADD.W	#8, R10
	MOV.W	34(R1), 16(R1)
	MOV.W	36(R1), 18(R1)
	MOV.W	38(R1), 20(R1)
	MOV.W	40(R1), 22(R1)
	MOV.W	R4, 8(R1)
	MOV.W	R11, 10(R1)
	MOV.W	R15, 12(R1)
	MOV.W	R14, 14(R1)
	MOV.W	R13, @R1
	MOV.W	R12, 2(R1)
	MOV.W	28(R1), 4(R1)
	MOV.W	30(R1), 6(R1)
	MOV.W	R1, R13
	ADD.W	#34, R13
	MOV.W	R1, R12
	ADD.W	#42, R12
	CALL	#p521_u64_subb
	MOV.W	42(R1), R12
	AND.W	R5, R12
	MOV.W	R12, @R9
	MOV.W	44(R1), R12
	AND.W	R6, R12
	MOV.W	R12, 2(R9)
	MOV.W	46(R1), R12
	AND.W	R7, R12
	MOV.W	R12, 4(R9)
	MOV.W	26(R1), R12
	AND.W	48(R1), R12
	MOV.W	R12, 6(R9)
	ADD.W	#8, R9
	CMP.W	24(R1), R10 { JNE	.L74
	; start of epilogue
	ADD.W	#50, R1
	BR	#__mspabi_func_epilog_7
	.size	p521_scalar_negate, .-p521_scalar_negate
	.balign 2
	.type	p521_scalar_cmov, @function
p521_scalar_cmov:
; start of function
; framesize_regs:     14
; framesize_locals:   16
; framesize_outgoing: 0
; framesize:          30
; elim ap -> fp       16
; elim fp -> sp       16
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#16, R1
	; end of prologue
	MOV.W	R12, R9
	MOV.W	R13, R10
	MOV.W	R14, 14(R1)
	MOV.W	14(R1), R8
	MOV.W	R8, R12
	MOV.B	#15, R13
	CALL	#__mspabi_srai
	MOV.W	R8, R6
	ADD.W	#-1, R6
	MOV.W	R6, 10(R1)
	MOV.B	#1, R15
	CMP.W	#0, R8 { JNE	.L77
	MOV.B	#0, R15
.L77:
	MOV.W	R12, R13
	ADD.W	#-1, R13
	MOV.B	#1, R14
	CMP.W	#0, R12 { JNE	.L78
	MOV.B	#0, R14
.L78:
	ADD.W	R13, R15
	MOV.B	#1, R7
	CMP.W	R13, R15 { JLO	.L79
	MOV.B	#0, R7
.L79:
	BIS.W	R7, R14
	MOV.B	#1, R7
	CMP.W	R12, R13 { JLO	.L80
	MOV.B	#0, R7
.L80:
	ADD.W	R13, R14
	MOV.B	#1, R6
	CMP.W	R13, R14 { JLO	.L81
	MOV.B	#0, R6
.L81:
	BIS.W	R6, R7
	ADD.W	R13, R7
	MOV.W	R7, 6(R1)
	MOV.B	#0, R13
	SUB.W	R8, R13
	MOV.W	R13, 12(R1)
	MOV.B	#1, R13
	CMP.W	#0, R8 { JNE	.L82
	MOV.B	#0, R13
.L82:
	MOV.W	#0, R7 { SUB.W	R12, R7
	MOV.B	#1, R8
	CMP.W	#0, R12 { JNE	.L83
	MOV.B	#0, R8
.L83:
	MOV.W	R7, R6
	SUB.W	R13, R6
	MOV.W	R6, @R1
	MOV.B	#1, R13
	CMP.W	R6, R7 { JLO	.L84
	MOV.B	#0, R13
.L84:
	BIS.W	R13, R8
	MOV.W	#0, R7 { SUB.W	R12, R7
	MOV.B	#1, R13
	CMP.W	#0, R12 { JNE	.L85
	MOV.B	#0, R13
.L85:
	MOV.W	R7, R6
	SUB.W	R8, R6
	MOV.W	R6, 2(R1)
	MOV.B	#1, R8
	CMP.W	R6, R7 { JLO	.L86
	MOV.B	#0, R8
.L86:
	BIS.W	R8, R13
	MOV.W	#0, R8 { SUB.W	R12, R8
	SUB.W	R13, R8
	MOV.W	R8, 8(R1)
	MOV.W	R9, R12
	MOV.W	R10, R13
	MOV.W	R9, R10
	ADD.W	#72, R10
	MOV.W	R10, 4(R1)
.L87:
	MOV.W	@R12, R4
	MOV.W	2(R12), R6
	MOV.W	4(R12), R8
	MOV.W	6(R12), R10
	ADD.W	#8, R12
	MOV.W	@R13, R5
	MOV.W	2(R13), R7
	MOV.W	4(R13), R9
	MOV.W	6(R13), R11
	ADD.W	#8, R13
	AND.W	10(R1), R4
	AND.W	R15, R6
	AND.W	R14, R8
	AND.W	6(R1), R10
	AND.W	12(R1), R5
	AND.W	@R1, R7
	AND.W	2(R1), R9
	AND.W	8(R1), R11
	BIS.W	R5, R4
	MOV.W	R4, -8(R12)
	BIS.W	R7, R6
	MOV.W	R6, -6(R12)
	BIS.W	R9, R8
	MOV.W	R8, -4(R12)
	BIS.W	R11, R10
	MOV.W	R10, -2(R12)
	CMP.W	4(R1), R12 { JNE	.L87
	; start of epilogue
	ADD.W	#16, R1
	BR	#__mspabi_func_epilog_7
	.size	p521_scalar_cmov, .-p521_scalar_cmov
	.balign 2
	.type	secp256k1_memzero_explicit, @function
secp256k1_memzero_explicit:
; start of function
; framesize_regs:     2
; framesize_locals:   0
; framesize_outgoing: 0
; framesize:          2
; elim ap -> fp       4
; elim fp -> sp       0
; saved regs: R10
	; start of prologue
	PUSH	R10
	; end of prologue
	MOV.W	R12, R10
	MOV.W	R13, R14
	MOV.B	#0, R13
	CALL	#memset
	; start of epilogue
	POP	R10
	RET
	.size	secp256k1_memzero_explicit, .-secp256k1_memzero_explicit
	.global	__mspabi_mpyll
	.balign 2
	.type	p521_scalar_set_b66, @function
p521_scalar_set_b66:
; start of function
; framesize_regs:     14
; framesize_locals:   202
; framesize_outgoing: 24
; framesize:          240
; elim ap -> fp       16
; elim fp -> sp       226
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#226, R1
	; end of prologue
	MOV.W	R12, 52(R1)
	MOV.W	R13, R7
	MOV.W	R14, 24(R1)
	MOV.W	R13, R6
	ADD.W	#58, R6
	MOV.W	R1, R10
	ADD.W	#82, R10
	MOV.W	R1, R8
	ADD.W	#146, R8
	MOV.W	R6, R5
	MOV.W	R10, R9
.L91:
	MOV.W	R5, R12
	CALL	#secp256k1_read_be64
	MOV.W	R12, @R10
	MOV.W	R13, 2(R10)
	MOV.W	R14, 4(R10)
	MOV.W	R15, 6(R10)
	ADD.W	#8, R10
	ADD.W	#-8, R5
	CMP.W	R10, R8 { JNE	.L91
	MOV.B	@R7, R10
	MOV.B	1(R7), R12
	MOV.B	#8, R13
	CALL	#__mspabi_slli
	BIS.W	R12, R10
	MOV.W	R10, R12
	MOV.B	#8, R13
	CALL	#__mspabi_slli
	MOV.W	R12, R8
	MOV.W	R10, R12
	MOV.B	#8, R13
	CALL	#__mspabi_srli
	BIS.W	R12, R8
	MOV.W	R8, 146(R1)
	MOV.W	#0, 148(R1)
	MOV.W	#0, 150(R1)
	MOV.W	#0, 152(R1)
	MOV.W	R9, R12
	CALL	#p521_sc_gte_n
	MOV.W	R12, 26(R1)
	CMP.W	#0, 24(R1) { JEQ	.L92
	MOV.B	#0, R9
	MOV.B	#0, R10
	MOV.B	#0, R11
	MOV.B	#9, R12
	CALL	#__mspabi_srlll
	MOV.W	#0, R8 { SUB.W	R12, R8
	MOV.B	#1, R10
	CMP.W	#0, R12 { JNE	.L93
	MOV.B	#0, R10
.L93:
	MOV.W	#0, R5 { SUB.W	R13, R5
	MOV.B	#1, R11
	CMP.W	#0, R13 { JNE	.L94
	MOV.B	#0, R11
.L94:
	MOV.W	R5, R9 { SUB.W	R10, R9
	MOV.B	#1, R10
	CMP.W	R9, R5 { JLO	.L95
	MOV.B	#0, R10
.L95:
	BIS.W	R10, R11
	MOV.W	#0, R4 { SUB.W	R14, R4
	MOV.B	#1, R5
	CMP.W	#0, R14 { JNE	.L96
	MOV.B	#0, R5
.L96:
	MOV.W	R4, R10 { SUB.W	R11, R10
	MOV.B	#1, R11
	CMP.W	R10, R4 { JLO	.L97
	MOV.B	#0, R11
.L97:
	BIS.W	R11, R5
	MOV.W	#0, R11 { SUB.W	R15, R11
	SUB.W	R5, R11
	BIS.W	R12, R8
	BIS.W	R13, R9
	BIS.W	R14, R10
	BIS.W	R15, R11
	MOV.B	#63, R12
	CALL	#__mspabi_srlll
	BIS.W	26(R1), R12
	MOV.W	24(R1), R8
	MOV.W	R12, @R8
.L92:
	MOV.W	R1, R9
	ADD.W	#218, R9
	MOV.W	R1, R10
	ADD.W	#154, R10
.L98:
	MOV.W	R6, R12
	CALL	#secp256k1_read_be64
	MOV.W	R12, @R10
	MOV.W	R13, 2(R10)
	MOV.W	R14, 4(R10)
	MOV.W	R15, 6(R10)
	ADD.W	#8, R10
	ADD.W	#-8, R6
	CMP.W	R10, R9 { JNE	.L98
	MOV.B	@R7, R10
	MOV.B	1(R7), R12
	MOV.B	#8, R13
	CALL	#__mspabi_slli
	BIS.W	R12, R10
	MOV.W	R10, R12
	MOV.B	#8, R13
	CALL	#__mspabi_slli
	MOV.W	R12, R8
	MOV.W	R10, R12
	MOV.B	#8, R13
	CALL	#__mspabi_srli
	BIS.W	R12, R8
	MOV.B	#0, R9
	MOV.B	#0, R10
	MOV.B	#0, R11
	MOV.B	#9, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, 36(R1)
	MOV.W	R13, 38(R1)
	MOV.W	R14, 40(R1)
	MOV.W	R15, 42(R1)
	AND.W	#511, R8
	MOV.W	R8, 218(R1)
	MOV.W	#0, 220(R1)
	MOV.W	#0, 222(R1)
	MOV.W	#0, 224(R1)
	MOV.W	#p521_sc_nc, 24(R1)
	MOV.W	R1, R4
	ADD.W	#154, R4
	MOV.W	#0, 26(R1)
	MOV.B	#0, R5
	MOV.B	#0, R6
	MOV.B	#0, R7
.L114:
	MOV.W	24(R1), R10
	MOV.W	@R10, R8
	MOV.W	2(R10), R9
	MOV.W	4(R10), 28(R1)
	MOV.W	6(R10), 30(R1)
	ADD.W	#8, R10
	MOV.W	R10, 24(R1)
	MOV.W	36(R1), R12
	MOV.W	38(R1), R13
	MOV.W	40(R1), R14
	MOV.W	42(R1), R15
	MOV.B	#0, R10
	MOV.B	#0, R11
	CALL	#__mspabi_mpyll
	MOV.W	R12, 44(R1)
	MOV.W	R13, 46(R1)
	MOV.W	R14, 32(R1)
	MOV.W	R15, 34(R1)
	MOV.W	28(R1), R10
	MOV.W	30(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R8
	MOV.W	R13, R9
	MOV.W	R14, R10
	MOV.W	R15, R11
	MOV.W	36(R1), R12
	MOV.W	38(R1), R13
	MOV.W	40(R1), R14
	MOV.W	42(R1), R15
	CALL	#__mspabi_mpyll
	MOV.W	R12, 48(R1)
	MOV.W	R13, 50(R1)
	MOV.W	R14, 62(R1)
	MOV.W	R15, 64(R1)
	MOV.W	44(R1), R8
	MOV.W	46(R1), R9
	MOV.W	32(R1), R10
	MOV.W	34(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	48(R1), R8
	ADD.W	R12, R8
	MOV.W	R8, 32(R1)
	MOV.B	#1, R9
	CMP.W	R12, R8 { JLO	.L99
	MOV.B	#0, R9
.L99:
	MOV.W	50(R1), R10
	ADD.W	R13, R10
	MOV.B	#1, R12
	CMP.W	R13, R10 { JLO	.L100
	MOV.B	#0, R12
.L100:
	ADD.W	R10, R9
	MOV.W	R9, 28(R1)
	MOV.B	#1, R13
	CMP.W	R10, R9 { JLO	.L101
	MOV.B	#0, R13
.L101:
	BIS.W	R13, R12
	ADD.W	R14, R12
	MOV.W	R12, 30(R1)
	MOV.B	#1, R12
	CMP.W	R14, 30(R1) { JLO	.L103
	MOV.B	#0, R12
.L103:
	ADD.W	R15, R12
	MOV.W	R12, 34(R1)
	MOV.W	@R4, 54(R1)
	MOV.W	2(R4), 56(R1)
	MOV.W	4(R4), 58(R1)
	MOV.W	6(R4), 60(R1)
	ADD.W	#8, R4
	MOV.W	26(R1), 16(R1)
	MOV.W	R5, 18(R1)
	MOV.W	R6, 20(R1)
	MOV.W	R7, 22(R1)
	MOV.W	32(R1), R8
	MOV.W	28(R1), R9
	MOV.W	30(R1), R10
	MOV.W	R12, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	44(R1), R12
	MOV.W	R12, 8(R1)
	BIS.W	46(R1), R13
	MOV.W	R13, 10(R1)
	MOV.W	R14, 12(R1)
	MOV.W	R15, 14(R1)
	MOV.W	54(R1), @R1
	MOV.W	56(R1), 2(R1)
	MOV.W	58(R1), 4(R1)
	MOV.W	60(R1), 6(R1)
	MOV.W	R1, R13
	ADD.W	#74, R13
	MOV.W	R1, R12
	ADD.W	#66, R12
	CALL	#p521_u64_add3
	MOV.W	66(R1), -8(R4)
	MOV.W	68(R1), -6(R4)
	MOV.W	70(R1), -4(R4)
	MOV.W	72(R1), -2(R4)
	MOV.W	48(R1), R8
	MOV.W	50(R1), R9
	MOV.W	62(R1), R10
	MOV.W	64(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R10
	MOV.W	R15, R7
	MOV.W	76(R1), R9
	MOV.W	78(R1), R12
	MOV.W	80(R1), R15
	MOV.W	R10, R8
	ADD.W	74(R1), R8
	MOV.W	R8, 26(R1)
	MOV.B	#1, R6
	CMP.W	R10, R8 { JLO	.L104
	MOV.B	#0, R6
.L104:
	MOV.W	R13, R10
	ADD.W	R9, R10
	MOV.B	#1, R5
	CMP.W	R13, R10 { JLO	.L105
	MOV.B	#0, R5
.L105:
	ADD.W	R10, R6
	MOV.B	#1, R13
	CMP.W	R10, R6 { JLO	.L106
	MOV.B	#0, R13
.L106:
	BIS.W	R13, R5
	ADD.W	R14, R12
	MOV.B	#1, R13
	CMP.W	R14, R12 { JLO	.L107
	MOV.B	#0, R13
.L107:
	ADD.W	R12, R5
	MOV.B	#1, R14
	CMP.W	R12, R5 { JLO	.L108
	MOV.B	#0, R14
.L108:
	BIS.W	R14, R13
	ADD.W	R15, R7
	ADD.W	R13, R7
	MOV.W	32(R1), R8
	MOV.W	28(R1), R9
	MOV.W	30(R1), R10
	MOV.W	34(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	ADD.W	26(R1), R12
	MOV.B	#1, R9
	CMP.W	26(R1), R12 { JLO	.L109
	MOV.B	#0, R9
.L109:
	ADD.W	R6, R13
	MOV.B	#1, R10
	CMP.W	R6, R13 { JLO	.L110
	MOV.B	#0, R10
.L110:
	ADD.W	R13, R9
	MOV.B	#1, R8
	CMP.W	R13, R9 { JLO	.L111
	MOV.B	#0, R8
.L111:
	BIS.W	R8, R10
	ADD.W	R5, R14
	MOV.B	#1, R13
	CMP.W	R5, R14 { JLO	.L112
	MOV.B	#0, R13
.L112:
	ADD.W	R14, R10
	MOV.B	#1, R8
	CMP.W	R14, R10 { JLO	.L113
	MOV.B	#0, R8
.L113:
	BIS.W	R8, R13
	ADD.W	R15, R7
	MOV.W	R12, 26(R1)
	MOV.W	R9, R5
	MOV.W	R10, R6
	ADD.W	R13, R7
	MOV.W	#p521_sc_nc+40, R10
	CMP.W	24(R1), R10 { JNE	.L114
	MOV.W	R1, R10
	ADD.W	#194, R10
	MOV.B	#226, R9
	ADD.W	R1, R9
.L115:
	MOV.W	@R10, R14
	MOV.W	2(R10), R13
	MOV.W	4(R10), R12
	MOV.W	6(R10), 6(R1)
	ADD.W	#8, R10
	MOV.W	#0, 16(R1)
	MOV.W	#0, 18(R1)
	MOV.W	#0, 20(R1)
	MOV.W	#0, 22(R1)
	MOV.W	26(R1), 8(R1)
	MOV.W	R5, 10(R1)
	MOV.W	R6, 12(R1)
	MOV.W	R7, 14(R1)
	MOV.W	R14, @R1
	MOV.W	R13, 2(R1)
	MOV.W	R12, 4(R1)
	MOV.W	R1, R13
	ADD.W	#74, R13
	MOV.W	R1, R12
	ADD.W	#66, R12
	CALL	#p521_u64_add3
	MOV.W	66(R1), -8(R10)
	MOV.W	68(R1), -6(R10)
	MOV.W	70(R1), -4(R10)
	MOV.W	72(R1), -2(R10)
	MOV.W	74(R1), 26(R1)
	MOV.W	76(R1), R5
	MOV.W	78(R1), R6
	MOV.W	80(R1), R7
	CMP.W	R10, R9 { JNE	.L115
	MOV.W	R1, R12
	ADD.W	#154, R12
	CALL	#p521_sc_gte_n
	MOV.W	R12, R14
	MOV.W	R1, R13
	ADD.W	#154, R13
	MOV.W	52(R1), R12
	CALL	#p521_sc_csub_n
	MOV.W	#secp256k1_memzero_explicit, R10
	MOV.B	#72, R13
	MOV.W	R1, R12
	ADD.W	#154, R12
	CALL	R10
	MOV.B	#72, R13
	MOV.W	R1, R12
	ADD.W	#82, R12
	CALL	R10
	; start of epilogue
	ADD.W	#226, R1
	BR	#__mspabi_func_epilog_7
	.size	p521_scalar_set_b66, .-p521_scalar_set_b66
	.balign 2
	.global	w1435_subb
	.type	w1435_subb, @function
w1435_subb:
; start of function
; attributes: 
; framesize_regs:     0
; framesize_locals:   0
; framesize_outgoing: 24
; framesize:          24
; elim ap -> fp       2
; elim fp -> sp       24
; saved regs:(none)
	; start of prologue
	SUB.W	#24, R1
	; end of prologue
	MOV.W	42(R1), 16(R1)
	MOV.W	44(R1), 18(R1)
	MOV.W	46(R1), 20(R1)
	MOV.W	48(R1), 22(R1)
	MOV.W	34(R1), 8(R1)
	MOV.W	36(R1), 10(R1)
	MOV.W	38(R1), 12(R1)
	MOV.W	40(R1), 14(R1)
	MOV.W	26(R1), @R1
	MOV.W	28(R1), 2(R1)
	MOV.W	30(R1), 4(R1)
	MOV.W	32(R1), 6(R1)
	CALL	#p521_u64_subb
	; start of epilogue
	ADD.W	#24, R1
	RET
	.size	w1435_subb, .-w1435_subb
	.balign 2
	.global	w1435_addc
	.type	w1435_addc, @function
w1435_addc:
; start of function
; attributes: 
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
	MOV.W	R12, 2(R1)
	MOV.W	R13, 4(R1)
	MOV.W	36(R1), R8
	MOV.W	38(R1), R9
	MOV.W	40(R1), R10
	MOV.W	42(R1), R11
	MOV.W	44(R1), R6
	MOV.W	46(R1), R7
	MOV.W	48(R1), 14(R1)
	MOV.W	50(R1), 16(R1)
	MOV.W	54(R1), R14
	MOV.W	56(R1), R5
	MOV.W	58(R1), @R1
	MOV.W	R6, R15
	ADD.W	52(R1), R15
	MOV.B	#1, R13
	CMP.W	R6, R15 { JLO	.L125
	MOV.B	#0, R13
.L125:
	ADD.W	R7, R14
	MOV.B	#1, R12
	CMP.W	R7, R14 { JLO	.L126
	MOV.B	#0, R12
.L126:
	ADD.W	R14, R13
	MOV.B	#1, R4
	CMP.W	R14, R13 { JLO	.L127
	MOV.B	#0, R4
.L127:
	BIS.W	R4, R12
	ADD.W	R5, R12
	MOV.B	#1, R14
	CMP.W	R5, R12 { JLO	.L129
	MOV.B	#0, R14
.L129:
	ADD.W	@R1, R14
	MOV.W	R15, R5
	ADD.W	R8, R5
	MOV.W	R5, 6(R1)
	MOV.B	#1, R5
	CMP.W	R15, 6(R1) { JLO	.L130
	MOV.B	#0, R5
.L130:
	MOV.W	R13, R4
	ADD.W	R9, R4
	MOV.B	#1, R15
	CMP.W	R13, R4 { JLO	.L131
	MOV.B	#0, R15
.L131:
	ADD.W	R4, R5
	MOV.W	R5, @R1
	MOV.B	#1, R13
	CMP.W	R4, R5 { JLO	.L132
	MOV.B	#0, R13
.L132:
	BIS.W	R13, R15
	ADD.W	R12, R15
	MOV.W	R15, 8(R1)
	MOV.B	#1, R13
	CMP.W	R12, R15 { JLO	.L134
	MOV.B	#0, R13
.L134:
	ADD.W	R14, R13
	MOV.W	R13, 12(R1)
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R4
	MOV.W	R13, R5
	MOV.W	R14, 10(R1)
	MOV.W	R15, 18(R1)
	MOV.W	R6, R8
	MOV.W	R7, R9
	MOV.W	14(R1), R10
	MOV.W	16(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R15, R7
	MOV.W	R4, R6
	ADD.W	R12, R6
	MOV.B	#1, R12
	CMP.W	R4, R6 { JLO	.L135
	MOV.B	#0, R12
.L135:
	ADD.W	R5, R13
	MOV.B	#1, R10
	CMP.W	R5, R13 { JLO	.L136
	MOV.B	#0, R10
.L136:
	MOV.W	R12, R4
	ADD.W	R13, R4
	MOV.B	#1, R12
	CMP.W	R13, R4 { JLO	.L137
	MOV.B	#0, R12
.L137:
	BIS.W	R12, R10
	ADD.W	10(R1), R14
	MOV.B	#1, R12
	CMP.W	10(R1), R14 { JLO	.L138
	MOV.B	#0, R12
.L138:
	MOV.W	R10, R5
	ADD.W	R14, R5
	MOV.B	#1, R13
	CMP.W	R14, R5 { JLO	.L139
	MOV.B	#0, R13
.L139:
	BIS.W	R13, R12
	ADD.W	18(R1), R7
	ADD.W	R12, R7
	MOV.W	6(R1), R8
	MOV.W	@R1, R9
	MOV.W	8(R1), R10
	MOV.W	12(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R6, R8
	ADD.W	R12, R8
	MOV.B	#1, R9
	CMP.W	R6, R8 { JLO	.L140
	MOV.B	#0, R9
.L140:
	ADD.W	R4, R13
	MOV.B	#1, R10
	CMP.W	R4, R13 { JLO	.L141
	MOV.B	#0, R10
.L141:
	ADD.W	R13, R9
	MOV.B	#1, R12
	CMP.W	R13, R9 { JLO	.L142
	MOV.B	#0, R12
.L142:
	BIS.W	R12, R10
	ADD.W	R5, R14
	MOV.B	#1, R12
	CMP.W	R5, R14 { JLO	.L143
	MOV.B	#0, R12
.L143:
	ADD.W	R14, R10
	MOV.B	#1, R13
	CMP.W	R14, R10 { JLO	.L144
	MOV.B	#0, R13
.L144:
	BIS.W	R13, R12
	ADD.W	R15, R7
	ADD.W	R12, R7
	MOV.W	R7, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	6(R1), R12
	MOV.W	2(R1), R6
	MOV.W	R12, @R6
	BIS.W	@R1, R13
	MOV.W	R13, 2(R6)
	MOV.W	R14, 4(R6)
	MOV.W	R15, 6(R6)
	MOV.W	R7, R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	4(R1), R5
	MOV.W	R12, @R5
	MOV.W	R13, 2(R5)
	MOV.W	R14, 4(R5)
	MOV.W	R15, 6(R5)
	; start of epilogue
	ADD.W	#20, R1
	BR	#__mspabi_func_epilog_7
	.size	w1435_addc, .-w1435_addc
	.balign 2
	.global	w1435_add3
	.type	w1435_add3, @function
w1435_add3:
; start of function
; attributes: 
; framesize_regs:     0
; framesize_locals:   0
; framesize_outgoing: 24
; framesize:          24
; elim ap -> fp       2
; elim fp -> sp       24
; saved regs:(none)
	; start of prologue
	SUB.W	#24, R1
	; end of prologue
	MOV.W	42(R1), 16(R1)
	MOV.W	44(R1), 18(R1)
	MOV.W	46(R1), 20(R1)
	MOV.W	48(R1), 22(R1)
	MOV.W	34(R1), 8(R1)
	MOV.W	36(R1), 10(R1)
	MOV.W	38(R1), 12(R1)
	MOV.W	40(R1), 14(R1)
	MOV.W	26(R1), @R1
	MOV.W	28(R1), 2(R1)
	MOV.W	30(R1), 4(R1)
	MOV.W	32(R1), 6(R1)
	CALL	#p521_u64_add3
	; start of epilogue
	ADD.W	#24, R1
	RET
	.size	w1435_add3, .-w1435_add3
	.balign 2
	.global	w1435_is_zero
	.type	w1435_is_zero, @function
w1435_is_zero:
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
	CALL	#p521_scalar_is_zero
	; start of epilogue
	RET
	.size	w1435_is_zero, .-w1435_is_zero
	.balign 2
	.global	w1435_is_one
	.type	w1435_is_one, @function
w1435_is_one:
; start of function
; attributes: 
; framesize_regs:     12
; framesize_locals:   0
; framesize_outgoing: 0
; framesize:          12
; elim ap -> fp       14
; elim fp -> sp       0
; saved regs: R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	; end of prologue
	MOV.W	@R12, R15
	XOR.W	#1, R15
	MOV.W	2(R12), R5
	MOV.W	4(R12), R6
	MOV.W	6(R12), R7
	MOV.W	R12, R13
	ADD.W	#8, R13
	ADD.W	#72, R12
.L148:
	MOV.W	@R13, R8
	MOV.W	2(R13), R9
	MOV.W	4(R13), R10
	MOV.W	6(R13), R11
	ADD.W	#8, R13
	BIS.W	R15, R8
	BIS.W	R5, R9
	BIS.W	R6, R10
	MOV.W	R7, R14
	BIS.W	R11, R14
	MOV.W	R8, R15
	MOV.W	R9, R5
	MOV.W	R10, R6
	MOV.W	R14, R7
	CMP.W	R12, R13 { JNE	.L148
	MOV.W	#0, R6 { SUB.W	R8, R6
	MOV.B	#1, R13
	CMP.W	#0, R8 { JNE	.L149
	MOV.B	#0, R13
.L149:
	MOV.W	#0, R7 { SUB.W	R9, R7
	MOV.B	#1, R12
	CMP.W	#0, R9 { JNE	.L150
	MOV.B	#0, R12
.L150:
	MOV.W	R7, R15 { SUB.W	R13, R15
	MOV.B	#1, R13
	CMP.W	R15, R7 { JLO	.L151
	MOV.B	#0, R13
.L151:
	BIS.W	R13, R12
	MOV.W	#0, R11 { SUB.W	R10, R11
	MOV.B	#1, R7
	CMP.W	#0, R10 { JNE	.L152
	MOV.B	#0, R7
.L152:
	MOV.W	R11, R13 { SUB.W	R12, R13
	MOV.B	#1, R12
	CMP.W	R13, R11 { JLO	.L153
	MOV.B	#0, R12
.L153:
	BIS.W	R12, R7
	MOV.W	#0, R12 { SUB.W	R14, R12
	MOV.W	R12, R11 { SUB.W	R7, R11
	BIS.W	R6, R8
	BIS.W	R15, R9
	BIS.W	R13, R10
	BIS.W	R14, R11
	INV.W	R8
	INV.W	R9
	INV.W	R10
	INV.W	R11
	MOV.B	#63, R12
	CALL	#__mspabi_srlll
	; start of epilogue
	BR	#__mspabi_func_epilog_6
	.size	w1435_is_one, .-w1435_is_one
	.balign 2
	.global	w1435_is_even
	.type	w1435_is_even, @function
w1435_is_even:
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
	MOV.B	#1, R13
	BIC.W	@R12, R13
	MOV.W	R13, R12
	; start of epilogue
	RET
	.size	w1435_is_even, .-w1435_is_even
	.balign 2
	.global	w1435_is_high
	.type	w1435_is_high, @function
w1435_is_high:
; start of function
; attributes: 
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
	MOV.W	#p521_sc_half_n, R9
	MOV.W	R12, R10
	MOV.W	R12, R8
	ADD.W	#72, R8
.L157:
	MOV.W	@R9, R15
	MOV.W	2(R9), R14
	MOV.W	4(R9), R13
	MOV.W	6(R9), R12
	ADD.W	#8, R9
	MOV.W	@R10, R5
	MOV.W	2(R10), R6
	MOV.W	4(R10), R7
	MOV.W	6(R10), R11
	ADD.W	#8, R10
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
	CMP.W	R8, R10 { JNE	.L157
	MOV.W	24(R1), R12
	; start of epilogue
	ADD.W	#40, R1
	BR	#__mspabi_func_epilog_6
	.size	w1435_is_high, .-w1435_is_high
	.balign 2
	.global	w1435_eq
	.type	w1435_eq, @function
w1435_eq:
; start of function
; attributes: 
; framesize_regs:     14
; framesize_locals:   6
; framesize_outgoing: 0
; framesize:          20
; elim ap -> fp       16
; elim fp -> sp       6
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#6, R1
	; end of prologue
	MOV.W	R12, R14
	ADD.W	#72, R14
	MOV.W	R14, @R1
	MOV.B	#0, R14
	MOV.B	#0, R6
	MOV.B	#0, R7
	MOV.B	#0, R15
.L160:
	MOV.W	@R12, R8
	MOV.W	2(R12), R9
	MOV.W	4(R12), 2(R1)
	MOV.W	6(R12), 4(R1)
	ADD.W	#8, R12
	MOV.W	@R13, R4
	MOV.W	2(R13), R5
	MOV.W	4(R13), R10
	MOV.W	6(R13), R11
	ADD.W	#8, R13
	XOR.W	R4, R8
	XOR.W	R5, R9
	XOR.W	2(R1), R10
	XOR.W	4(R1), R11
	BIS.W	R14, R8
	BIS.W	R6, R9
	BIS.W	R7, R10
	MOV.W	R15, R5
	BIS.W	R11, R5
	MOV.W	R8, R14
	MOV.W	R9, R6
	MOV.W	R10, R7
	MOV.W	R5, R15
	CMP.W	@R1, R12 { JNE	.L160
	MOV.W	#0, R4 { SUB.W	R8, R4
	MOV.B	#1, R12
	CMP.W	#0, R8 { JNE	.L161
	MOV.B	#0, R12
.L161:
	MOV.W	#0, R14 { SUB.W	R9, R14
	MOV.B	#1, R15
	CMP.W	#0, R9 { JNE	.L162
	MOV.B	#0, R15
.L162:
	MOV.W	R14, R13 { SUB.W	R12, R13
	MOV.B	#1, R12
	CMP.W	R13, R14 { JLO	.L163
	MOV.B	#0, R12
.L163:
	BIS.W	R12, R15
	MOV.W	#0, R7 { SUB.W	R10, R7
	MOV.B	#1, R14
	CMP.W	#0, R10 { JNE	.L164
	MOV.B	#0, R14
.L164:
	MOV.W	R7, R12 { SUB.W	R15, R12
	MOV.B	#1, R15
	CMP.W	R12, R7 { JLO	.L165
	MOV.B	#0, R15
.L165:
	BIS.W	R15, R14
	MOV.W	#0, R11 { SUB.W	R5, R11
	SUB.W	R14, R11
	BIS.W	R4, R8
	BIS.W	R13, R9
	BIS.W	R12, R10
	BIS.W	R5, R11
	INV.W	R8
	INV.W	R9
	INV.W	R10
	INV.W	R11
	MOV.B	#63, R12
	CALL	#__mspabi_srlll
	; start of epilogue
	ADD.W	#6, R1
	BR	#__mspabi_func_epilog_7
	.size	w1435_eq, .-w1435_eq
	.balign 2
	.global	w1435_cond_negate
	.type	w1435_cond_negate, @function
w1435_cond_negate:
; start of function
; attributes: 
; framesize_regs:     4
; framesize_locals:   72
; framesize_outgoing: 0
; framesize:          76
; elim ap -> fp       6
; elim fp -> sp       72
; saved regs: R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	SUB.W	#72, R1
	; end of prologue
	MOV.W	R12, R9
	MOV.W	R13, R10
	MOV.W	R12, R13
	MOV.W	R1, R12
	CALL	#p521_scalar_negate
	MOV.W	R10, R14
	MOV.W	R1, R13
	MOV.W	R9, R12
	CALL	#p521_scalar_cmov
	MOV.B	#72, R13
	MOV.W	R1, R12
	CALL	#secp256k1_memzero_explicit
	MOV.B	#1, R12
	CMP.W	#0, R10 { JEQ	.L167
	MOV.W	#-1, R12
.L167:
	; start of epilogue
	ADD.W	#72, R1
	BR	#__mspabi_func_epilog_2
	.size	w1435_cond_negate, .-w1435_cond_negate
	.balign 2
	.global	w1435_negate
	.type	w1435_negate, @function
w1435_negate:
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
	CALL	#p521_scalar_negate
	; start of epilogue
	RET
	.size	w1435_negate, .-w1435_negate
	.balign 2
	.global	w1435_cmov
	.type	w1435_cmov, @function
w1435_cmov:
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
	CALL	#p521_scalar_cmov
	; start of epilogue
	RET
	.size	w1435_cmov, .-w1435_cmov
	.balign 2
	.global	w1435_set_b66
	.type	w1435_set_b66, @function
w1435_set_b66:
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
	CALL	#p521_scalar_set_b66
	; start of epilogue
	RET
	.size	w1435_set_b66, .-w1435_set_b66
	.balign 2
	.global	w1435_set_b66_sk
	.type	w1435_set_b66_sk, @function
w1435_set_b66_sk:
; start of function
; attributes: 
; framesize_regs:     4
; framesize_locals:   2
; framesize_outgoing: 0
; framesize:          6
; elim ap -> fp       6
; elim fp -> sp       2
; saved regs: R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	SUB.W	#2, R1
	; end of prologue
	MOV.W	R12, R9
	MOV.W	#0, @R1
	MOV.W	R1, R14
	CALL	#p521_scalar_set_b66
	MOV.W	R9, R12
	CALL	#p521_scalar_is_zero
	BIS.W	@R1, R12
	MOV.W	#0, R10 { SUB.W	R12, R10
	BIS.W	R12, R10
	MOV.W	R10, R12
	MOV.B	#15, R13
	CALL	#__mspabi_srli
	MOV.W	R12, R14
	MOV.W	#p521_scalar_zero, R13
	MOV.W	R9, R12
	CALL	#p521_scalar_cmov
	MOV.W	R10, R12
	INV.W	R12
	MOV.B	#15, R13
	CALL	#__mspabi_srli
	; start of epilogue
	ADD.W	#2, R1
	BR	#__mspabi_func_epilog_2
	.size	w1435_set_b66_sk, .-w1435_set_b66_sk
	.balign 2
	.global	w1435_sc_add
	.type	w1435_sc_add, @function
w1435_sc_add:
; start of function
; attributes: 
; framesize_regs:     14
; framesize_locals:   100
; framesize_outgoing: 0
; framesize:          114
; elim ap -> fp       16
; elim fp -> sp       100
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#100, R1
	; end of prologue
	MOV.W	R12, 20(R1)
	MOV.W	R13, @R1
	MOV.W	R14, 6(R1)
	MOV.W	R1, R6
	ADD.W	#28, R6
	MOV.W	R6, 4(R1)
	MOV.W	R13, R6
	ADD.W	#72, R6
	MOV.W	R6, 18(R1)
	MOV.B	#0, R12
	MOV.B	#0, R13
	MOV.B	#0, R14
	MOV.B	#0, R6
.L195:
	MOV.W	@R1, R15
	MOV.W	@R15, R8
	MOV.W	2(R15), R9
	MOV.W	4(R15), R10
	MOV.W	6(R15), R11
	ADD.W	#8, R15
	MOV.W	R15, @R1
	MOV.W	6(R1), R15
	MOV.W	@R15, 8(R1)
	MOV.W	2(R15), 12(R1)
	MOV.W	4(R15), 24(R1)
	MOV.W	6(R15), 26(R1)
	ADD.W	#8, R15
	MOV.W	R15, 6(R1)
	MOV.W	8(R1), R15
	ADD.W	R8, R15
	MOV.W	R15, 2(R1)
	MOV.B	#1, R15
	CMP.W	R8, 2(R1) { JLO	.L175
	MOV.B	#0, R15
.L175:
	MOV.W	12(R1), R5
	ADD.W	R9, R5
	MOV.B	#1, R7
	CMP.W	R9, R5 { JLO	.L176
	MOV.B	#0, R7
.L176:
	ADD.W	R5, R15
	MOV.B	#1, R4
	CMP.W	R5, R15 { JLO	.L177
	MOV.B	#0, R4
.L177:
	BIS.W	R4, R7
	ADD.W	2(R1), R12
	MOV.W	R12, 10(R1)
	MOV.B	#1, R12
	CMP.W	2(R1), 10(R1) { JLO	.L180
	MOV.B	#0, R12
.L180:
	ADD.W	R15, R13
	MOV.B	#1, R5
	CMP.W	R15, R13 { JLO	.L181
	MOV.B	#0, R5
.L181:
	ADD.W	R13, R12
	MOV.W	R12, 2(R1)
	MOV.B	#1, R12
	CMP.W	R13, 2(R1) { JLO	.L182
	MOV.B	#0, R12
.L182:
	BIS.W	R12, R5
	ADD.W	R7, R14
	MOV.B	#1, R15
	CMP.W	R7, R14 { JLO	.L183
	MOV.B	#0, R15
.L183:
	ADD.W	R14, R5
	MOV.B	#1, R12
	CMP.W	R14, R5 { JLO	.L184
	MOV.B	#0, R12
.L184:
	BIS.W	R12, R15
	ADD.W	R6, R15
	MOV.W	R15, 22(R1)
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R6
	MOV.W	R13, 14(R1)
	MOV.W	R14, 16(R1)
	MOV.W	R15, R7
	MOV.W	8(R1), R8
	MOV.W	12(R1), R9
	MOV.W	24(R1), R10
	MOV.W	26(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	ADD.W	R6, R12
	MOV.W	R12, 8(R1)
	MOV.B	#1, R4
	CMP.W	R6, R12 { JLO	.L185
	MOV.B	#0, R4
.L185:
	ADD.W	14(R1), R13
	MOV.B	#1, R6
	CMP.W	14(R1), R13 { JLO	.L186
	MOV.B	#0, R6
.L186:
	ADD.W	R13, R4
	MOV.B	#1, R12
	CMP.W	R13, R4 { JLO	.L187
	MOV.B	#0, R12
.L187:
	BIS.W	R12, R6
	ADD.W	16(R1), R14
	MOV.B	#1, R12
	CMP.W	16(R1), R14 { JLO	.L188
	MOV.B	#0, R12
.L188:
	ADD.W	R14, R6
	MOV.B	#1, R13
	CMP.W	R14, R6 { JLO	.L189
	MOV.B	#0, R13
.L189:
	BIS.W	R13, R12
	ADD.W	R15, R7
	ADD.W	R12, R7
	MOV.W	10(R1), R8
	MOV.W	2(R1), R9
	MOV.W	R5, R10
	MOV.W	22(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	8(R1), R8
	ADD.W	R12, R8
	MOV.B	#1, R9
	CMP.W	8(R1), R8 { JLO	.L190
	MOV.B	#0, R9
.L190:
	ADD.W	R4, R13
	MOV.B	#1, R10
	CMP.W	R4, R13 { JLO	.L191
	MOV.B	#0, R10
.L191:
	ADD.W	R13, R9
	MOV.B	#1, R12
	CMP.W	R13, R9 { JLO	.L192
	MOV.B	#0, R12
.L192:
	BIS.W	R12, R10
	ADD.W	R6, R14
	MOV.B	#1, R12
	CMP.W	R6, R14 { JLO	.L193
	MOV.B	#0, R12
.L193:
	ADD.W	R14, R10
	MOV.B	#1, R13
	CMP.W	R14, R10 { JLO	.L194
	MOV.B	#0, R13
.L194:
	BIS.W	R13, R12
	ADD.W	R15, R7
	ADD.W	R12, R7
	MOV.W	R7, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	10(R1), R12
	MOV.W	4(R1), R6
	MOV.W	R12, @R6
	BIS.W	2(R1), R13
	MOV.W	R13, 2(R6)
	MOV.W	R14, 4(R6)
	MOV.W	R15, 6(R6)
	ADD.W	#8, R6
	MOV.W	R6, 4(R1)
	MOV.W	R7, R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R15, R6
	CMP.W	@R1, 18(R1) { JNE	.L195
	MOV.W	R1, R12
	ADD.W	#28, R12
	CALL	#p521_sc_gte_n
	MOV.W	R12, R14
	MOV.W	R1, R13
	ADD.W	#28, R13
	MOV.W	20(R1), R12
	CALL	#p521_sc_csub_n
	MOV.B	#72, R13
	MOV.W	R1, R12
	ADD.W	#28, R12
	CALL	#secp256k1_memzero_explicit
	; start of epilogue
	ADD.W	#100, R1
	BR	#__mspabi_func_epilog_7
	.size	w1435_sc_add, .-w1435_sc_add
	.balign 2
	.global	w1435_fe_equal
	.type	w1435_fe_equal, @function
w1435_fe_equal:
; start of function
; attributes: 
; framesize_regs:     14
; framesize_locals:   170
; framesize_outgoing: 0
; framesize:          184
; elim ap -> fp       16
; elim fp -> sp       170
; saved regs: R4 R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	PUSH	R4
	SUB.W	#170, R1
	; end of prologue
	MOV.W	R12, R15
	MOV.W	R1, R14
	ADD.W	#2, R14
	MOV.W	R12, R9
	ADD.W	#80, R9
	MOV.W	R14, R10
.L198:
	MOV.W	#-4, R7
	MOV.W	#2047, R8
	SUB	@R15+, R7 { SUBC	@R15+, R8
	MOV.W	R7, @R10
	MOV.W	R8, 2(R10)
	ADD.W	#4, R10
	CMP.W	R9, R15 { JNE	.L198
	MOV.W	#-4, R8
	MOV.B	#127, R9
	SUB	80(R12), R8 { SUBC	82(R12), R9
	MOV.W	R8, 82(R1)
	MOV.W	R9, 84(R1)
	MOV.W	R13, R15
	ADD.W	#84, R15
	MOV.W	R14, R12
.L199:
	MOV.W	@R12+, R10
	MOV.W	@R12+, R11
	MOV.W	R10, R7
	MOV.W	R11, R8
	ADD	@R13+, R7 ; cy
	ADDC	@R13+, R8
	MOV.W	R7, -4(R12)
	MOV.W	R8, -2(R12)
	CMP.W	R15, R13 { JNE	.L199
	MOV.W	R1, R10
	ADD.W	#86, R10
	MOV.W	R14, R13
	ADD.W	#84, R13
	MOV.W	R10, R12
	MOV.W	R10, R5
.L200:
	MOV.W	@R14+, @R12
	MOV.W	@R14+, 2(R12)
	ADD.W	#4, R12
	CMP.W	R13, R14 { JNE	.L200
	MOV.W	168(R1), R13
	MOV.W	R13, R8
	AND.B	#31, R8
	MOV.W	R8, 168(R1)
	MOV.W	166(R1), R12
	MOV.B	#21, R14
	CALL	#__mspabi_srll
	MOV.W	R12, R14
	MOV.W	R13, R15
	ADD	86(R1), R14 ; cy
	ADDC	88(R1), R15
	MOV.W	R14, 86(R1)
	MOV.W	R15, 88(R1)
	MOV.W	R10, R7
	ADD.W	#80, R7
	MOV.W	R7, @R1
	MOV.W	#-1, R8
	MOV.W	#511, R6
	MOV.B	#0, R9
	MOV.B	#0, R7
.L201:
	MOV.W	R10, R4
	ADD.W	#4, R10
	MOV.W	@R4, R12
	MOV.W	2(R4), R13
	MOV.B	#25, R14
	CALL	#__mspabi_srll
	MOV.W	R12, R14
	MOV.W	R13, R15
	ADD	4(R4), R14 ; cy
	ADDC	6(R4), R15
	MOV.W	R14, @R10
	MOV.W	R15, 2(R10)
	MOV.W	-4(R10), R13
	MOV.W	-2(R10), R12
	AND.W	#511, R12
	MOV.W	R12, -2(R10)
	BIS.W	R13, R9
	BIS.W	R12, R7
	AND.W	R13, R8
	AND.W	R12, R6
	CMP.W	@R1, R10 { JNE	.L201
	MOV.W	166(R1), R4
	MOV.W	168(R1), R10
	MOV.B	#84, R13
	MOV.W	R5, R12
	CALL	#secp256k1_memzero_explicit
	INV.W	R8
	XOR.W	#511, R6
	BIS.W	R8, R6
	MOV.W	R6, R12
	ADD.W	#-1, R12
	BIC.W	R6, R12
	MOV.B	#15, R13
	CALL	#__mspabi_srli
	MOV.W	R12, R8
	MOV.W	R4, R13
	INV.W	R13
	MOV.W	R10, R12
	XOR.W	#31, R12
	BIS.W	R12, R13
	MOV.W	R13, R12
	ADD.W	#-1, R12
	BIC.W	R13, R12
	MOV.B	#15, R13
	CALL	#__mspabi_srli
	AND.B	R12, R8
	BIS.W	R4, R9
	BIS.W	R10, R7
	BIS.W	R7, R9
	MOV.W	R9, R12
	ADD.W	#-1, R12
	BIC.W	R9, R12
	MOV.B	#15, R13
	CALL	#__mspabi_srli
	BIS.B	R8, R12
	AND	#0xff, R12
	; start of epilogue
	ADD.W	#170, R1
	BR	#__mspabi_func_epilog_7
	.size	w1435_fe_equal, .-w1435_fe_equal
	.balign 2
	.global	w1435_fe_cmov
	.type	w1435_fe_cmov, @function
w1435_fe_cmov:
; start of function
; attributes: 
; framesize_regs:     12
; framesize_locals:   2
; framesize_outgoing: 0
; framesize:          14
; elim ap -> fp       14
; elim fp -> sp       2
; saved regs: R5 R6 R7 R8 R9 R10
	; start of prologue
	PUSH	R10
	PUSH	R9
	PUSH	R8
	PUSH	R7
	PUSH	R6
	PUSH	R5
	SUB.W	#2, R1
	; end of prologue
	MOV.W	R14, @R1
	MOV.W	@R1, R14
	BIT.W	#0x8000, R14 { SUBC.W	R15, R15 { INV.W	R15, R15
	MOV.W	R14, R7
	ADD	#-1, R7 ; cy
	MOV.W	R15, R8
	ADDC	#-1, R8
	MOV.B	#0, R10
	MOV.B	#0, R11
	SUB	R14, R10 { SUBC	R15, R11
	MOV.W	R12, R5
	ADD.W	#84, R5
.L207:
	MOV.W	@R12, R6
	MOV.W	2(R12), R15
	ADD.W	#4, R12
	MOV.W	@R13, R9
	MOV.W	2(R13), R14
	ADD.W	#4, R13
	AND.W	R7, R6
	AND.W	R8, R15
	AND.W	R10, R9
	AND.W	R11, R14
	BIS.W	R9, R6
	MOV.W	R6, -4(R12)
	BIS.W	R14, R15
	MOV.W	R15, -2(R12)
	CMP.W	R5, R12 { JNE	.L207
	; start of epilogue
	ADD.W	#2, R1
	BR	#__mspabi_func_epilog_6
	.size	w1435_fe_cmov, .-w1435_fe_cmov
	.section	.rodata
	.balign 2
	.type	p521_sc_half_n, @object
	.size	p521_sc_half_n, 72
p521_sc_half_n:
	.short	12804
	.short	18588
	.short	-9329
	.short	23991
	.short	9175
	.short	17614
	.short	-6948
	.short	7642
	.short	-11544
	.short	31620
	.short	164
	.short	-16410
	.short	-13515
	.short	-8297
	.short	17345
	.short	10435
	.short	-3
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
	.short	255
	.short	0
	.short	0
	.short	0
	.balign 2
	.type	p521_sc_nc, @object
	.size	p521_sc_nc, 40
p521_sc_nc:
	.short	-25609
	.short	28359
	.short	18657
	.short	17552
	.short	-18351
	.short	30307
	.short	13895
	.short	-15286
	.short	23087
	.short	2294
	.short	-329
	.short	-32717
	.short	27028
	.short	16592
	.short	30844
	.short	-20871
	.short	5
	.short	0
	.short	0
	.short	0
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
	.balign 2
	.type	p521_scalar_zero, @object
	.size	p521_scalar_zero, 72
p521_scalar_zero:
	.zero	72
	.ident	"GCC: (Mitto Systems Limited - msp430-gcc 9.3.1.11) 9.3.1"
	.mspabi_attribute 4, 1
	.mspabi_attribute 6, 1
	.mspabi_attribute 8, 1
	.gnu_attribute 4, 1
