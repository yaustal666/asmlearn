; int IntegerAddSub_(int a, int b, int c, int d);
; a + b + c - d
section .text
global IntegerAddSub_
IntegerAddSub_:
    mov eax, edi
    add eax, esi
    add eax, edx
    sub eax, ecx

    ret