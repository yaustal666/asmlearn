section .data
numbers     dq 121, 122, 123, 124, 125
len         dq 5

section .text
global _start:
_start:
    mov rcx, qword[len]
    mov rbx, numbers
    xor r12, r12

pushLoop:
    push qword[rbx + r12 * 8]
    inc r12
    loop pushLoop

    mov rcx, qword[len]
    xor r12, r12

popLoop:
    pop rax
    mov qword[rbx + r12 * 8], rax
    inc r12
    loop popLoop

exit:
    mov rax, 60
    mov rdi, 0
    syscall