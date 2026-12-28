.globl _start

.section .data

amount:
    .quad   5

numbers:
    .quad   1, 2, 3, 4, 5

.section .text
_start:
    movq    $0,     %rcx
    movq    $10,    %rax

mainloop:
    cmpq    amount,    %rcx
    je notfound

    movq    numbers(,%rcx,8),   %rdx
    cmpq    %rdx,   %rax
    je found

    incq    %rcx
    jmp mainloop
    
notfound:
    movq    $0,     %rdi
    jmp exit

found:
    movq    $1,     %rdi

exit:
    movq    $60,    %rax
    syscall