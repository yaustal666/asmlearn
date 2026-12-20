.globl _start

.section .data
nn:
    .quad   10
arr:
    .quad   66, 122, 422, 121, 424, 233, 55, 98, 12, 10

.section .text

_start:
    movq    arr,     %rdi
    movq    nn,     %rcx

    cmp     $0,     %rcx
    je end

mainloop:
    movq    arr-8(,%rcx,8), %rax
    cmp     %rdi,   %rax
    jae loopcontrol

    movq    %rax,   %rdi

loopcontrol:
    loopq mainloop

end:
    movq    $60,    %rax
    syscall