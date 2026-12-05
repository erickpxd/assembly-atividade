.intel_syntax noprefix
.data
.balign 4
v0: .long 0
v1: .long 0
v2: .long 0
.text
.globl main
main:
    mov eax, 3
    mov DWORD PTR [rip + v0], eax
    mov eax, 5
    mov DWORD PTR [rip + v1], eax
    mov eax, DWORD PTR [rip + v0]
    push rax
    mov eax, DWORD PTR [rip + v1]
    mov ecx, eax
    pop rax
    add eax, ecx
    mov DWORD PTR [rip + v2], eax
.Ltest0:
    mov eax, DWORD PTR [rip + v2]
    push rax
    mov eax, 0
    mov ecx, eax
    pop rax
    cmp eax, ecx
    jle .Ldone0
    mov eax, DWORD PTR [rip + v2]
    push rax
    mov eax, 1
    mov ecx, eax
    pop rax
    sub eax, ecx
    mov DWORD PTR [rip + v2], eax
    jmp .Ltest0
.Ldone0:
    mov eax, DWORD PTR [rip + v2]
    ret
.section .note.GNU-stack,"",@progbits
