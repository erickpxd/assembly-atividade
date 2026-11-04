#!/usr/bin/env python3
"""Validacao ESTATICA dos setores compilados; nao substitui executar no QEMU."""
from pathlib import Path
import struct

pasta = Path(__file__).resolve().parents[1] / "bin"
casos = {
    "atividade1.bin": [7, 5, 0, 5, 0],
    "operacoes.bin": [8, 3, 0, 0, 0],
    "laco.bin": [5, 0],
}
for nome, esperado in casos.items():
    path = pasta / nome
    data = path.read_bytes()
    assert len(data) == 512, f"{nome} deveria ter 512 bytes, tem {len(data)}"
    assert data[-2:] == bytes.fromhex("55 AA"), f"Assinatura incorreta: {nome}"
    dados = list(struct.unpack_from("<" + "H" * len(esperado), data, 0x180))
    assert dados == esperado, f"Dados iniciais incorretos: {nome}: {dados}"
    print(f"OK (estrutura inicial): {nome} | valores iniciais: {dados}")
print("Validacao estatica concluida. Execute no QEMU e confira os resultados em memoria.")
