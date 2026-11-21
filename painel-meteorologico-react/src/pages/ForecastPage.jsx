import { useMemo } from "react";
import { Link, useParams } from "react-router-dom";
import WeatherDisplay from "../components/WeatherDisplay.jsx";
import useFetch from "../hooks/useFetch.js";

function ForecastPage() {
  const { city = "" } = useParams();
  const geocodingUrl = useMemo(
    () =>
      `https://geocoding-api.open-meteo.com/v1/search?name=${encodeURIComponent(city)}` +
      "&count=1&language=pt&format=json",
    [city],
  );
  const {
    data: locationData,
    isLoading: isLocationLoading,
    error: locationError,
  } = useFetch(geocodingUrl);
  const location = locationData?.results?.[0];

  const forecastUrl = useMemo(() => {
    if (!location) return null;
    return (
      `https://api.open-meteo.com/v1/forecast?latitude=${location.latitude}` +
      `&longitude=${location.longitude}` +
      "&current=temperature_2m,apparent_temperature,relative_humidity_2m,weather_code,wind_speed_10m" +
      "&wind_speed_unit=kmh"
    );
  }, [location]);
  const {
    data: forecastData,
    isLoading: isForecastLoading,
    error: forecastError,
  } = useFetch(forecastUrl);

  const weather = location && forecastData?.current
    ? {
        city: location.name,
        state: location.admin1 || "",
        country: location.country || "",
        temperature: forecastData.current.temperature_2m,
        apparentTemperature: forecastData.current.apparent_temperature,
        humidity: forecastData.current.relative_humidity_2m,
        wind: forecastData.current.wind_speed_10m,
        weatherCode: forecastData.current.weather_code,
      }
    : null;

  let error = "";
  if (locationError) error = "Não foi possível consultar a cidade.";
  else if (locationData && !location) error = "Cidade não encontrada.";
  else if (forecastError) error = "Não foi possível consultar o clima.";
  else if (forecastData && !forecastData.current) {
    error = "Dados meteorológicos indisponíveis.";
  }

  const isLoading =
    isLocationLoading ||
    isForecastLoading ||
    Boolean(location && !forecastData && !forecastError);

  return (
    <section className="page forecast-page">
      <Link className="back-link" to="/">← Nova busca</Link>
      <div className="page-heading">
        <p className="eyebrow">Previsão atual</p>
        <h1>{city}</h1>
      </div>
      <WeatherDisplay weather={weather} loading={isLoading} error={error} />
    </section>
  );
}

export default ForecastPage;
