# Projeto 2 - Layout responsivo

Este projeto contém uma página simples para cadastro de produtos. O formulário
valida os campos antes do envio e armazena os produtos no navegador.

## O que foi feito

- a estrutura principal e o formulário foram organizados com CSS Grid;
- Flexbox foi usado no alinhamento dos botões, opções e checkbox;
- os estilos foram escritos em SASS, usando variáveis e aninhamento;
- uma media query adapta o layout para telas menores que 700px;
- o formulário possui campos de texto, número, seleção, data, radio, checkbox e
  textarea;
- o JavaScript verifica se os campos obrigatórios são válidos;
- foram utilizados `const`, `let`, arrow function, destructuring e spread
  operator;
- os valores de preço e quantidade são convertidos para números;
- após um envio válido, o produto é convertido para JSON e salvo na chave
  `produtos` do `localStorage`;
- o formulário é limpo e uma mensagem de sucesso é exibida.

## Arquivos principais

- `index.html`: estrutura da página e formulário;
- `scss/styles.scss`: estilos SASS e responsividade;
- `css/styles.css`: CSS gerado pelo SASS;
- `js/main.js`: validação e armazenamento dos dados.

## Como executar

```bash
npm install
npm run build
npm start
```

Abra `http://localhost:8080`.

O comando `npm run build` compila o arquivo SASS e gera o CSS utilizado pela
página. O comando `npm start` inicia um servidor local na porta 8080.

## Evidências

- `scss/styles.scss` contém as variáveis `$cor-principal`, `$cor-fundo` e outras;
- as regras de `aside`, `section`, `.campo` e `.acoes` demonstram aninhamento;
- `main` e `form` usam `display: grid`;
- `.opcoes`, `.acoes` e `.checkbox` usam `display: flex`;
- `js/main.js` usa `checkValidity()` para validação;
- `JSON.stringify()` e `localStorage.setItem()` armazenam os dados;
- após um cadastro válido aparece `Produto salvo com sucesso!`.

Para conferir os dados salvos no console do navegador:

```js
JSON.parse(localStorage.getItem("produtos"));
```
