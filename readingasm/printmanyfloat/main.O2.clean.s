	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
.LC8:
	.string	"%.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f\n"
	.section	.text.startup,"ax",@progbits
	.globl	main
main:
.LFB23:
	movabs	rax, 4626322717216342016
	sub	rsp, 8
	movabs	rdx, 4626041242239631360
	movabs	rcx, 4625759767262920704
	push	rax
	movabs	rsi, 4625478292286210048
	movabs	rdi, 4625196817309499392
	movabs	r8, 4624633867356078080
	movabs	r9, 4624070917402656768
	push	rdx
	movabs	r10, 4623507967449235456
	movabs	r11, 4622945017495814144
	movabs	rax, 4622382067542392832
	push	rcx
	movsd	xmm7, QWORD PTR .LC0[rip]
	push	rsi
	movsd	xmm6, QWORD PTR .LC1[rip]
	lea	rsi, .LC8[rip]
	push	rdi
	movsd	xmm5, QWORD PTR .LC2[rip]
	mov	edi, 2
	push	r8
	movsd	xmm4, QWORD PTR .LC3[rip]
	push	r9
	movsd	xmm3, QWORD PTR .LC4[rip]
	push	r10
	movsd	xmm2, QWORD PTR .LC5[rip]
	push	r11
	push	rax
	movabs	rax, 4621819117588971520
	push	rax
	movabs	rax, 4621256167635550208
	push	rax
	movsd	xmm1, QWORD PTR .LC6[rip]
	mov	eax, 8
	movsd	xmm0, QWORD PTR .LC7[rip]
	call	__printf_chk@PLT
	
	xor	eax, eax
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
