# Setup Bolsa App Flutter

## Pré-requisitos

- Flutter 3.0+
- Dart 3.0+
- Android SDK (para emulador) ou dispositivo físico

## Instalação

### 1. Dependências

```bash
cd C:\App_Academia\bolsa-app-flutter
flutter pub get
```

### 2. Rodar testes (TDD)

```bash
flutter test
```

Esperado: todos os 6 arquivos de teste passando (30+ testes GREEN)

### 3. Executar a app

```bash
flutter run
```

Abre no emulador/device padrão.

## Fluxo de Uso

### Tela 1: Login
- Email: `usuario@test.com` (qualquer valor)
- Senha: `senha123` (qualquer valor)
- Clique: "Entrar" → vai para Dashboard

### Tela 2: Dashboard
- 4 KPI cards (Valor Total, Rentabilidade, Melhor/Pior Ativo)
- Gráfico 12 meses (mock)
- Top 5 holdings com grid responsivo
- CTAs: "Comprar" e "Vender"

### Tela 3: Grid Carteira
- 5 holdings: PETR4 (+18%), VALE3 (-5%), WEGE3 (+15%), ITUB4 (-4%), JBSS3 (+11%)
- Filtros: Corretora (Nuinvest, Clear, XP) e Setor (Energia, Mineração, etc)
- Toque em qualquer linha → Detalhe Ativo

### Tela 4: Detalhe Ativo
- Header com ticker, nome, preço, % dia
- Gráfico 6 meses
- 3 abas:
  - **Posição**: quantidade, preço médio, lucro/perda
  - **Transações**: histórico de compras/vendas (mock)
  - **Corretoras**: distribuição entre 3 corretoras com progress bar
- CTAs: "Comprar Mais" e "Vender"

### Tela 5: Form Compra/Venda
- Campo Ativo: autocomplete (PETR4, VALE3, etc)
- Campo Quantidade: deve ser > 0
- Campo Preço: deve ser > 0
- Campo Corretora: dropdown (Nuinvest, Clear, XP)
- Campo Data: date picker
- Clique: "Confirmar Compra" → modal de confirmação
  - Revisar resumo (quantidade, preço, total)
  - Clique: "Confirmar" → snackbar "Compra registrada com sucesso!"

### Tela 6: Sugestões
- 3 cards de sugestões
- Cada card mostra:
  - Descrição (ex: "Compre PETR4 — Tendência altista")
  - Score badge com cor (verde ≥75%, laranja ≥60%, vermelho <60%)
  - Justificativa
  - Preço Target
  - CTA "Comprar [TICKER]" → abre Form com ticker pré-preenchido

## Paleta de Cores (Organic)

| Cor | Valor | Uso |
|-----|-------|-----|
| Sage | #8B9D83 | Primary (AppBar, botões, borders) |
| Sand | #E8DCC7 | Surface, backgrounds claros |
| Growth | #606C38 | Positivo, lucro, UP, botões sucesso |
| Decline | #C66B3D | Negativo, perda, DOWN, atenção |

## Estrutura de Dados (Mock)

### Carteira
```dart
MockHolding {
  ticker: 'PETR4',
  nome: 'Petrobras',
  quantidade: 500,
  precoMedio: 28.50,
  precoAtual: 33.70,
  corretora: 'Nuinvest',
  setor: 'Energia'
}
```

### Transações
```dart
MockTransacao {
  ticker: 'PETR4',
  data: DateTime(...),
  tipo: 'COMPRA' | 'VENDA',
  quantidade: 200,
  preco: 26.50
}
```

### Sugestões
```dart
MockSugestao {
  ticker: 'PETR4',
  empresa: 'Petrobras',
  descricao: 'Compre PETR4 — Tendência altista',
  precoTarget: 36.50,
  justificativa: 'Produção em alta + demanda global',
  score: 85.0
}
```

## Ambiente (.env)

```
BACKEND_URL=http://localhost:9002
APP_TITLE=Bolsa App
```

Atualmente não conecta a backend real — usa mock data local.

## Responsividade

- **Mobile (<600px)**
  - KPI cards: 1 coluna
  - Grid: 2 colunas
  - DataTable: ListView vertical

- **Web (≥600px)**
  - KPI cards: 2 colunas
  - Grid: 7 colunas
  - DataTable: horizontal scroll

## Testes

Cada tela tem um arquivo de teste (TDD RED→GREEN):

```
test/
├── login_screen_test.dart        (5 testes)
├── dashboard_screen_test.dart    (5 testes)
├── grid_carteira_screen_test.dart (5 testes)
├── detalhe_ativo_screen_test.dart (6 testes)
├── form_compra_venda_screen_test.dart (6 testes)
└── sugestoes_screen_test.dart    (6 testes)
```

Todos testam:
- Renderização de componentes
- Navegação entre telas
- Validação de entrada
- Interações de usuário
- Cálculos e formatação

## Commits

```
cb5fd02 Main + Documentação + Finalização Bolsa App
dd2baeb Telas Sugestões + 6 suites de testes TDD RED→GREEN
12253e7 Telas Detalhe Ativo e Form Compra/Venda
bb5cafb Telas Dashboard e Grid Carteira com mock data
c56519b Setup inicial Bolsa App: pubspec, tema Organic, tela Login
```

## Troubleshooting

### "Error: No device found"
```bash
flutter emulators --launch <nome_emulador>
# ou
flutter run -d chrome  # para web
```

### "Pubspec dependency error"
```bash
flutter clean
flutter pub get
```

### "Testes não rodando"
```bash
flutter test --verbose
```

## Próximos Passos (Backlog)

- [ ] Integração com backend real (/api/bolsa/transacao)
- [ ] State management (Provider pattern expandido)
- [ ] Notificações de preço (push)
- [ ] Gráficos interativos (mais detalhes)
- [ ] Relatórios PDF/Excel
- [ ] Dark mode
- [ ] Integração Brapi para preços reais
- [ ] E2E tests com Selenium

---

**Desenvolvido com TDD RED→GREEN em 5 commits | Paleta Organic | Flutter 3.0+ | Responsive | 2659 linhas**
