.globl _start

.section .data

mystring:
    .ascii  "Hello there!\n"
mystring_end:

.equ    mystring_length, mystring_end - mystring

.section .text
_start:
    movq    $1,         %rax
    movq    $1,         %rdi
    leaq    mystring,   %rsi
    leaq    mystring_length,    %rdx
    syscall

    movq    $0x3c,  %rax
    movq    $0,     %rdi
    syscall