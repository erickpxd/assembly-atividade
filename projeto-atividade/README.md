# Registro de consumidores e comparação de paradigmas

As duas soluções em Python 3 registram consumidores com nome, endereço e cidade, exibem todos os registros e buscam consumidores pelo nome da cidade. A busca ignora diferenças entre maiúsculas e minúsculas. Os registros ficam em memória durante a execução.

## Como executar

Na pasta do projeto, execute um dos comandos abaixo. Em ambas as versões, o menu oferece as mesmas operações.

```bash
python3 estruturada.py
python3 orientada_a_objetos.py
```

## Relatório comparativo

| Pergunta | Abordagem estruturada | Abordagem orientada a objetos |
| --- | --- | --- |
| Onde os dados são armazenados? | Na lista `consumidores`, criada em `main`. Cada item é um dicionário com nome, endereço e cidade. | Nos atributos de cada objeto `Consumidor`. A lista desses objetos fica em uma instância de `CadastroConsumidores`. |
| Onde o comportamento é definido? | Em funções como `registrar_consumidor`, `exibir_consumidores` e `buscar_por_cidade`, que recebem a lista como argumento. | Nos métodos de `CadastroConsumidores` para registrar, listar e buscar e nos métodos de `Consumidor` para comparar a cidade e formatar seus dados. As funções do menu cuidam da entrada e da exibição no terminal. |
| Quais são as vantagens? | Pouco código para representar os dados e um fluxo de execução direto, adequado para um cadastro pequeno. | Atributos declarados em uma classe e responsabilidades definidas entre cada consumidor, o cadastro e o menu. |
| Quais são as desvantagens? | A estrutura dos registros depende de as funções usarem as mesmas chaves dos dicionários. Um erro de digitação em uma chave pode aparecer apenas durante a execução. | Exige mais código e a leitura de duas classes para entender todas as operações de um cadastro pequeno. |

**Qual versão facilita adicionar o e-mail?** A versão orientada a objetos deixa a mudança mais clara porque o novo atributo pode ser declarado junto aos demais na classe `Consumidor`. As duas versões precisariam coletar o e-mail no menu e atualizar a exibição se ele tiver de aparecer na listagem. Na versão estruturada, também seria preciso manter a chave `email` consistente em todas as funções que gravarem ou lerem esse campo.

**Qual versão fica mais clara com novas operações?** A versão orientada a objetos facilita localizar o comportamento pelo tipo de operação. Por exemplo, atualizar o endereço pode ser uma operação de `Consumidor`, enquanto remover um registro pode ser uma operação de `CadastroConsumidores`.
