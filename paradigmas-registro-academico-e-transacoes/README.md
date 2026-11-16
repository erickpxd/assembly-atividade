# Laboratório Semana 2 — Paradigmas de Programação

## 1. Introdução

Este laboratório compara os paradigmas estruturado, orientado a objetos, funcional e imperativo por meio de dois problemas equivalentes. A Parte 1 implementa o gerenciamento de estudantes e notas em C, Java e Python. A Parte 2 processa transações em duas versões Python, uma funcional e outra imperativa. O uso dos mesmos dados permite comparar organização, legibilidade, eficiência, manutenção e escalabilidade sem alterar o problema observado.

## 2. Objetivos

O objetivo geral é aplicar conceitos de diferentes paradigmas em programas executáveis e comparar seus efeitos no projeto do software. Especificamente, o trabalho busca:

- representar e processar os mesmos cinco estudantes em três linguagens;
- calcular as médias individuais e identificar a maior média;
- aplicar filtragem, transformação, redução e agrupamento a transações;
- demonstrar funções puras, imutabilidade e funções de ordem superior;
- comparar a abordagem funcional com uma solução imperativa equivalente;
- validar compilação, execução, cálculos e casos de entrada vazia.

## 3. Tecnologias utilizadas

As versões abaixo são as efetivamente usadas para compilar, executar e testar o projeto em 8 de novembro de 2026:

| Tecnologia | Versão observada | Uso |
|---|---:|---|
| GCC | 15.2.0 | Compilação do programa C com C11 |
| OpenJDK/Javac | 21.0.12.1 | Compilação e execução da solução orientada a objetos |
| Python | 3.14.4 | Execução das soluções funcionais e imperativa |
| Git | instalado no ambiente | Preparação para controle de versão |
| xterm/Xvfb | 407 / 21.1.22 | Terminal e sessão gráfica isolada para capturas reais |

Não há bibliotecas externas nem frameworks. Os programas usam somente as bibliotecas padrão das respectivas linguagens.

## 4. Estrutura do projeto

```text
paradigmas-registro-academico-e-transacoes/
├── parte-1/
│   ├── estruturado/main.c
│   ├── orientado-objetos/
│   │   ├── Estudante.java
│   │   └── Main.java
│   ├── funcional/main.py
│   └── evidencias/
│       ├── estruturado.png
│       ├── orientado-objetos.png
│       └── funcional.png
├── parte-2/
│   ├── funcional/main.py
│   ├── imperativo/main.py
│   └── evidencias/
│       ├── funcional.png
│       └── imperativo.png
├── README.md
└── .gitignore
```

`parte-1` reúne as três soluções do registro acadêmico; `parte-2` contém as duas soluções do pipeline de transações. Cada pasta `evidencias` guarda as capturas reais correspondentes. O `.gitignore` impede o versionamento de binários, bytecode e arquivos de IDE.

## 5. Parte 1 — Comparação de paradigmas

Os cinco registros usados sem alteração nas três implementações são: Ana `(8,5; 7,0; 9,0)`, Bruno `(6,0; 7,5; 8,0)`, Carla `(9,0; 9,5; 8,5)`, Diego `(7,0; 6,5; 7,5)` e Elisa `(8,0; 8,5; 9,5)`.

### Solução estruturada em C

Uma `struct Estudante` agrupa nome e array de três notas. As funções `calcular_media` e `encontrar_melhor_estudante` separam os cálculos do fluxo principal. O laço de `main` percorre o array e exibe os resultados. O retorno `-1` da busca sinaliza explicitamente uma coleção vazia.

### Solução orientada a objetos em Java

A classe imutável `Estudante` encapsula `nome` e `notas`, valida os invariantes no construtor e expõe o comportamento `calcularMedia`. `List.copyOf` evita que a lista interna seja alterada externamente. A classe `Main` cria os objetos, apresenta as médias e usa um `Comparator` para localizar o melhor estudante.

### Solução funcional em Python

Estudantes e notas são tuplas imutáveis. Funções puras recebem valores e retornam novos valores, sem estado global mutável. `map` transforma os registros em pares `(nome, média)` e `reduce` soma as notas e seleciona a maior média. A lista vazia resulta em médias vazias e melhor estudante igual a `None`.

## 6. Como executar a Parte 1

Execute os comandos a partir da raiz do projeto.

```bash
# C estruturado
gcc -std=c11 -Wall -Wextra -Werror -pedantic parte-1/estruturado/main.c -lm -o /tmp/estudantes
/tmp/estudantes

# Java orientado a objetos
javac parte-1/orientado-objetos/Estudante.java parte-1/orientado-objetos/Main.java
java -cp parte-1/orientado-objetos Main

# Python funcional
python3 parte-1/funcional/main.py
```

