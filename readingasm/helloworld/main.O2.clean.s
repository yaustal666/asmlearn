	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"Hello world"
	.section	.text.startup,"ax",@progbits
	.globl	main
main:
.LFB23:
	sub	rsp, 8

	lea	rsi, .LC0[rip]
	mov	edi, 2
	xor	eax, eax
	call	__printf_chk@PLT
	
	xor	eax, eax
	add	rsp, 8
	ret
.LFE23:
