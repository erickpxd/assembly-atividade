from dataclasses import dataclass


@dataclass
class Consumidor:
    nome: str
    endereco: str
    cidade: str

    def mora_em(self, cidade):
        return self.cidade.casefold() == cidade.casefold()

    def __str__(self):
        return f"{self.nome} | Endereço: {self.endereco} | Cidade: {self.cidade}"


class CadastroConsumidores:
    def __init__(self):
        self._consumidores = []

    def registrar(self, consumidor):
        self._consumidores.append(consumidor)

    def listar(self):
        return self._consumidores.copy()

    def buscar_por_cidade(self, cidade):
        cidade_buscada = cidade.strip()
        return [
            consumidor
            for consumidor in self._consumidores
            if consumidor.mora_em(cidade_buscada)
        ]


def exibir_consumidores(consumidores, mensagem_vazia):
    if not consumidores:
        print(mensagem_vazia)
        return

    for consumidor in consumidores:
        print(consumidor)


def ler_campo(rotulo):
    while True:
        valor = input(f"{rotulo}: ").strip()
        if valor:
            return valor
        print("Preencha este campo.")


def main():
    cadastro = CadastroConsumidores()

    while True:
        print("\n1. Registrar consumidor\n2. Exibir todos\n3. Buscar por cidade\n0. Sair")
        opcao = input("Escolha uma opção: ").strip()

        if opcao == "1":
            nome = ler_campo("Nome")
            endereco = ler_campo("Endereço")
            cidade = ler_campo("Cidade")
            cadastro.registrar(Consumidor(nome, endereco, cidade))
            print("Consumidor registrado.")
        elif opcao == "2":
            exibir_consumidores(cadastro.listar(), "Nenhum consumidor registrado.")
        elif opcao == "3":
            cidade = ler_campo("Cidade")
            resultados = cadastro.buscar_por_cidade(cidade)
            exibir_consumidores(resultados, "Nenhum consumidor encontrado nessa cidade.")
        elif opcao == "0":
            break
        else:
            print("Opção inválida.")


if __name__ == "__main__":
    main()
