import { Link } from "react-router-dom";

function NotFoundPage() {
  return (
    <section className="page not-found-page">
      <p className="eyebrow">Erro 404</p>
      <h1>Página não encontrada</h1>
      <p>O endereço acessado não existe neste painel.</p>
      <Link className="primary-link" to="/">Voltar ao início</Link>
    </section>
  );
}

export default NotFoundPage;
