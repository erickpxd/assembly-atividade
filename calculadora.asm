; Calculadora de inteiros em Assembly NASM para Linux x86-64.
; Entrada: dois inteiros com sinal de 32 bits.
; As operacoes usam 64 bits para comportar todos os resultados.
;
; Compilar: nasm -f elf64 calculadora.asm -o calculadora.o
; Vincular: gcc -no-pie calculadora.o -o calculadora

default rel

global main
extern printf
extern scanf

section .rodata
    mensagem db "Digite dois numeros inteiros separados por espaco: ", 10, 0
    formato_entrada db "%d %d", 0
    formato_soma db "Soma: %ld", 10, 0
    formato_subtracao db "Subtracao: %ld", 10, 0
    formato_multiplicacao db "Multiplicacao: %ld", 10, 0
    formato_divisao db "Divisao: quociente = %ld, resto = %ld", 10, 0
    erro_zero db "Divisao: nao e possivel dividir por zero.", 10, 0
    erro_entrada db "Entrada invalida: informe dois numeros inteiros.", 10, 0

section .text
main:
    push rbp
    mov rbp, rsp
    sub rsp, 16                    ; Variaveis locais e alinhamento da pilha.

    lea rdi, [mensagem]
    xor eax, eax                   ; Nenhum argumento em registradores vetoriais.
    call printf

    lea rdi, [formato_entrada]
    lea rsi, [rbp - 4]             ; Primeiro numero (32 bits).
    lea rdx, [rbp - 8]             ; Segundo numero (32 bits).
    xor eax, eax
    call scanf
    cmp eax, 2                     ; As duas leituras precisam ter sucesso.
    jne .entrada_invalida

    ; Soma: primeiro + segundo.
    movsxd rsi, dword [rbp - 4]
    movsxd rax, dword [rbp - 8]
    add rsi, rax
    lea rdi, [formato_soma]
    xor eax, eax
    call printf

    ; Subtracao: primeiro - segundo.
    movsxd rsi, dword [rbp - 4]
    movsxd rax, dword [rbp - 8]
    sub rsi, rax
    lea rdi, [formato_subtracao]
    xor eax, eax
    call printf

    ; Multiplicacao com sinal.
    movsxd rsi, dword [rbp - 4]
    movsxd rax, dword [rbp - 8]
    imul rsi, rax
    lea rdi, [formato_multiplicacao]
    xor eax, eax
    call printf

    ; Divisao inteira com sinal: RDX:RAX / RCX.
    movsxd rcx, dword [rbp - 8]
    test rcx, rcx
    jz .divisor_zero
    movsxd rax, dword [rbp - 4]
    cqo                            ; Estende o sinal de RAX para RDX:RAX.
    idiv rcx                       ; RAX = quociente; RDX = resto.
    mov rsi, rax
    lea rdi, [formato_divisao]
    xor eax, eax
    call printf
    jmp .sucesso

.divisor_zero:
    lea rdi, [erro_zero]
    xor eax, eax
    call printf

.sucesso:
    xor eax, eax                   ; Codigo de saida 0.
    leave
    ret

.entrada_invalida:
    lea rdi, [erro_entrada]
    xor eax, eax
    call printf
    mov eax, 1                     ; Codigo de saida 1.
    leave
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
