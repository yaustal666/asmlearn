.globl _start
.section .text

_start:
    movq    $2000000000,   %rcx

loop:
    loopq   loop

    movq    $0,     %rdi
    movq    $60,    %rax
    syscall