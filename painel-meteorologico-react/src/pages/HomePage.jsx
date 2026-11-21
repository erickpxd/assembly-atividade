import { useState } from "react";
import { useNavigate } from "react-router-dom";
import SearchBar from "../components/SearchBar.jsx";

function HomePage() {
  const [searchText, setSearchText] = useState("");
  const [error, setError] = useState("");
  const navigate = useNavigate();

  function handleSubmit(event) {
    event.preventDefault();
    const city = searchText.trim();

    if (!city) {
      setError("Digite o nome de uma cidade.");
      return;
    }

    navigate(`/forecast/${encodeURIComponent(city)}`);
  }

  return (
    <section className="page home-page">
      <p className="eyebrow">Consulta em tempo real</p>
      <h1>Como está o tempo?</h1>
      <p className="description">
        Pesquise uma cidade para conferir as condições meteorológicas atuais.
      </p>
      <SearchBar
        value={searchText}
        onChange={(value) => {
          setSearchText(value);
          if (error) setError("");
        }}
        onSubmit={handleSubmit}
      />
      {error ? (
        <p className="form-error" role="alert">{error}</p>
      ) : (
        <p className="search-hint">Exemplos: Recife, São Paulo ou Lisboa.</p>
      )}
    </section>
  );
}

export default HomePage;
