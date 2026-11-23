"""Converte expressões aritméticas em tokens e em uma árvore de sintaxe."""

import argparse
import json
import re
import sys
from dataclasses import dataclass


@dataclass(frozen=True)
class Token:
    tipo: str
    texto: str
    coluna: int

    def __str__(self):
        if self.tipo == "NUM":
            return f"NUM({self.texto})"
        return self.tipo


def tokenizar(fonte):
    """Reconhece inteiros, operadores e parênteses, ignorando espaços."""
    simbolos = {"+": "PLUS", "*": "MUL", "(": "LPAREN", ")": "RPAREN"}
    tokens = []
    for item in re.finditer(r"[0-9]+|\s+|.", fonte):
        texto = item.group()
        coluna = item.start() + 1
        if texto.isspace():
            continue
        if texto.isascii() and texto.isdecimal():
            tokens.append(Token("NUM", texto, coluna))
        elif texto in simbolos:
            tokens.append(Token(simbolos[texto], texto, coluna))
        else:
            raise ValueError(f"coluna {coluna}: caractere inválido {texto!r}")
    tokens.append(Token("EOF", "", len(fonte) + 1))
    return tokens


class Parser:
    """Parser descendente com uma regra para cada nível de precedência."""

    def __init__(self, tokens):
        self.tokens = iter(tokens)
        self.atual = next(self.tokens)

    def aceitar(self, tipo):
        if self.atual.tipo != tipo:
            return None
        token = self.atual
        self.atual = next(self.tokens)
        return token

    def erro(self, esperado):
        encontrado = repr(self.atual.texto) if self.atual.texto else "fim da entrada"
        raise ValueError(f"coluna {self.atual.coluna}: esperado {esperado}, encontrado {encontrado}")

    def analisar(self):
        arvore = self.expressao()
        if self.atual.tipo != "EOF":
            self.erro("operador ou fim da entrada")
        return arvore

    def expressao(self):
        # expressão = termo ("+" termo)*
        esquerda = self.termo()
        while self.aceitar("PLUS"):
            esquerda = {"type": "Add", "left": esquerda, "right": self.termo()}
        return esquerda

    def termo(self):
        # termo = fator ("*" fator)*
        esquerda = self.fator()
        while self.aceitar("MUL"):
            esquerda = {"type": "Multiply", "left": esquerda, "right": self.fator()}
        return esquerda

    def fator(self):
        # fator = NUM | "(" expressão ")"
        numero = self.aceitar("NUM")
        if numero:
            return {"type": "Number", "value": int(numero.texto)}
        if self.aceitar("LPAREN"):
            arvore = self.expressao()
            if not self.aceitar("RPAREN"):
                self.erro("')'")
            return arvore
        self.erro("um número ou '('")


def desenhar_arvore(no, prefixo="", ramo=""):
    """Exibe a mesma AST usada na saída JSON, com ramos no terminal."""
    if no["type"] == "Number":
        yield f"{prefixo}{ramo}{no['value']}"
        return
    simbolo = "+" if no["type"] == "Add" else "*"
    yield f"{prefixo}{ramo}({simbolo})"
    recuo = {"": "", "├── ": "│   ", "└── ": "    "}[ramo]
    yield from desenhar_arvore(no["left"], prefixo + recuo, "├── ")
    yield from desenhar_arvore(no["right"], prefixo + recuo, "└── ")


def main():
    argumentos = argparse.ArgumentParser(description=__doc__)
    argumentos.add_argument("expressao", nargs="?", default="2+3*5")
    argumentos.add_argument("--json", action="store_true", help="também exibe a AST em JSON")
    opcoes = argumentos.parse_args()
    try:
        tokens = tokenizar(opcoes.expressao)
        arvore = Parser(tokens).analisar()
        linhas = list(desenhar_arvore(arvore))
        json_arvore = json.dumps(arvore, indent=2) if opcoes.json else None
    except (ValueError, RecursionError) as erro:
        print(f"Erro: {erro}", file=sys.stderr)
        return 1

    print(f"Entrada: {opcoes.expressao}")
    print("Tokens: [" + ", ".join(map(str, tokens[:-1])) + "]")
    print("Árvore sintática (AST):", *linhas, sep="\n")
    if json_arvore is not None:
        print("\nAST em JSON:", json_arvore, sep="\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
