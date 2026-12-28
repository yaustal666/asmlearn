	.text
	.section	.rodata.str1.8,"aMS",@progbits,1
.LC0:
	.string	"%d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d\n"
	.section	.text.startup,"ax",@progbits
	.globl	main
main:
.LFB23:
	sub	rsp, 8

	mov	ecx, 2
	mov	edx, 1
	xor	eax, eax
	push	20
	mov	r9d, 4
	mov	r8d, 3
	lea	rsi, .LC0[rip]
	push	19
	mov	edi, 2
	push	18
	push	17
	push	16
	push	15
	push	14
	push	13
	push	12
	push	11
	push	10
	push	9
	push	8
	push	7
	push	6
	push	5
	call	__printf_chk@PLT
	
	xor	eax, eax
	add	rsp, 136
	ret
.LFE23:
