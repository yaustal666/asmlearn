.globl _start
.section .text

_start:
    movq    $111,     %rax
    movq    $2,     %rcx
    divq    %rcx

    cmpq    $0,     %rdx
    je even

    movq    $1,     %rdi
    movq    $60,    %rax
    syscall   
even:
    movq    $0,     %rdi
    movq    $60,    %rax
    syscall