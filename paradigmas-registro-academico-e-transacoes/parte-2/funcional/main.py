"""Pipeline de transações com funções puras e dados imutáveis."""

from functools import reduce
from math import isclose
import sys
from typing import TypeAlias

Transacao: TypeAlias = tuple[float, str]
Resumo: TypeAlias = tuple[float, float, float | None]

TRANSACOES: tuple[Transacao, ...] = (
    (120.0, "food"),
    (-50.0, "refund"),
    (200.0, "electronics"),
    (40.0, "test"),
    (15.0, "food"),
    (300.0, "travel"),
)
EXCLUIR = frozenset(("test", "demo"))
TAXA = 0.13


def transacao_valida(transacao: Transacao, excluir: frozenset[str]) -> bool:
    valor, etiqueta = transacao
    return valor > 0 and etiqueta not in excluir


def aplicar_taxa(transacao: Transacao, taxa: float) -> Transacao:
    valor, etiqueta = transacao
    return valor * (1 + taxa), etiqueta


def processar_transacoes(
    transacoes: tuple[Transacao, ...],
    excluir: frozenset[str],
    taxa: float,
) -> tuple[Transacao, ...]:
    validas = filter(lambda item: transacao_valida(item, excluir), transacoes)
    return tuple(map(lambda item: aplicar_taxa(item, taxa), validas))


def resumir(transacoes: tuple[Transacao, ...]) -> Resumo:
    valores = tuple(map(lambda item: item[0], transacoes))
    if not valores:
        return 0.0, 0.0, None
    total = reduce(lambda acumulado, valor: acumulado + valor, valores, 0.0)
    return total, total / len(valores), reduce(max, valores)


def agrupar_por_etiqueta(transacoes: tuple[Transacao, ...]) -> dict[str, float]:
    def acumular(grupos: dict[str, float], item: Transacao) -> dict[str, float]:
        valor, etiqueta = item
        return {**grupos, etiqueta: grupos.get(etiqueta, 0.0) + valor}

    return reduce(acumular, transacoes, {})


def executar_testes() -> None:
    processadas = processar_transacoes(TRANSACOES, EXCLUIR, TAXA)
    total, media, maximo = resumir(processadas)
    assert len(processadas) == 4 and TRANSACOES[0] == (120.0, "food")
    assert isclose(total, 717.55) and isclose(media, 179.3875)
    assert maximo is not None and isclose(maximo, 339.0)
    assert resumir(()) == (0.0, 0.0, None)
    print("Testes Python funcional (Parte 2): OK")


def main() -> None:
    processadas = processar_transacoes(TRANSACOES, EXCLUIR, TAXA)
    total, media, maximo = resumir(processadas)
    grupos = agrupar_por_etiqueta(processadas)

    print("Transações após o pipeline:")
    for valor, etiqueta in processadas:
        print(f"- {etiqueta}: R$ {valor:.2f}")
    print(f"Total: R$ {total:.2f}")
    print(f"Média: R$ {media:.2f}")
    print(f"Máximo: R$ {maximo:.2f}" if maximo is not None else "Máximo: não disponível")
    print("Totais por etiqueta:")
    for etiqueta, valor in grupos.items():
        print(f"- {etiqueta}: R$ {valor:.2f}")


if __name__ == "__main__":
    executar_testes() if "--test" in sys.argv else main()
