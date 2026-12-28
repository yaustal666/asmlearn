	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"Hello %d"
	.text
	.globl	main
main:
.LFB23:
	sub	rsp, 8

	mov	edx, 10
	lea	rsi, .LC0[rip]
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	
	mov	eax, 0
	add	rsp, 8
	ret
.LFE23:
