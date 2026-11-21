import { useTheme } from "../contexts/ThemeContext.jsx";

function ThemeSwitcher() {
  const { isDarkMode, toggleTheme } = useTheme();

  return (
    <button
      className="theme-button"
      type="button"
      onClick={toggleTheme}
      aria-pressed={isDarkMode}
    >
      {isDarkMode ? "Modo Claro" : "Modo Escuro"}
    </button>
  );
}

export default ThemeSwitcher;
