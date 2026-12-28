section .text
global _start

_start:
    mov     rax,    60
    mov     rdi,    0
    syscall

;yasm -g dwarf2 -f elf64 example.asm -l example.lst -o example.o