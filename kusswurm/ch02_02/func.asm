;unsigned int IntegerLogical_(unsigned int a, unsigned int b, unsigned int c, unsigned int d);
;Calculate (((a & b) | c) ^ d) + g_Val1
default rel
extern g_Val1

section .text
global IntegerLogical_

IntegerLogical_:
    and edi, esi
    or  edi, edx
    xor edi, ecx
    add edi, [g_Val1]

    mov eax, edi
    ret