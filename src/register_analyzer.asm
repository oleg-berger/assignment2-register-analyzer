default rel
global main

section .data
    value_a dq 100
    value_b dq 250
    value_c dq 500
    byte_data db 0x3A
    word_data dw 0x1234

section .text
main:
    push rbx

    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al, [byte_data]
    mov dx, [word_data]

    mov rax, 0x123456789ABCDEF0
    mov al, 0x55
    mov ax, 0x1122
    mov eax, 0xAABBCCDD

    mov rbx, 0x123456789ABCDEF0
    mov bl, 0x55
    mov bx, 0x1122
    mov ebx, 0xAABBCCDD

    mov rcx, 0x123456789ABCDEF0
    mov cl, 0x55
    mov cx, 0x1122
    mov ecx, 0xAABBCCDD

    mov rdx, 0x123456789ABCDEF0
    mov dl, 0x55
    mov dx, 0x1122
    mov edx, 0xAABBCCDD

    pop rbx
    xor eax, eax
    ret
