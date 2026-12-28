	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d"
	.text
	.globl	main
main:
.LFB23:
	sub	rsp, 24
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 8[rsp], rax
	xor	eax, eax
	lea	rsi, 4[rsp]
	lea	rdi, .LC0[rip]
	call	__isoc23_scanf@PLT
	mov	edx, DWORD PTR 4[rsp]
	test	edx, edx
	jle	.L2
	mov	eax, 0
.L3:
	add	eax, 1
	cmp	eax, edx
	jne	.L3
.L2:
	mov	rax, QWORD PTR 8[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L7
	mov	eax, 0
	add	rsp, 24
	ret
.L7:
	call	__stack_chk_fail@PLT
.LFE23:
