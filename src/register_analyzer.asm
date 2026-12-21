default rel
global main

section .data
    value_a dq 100
    value_b dq 250
    value_c dq 500
    byte_data db 0x3A
    word_data dw 0x1234
    numbers dq 10, 20, 30, 40, 50

section .bss
    first_direct resq 1
    first_indirect resq 1
    third_indexed resq 1
    second_value resq 1
    third_value resq 1
    fifth_value resq 1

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

    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

    mov rax, [numbers]
    mov [first_direct], rax

    lea rbx, [numbers]
    mov rax, [rbx]
    mov [first_indirect], rax

    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [third_indexed], rax

    mov rax, [rbx + 8]
    mov [second_value], rax
    mov rcx, 1
    mov rax, [rbx + rcx*8 + 8]
    mov [third_value], rax
    mov rax, [rbx + rcx*8 + 24]
    mov [fifth_value], rax

    mov rax, 25
    sub rax, 25

    mov ax, 3
    sub ax, 5

    mov al, 127
    add al, 1

    pop rbx
    xor eax, eax
    ret
