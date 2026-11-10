"""Processamento de transações em estilo imperativo."""

from math import isclose
import sys

TRANSACOES = [
    (120.0, "food"),
    (-50.0, "refund"),
    (200.0, "electronics"),
    (40.0, "test"),
    (15.0, "food"),
    (300.0, "travel"),
]
EXCLUIR = ["test", "demo"]
TAXA = 0.13


def processar_transacoes(transacoes, excluir, taxa):
    processadas = []
    for valor, etiqueta in transacoes:
        if valor > 0 and etiqueta not in excluir:
            valor_com_taxa = valor * (1 + taxa)
            processadas.append((valor_com_taxa, etiqueta))

    total = 0.0
    maximo = None
    grupos = {}
    for valor, etiqueta in processadas:
        total += valor
        if maximo is None or valor > maximo:
            maximo = valor
        if etiqueta not in grupos:
            grupos[etiqueta] = 0.0
        grupos[etiqueta] += valor

    media = total / len(processadas) if processadas else 0.0
    return processadas, total, media, maximo, grupos


def executar_testes():
    processadas, total, media, maximo, grupos = processar_transacoes(
        TRANSACOES, EXCLUIR, TAXA
    )
    assert len(processadas) == 4
    assert isclose(total, 717.55) and isclose(media, 179.3875)
    assert maximo is not None and isclose(maximo, 339.0)
    assert isclose(grupos["food"], 152.55)
    assert processar_transacoes([], EXCLUIR, TAXA)[1:4] == (0.0, 0.0, None)
    print("Testes Python imperativo (Parte 2): OK")


def main():
    processadas, total, media, maximo, grupos = processar_transacoes(
        TRANSACOES, EXCLUIR, TAXA
    )
    print("Transações após o processamento:")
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
