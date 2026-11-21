function AboutPage() {
  return (
    <section className="page about-page">
      <p className="eyebrow">Sobre o projeto</p>
      <h1>Painel Meteorológico</h1>
      <p>
        Esta SPA foi criada em React para consultar condições meteorológicas em
        cidades do mundo todo. A aplicação utiliza a API pública Open-Meteo, sem
        necessidade de chave de acesso.
      </p>
      <p>
        O projeto demonstra roteamento aninhado e dinâmico, estado global com
        Context API, reaproveitamento da lógica de requisições em um hook e
        divisão de código com carregamento preguiçoso desta página.
      </p>
    </section>
  );
}

export default AboutPage;
