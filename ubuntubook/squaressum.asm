section .data

SUCCESS     equ     0
SYS_exit    equ     60

n       dd      10
sum     dq      0

section .text
global _start

_start:
    mov     rbx,    1
    mov     ecx,    dword [n]

sumLoop:
    mov     rax,    rbx
    mul     rax
    add     qword [sum],    rax
    inc     rbx
    loop    sumLoop

last:
    mov     rax,    SYS_exit
    mov     rdi,    SUCCESS
    syscall