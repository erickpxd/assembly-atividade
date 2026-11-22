# Painel Meteorológico

SPA desenvolvida em React para consultar as condições meteorológicas atuais de uma cidade. O projeto utiliza a API gratuita Open-Meteo e não exige chave de acesso.

## Funcionalidades

- Pesquisa de cidades por nome e navegação para uma página de detalhes
- Consulta de temperatura, sensação térmica, umidade e velocidade do vento
- Rotas aninhadas com layout e navegação compartilhados
- Rota dinâmica baseada no nome da cidade
- Tema claro/escuro global e persistido no navegador
- Estados de carregamento, campo vazio, cidade não encontrada e falhas da API
- Página Sobre carregada de forma preguiçosa (`React.lazy`)
- Página de erro 404
- Interface responsiva

## Rotas

| Rota | Página | Descrição |
| --- | --- | --- |
| `/` | Início | Formulário de busca de cidades |
| `/forecast/:city` | Detalhes da previsão | Rota dinâmica que consulta e exibe o clima da cidade informada |
| `/about` | Sobre | Informações do projeto; carregada com lazy loading |
| `*` | Não encontrada | Tratamento de endereços inválidos |

Todas as páginas são filhas de `AppLayout`, que mantém a barra de navegação, o seletor de tema e o rodapé visíveis por meio de `<Outlet />`.

## Estrutura principal

```text
src/
├── components/
│   ├── AppLayout.jsx
│   ├── SearchBar.jsx
│   ├── ThemeSwitcher.jsx
│   └── WeatherDisplay.jsx
├── contexts/
│   └── ThemeContext.jsx
├── hooks/
│   └── useFetch.js
├── pages/
│   ├── AboutPage.jsx
│   ├── ForecastPage.jsx
│   ├── HomePage.jsx
│   └── NotFoundPage.jsx
├── App.jsx
├── App.css
└── main.jsx
```

O `ThemeContext` compartilha o tema entre todas as rotas. O hook `useFetch(url)` centraliza requisições HTTP e retorna `{ data, isLoading, error }`; a página de previsão o utiliza tanto na geocodificação quanto na consulta meteorológica.

## Tecnologias

- React
- React Router
- JavaScript
- Vite
- CSS
- Open-Meteo API

## Como executar

É necessário ter o Node.js instalado. No terminal, dentro da pasta do projeto, execute:

```bash
npm install
npm run dev
```

Abra o endereço exibido pelo Vite (normalmente `http://localhost:5173`).

Para gerar e visualizar a versão de produção:

```bash
npm run build
npm run preview
```

> Em uma hospedagem estática, configure o servidor para redirecionar rotas desconhecidas para `index.html`, permitindo abrir diretamente URLs como `/forecast/Recife`.
