	.text
	.section	.rodata
.LC1:
	.string	"HELLO %d %f %c %d"
	.text
	.globl	main
main:
.LFB0:
	push	rbp
	mov	rbp, rsp

	mov	rax, QWORD PTR .LC0[rip]
	lea	rdi, .LC1[rip]
	mov	ecx, 99
	mov	edx, 65
	movq	xmm0, rax
	mov	esi, 2312
	mov	eax, 1 ; xmm amount
	call	printf@PLT

	mov	eax, 0
	pop	rbp
	ret
.LFE0:

	.section	.rodata
.LC0:
	.long	0
	.long	1073741824
