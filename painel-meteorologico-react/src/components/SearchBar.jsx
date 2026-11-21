function SearchBar({ value, onChange, onSubmit, disabled }) {
  return (
    <form className="search-bar" onSubmit={onSubmit}>
      <label className="sr-only" htmlFor="city">
        Nome da cidade
      </label>
      <input
        id="city"
        type="text"
        value={value}
        onChange={(event) => onChange(event.target.value)}
        placeholder="Digite uma cidade"
        autoComplete="off"
      />
      <button type="submit" disabled={disabled}>
        Buscar
      </button>
    </form>
  );
}

export default SearchBar;
