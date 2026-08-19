global main

extern puts

section .data
    msg db "Assembly works!",0

section .text
main:
    sub rsp, 40

    lea rcx, [rel msg]
    call puts

    xor eax, eax

    add rsp, 40
    ret