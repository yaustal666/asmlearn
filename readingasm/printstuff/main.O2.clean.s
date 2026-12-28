	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"Hello %d"
	.section	.text.startup,"ax",@progbits
	.globl	main
main:
.LFB23:
	sub	rsp, 8

	mov	edx, 10
	mov	edi, 2
	xor	eax, eax
	lea	rsi, .LC0[rip]
	call	__printf_chk@PLT
	
	xor	eax, eax
	add	rsp, 8
	ret
.LFE23:
