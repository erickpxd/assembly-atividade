# Calculadora em Assembly

Programa em **Assembly x86-64**, com sintaxe **NASM**, para **Linux**.
Lê dois números inteiros e exibe os resultados de soma, subtração,
multiplicação e divisão. Usa `printf` e `scanf` da biblioteca C para
entrada e saída. O código está organizado em seções e comentado em
[calculadora.asm](./calculadora.asm).

## Funcionalidades e operações

Recebe dois números inteiros entre **-2147483648 e 2147483647**.
Considerando `a` como o primeiro operando e `b` como o segundo:

| Operação | Instrução | Funcionamento | Exemplo com `a = 10` e `b = 3` |
| --- | --- | --- | --- |
| Soma | `add` | Adiciona os operandos: `a + b`. | `13` |
| Subtração | `sub` | Subtrai o segundo operando do primeiro: `a - b`. | `7` |
| Multiplicação | `imul` | Calcula o produto com sinal: `a × b`. | `30` |
| Divisão inteira | `cqo` e `idiv` | Prepara o dividendo com sinal e calcula o quociente e o resto de `a / b`. | Quociente `3`, resto `1` |

Os cálculos usam 64 bits para comportar todos os resultados nessa faixa
de entrada. A divisão é **inteira**: o quociente é truncado em direção a
zero, e o resto tem o sinal do dividendo quando diferente de zero.
Por exemplo, `-10 / 3` produz quociente `-3` e resto `-1`.

Se o segundo número for zero, o programa exibe uma mensagem explicando
que a divisão não é possível; as outras três operações são calculadas
normalmente. Se não conseguir ler os dois inteiros, exibe uma mensagem
de entrada inválida e encerra com código `1`. As execuções válidas
encerram com código `0`, inclusive quando há divisor zero.
Informe apenas números dentro da faixa indicada.

## Compilar e executar

**Pré-requisitos:** Linux x86-64, NASM, GCC e biblioteca C de desenvolvimento
instalados. No terminal, entre na pasta do projeto e execute:

```bash
nasm -f elf64 calculadora.asm -o calculadora.o
gcc -no-pie calculadora.o -o calculadora
./calculadora
```

O primeiro comando monta o código e gera o arquivo objeto; o segundo
vincula o objeto à biblioteca C e gera o executável. O terceiro inicia
o programa. Quando solicitado, digite dois inteiros separados por espaço
e pressione **Enter**.

## Exemplo

```text
Digite dois numeros inteiros separados por espaco:
10 3
Soma: 13
Subtracao: 7
Multiplicacao: 30
Divisao: quociente = 3, resto = 1
```

## Evidências reais de execução

As capturas PNG estão na pasta [evidencias/](./evidencias/) e são exibidas
abaixo. Foram feitas no navegador, em uma página local que **executou
NASM, GCC e o programa compilado a cada captura**, enviando os operandos
à entrada padrão. A página exibe os comandos de compilação, seus códigos
de saída, os operandos enviados e a saída real do executável (`stdout`).
Os resultados exibidos nas imagens foram obtidos diretamente do programa.

### 1. Quatro operações com números positivos

Entrada: `10 3`. Resultados: soma `13`, subtração `7`, multiplicação `30`
e divisão com quociente `3` e resto `1`.

![Compilação e execução real com 10 e 3, mostrando os resultados das quatro operações](./evidencias/01-operacoes-positivos.png)

### 2. Quatro operações com número negativo

Entrada: `-10 3`. Resultados: soma `-7`, subtração `-13`, multiplicação `-30`
e divisão com quociente `-3` e resto `-1`.

![Execução real com -10 e 3, mostrando as quatro operações com sinal](./evidencias/02-operacoes-negativos.png)

### 3. Tratamento de divisão por zero

Entrada: `7 0`. Resultados: soma `7`, subtração `7`, multiplicação `0`
e mensagem informando que não é possível dividir por zero.

![Execução real com 7 e 0, mostrando as demais operações e o tratamento de divisão por zero](./evidencias/03-divisao-por-zero.png)
