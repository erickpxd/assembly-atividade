// Botão Ver mais / Ver menos
const botao = document.getElementById('botao-ver-mais');
const informacoes = document.getElementById('mais-informacoes');

botao.addEventListener('click', function () {
  if (informacoes.classList.contains('escondido')) {
    informacoes.classList.remove('escondido');
    botao.textContent = 'Ver menos';
  } else {
    informacoes.classList.add('escondido');
    botao.textContent = 'Ver mais';
  }
});
