BITS 16
ORG 0x7C00

; Atividade #2 - Programa 2: contador de 5 ate 0.
inicio:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti

    mov cx, [contador]        ; CX = 5 (valor inicial da memoria)
laco:
    cmp cx, 0                ; Compara com zero
    je fim_laco              ; Sai se CX == 0
    sub cx, 1                ; CX diminui em 1
    mov [contador], cx       ; Guarda a mudanca na memoria
    add word [iteracoes], 1  ; Registra a iteracao realizada
    jmp laco                 ; Repete enquanto CX != 0

fim_laco:
    nop                      ; Ponto de observacao no depurador
    mov si, mensagem
mostrar:
    lodsb
    test al, al
    jz aguardar
    mov ah, 0x0E
    int 0x10
    jmp mostrar

aguardar:
    hlt
    jmp aguardar

mensagem db 'Atividade 2 / Programa 2: contador zerado!', 0

TIMES 0x180-($-$$) DB 0
contador    dw 5            ; 0x7D80
iteracoes   dw 0            ; 0x7D82

TIMES 510-($-$$) DB 0
DW 0xAA55
