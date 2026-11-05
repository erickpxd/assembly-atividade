# Laboratorio Assembly — Atividades 1 e 2 (Ubuntu + QEMU)

Este repositorio possui **3 boot sectors independentes de 512 bytes**, escritos em NASM para x86 real mode (16 bits). O `make` gera cada `.bin` de 512 bytes e uma imagem de disquete `.img` de 1,44 MB para inicializacao confiavel no QEMU. Nenhum sistema operacional convidado e necessario. O uso de interrupcao BIOS `int 0x10` e especifico deste ambiente.

## 1. Instalar dependencias

```bash
sudo apt update
sudo apt install -y qemu-system-x86 qemu-system-gui nasm gdb binutils make python3
```

Confirmar:

```bash
qemu-system-i386 --version
nasm -v
gdb --version
```

## 2. Compilar e validar a estrutura

Dentro da pasta deste projeto:

```bash
make all
make check
```

`make check` verifica o tamanho do boot sector (512 bytes), assinatura de boot (55 AA) e os dados **iniciais**. Ele nao prova que o algoritmo foi executado. Para isso, use o QEMU e examine a memoria.

## 3. Rodar (tres programas)

Execute um de cada vez:

```bash
make run1        # Atividade 1: soma e contador
make run2-ops    # Atividade 2, programa 1: +, -, *
make run2-laco   # Atividade 2, programa 2: laco 5 -> 0
```

Na janela QEMU aparece uma mensagem de conclusao. Esta mensagem indica que o codigo atingiu o trecho de exibicao; **confirme valores pela memoria**, pois a mensagem nao mostra os numeros.

**Inspecao rapida sem GDB:** como os alvos `run*` usam `-monitor stdio`, no terminal onde o QEMU foi iniciado, digite:

```
info registers
xp/5uh 0x7d80
```

O comando `xp` le memoria fisica: `u` = decimal sem sinal, `h` = palavra de 16 bits. Para o laco basta `xp/2uh 0x7d80`. Tire capturas do terminal e da tela grafica.

Feche o QEMU pela janela para liberar o terminal.

## 4. Depurar instrucao por instrucao com GDB

Abra **dois terminais** na pasta do projeto.

**Terminal 1** — selecione apenas um programa:

```bash
make debug1
# ou: make debug2-ops
# ou: make debug2-laco
```

A tela QEMU permanece parada aguardando conexao: isso e normal, devido a `-S`.

**Terminal 2**:

```bash
gdb -q -x scripts/iniciar_gdb.gdb
```

O arquivo de comandos conecta ao QEMU, cria breakpoint no endereco fisico de boot (`0x7C00`) e continua ate o inicio do seu programa.

Comandos uteis do GDB:

```gdb
info registers
p/d $ax
p/d $bx
p/d $cx
x/12i 0x7c00
x/5uh 0x7d80
si
x/5uh 0x7d80
continue
```

- `si`: avanca **uma instrucao de maquina**. Repita varias vezes e registre os valores.
- `info registers`: exibe os registradores (no modo real, destaque AX, BX, CX, DS, CS e IP).
- `x/5uh 0x7d80`: exibe 5 palavras (16 bits) em decimal na memoria do programa.
- `continue`: deixa executar. Para parar novamente use **Ctrl+C no terminal do GDB**.
- Se `x/12i 0x7c00` nao mostrar a posicao atual, use `x/10i $cs*16+$eip` conforme documentacao do QEMU.
- Ao entrar na rotina da BIOS (`int 0x10`), `si` vai percorrer codigo da BIOS; prefira capturar as instrucoes do seu algoritmo **antes** da exibicao.

**Importante:** a exibicao do texto usa AX/AL/AH e pode alterar registradores. Por isso, capture o estado de AX/BX/CX no ponto `fim_calculos` ou `fim_laco` (antes de `mostrar`), e use a memoria como prova dos resultados finais.

## 5. Enderecos e resultados esperados

O `ORG 0x7C00` coloca o codigo no endereco tradicional de boot. Os dados foram posicionados no endereco fisico `0x7D80` dentro do setor carregado para permitir inspecao sem simbolos de depuracao.

### Atividade 1

| Endereco | Variavel | Inicial | Esperado apos execucao |
|---|---|---:|---:|
| `0x7D80` | numero1 | 7 | 7 |
| `0x7D82` | numero2 | 5 | 5 |
| `0x7D84` | resultado | 0 | 12 |
| `0x7D86` | contador | 5 | 0 |
| `0x7D88` | iteracoes | 0 | 5 |

Comando GDB: `x/5uh 0x7d80`.

### Atividade 2 — Programa 1

| Endereco | Variavel | Inicial | Esperado apos execucao |
|---|---|---:|---:|
| `0x7D80` | numero1 | 8 | 8 |
| `0x7D82` | numero2 | 3 | 3 |
| `0x7D84` | resultado_soma | 0 | 11 |
| `0x7D86` | resultado_sub | 0 | 5 |
| `0x7D88` | resultado_mul | 0 | 24 |

Comando GDB: `x/5uh 0x7d80`.

### Atividade 2 — Programa 2

| Endereco | Variavel | Inicial | Esperado apos execucao |
|---|---|---:|---:|
| `0x7D80` | contador | 5 | 0 |
| `0x7D82` | iteracoes | 0 | 5 |

Comando GDB: `x/2uh 0x7d80`.

## 6. Troubleshooting

- `nasm: command not found`: instale o pacote `nasm`.
- `qemu-system-i386: command not found`: instale `qemu-system-x86`.
- `could not initialize SDL/GTK`: execute em sessao grafica do Ubuntu e confirme `qemu-system-gui`.
- `port 1234 already in use`: feche a instancia anterior do QEMU antes de usar `make debug*`.
- QEMU mostra tela vazia no debug: normal com `-S`; inicie o GDB e mande continuar.
- O programa esta em espera: e normal depois da mensagem final; encerre o QEMU ao terminar as capturas.
- Erro com aceleracao KVM: nenhum dos comandos usa KVM obrigatoriamente; o QEMU pode emular via software.

## 7. Arquivos

- `atividade1/atividade1.asm`: Atividade 1, soma + laco.
- `atividade2/operacoes.asm`: Atividade 2, programa 1.
- `atividade2/laco.asm`: Atividade 2, programa 2.
- `Makefile`: compilacao, execucao e depuracao.
- `scripts/verificar_binarios.py`: validacao estrutural dos binarios.
- `scripts/iniciar_gdb.gdb`: configura e conecta o depurador.
- `comparacao-alto-nivel.c`: referencia de equivalencia em C.

## 8. Fontes

- https://www.qemu.org/docs/master/system/gdb.html
- https://www.qemu.org/docs/master/system/monitor.html
- https://www.nasm.us/doc/nasm14.html
