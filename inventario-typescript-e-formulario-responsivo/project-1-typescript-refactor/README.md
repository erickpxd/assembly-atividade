# Projeto 1 - Refatoração para TypeScript

Este projeto demonstra a modernização de um código JavaScript legado para
TypeScript, utilizando recursos do ES6+ e tipagem estática.

O sistema trabalha com uma lista de produtos e possui funções para aplicar
desconto, aumentar preços, consultar produtos, atualizar o estoque e calcular
os totais do inventário.

## O que foi modificado

O arquivo legado `legacy-products.js` foi substituído por uma organização em
dois arquivos TypeScript:

- `src/products.ts`: contém os modelos, os dados e as regras de negócio;
- `src/index.ts`: executa exemplos de uso das funções.

As principais alterações foram:

- substituição de `var` por `const`;
- conversão das funções tradicionais para arrow functions;
- substituição de laços manuais por `filter`, `map`, `reduce` e `find`;
- uso de destructuring, spread operator, template literals e nullish coalescing;
- padronização dos nomes das funções em camelCase;
- remoção de código comentado, variáveis sem uso e mensagens de depuração;
- uso de módulos com `import` e `export`;
- configuração do TypeScript em modo estrito (`strict: true`);
- manutenção das regras originais de desconto, estoque e cálculo do inventário.

## Tipagem adicionada

A interface `Product` descreve a principal estrutura de dados do sistema:

```ts
export interface Product extends Identifiable {
  name: string;
  price: number;
  category: string;
  stock: number;
}
```

Também foi criada a função genérica `findById`. Ela pode localizar qualquer
tipo de objeto que implemente a interface `Identifiable`, não apenas produtos:

```ts
export const findById = <T extends Identifiable>(
  items: readonly T[],
  id: number,
): T | null => items.find((item) => item.id === id) ?? null;
```

Os parâmetros que não devem ter a coleção alterada recebem o tipo
`readonly Product[]`. Todas as funções possuem tipos explícitos de parâmetros e
retorno.

## Estrutura do projeto

```text
.
├── src/
│   ├── index.ts
│   └── products.ts
├── .gitignore
├── package.json
├── package-lock.json
├── README.md
└── tsconfig.json
```

O diretório `dist/` é criado durante a compilação e não deve ser versionado.

## Pré-requisitos

- Node.js instalado;
- npm instalado.

## Como instalar e rodar

Na raiz do projeto, instale a dependência de desenvolvimento:

```bash
npm install
```

Verifique os tipos sem gerar arquivos JavaScript:

```bash
npm run check
```

Compile o projeto:

```bash
npm run build
```

Execute a versão compilada:

```bash
npm start
```

Também é possível compilar e executar em sequência:

```bash
npm run build && npm start
```

## Evidências

### 1. Verificação estática

O comando de validação foi executado sem erros:

```text
$ npm run check
> product-inventory-refactor@1.0.0 check
> tsc --noEmit
```

A ausência de mensagens de erro confirma que todos os arquivos atendem à
configuração estrita definida no `tsconfig.json`.

### 2. Compilação

O projeto foi compilado com sucesso:

```text
$ npm run build
> product-inventory-refactor@1.0.0 build
> tsc
```

Após esse comando, os arquivos `dist/index.js` e `dist/products.js` são
gerados.

### 3. Execução

A execução validou as principais operações. Entre os resultados apresentados
estão:

```text
$ npm start
> product-inventory-refactor@1.0.0 start
> node dist/index.js

{ id: 1, name: 'Keyboard', price: 135, category: 'Peripherals', stock: 8 }
total calculado: 5880
{ id: 3, name: 'Monitor', price: 1200, category: 'Monitors', stock: 4 }
true
17
```

Esses valores evidenciam que:

- o desconto de 10% alterou o preço do teclado de `150` para `135`;
- o valor total do inventário foi calculado como `5880`;
- o produto de ID `3` foi localizado corretamente;
- a atualização de estoque retornou `true`;
- o estoque total após a atualização foi `17`.

> A saída completa também contém as listas de produtos disponíveis, produtos
> por categoria e produtos com preços aumentados.
