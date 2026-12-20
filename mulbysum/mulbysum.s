.globl _start
.section .text

_start:
    movq    $11,     %rdx
    movq    $11,     %rcx
    movq    $0,     %rax

mainloop:
    addq    %rdx,   %rax
    loopq mainloop

    movq    %rax,   %rdi
    movq    $60,    %rax
    syscall