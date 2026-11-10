"""Registro de estudantes implementado em estilo funcional."""

from functools import reduce
from math import isclose
import sys
from typing import TypeAlias

Estudante: TypeAlias = tuple[str, tuple[float, float, float]]

ESTUDANTES: tuple[Estudante, ...] = (
    ("Ana", (8.5, 7.0, 9.0)),
    ("Bruno", (6.0, 7.5, 8.0)),
    ("Carla", (9.0, 9.5, 8.5)),
    ("Diego", (7.0, 6.5, 7.5)),
    ("Elisa", (8.0, 8.5, 9.5)),
)


def calcular_media(estudante: Estudante) -> float:
    """Retorna a média sem modificar o estudante recebido."""
    _, notas = estudante
    return reduce(lambda acumulado, nota: acumulado + nota, notas, 0.0) / len(notas)


def adicionar_media(estudante: Estudante) -> tuple[str, float]:
    """Transforma um estudante no par (nome, média)."""
    nome, _ = estudante
    return nome, calcular_media(estudante)


def calcular_resultados(
    estudantes: tuple[Estudante, ...],
) -> tuple[tuple[tuple[str, float], ...], tuple[str, float] | None]:
    """Calcula todas as médias e o melhor resultado; aceita entrada vazia."""
    medias = tuple(map(adicionar_media, estudantes))
    melhor = reduce(
        lambda atual, candidato: candidato if candidato[1] > atual[1] else atual,
        medias[1:],
        medias[0],
    ) if medias else None
    return medias, melhor


def executar_testes() -> None:
    medias, melhor = calcular_resultados(ESTUDANTES)
    assert len(medias) == 5
    assert melhor is not None and melhor[0] == "Carla"
    assert isclose(melhor[1], 9.0)
    assert calcular_resultados(())[1] is None
    print("Testes Python funcional (Parte 1): OK")


def main() -> None:
    medias, melhor = calcular_resultados(ESTUDANTES)
    print("Médias dos estudantes:")
    for nome, media in medias:
        print(f"- {nome}: {media:.2f}")

    if melhor is not None:
        print(f"Melhor estudante: {melhor[0]} (média {melhor[1]:.2f})")


if __name__ == "__main__":
    executar_testes() if "--test" in sys.argv else main()
