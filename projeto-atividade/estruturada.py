def registrar_consumidor(consumidores, nome, endereco, cidade):
    consumidores.append({"nome": nome, "endereco": endereco, "cidade": cidade})


def buscar_por_cidade(consumidores, cidade):
    cidade_buscada = cidade.strip().casefold()
    return [
        consumidor
        for consumidor in consumidores
        if consumidor["cidade"].casefold() == cidade_buscada
    ]


def exibir_consumidores(consumidores, mensagem_vazia):
    if not consumidores:
        print(mensagem_vazia)
        return

    for consumidor in consumidores:
        print(
            f"{consumidor['nome']} | Endereço: {consumidor['endereco']}"
            f" | Cidade: {consumidor['cidade']}"
        )


def ler_campo(rotulo):
    while True:
        valor = input(f"{rotulo}: ").strip()
        if valor:
            return valor
        print("Preencha este campo.")


def main():
    consumidores = []

    while True:
        print("\n1. Registrar consumidor\n2. Exibir todos\n3. Buscar por cidade\n0. Sair")
        opcao = input("Escolha uma opção: ").strip()

        if opcao == "1":
            nome = ler_campo("Nome")
            endereco = ler_campo("Endereço")
            cidade = ler_campo("Cidade")
            registrar_consumidor(consumidores, nome, endereco, cidade)
            print("Consumidor registrado.")
        elif opcao == "2":
            exibir_consumidores(consumidores, "Nenhum consumidor registrado.")
        elif opcao == "3":
            cidade = ler_campo("Cidade")
            resultados = buscar_por_cidade(consumidores, cidade)
            exibir_consumidores(resultados, "Nenhum consumidor encontrado nessa cidade.")
        elif opcao == "0":
            break
        else:
            print("Opção inválida.")


if __name__ == "__main__":
    main()
