#define _POSIX_C_SOURCE 200809L
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

/* Usa dois acumuladores para calcular F(n) com memória constante. */
static int fibonacci(int n) {
    int anterior = 0;
    int atual = 1;
    for (int i = 0; i < n; i++) {
        int proximo = anterior + atual;
        anterior = atual;
        atual = proximo;
    }
    return anterior;
}

static int ler_inteiro(const char *texto, long limite) {
    char *fim;
    long valor = strtol(texto, &fim, 10);
    return fim != texto && *fim == '\0' && valor >= 1 && valor <= limite ? (int)valor : 0;
}

int main(int argc, char **argv) {
    if (argc != 3) {
        fputs("Uso: ./fibonacci <calculos_por_lote> <lotes>\n", stderr);
        return EXIT_FAILURE;
    }
    int calculos = ler_inteiro(argv[1], 1000000);
    int lotes = ler_inteiro(argv[2], 100);
    if (calculos == 0 || lotes == 0) {
        fputs("Limites: 1 a 1000000 cálculos e 1 a 100 lotes.\n", stderr);
        return EXIT_FAILURE;
    }

    for (int lote = 1; lote <= lotes; lote++) {
        long long soma = 0;
        struct timespec inicio, fim;
        if (clock_gettime(CLOCK_MONOTONIC, &inicio) != 0) {
            perror("clock_gettime");
            return EXIT_FAILURE;
        }
        /* A sequência de n e a soma são iguais às da versão Java. */
        for (int i = 0; i < calculos; i++) {
            soma += fibonacci(40 - i % 13);
        }
        if (clock_gettime(CLOCK_MONOTONIC, &fim) != 0) {
            perror("clock_gettime");
            return EXIT_FAILURE;
        }
        double tempo_ms = (fim.tv_sec - inicio.tv_sec) * 1000.0
            + (fim.tv_nsec - inicio.tv_nsec) / 1000000.0;
        printf("lote=%02d tempo_ms=%.3f soma=%lld\n", lote, tempo_ms, soma);
    }
    return EXIT_SUCCESS;
}
