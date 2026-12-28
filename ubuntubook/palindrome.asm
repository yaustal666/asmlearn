section .data

arr     db "anna", 0

section .text
global _start
_start:
    xor rcx, rcx
    xor r8b, r8b

    cmp byte[arr + rcx], 0
    je exit

pushloop:
    movzx rax, byte[arr + rcx]
    push rax
    inc rcx
    cmp byte[arr + rcx], 0
    jne pushloop

    xor rsi, rsi

poploop:
    pop rax
    cmp al, byte[arr + rsi]
    jne exit

    inc rsi
    dec rcx
    jnz poploop

    mov r8b, 1

exit:
    mov rax, 60
    mov rdi, 0
    syscall