## 7. Resultados da Parte 1

Os três programas produziram o mesmo resultado:

| Estudante | Média |
|---|---:|
| Ana | 8,17 |
| Bruno | 7,17 |
| Carla | 9,00 |
| Diego | 7,00 |
| Elisa | 8,67 |

O melhor resultado é **Carla, com média 9,00**. A apresentação usa duas casas decimais; os cálculos são realizados em ponto flutuante antes da formatação.

## 8. Comparação entre paradigmas

A contagem abaixo considera linhas físicas dos arquivos-fonte, inclusive linhas em branco e comentários, medida com `wc -l`. Na solução Java, a quantidade é a soma dos dois arquivos.

| Aspecto | C estruturado | Java orientado a objetos | Python funcional |
|---|---|---|---|
| Sintaxe e organização | Funções, `struct`, arrays e laços explícitos | Classe, construtor, atributos privados e métodos | Funções, tuplas, expressões lambda, `map` e `reduce` |
| Estruturas de dados | Array fixo de `Estudante` e array interno de notas | `List<Estudante>` e `List<Double>` encapsuladas | Tuplas imutáveis aninhadas |
| Linhas reais | 86 | 96 (34 + 62) | 64 |
| Legibilidade | Fluxo direto, porém exige detalhes de índices e ponteiros | Nomes e responsabilidades explícitos; maior volume estrutural | Solução compacta; requer familiaridade com funções de ordem superior |
| Eficiência | Array contíguo, baixo overhead e uma passagem para a busca | Objetos e listas acrescentam overhead, irrelevante nesta escala | Cria tuplas intermediárias; adequada para o pequeno conjunto |
| Escalabilidade | Boa em desempenho, mas alterações no modelo exigem disciplina manual | Boa para ampliar entidades, regras e comportamentos | Boa para compor transformações; modelos muito ricos podem exigir novas abstrações |
| Vantagens | Controle, previsibilidade e baixo custo | Encapsulamento, validação e extensibilidade | Imutabilidade, funções isoladas e concisão |
| Desvantagens | Menor proteção dos dados e mais controle manual | Mais código e consumo de memória | Lambdas e reduções podem ser menos imediatas para iniciantes |

Exemplos concretos evidenciam a diferença: em C, `estudantes[i]` controla explicitamente a posição; em Java, `estudante.calcularMedia()` associa os dados ao comportamento; em Python, `tuple(map(adicionar_media, estudantes))` descreve uma transformação sem controlar índices.

**Reflexão técnica — texto-base para revisão do estudante:** para este cálculo pequeno, o estilo funcional em Python é o mais direto porque a tarefa é uma sequência de transformações sem necessidade de estado mutável. A orientação a objetos se torna mais natural caso o domínio cresça e `Estudante` passe a concentrar validações e outros comportamentos. C oferece execução enxuta e explícita, mas transfere ao programador mais responsabilidades sobre limites, representação e evolução do modelo. O estudante deve revisar este parágrafo e ajustá-lo à própria experiência antes da entrega.

## 9. Parte 2 — Programação funcional

Os dados de entrada são seis transações, a coleção de exclusão `test/demo` e taxa de 13%. O pipeline conserva valores positivos cujas etiquetas não estão excluídas e aplica `valor * (1 + taxa)`.

Na versão funcional, `filter` seleciona, `map` aplica a taxa e `reduce` calcula total, máximo e grupos. As funções não alteram `TRANSACOES`; os resultados processados são uma nova tupla. O agrupador retorna um novo dicionário a cada redução, mantendo sua função de acumulação sem mutação observável. Na versão imperativa, laços, condicionais, acumuladores e um dicionário mutável executam as mesmas etapas.

As duas versões tratam a entrada vazia: total e média são `0,00`, máximo é `None` e os grupos ficam vazios.

## 10. Como executar a Parte 2

```bash
# Versão funcional
python3 parte-2/funcional/main.py

# Versão imperativa
python3 parte-2/imperativo/main.py
```

## 11. Resultados da Parte 2

As transações aceitas e transformadas foram:

| Etiqueta | Valor com taxa |
|---|---:|
| food | R$ 135,60 |
| electronics | R$ 226,00 |
| food | R$ 16,95 |
| travel | R$ 339,00 |

- Total: **R$ 717,55**
- Média exata: **R$ 179,3875** (exibida como R$ 179,39)
- Máximo: **R$ 339,00**
- Totais por etiqueta: `food = R$ 152,55`, `electronics = R$ 226,00`, `travel = R$ 339,00`.

