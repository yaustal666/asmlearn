.globl _start

.section .text

_start:
    movb    $0b00111111,    %al
    addb    $0b00111111,    %al
    jo  set1

    movq    $0,     %rdi
    jmp exit

set1:
    movq    $1,     %rdi

exit:
    movq    $60,    %rax
    syscall