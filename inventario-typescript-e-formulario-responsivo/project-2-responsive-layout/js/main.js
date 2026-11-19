const formulario = document.querySelector("#form-produto");
const mensagem = document.querySelector("#mensagem");

const salvarProduto = (produto) => {
  const produtosSalvos = JSON.parse(localStorage.getItem("produtos") || "[]");
  const novaLista = [...produtosSalvos, produto];
  localStorage.setItem("produtos", JSON.stringify(novaLista));
};

formulario.addEventListener("submit", (evento) => {
  evento.preventDefault();
  let formularioValido = formulario.checkValidity();

  if (!formularioValido) {
    formulario.reportValidity();
    return;
  }

  const dados = Object.fromEntries(new FormData(formulario));
  const { nome, categoria, condicao, descricao, data } = dados;
  const produto = {
    nome,
    categoria,
    condicao,
    descricao,
    data,
    preco: Number(dados.preco),
    quantidade: Number(dados.quantidade),
    destaque: formulario.destaque.checked,
  };

  salvarProduto(produto);
  formulario.reset();
  mensagem.textContent = "Produto salvo com sucesso!";
  mensagem.hidden = false;
});

formulario.addEventListener("reset", () => {
  mensagem.hidden = true;
});