Conferência: os valores válidos antes da taxa somam R$ 635,00; `635,00 × 1,13 = 717,55`. As versões funcional e imperativa produziram resultados equivalentes.

## 12. Comparação funcional versus imperativo

| Aspecto | Funcional | Imperativo |
|---|---|---|
| Implementação | Pipeline de `filter`, `map` e `reduce` | Laços, condições e acumuladores |
| Linhas reais | 85 | 68 |
| Estado | Entrada imutável e novos resultados | Listas, totais e grupos atualizados durante os laços |
| Legibilidade | Explicita as transformações do pipeline | Explicita a ordem operacional passo a passo |
| Manutenção | Etapas puras podem ser substituídas e compostas | Alterações exigem atenção às variáveis compartilhadas |
| Facilidade de testes | Funções puras têm entradas e saídas determinísticas | A função agregada também é testável, mas reúne mais responsabilidades |
| Vantagens | Previsibilidade, composição e menor risco de efeitos colaterais | Familiaridade, depuração sequencial e controle explícito |
| Limitações | Cópias imutáveis podem custar memória; abstrações exigem prática | Estado mutável aumenta o número de interações a acompanhar |

Embora a versão funcional tenha mais linhas neste projeto, isso ocorre pela separação intencional de funções, anotações de tipo e testes internos, não por maior complexidade do algoritmo. Em ambas, tempo e memória crescem linearmente em relação ao número de transações. A versão funcional favorece testes unitários de cada transformação; a imperativa facilita acompanhar a execução linha a linha.

## 13. Evidências de execução

As imagens são capturas reais de sessões `xterm` em um servidor gráfico Xvfb isolado. Cada terminal executou o código entregue; as imagens mostram o comando, a saída efetiva e a conclusão sem erro. Nenhum conteúdo de terminal foi desenhado ou simulado.

#### Execução — C estruturado

![Execução do programa estruturado](parte-1/evidencias/estruturado.png)

#### Execução — Java orientado a objetos

![Execução do programa orientado a objetos](parte-1/evidencias/orientado-objetos.png)

#### Execução — Python funcional da Parte 1

![Execução do programa funcional da Parte 1](parte-1/evidencias/funcional.png)

#### Execução — Python funcional da Parte 2

![Execução do pipeline funcional](parte-2/evidencias/funcional.png)

#### Execução — Python imperativo da Parte 2

![Execução do processamento imperativo](parte-2/evidencias/imperativo.png)

## 14. Testes realizados

Além das execuções normais mostradas nas evidências, cada implementação possui testes simples acionados pela opção `--test`:

```bash
gcc -std=c11 -Wall -Wextra -Werror -pedantic parte-1/estruturado/main.c -lm -o /tmp/estudantes
/tmp/estudantes --test

javac parte-1/orientado-objetos/Estudante.java parte-1/orientado-objetos/Main.java
java -cp parte-1/orientado-objetos Main --test

python3 parte-1/funcional/main.py --test
python3 parte-2/funcional/main.py --test
python3 parte-2/imperativo/main.py --test
```

Foram verificados: compilação com avisos tratados como erros em C; compilação Java; execução dos três scripts Python; média conhecida; melhor estudante; equivalência de total, média, máximo e agrupamentos; preservação dos dados funcionais; e tratamento de coleções vazias. Todos os testes terminaram com `OK`. Também foram comparadas as saídas completas das três versões da Parte 1 e das duas versões da Parte 2.

## 15. Conclusão

O laboratório demonstra que um mesmo requisito pode produzir organizações bastante diferentes. A solução estruturada enfatiza fluxo e baixo custo; a orientação a objetos associa estado validado e comportamento; a programação funcional descreve transformações previsíveis; e a versão imperativa evidencia cada atualização de estado. Para o volume avaliado, as diferenças de desempenho são desprezíveis, mas as escolhas afetam diretamente a leitura, os testes e a evolução do código. Imutabilidade e funções puras simplificaram a verificação do pipeline, enquanto encapsulamento tornou explícitos os invariantes do estudante. Assim, a adequação do paradigma depende do domínio, da escala e das mudanças esperadas, não apenas da quantidade de linhas.

### Envio ao GitLab

O projeto está pronto para versionamento. Como este diretório não possuía repositório remoto nem autenticação GitLab configurados, nenhum `push` ou Merge Request foi criado automaticamente. Após criar um projeto vazio no GitLab, use:

```bash
git remote add origin URL_DO_REPOSITORIO
git push -u origin entrega/laboratorio-semana-2
```

Em seguida, abra no GitLab um Merge Request de `entrega/laboratorio-semana-2` para a branch padrão, revise os arquivos e envie o link conforme solicitado pela disciplina.
