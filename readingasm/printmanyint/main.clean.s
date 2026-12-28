	.text
	.section	.rodata
.LC0:
	.string	"%d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d\n"
	.text
	.globl	main
main:
.LFB0:
	push	rbp
	mov	rbp, rsp

	lea	rax, .LC0[rip]
	sub	rsp, 8
	push	20
	push	19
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
	mov	r9d, 5
	mov	r8d, 4
	mov	ecx, 3
	mov	edx, 2
	mov	esi, 1
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	
	sub	rsp, -128
	mov	eax, 0
	leave
	ret
.LFE0:
