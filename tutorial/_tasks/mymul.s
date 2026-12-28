.globl _start

.section .text

_start:
    movq    $0,     %rax
    movq    $5,     %rdx
    movq    $5,     %rcx

mainloop:
    addq    %rdx,   %rax
    decq    %rcx
    je exit
    jmp mainloop

exit:
    movq    %rax,   %rdi
    movq    $60,    %rax
    syscall