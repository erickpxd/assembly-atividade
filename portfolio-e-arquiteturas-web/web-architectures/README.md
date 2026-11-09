# Exemplos de Arquiteturas Web

Esta atividade apresenta exemplos pequenos e educacionais de CSR, SPA e SSR. Todos os
arquivos funcionam diretamente no navegador e não utilizam frameworks ou bibliotecas.

## Arquivos do projeto

```text
web-architectures/
├── csr.html
├── csr.js
├── spa.html
├── spa.js
└── ssr.html
```

## CSR — Client-Side Rendering

Arquivos: `csr.html` e `csr.js`.

No arquivo `csr.html`, o elemento `#app` possui inicialmente apenas a mensagem
**Carregando...**. O conteúdo principal ainda não está pronto no HTML.

Quando a página é aberta, o arquivo `csr.js` é executado pelo navegador. Ele:

1. cria um título e uma descrição;
2. percorre um array de produtos com `forEach()`;
3. cria um item de lista para cada produto;
4. insere todos os elementos dentro de `#app`.

Esse exemplo representa o CSR porque o navegador recebe um HTML básico e o JavaScript
executado no cliente cria o conteúdo principal.

## SPA — Single Page Application

Arquivos: `spa.html` e `spa.js`.

O arquivo `spa.html` possui uma navegação com os botões Home, Sobre e Projetos. Também
existe uma única área principal com o identificador `#app`.

O arquivo `spa.js` adiciona eventos aos botões usando `addEventListener()`. Quando o
usuário clica em um botão, a função `showPage()` troca o conteúdo de `#app` usando a
propriedade `innerHTML`.

Uma nova página HTML não é aberta e o navegador não recarrega a página inteira. Apenas
o conteúdo da área principal é alterado. Esse é o comportamento básico de uma SPA.

## SSR — Server-Side Rendering

Arquivo: `ssr.html`.

Neste exemplo, todo o conteúdo principal já está escrito no HTML antes de o arquivo ser
aberto. Isso representa uma página que foi renderizada pelo servidor e chegou pronta ao
navegador.

Em uma aplicação SSR real, o fluxo seria:

1. o navegador solicita uma página;
2. o servidor recebe a solicitação;
3. o servidor executa regras ou consulta dados;
4. o servidor gera o HTML completo;
5. o HTML pronto é enviado ao navegador;
6. o navegador apresenta o conteúdo recebido.

O arquivo `ssr.html` é apenas uma representação conceitual. Ele não possui um servidor
real, pois a atividade utiliza somente arquivos que podem ser abertos no navegador.

## Diferença entre os exemplos

- **CSR:** o JavaScript cria o conteúdo no navegador.
- **SPA:** o JavaScript troca as telas dentro de uma única página.
- **SSR:** o HTML completo é gerado antes de chegar ao navegador.

## Como executar

Não é necessário instalar programas ou pacotes:

- abra `csr.html` para visualizar o exemplo de CSR;
- abra `spa.html` para testar a navegação da SPA;
- abra `ssr.html` para visualizar o exemplo conceitual de SSR.

## Tecnologias utilizadas

- HTML5
- CSS básico
- JavaScript Vanilla

