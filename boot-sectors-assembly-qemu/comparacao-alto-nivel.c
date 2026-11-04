/* Exemplo equivalente em C para comparacao (nao rodar no QEMU). */
#include <stdio.h>

int main(void) {
    int a = 8, b = 3;
    int soma = a + b;
    int subtracao = a - b;
    int multiplicacao = a * b;

    int contador = 5;
    while (contador > 0) {
        contador--;
    }

    printf("soma=%d subtracao=%d multiplicacao=%d contador=%d\n",
           soma, subtracao, multiplicacao, contador);
    return 0;
}
