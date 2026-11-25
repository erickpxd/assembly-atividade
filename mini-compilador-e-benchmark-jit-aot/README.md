# Laboratório 4 de Programação

## Lab 1 · Mini-compilador

O [mini-compilador em Python](lab1/mini_compiler.py) transforma expressões com inteiros, adição, multiplicação e parênteses em tokens e em uma árvore de sintaxe abstrata. Use Python 3 e, a partir da raiz do projeto, execute o exemplo do enunciado.

```bash
python3 lab1/mini_compiler.py '2+3*5' --json
```

## Lab 2 · Microbenchmark JIT e AOT

As implementações de Fibonacci em [Java](lab2/Fibonacci.java) e [C](lab2/fibonacci.c) executam a mesma carga. O [script](lab2/benchmark.sh) compila os dois programas, mede sete processos novos por linguagem e registra dez lotes dentro de um único processo por linguagem. Use Linux com Bash, JDK e GCC.

```bash
bash lab2/benchmark.sh
```
