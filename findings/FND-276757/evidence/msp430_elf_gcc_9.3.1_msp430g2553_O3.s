// msp430_elf_gcc_9.3.1_msp430g2553_O3
// compiler: msp430-elf-gcc (Mitto Systems Limited - msp430-gcc 9.3.1.11) 9.3.1
// cmd: msp430-elf-gcc -mmcu=msp430g2553 -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/include -I/home/marian/.hermes/cache/scratch/w1373/repo/p521/src -I/home/marian/.hermes/cache/scratch/w1373/repo/src -S -o - /home/marian/.hermes/cache/scratch/w1435/probe_full.c -O3
// source: rbitcoin-org/libsecp521r1 @ 5576d1da62415864b2046e0e208ad63f89d95258, unmodified p521/src/scalar_impl.h + field_impl.h
// rc=0
// excerpt: function bodies kept, rest of translation unit omitted for size

w1435_subb:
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
	MOV.W	44(R1), R4
	MOV.W	46(R1), 12(R1)
	MOV.W	48(R1), 14(R1)
	MOV.W	50(R1), 16(R1)
	MOV.W	52(R1), R6
	MOV.W	54(R1), @R1
	MOV.W	56(R1), 6(R1)
	MOV.W	58(R1), 10(R1)
	MOV.W	R8, R14 { SUB.W	R4, R14
	MOV.B	#1, R7
	CMP.W	R14, R8 { JLO	.L1163
	MOV.B	#0, R7
.L1163:
	MOV.W	R9, R15 { SUB.W	12(R1), R15
	MOV.B	#1, R12
	CMP.W	R15, R9 { JLO	.L1164
	MOV.B	#0, R12
.L1164:
	MOV.W	R15, R13 { SUB.W	R7, R13
	MOV.B	#1, R7
	CMP.W	R13, R15 { JLO	.L1165
	MOV.B	#0, R7
.L1165:
	BIS.W	R7, R12
	MOV.B	#0, R15
	MOV.W	#0, R7 { SUB.W	R12, R7
	MOV.B	#1, R5
	CMP.W	#0, R12 { JNE	.L1167
	MOV.B	#0, R5
.L1167:
	BIS.W	R5, R15
	MOV.W	#0, R12 { SUB.W	R15, R12
	MOV.W	R14, R15
	SUB.W	R6, R15
	MOV.W	R15, 8(R1)
	MOV.B	#1, R15
	CMP.W	8(R1), R14 { JLO	.L1168
	MOV.B	#0, R15
.L1168:
	MOV.W	R13, R6 { SUB.W	@R1, R6
	MOV.B	#1, R14
	CMP.W	R6, R13 { JLO	.L1169
	MOV.B	#0, R14
.L1169:
	MOV.W	R6, R13
	SUB.W	R15, R13
	MOV.W	R13, @R1
	MOV.B	#1, R13
	CMP.W	@R1, R6 { JLO	.L1170
	MOV.B	#0, R13
.L1170:
	BIS.W	R13, R14
	MOV.W	R7, R15 { SUB.W	6(R1), R15
	MOV.B	#1, R13
	CMP.W	R15, R7 { JLO	.L1171
	MOV.B	#0, R13
.L1171:
	MOV.W	R15, R6
	SUB.W	R14, R6
	MOV.W	R6, 6(R1)
	MOV.B	#1, R14
	CMP.W	R6, R15 { JLO	.L1172
	MOV.B	#0, R14
.L1172:
	BIS.W	R14, R13
	SUB.W	10(R1), R12
	SUB.W	R13, R12
	MOV.W	R12, 10(R1)
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R12, R7
	MOV.W	R13, R5
	MOV.W	R14, R6
	MOV.W	R15, 18(R1)
	MOV.W	R4, R8
	MOV.W	12(R1), R9
	MOV.W	14(R1), R10
	MOV.W	16(R1), R11
	MOV.B	#32, R12
	CALL	#__mspabi_srlll
	MOV.W	R7, R4 { SUB.W	R12, R4
	MOV.B	#1, R10
	CMP.W	R4, R7 { JLO	.L1173
	MOV.B	#0, R10
.L1173:
	MOV.W	R5, R12 { SUB.W	R13, R12
	MOV.B	#1, R13
	CMP.W	R12, R5 { JLO	.L1174
	MOV.B	#0, R13
.L1174:
	MOV.W	R12, R5 { SUB.W	R10, R5
	MOV.B	#1, R10
	CMP.W	R5, R12 { JLO	.L1175
	MOV.B	#0, R10
.L1175:
	BIS.W	R10, R13
	MOV.W	R6, R10 { SUB.W	R14, R10
	MOV.B	#1, R12
	CMP.W	R10, R6 { JLO	.L1176
	MOV.B	#0, R12
.L1176:
	MOV.W	R10, R6 { SUB.W	R13, R6
	MOV.B	#1, R13
	CMP.W	R6, R10 { JLO	.L1177
	MOV.B	#0, R13
.L1177:
	BIS.W	R13, R12
	MOV.W	18(R1), R7
	SUB.W	R15, R7
	SUB.W	R12, R7
	MOV.W	8(R1), R8
	MOV.W	@R1, R9
	MOV.W	6(R1), R10
	MOV.W	10(R1), R11
	MOV.B	#63, R12
	CALL	#__mspabi_srall
	MOV.W	R4, R8
	ADD.W	R12, R8
	MOV.B	#1, R9
	CMP.W	R4, R8 { JLO	.L1178
	MOV.B	#0, R9
.L1178:
	ADD.W	R5, R13
	MOV.B	#1, R10
	CMP.W	R5, R13 { JLO	.L1179
	MOV.B	#0, R10
.L1179:
	ADD.W	R13, R9
	MOV.B	#1, R12
	CMP.W	R13, R9 { JLO	.L1180
	MOV.B	#0, R12
.L1180:
	BIS.W	R12, R10
	ADD.W	R6, R14
	MOV.B	#1, R12
	CMP.W	R6, R14 { JLO	.L1181
	MOV.B	#0, R12
.L1181:
	ADD.W	R14, R10
	MOV.B	#1, R13
	CMP.W	R14, R10 { JLO	.L1182
	MOV.B	#0, R13
.L1182:
	BIS.W	R13, R12
	ADD.W	R15, R7
	ADD.W	R12, R7
	MOV.W	R7, R11
	MOV.B	#32, R12
	CALL	#__mspabi_sllll
	BIS.W	8(R1), R12
	MOV.W	2(R1), R6
	MOV.W	R12, @R6
	BIS.W	@R1, R13
	MOV.W	R13, 2(R6)
	MOV.W	R14, 4(R6)
	MOV.W	R15, 6(R6)
	MOV.W	R7, R11
	MOV.B	#63, R12
	CALL	#__mspabi_srlll
	MOV.W	4(R1), R7
	MOV.W	R12, @R7
	MOV.W	R13, 2(R7)
	MOV.W	R14, 4(R7)
	MOV.W	R15, 6(R7)
	; start of epilogue
	ADD.W	#20, R1
	BR	#__mspabi_func_epilog_7
