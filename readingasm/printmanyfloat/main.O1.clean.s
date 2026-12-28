	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
.LC8:
	.string	"%.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f\n"
	.text
	.globl	main
main:
.LFB23:
	sub	rsp, 8
	
	push	0
	mov	DWORD PTR 4[rsp], 1077149696
	push	0
	mov	DWORD PTR 4[rsp], 1077084160
	push	0
	mov	DWORD PTR 4[rsp], 1077018624
	push	0
	mov	DWORD PTR 4[rsp], 1076953088
	push	0
	mov	DWORD PTR 4[rsp], 1076887552
	push	0
	mov	DWORD PTR 4[rsp], 1076756480
	push	0
	mov	DWORD PTR 4[rsp], 1076625408
	push	0
	mov	DWORD PTR 4[rsp], 1076494336
	push	0
	mov	DWORD PTR 4[rsp], 1076363264
	push	0
	mov	DWORD PTR 4[rsp], 1076232192
	push	0
	mov	DWORD PTR 4[rsp], 1076101120
	push	0
	mov	DWORD PTR 4[rsp], 1075970048
	movsd	xmm7, QWORD PTR .LC0[rip]
	movsd	xmm6, QWORD PTR .LC1[rip]
	movsd	xmm5, QWORD PTR .LC2[rip]
	movsd	xmm4, QWORD PTR .LC3[rip]
	movsd	xmm3, QWORD PTR .LC4[rip]
	movsd	xmm2, QWORD PTR .LC5[rip]
	movsd	xmm1, QWORD PTR .LC6[rip]
	movsd	xmm0, QWORD PTR .LC7[rip]
	lea	rsi, .LC8[rip]
	mov	edi, 2
	mov	eax, 8
	call	__printf_chk@PLT

	mov	eax, 0
	add	rsp, 104
	ret
.LFE23:
	.section	.rodata.cst8,"aM",@progbits,8
.LC0:
	.long	0
	.long	1075838976
.LC1:
	.long	0
	.long	1075576832
.LC2:
	.long	0
	.long	1075314688
.LC3:
	.long	0
	.long	1075052544
.LC4:
	.long	0
	.long	1074790400
.LC5:
	.long	0
	.long	1074266112
.LC6:
	.long	0
	.long	1073741824
.LC7:
	.long	0
	.long	1072693248
