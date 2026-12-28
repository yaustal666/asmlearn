	.text
	.section	.rodata
.LC8:
	.string	"%.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f %.1f\n"
	.text
	.globl	main
main:
.LFB0:
	push	rbp
	mov	rbp, rsp

	movsd	xmm7, QWORD PTR .LC0[rip]
	movsd	xmm6, QWORD PTR .LC1[rip]
	movsd	xmm5, QWORD PTR .LC2[rip]
	movsd	xmm4, QWORD PTR .LC3[rip]
	movsd	xmm3, QWORD PTR .LC4[rip]
	movsd	xmm2, QWORD PTR .LC5[rip]
	movsd	xmm1, QWORD PTR .LC6[rip]

	mov	rax, QWORD PTR .LC7[rip]
	lea	rdx, .LC8[rip]

	movsd	xmm0, QWORD PTR .LC9[rip]
	lea	rsp, -8[rsp]
	movsd	QWORD PTR [rsp], xmm0

	movsd	xmm0, QWORD PTR .LC10[rip]
	lea	rsp, -8[rsp]
	movsd	QWORD PTR [rsp], xmm0
	
	movsd	xmm0, QWORD PTR .LC11[rip]
	lea	rsp, -8[rsp]
	movsd	QWORD PTR [rsp], xmm0
	movsd	xmm0, QWORD PTR .LC12[rip]
	lea	rsp, -8[rsp]
	movsd	QWORD PTR [rsp], xmm0
	movsd	xmm0, QWORD PTR .LC13[rip]
	lea	rsp, -8[rsp]
	movsd	QWORD PTR [rsp], xmm0
	movsd	xmm0, QWORD PTR .LC14[rip]
	lea	rsp, -8[rsp]
	movsd	QWORD PTR [rsp], xmm0
	movsd	xmm0, QWORD PTR .LC15[rip]
	lea	rsp, -8[rsp]
	movsd	QWORD PTR [rsp], xmm0
	movsd	xmm0, QWORD PTR .LC16[rip]
	lea	rsp, -8[rsp]
	movsd	QWORD PTR [rsp], xmm0
	movsd	xmm0, QWORD PTR .LC17[rip]
	lea	rsp, -8[rsp]
	movsd	QWORD PTR [rsp], xmm0
	movsd	xmm0, QWORD PTR .LC18[rip]
	lea	rsp, -8[rsp]
	movsd	QWORD PTR [rsp], xmm0
	movsd	xmm0, QWORD PTR .LC19[rip]
	lea	rsp, -8[rsp]
	movsd	QWORD PTR [rsp], xmm0
	movsd	xmm0, QWORD PTR .LC20[rip]
	lea	rsp, -8[rsp]
	movsd	QWORD PTR [rsp], xmm0
	movq	xmm0, rax
	mov	rdi, rdx
	mov	eax, 8
	call	printf@PLT

	add	rsp, 96
	mov	eax, 0
	leave
	ret
.LFE0:
	.section	.rodata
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
.LC9:
	.long	0
	.long	1077149696
.LC10:
	.long	0
	.long	1077084160
.LC11:
	.long	0
	.long	1077018624
.LC12:
	.long	0
	.long	1076953088
.LC13:
	.long	0
	.long	1076887552
.LC14:
	.long	0
	.long	1076756480
.LC15:
	.long	0
	.long	1076625408
.LC16:
	.long	0
	.long	1076494336
.LC17:
	.long	0
	.long	1076363264
.LC18:
	.long	0
	.long	1076232192
.LC19:
	.long	0
	.long	1076101120
.LC20:
	.long	0
	.long	1075970048
