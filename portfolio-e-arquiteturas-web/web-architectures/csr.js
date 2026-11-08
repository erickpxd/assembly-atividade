// No CSR, o navegador recebe inicialmente um HTML básico.
// Depois, o JavaScript executado no cliente gera o conteúdo da página.
// Este exemplo representa de forma simplificada o Client-Side Rendering.

const products = [
  { name: 'Notebook', price: 3500 },
  { name: 'Mouse', price: 120 },
  { name: 'Teclado', price: 250 }
];

const app = document.getElementById('app');

// Cria o título, o texto e a lista que serão mostrados na página.
const title = document.createElement('h1');
title.textContent = 'Client-Side Rendering';

const description = document.createElement('p');
description.textContent = 'Este conteúdo foi renderizado pelo JavaScript no navegador.';

const listTitle = document.createElement('h2');
listTitle.textContent = 'Produtos';

const productList = document.createElement('ul');

products.forEach(function (product) {
  const item = document.createElement('li');
  item.textContent = product.name + ' - R$ ' + product.price;
  productList.appendChild(item);
});

// Remove a mensagem "Carregando..." e adiciona o conteúdo criado.
app.textContent = '';
app.appendChild(title);
app.appendChild(description);
app.appendChild(listTitle);
app.appendChild(productList);
