# Portfólio Pessoal

Esta atividade apresenta uma página inicial de portfólio pessoal simples e responsiva.
O projeto foi desenvolvido apenas com HTML5, CSS3 e JavaScript Vanilla, sem frameworks
ou bibliotecas externas.

## Arquivos do projeto

```text
portfolio/
├── index.html
├── style.css
└── script.js
```

## Como o código funciona

### index.html

O arquivo `index.html` contém a estrutura e o conteúdo da página. Ele utiliza elementos
semânticos do HTML5, como:

- `<header>` para o cabeçalho;
- `<nav>` para o menu de navegação;
- `<main>` para o conteúdo principal;
- `<section>` para separar as áreas da página;
- `<article>` para cada card de projeto;
- `<footer>` para o rodapé.

O menu utiliza links com âncoras, como `href="#sobre"`. Dessa forma, quando um link é
selecionado, o navegador leva o usuário até a seção que possui o mesmo `id`.

A página está dividida nas seções Início, Sobre mim, Habilidades, Projetos e Contato.

### style.css

O arquivo `style.css` define a aparência da página. Ele contém:

- cores, fontes e espaçamentos;
- Flexbox para organizar o cabeçalho e as habilidades;
- CSS Grid para organizar os cards dos projetos;
- estilos dos botões e links;
- media queries para adaptar o conteúdo a tablets e celulares.

Em telas menores, os cards dos projetos passam a ficar um abaixo do outro e o menu pode
ocupar mais de uma linha.

### script.js

O arquivo `script.js` controla o botão **Ver mais / Ver menos** da seção Sobre mim.

O JavaScript seleciona o botão e o conteúdo adicional por seus identificadores. Um
`addEventListener()` identifica os cliques. Quando o conteúdo possui a classe
`escondido`, ela é removida e o texto do botão muda para **Ver menos**. No próximo
clique, a classe é adicionada novamente e o botão volta a mostrar **Ver mais**.

## Como executar

Não é necessário instalar programas ou pacotes. Basta abrir o arquivo `index.html` em
um navegador.

## Tecnologias utilizadas

- HTML5
- CSS3
- JavaScript Vanilla

