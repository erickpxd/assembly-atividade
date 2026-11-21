function WeatherDisplay({ weather, loading, error }) {
  if (loading) {
    return <p className="status">Buscando informações meteorológicas...</p>;
  }

  if (error) {
    return <p className="status error">{error}</p>;
  }

  if (!weather) {
    return <p className="status">Pesquise uma cidade para visualizar o clima.</p>;
  }

  const location = [weather.state, weather.country].filter(Boolean).join(", ");

  return (
    <section className="weather-card" aria-live="polite">
      <div className="weather-heading">
        <p className="weather-label">Clima atual</p>
        <h2>{weather.city}</h2>
        <p>{location}</p>
      </div>

      <div className="weather-info">
        <div>
          <span>Temperatura</span>
          <strong>{weather.temperature} °C</strong>
        </div>
        <div>
          <span>Sensação térmica</span>
          <strong>{weather.apparentTemperature} °C</strong>
        </div>
        <div>
          <span>Umidade</span>
          <strong>{weather.humidity}%</strong>
        </div>
        <div>
          <span>Vento</span>
          <strong>{weather.wind} km/h</strong>
        </div>
      </div>
    </section>
  );
}

export default WeatherDisplay;
