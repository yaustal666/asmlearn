	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"HELLO %d %f %c %d"
	.section	.text.startup,"ax",@progbits
	.globl	main
main:
.LFB23:
	sub	rsp, 8

	mov	r8d, 99
	mov	ecx, 65
	movsd	xmm0, QWORD PTR .LC0[rip]
	mov	edx, 2312
	mov	edi, 2
	mov	eax, 1
	lea	rsi, .LC1[rip]
	call	__printf_chk@PLT
	
	xor	eax, eax
	add	rsp, 8
	ret
.LFE23:

	.section	.rodata.cst8,"aM",@progbits,8
.LC0:
	.long	0
	.long	1073741824
