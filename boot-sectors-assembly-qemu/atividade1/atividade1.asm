BITS 16
ORG 0x7C00

; Atividade #1: soma de dois valores da memoria e laco ate zero.
inicio:
    cli                     ; Evita interrupcoes durante setup da pilha
    xor ax, ax              ; AX = 0
    mov ds, ax              ; DS = 0, enderecos de dados absolutos
    mov es, ax
    mov ss, ax              ; SS = 0
    mov sp, 0x7C00          ; Pilha abaixo do codigo carregado pela BIOS
    sti

    mov ax, [numero1]       ; AX recebe o valor da memoria (7)
    add ax, [numero2]       ; AX = 7 + 5 = 12
    mov [resultado], ax     ; Salva 12 em 0x7D84

    mov cx, [contador]      ; CX = 5
laco:
    cmp cx, 0               ; O contador chegou a zero?
    je fim_laco             ; Se chegou, sai do laco
    sub cx, 1               ; CX = CX - 1
    mov [contador], cx      ; Atualiza o contador na memoria
    add word [iteracoes], 1 ; Conta quantas vezes repetiu
    jmp laco               ; Retorna para comparar novamente

fim_laco:
    nop                     ; Ponto de observacao no depurador
    mov si, mensagem
mostrar:
    lodsb                   ; AL recebe proximo caractere de DS:SI
    test al, al
    jz aguardar
    mov ah, 0x0E            ; Servico de teletipo da BIOS
    int 0x10
    jmp mostrar

aguardar:
    hlt                     ; Suspende ate uma interrupcao
    jmp aguardar

mensagem db 'Atividade 1 concluida - confira a memoria no GDB!', 0

; Dados fixados em 0x7D80 para facilitar a inspecao de memoria.
TIMES 0x180-($-$$) DB 0
numero1     dw 7           ; 0x7D80
numero2     dw 5           ; 0x7D82
resultado   dw 0           ; 0x7D84
contador    dw 5           ; 0x7D86
iteracoes   dw 0           ; 0x7D88

; Um setor inicializavel tem 512 bytes e termina em 55 AA.
TIMES 510-($-$$) DB 0
DW 0xAA55
