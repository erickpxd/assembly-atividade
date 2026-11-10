#include <assert.h>
#include <math.h>
#include <stdio.h>
#include <string.h>

#define QUANTIDADE_ESTUDANTES 5
#define QUANTIDADE_NOTAS 3

typedef struct {
    const char *nome;
    double notas[QUANTIDADE_NOTAS];
} Estudante;

double calcular_media(const Estudante *estudante) {
    double soma = 0.0;

    for (int i = 0; i < QUANTIDADE_NOTAS; i++) {
        soma += estudante->notas[i];
    }

    return soma / QUANTIDADE_NOTAS;
}

int encontrar_melhor_estudante(
    const Estudante estudantes[],
    int quantidade
) {
    /* O sentinela -1 permite tratar uma coleção vazia sem acesso inválido. */
    if (quantidade <= 0) {
        return -1;
    }

    int indice_melhor = 0;
    double maior_media = calcular_media(&estudantes[0]);

    for (int i = 1; i < quantidade; i++) {
        double media_atual = calcular_media(&estudantes[i]);
        if (media_atual > maior_media) {
            maior_media = media_atual;
            indice_melhor = i;
        }
    }

    return indice_melhor;
}

void executar_testes(void) {
    Estudante estudante = {"Teste", {6.0, 7.5, 9.0}};
    Estudante vazio[1] = {{"", {0.0, 0.0, 0.0}}};

    assert(fabs(calcular_media(&estudante) - 7.5) < 0.000001);
    assert(encontrar_melhor_estudante(vazio, 0) == -1);
    puts("Testes C: OK");
}

int main(int argc, char *argv[]) {
    /* Dados constantes e idênticos aos usados nas versões Java e Python. */
    const Estudante estudantes[QUANTIDADE_ESTUDANTES] = {
        {"Ana", {8.5, 7.0, 9.0}},
        {"Bruno", {6.0, 7.5, 8.0}},
        {"Carla", {9.0, 9.5, 8.5}},
        {"Diego", {7.0, 6.5, 7.5}},
        {"Elisa", {8.0, 8.5, 9.5}}
    };

    if (argc > 1 && strcmp(argv[1], "--test") == 0) {
        executar_testes();
        return 0;
    }

    puts("Médias dos estudantes:");
    for (int i = 0; i < QUANTIDADE_ESTUDANTES; i++) {
        printf("- %s: %.2f\n", estudantes[i].nome,
               calcular_media(&estudantes[i]));
    }

    int indice_melhor = encontrar_melhor_estudante(
        estudantes,
        QUANTIDADE_ESTUDANTES
    );
    printf("Melhor estudante: %s (média %.2f)\n",
           estudantes[indice_melhor].nome,
           calcular_media(&estudantes[indice_melhor]));

    return 0;
}
