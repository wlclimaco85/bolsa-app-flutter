# Bolsa App Flutter

Aplicativo de gestão de carteira de investimentos com análise de ativos, construído em Flutter com arquitetura limpa e TDD.

## Arquitetura

- **Theme**: Paleta Organic (sage, sand, growth, decline)
- **Screens**: 6 telas (Login, Dashboard, Grid, Detalhe, Form, Sugestões)
- **Mock Data**: Carteira de exemplo com 5 ativos
- **Tests**: TDD RED→GREEN com testes de widget para cada tela

## Estrutura

```
bolsa-app-flutter/
├── lib/
│   ├── main.dart                    # Entrada e rotas
│   ├── theme/
│   │   └── grid_colors.dart         # Paleta Organic
│   ├── models/
│   │   └── mock_data.dart           # Dados mock
│   └── screens/
│       ├── login_screen.dart
│       ├── dashboard_screen.dart
│       ├── grid_carteira_screen.dart
│       ├── detalhe_ativo_screen.dart
│       ├── form_compra_venda_screen.dart
│       └── sugestoes_screen.dart
├── test/
│   ├── login_screen_test.dart
│   ├── dashboard_screen_test.dart
│   ├── grid_carteira_screen_test.dart
│   ├── detalhe_ativo_screen_test.dart
│   ├── form_compra_venda_screen_test.dart
│   └── sugestoes_screen_test.dart
├── pubspec.yaml
└── .env
```

## Telas

### 1. Login
- Email e senha (validação básica)
- Navega para Dashboard ao fazer login

### 2. Dashboard
- 4 KPI cards: Valor Total, Rentabilidade, Melhor Ativo, Pior Ativo
- Gráfico de preços 12 meses (mock)
- Grid Top 5 ativos
- CTAs: Comprar / Vender

### 3. Grid Carteira
- Tabela com 5 holdings (Ticker, Nome, Qtd, Preço Médio, Preço Atual, PNL %, Corretora)
- Filtro por corretora e setor
- Ordenação por PNL descending
- Mobile: ListView vertical | Web: DataTable 7 colunas

### 4. Detalhe do Ativo
- Header com ticker, nome, preço atual, % do dia
- Gráfico 6 meses
- 3 Abas:
  - Posição: resumo (qtd, preço médio, lucro/perda)
  - Transações: histórico de compras/vendas
  - Corretoras: distribuição entre corretoras
- CTAs: Comprar Mais / Vender

### 5. Form Compra/Venda
- Campos: Ativo (autocomplete), Qtd, Preço, Corretora, Data, Tipo (radio)
- Validação: qtd > 0, preço > 0
- Resumo: cálculo de total
- Confirmação: modal com resumo
- Submit: mock POST /api/bolsa/transacao

### 6. Sugestões
- 3 cards de sugestões (descrição, score, justificativa, preço target)
- Badge de score com cores (verde ≥75%, laranja ≥60%, vermelho <60%)
- CTA "Comprar [TICKER]" abre form com ativo pré-preenchido

## Responsividade

- **Mobile (<600px)**: Stack vertical, KPI 1x1, Grid 2 colunas
- **Web (≥600px)**: KPI 2x2, Grid 7 colunas, DataTable para carteira

## Testes TDD RED→GREEN

Cada tela tem testes de widget validando:
- Renderização de componentes esperados
- Navegação entre telas
- Validação de entrada
- Integração de filtros/abas

```bash
flutter test
```

Todos os testes rodam em paralelo com Mocktail para mocks.

## Setup e Execução

```bash
flutter pub get
flutter run
```

## Ambiente

- `.env`: BACKEND_URL=http://localhost:9002, APP_TITLE=Bolsa App
- Mock data sem dependência de backend real
- Fallback automático se backend offline

## Commits

1. Setup + Colors + Login
2. Dashboard + Grid
3. Detalhe + Form
4. Sugestões + Testes
5. Responsive + Final

## Tecnologias

- Flutter 3.0+
- Provider para state management (pronto para expansão)
- fl_chart para gráficos
- mocktail para testes
- dotenv para configuração

---

Paleta Organic: Sustentabilidade verde-sábia (sage #8B9D83) + Areia neutra (sand #E8DCC7) + Crescimento (#606C38) + Queda laranja (#C66B3D).
