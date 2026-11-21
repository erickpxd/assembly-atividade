import { lazy, Suspense } from "react";
import { BrowserRouter, Route, Routes } from "react-router-dom";
import AppLayout from "./components/AppLayout.jsx";
import { ThemeProvider } from "./contexts/ThemeContext.jsx";
import ForecastPage from "./pages/ForecastPage.jsx";
import HomePage from "./pages/HomePage.jsx";
import NotFoundPage from "./pages/NotFoundPage.jsx";

const AboutPage = lazy(() => import("./pages/AboutPage.jsx"));

function App() {
  return (
    <ThemeProvider>
      <BrowserRouter>
        <Routes>
          <Route element={<AppLayout />}>
            <Route index element={<HomePage />} />
            <Route path="forecast/:city" element={<ForecastPage />} />
            <Route
              path="about"
              element={
                <Suspense fallback={<p className="status">Carregando página...</p>}>
                  <AboutPage />
                </Suspense>
              }
            />
            <Route path="*" element={<NotFoundPage />} />
          </Route>
        </Routes>
      </BrowserRouter>
    </ThemeProvider>
  );
}

export default App;
