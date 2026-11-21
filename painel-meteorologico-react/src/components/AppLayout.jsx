import { NavLink, Outlet } from "react-router-dom";
import { useTheme } from "../contexts/ThemeContext.jsx";
import ThemeSwitcher from "./ThemeSwitcher.jsx";

function AppLayout() {
  const { isDarkMode } = useTheme();

  return (
    <div className={`app ${isDarkMode ? "dark" : "light"}`}>
      <div className="container">
        <header className="site-header">
          <NavLink className="brand" to="/">
            Painel Meteorológico
          </NavLink>
          <nav aria-label="Navegação principal">
            <NavLink to="/" end>Início</NavLink>
            <NavLink to="/about">Sobre</NavLink>
          </nav>
          <ThemeSwitcher />
        </header>
        <main className="page-content">
          <Outlet />
        </main>
        <footer>Dados meteorológicos fornecidos pela Open-Meteo</footer>
      </div>
    </div>
  );
}

export default AppLayout;
