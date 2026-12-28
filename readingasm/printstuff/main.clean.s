	.text
	.section	.rodata
.LC0:
	.string	"Hello %d"
	.text
	.globl	main
main:
.LFB0:
	push	rbp
	mov	rbp, rsp

	lea	rax, .LC0[rip]
	mov	esi, 10
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	
	mov	eax, 0
	pop	rbp
	ret
.LFE0:
