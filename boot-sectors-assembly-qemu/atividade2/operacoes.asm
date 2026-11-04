BITS 16
ORG 0x7C00

; Atividade #2 - Programa 1: soma, subtracao e multiplicacao.
inicio:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti

    mov ax, [numero1]          ; AX = 8
    add ax, [numero2]          ; AX = 8 + 3 = 11
    mov [resultado_soma], ax   ; 0x7D84 = 11

    mov ax, [numero1]          ; AX = 8
    sub ax, [numero2]          ; AX = 8 - 3 = 5
    mov [resultado_sub], ax    ; 0x7D86 = 5

    mov ax, [numero1]          ; AX = 8
    mov bx, [numero2]          ; BX = 3
    mul bx                     ; DX:AX = AX * BX (24 cabe em AX)
    mov [resultado_mul], ax    ; 0x7D88 = 24

fim_calculos:
    nop                        ; Ponto de observacao no depurador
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

mensagem db 'Atividade 2 / Programa 1: operacoes concluidas!', 0

TIMES 0x180-($-$$) DB 0
numero1          dw 8        ; 0x7D80
numero2          dw 3        ; 0x7D82
resultado_soma   dw 0        ; 0x7D84
resultado_sub    dw 0        ; 0x7D86
resultado_mul    dw 0        ; 0x7D88

TIMES 510-($-$$) DB 0
DW 0xAA55
