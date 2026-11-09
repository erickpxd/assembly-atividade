// Uma SPA possui apenas um documento HTML.
// O JavaScript troca o conteúdo da área principal quando o usuário navega.
// Uma nova página não é carregada. Isso representa uma SPA simplificada.

const app = document.getElementById('app');
const buttons = document.querySelectorAll('nav button');

function showPage(page) {
  if (page === 'home') {
    app.innerHTML = `
      <h1>Home</h1>
      <p>Bem-vindo à nossa Single Page Application.</p>
    `;
  }

  if (page === 'sobre') {
    app.innerHTML = `
      <h1>Sobre</h1>
      <p>Este exemplo demonstra uma SPA utilizando JavaScript Vanilla.</p>
    `;
  }

  if (page === 'projetos') {
    app.innerHTML = `
      <h1>Projetos</h1>
      <ul>
        <li>Portfolio</li>
        <li>Battle Tanks</li>
        <li>IoT Monitoring</li>
      </ul>
    `;
  }
}

// Adiciona o evento de clique aos três botões da navegação.
buttons.forEach(function (button) {
  button.addEventListener('click', function () {
    showPage(button.dataset.page);
  });
});

// Mostra a Home assim que o arquivo é aberto.
showPage('home');
