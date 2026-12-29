; extern "C" int64_t IntegerMul_(
;     int8_t a, int16_t b, int32_t c, int64_t d, 
;     int8_t e, int16_t f, int32_t g, int64_t h);

; extern "C" int UnsignedIntegerDiv_(
;     uint8_t a, uint16_t b, uint32_t c, uint64_t d,
;     uint8_t e, uint16_t f, uint32_t g, uint64_t h, 
;     uint64_t* quo, uint64_t* rem);

; a - rdi
; b - rsi
; c - rdx
; d - rcx
; e - r8
; f - r9
; g, h, quo, rem - stack

section .text
global IntegerMul_

IntegerMul_:
    movsx   rax, dil
    movsx   rdi, si
    imul    rax, rdi ; rax = a * b

    movsxd  rdi, edx
    imul    rdi, rcx ; r10 = c * d

    imul    rax, rdi ; rax = a * b * c * d

; now rdi, rsi, rdx, rcx are free to use

    movsx   rdi, r8b
    movsx   rsi, r9w
    imul    rdi, rsi ; rdi = e * f

    movsxd  rsi, dword [rsp + 8]
    imul    rsi, qword [rsp + 16] ; rsi = g * h
    
    imul    rdi, rsi ; rdi = e * f * g * h

    imul    rax, rdi
    ret


global UnsignedIntegerDiv_
UnsignedIntegerDiv_:
    movzx   rax, dil
    movzx   rdi, si
    add     rax, rdi ; rax = a + b

    mov     edi, edx
    add     rdi, rcx ; rdi = c + d

    add     rax, rdi ; rax = a + b + c + d

; rdi, rsi, rdx, rcx free

    movzx   rdi, r8b
    movzx   rdx, r9w
    add     rdi, rdx ; rdi = e + f

    mov     edx, dword [rsp + 8]
    add     rdx, qword [rsp + 16] ; rdx = g + h

    add     rdi, rdx ; rdi = e + f + g + h

; rsi, rdx, rcx, r8, r9 free

    jnz DivOk

    xor eax, eax
    jmp exit

DivOk:
    xor edx, edx
    div rdi ; now result in rdx:rax
    
    mov rcx, qword [rsp + 24]
    mov [rcx], rax
    
    mov rcx, qword [rsp + 32]
    mov [rcx], rdx

    mov eax, 1
exit:
    ret