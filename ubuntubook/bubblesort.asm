section .data
len   dq  10
arr dq  10, 9, 8, 7, 6, 5, 4, 3, 2, 1

section .text
global _start

; rcx = i
; rbx = j
; r8b = flag

_start:
    mov     rcx,    qword[len]
    cmp     rcx,    1
    jle exit

    dec     rcx

outerloop:
    xor     r8b,    r8b,
    xor     rbx,    rbx

innerloop:
    mov     rax,    qword [arr + rbx * 8] ; [j]
    mov     rdx,    qword [arr + rbx * 8 + 8] ; [j + 1]
    cmp     rdx,    rax
    jg  loopcontrol

    mov     qword[arr + rbx * 8],       rdx
    mov     qword[arr + rbx * 8 + 8],   rax
    mov     r8b,    1

loopcontrol:
    inc     rbx
    cmp     rbx,    rcx
    jl innerloop

    test    r8b,    r8b
    jz  exit

    dec rcx
    jnz outerloop

exit:
    mov     rax,    60
    mov     rdi,    0
    syscall