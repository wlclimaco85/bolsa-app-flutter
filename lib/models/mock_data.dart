/// Mock data — Carteira de exemplo
/// Tickets: PETR4 (Petrobras), VALE3 (Vale), WEGE3 (WEG), ITUB4 (Itau), JBSS3 (JBS)

class MockHolding {
  final String ticker;
  final String nome;
  final int quantidade;
  final double precoMedio;
  final double precoAtual;
  final String corretora;
  final String setor;

  MockHolding({
    required this.ticker,
    required this.nome,
    required this.quantidade,
    required this.precoMedio,
    required this.precoAtual,
    required this.corretora,
    required this.setor,
  });

  double get pnlAbsoluto => (precoAtual - precoMedio) * quantidade;
  double get pnlPercentual => ((precoAtual - precoMedio) / precoMedio) * 100;
  double get valorAtual => precoAtual * quantidade;
}

class MockTransacao {
  final String ticker;
  final DateTime data;
  final String tipo; // 'COMPRA' ou 'VENDA'
  final int quantidade;
  final double preco;

  MockTransacao({
    required this.ticker,
    required this.data,
    required this.tipo,
    required this.quantidade,
    required this.preco,
  });

  double get valor => quantidade * preco;
}

class MockSugestao {
  final String ticker;
  final String empresa;
  final String descricao;
  final double precoTarget;
  final String justificativa;
  final double score; // 0-100

  MockSugestao({
    required this.ticker,
    required this.empresa,
    required this.descricao,
    required this.precoTarget,
    required this.justificativa,
    required this.score,
  });
}

/// Dados Mock da Carteira
final List<MockHolding> mockCarteira = [
  MockHolding(
    ticker: 'PETR4',
    nome: 'Petrobras',
    quantidade: 500,
    precoMedio: 28.50,
    precoAtual: 33.70,
    corretora: 'Nuinvest',
    setor: 'Energia',
  ),
  MockHolding(
    ticker: 'VALE3',
    nome: 'Vale',
    quantidade: 300,
    precoMedio: 62.00,
    precoAtual: 59.20,
    corretora: 'Clear',
    setor: 'Mineração',
  ),
  MockHolding(
    ticker: 'WEGE3',
    nome: 'WEG Equipamentos',
    quantidade: 250,
    precoMedio: 45.30,
    precoAtual: 52.10,
    corretora: 'XP',
    setor: 'Indústria',
  ),
  MockHolding(
    ticker: 'ITUB4',
    nome: 'Banco Itau',
    quantidade: 150,
    precoMedio: 32.80,
    precoAtual: 31.50,
    corretora: 'Clear',
    setor: 'Financeiro',
  ),
  MockHolding(
    ticker: 'JBSS3',
    nome: 'JBS',
    quantidade: 200,
    precoMedio: 38.40,
    precoAtual: 42.60,
    corretora: 'Nuinvest',
    setor: 'Alimentos',
  ),
];

/// KPIs da Carteira
double calcularValorTotal() {
  return mockCarteira.fold(0, (sum, h) => sum + h.valorAtual);
}

double calcularRentabilidade() {
  final valorfinal = calcularValorTotal();
  final valorInicial = mockCarteira.fold(
    0.0,
    (sum, h) => sum + (h.precoMedio * h.quantidade),
  );
  return ((valorfinal - valorInicial) / valorInicial) * 100;
}

MockHolding getMelhorAtivo() {
  return mockCarteira.reduce(
    (current, next) => next.pnlPercentual > current.pnlPercentual ? next : current,
  );
}

MockHolding getPiorAtivo() {
  return mockCarteira.reduce(
    (current, next) => next.pnlPercentual < current.pnlPercentual ? next : current,
  );
}

/// Histórico de transações (por ticker)
final Map<String, List<MockTransacao>> mockTransacoes = {
  'PETR4': [
    MockTransacao(
      ticker: 'PETR4',
      data: DateTime(2025, 11, 15),
      tipo: 'COMPRA',
      quantidade: 200,
      preco: 26.50,
    ),
    MockTransacao(
      ticker: 'PETR4',
      data: DateTime(2025, 12, 20),
      tipo: 'COMPRA',
      quantidade: 300,
      preco: 29.80,
    ),
  ],
  'VALE3': [
    MockTransacao(
      ticker: 'VALE3',
      data: DateTime(2025, 10, 01),
      tipo: 'COMPRA',
      quantidade: 300,
      preco: 62.00,
    ),
  ],
  'WEGE3': [
    MockTransacao(
      ticker: 'WEGE3',
      data: DateTime(2025, 09, 10),
      tipo: 'COMPRA',
      quantidade: 250,
      preco: 45.30,
    ),
  ],
  'ITUB4': [
    MockTransacao(
      ticker: 'ITUB4',
      data: DateTime(2025, 08, 05),
      tipo: 'COMPRA',
      quantidade: 150,
      preco: 32.80,
    ),
  ],
  'JBSS3': [
    MockTransacao(
      ticker: 'JBSS3',
      data: DateTime(2025, 07, 20),
      tipo: 'COMPRA',
      quantidade: 200,
      preco: 38.40,
    ),
  ],
};

/// Sugestões de compra/venda
final List<MockSugestao> mockSugestoes = [
  MockSugestao(
    ticker: 'PETR4',
    empresa: 'Petrobras',
    descricao: 'Compre PETR4 — Tendência altista',
    precoTarget: 36.50,
    justificativa: 'Produção em alta + demanda global',
    score: 85.0,
  ),
  MockSugestao(
    ticker: 'VALE3',
    empresa: 'Vale',
    descricao: 'Venda VALE3 — Resistência em 60',
    precoTarget: 58.00,
    justificativa: 'Queda de demanda China + tensão cambial',
    score: 62.0,
  ),
  MockSugestao(
    ticker: 'WEGE3',
    empresa: 'WEG Equipamentos',
    descricao: 'Mantenha WEGE3 — Forte fundamentação',
    precoTarget: 55.00,
    justificativa: 'Crescimento de receita + exportações',
    score: 78.0,
  ),
];

/// Gráfico de preço 12 meses (preços simulados)
List<double> getGraficoPrecos12Meses(String ticker) {
  final base = mockCarteira.firstWhere((h) => h.ticker == ticker).precoMedio;
  return [
    base * 0.85,
    base * 0.88,
    base * 0.92,
    base * 0.95,
    base * 1.02,
    base * 1.08,
    base * 1.05,
    base * 1.12,
    base * 1.15,
    base * 1.18,
    base * 1.16,
    mockCarteira.firstWhere((h) => h.ticker == ticker).precoAtual,
  ];
}

/// Gráfico de preço 6 meses (preços simulados)
List<double> getGraficoPrecos6Meses(String ticker) {
  final base = mockCarteira.firstWhere((h) => h.ticker == ticker).precoMedio;
  final atual = mockCarteira.firstWhere((h) => h.ticker == ticker).precoAtual;
  return [
    base * 0.95,
    base * 1.00,
    base * 1.05,
    base * 1.10,
    atual * 0.98,
    atual,
  ];
}

/// Distribuição de corretoras para um ativo
Map<String, int> getDistribuicaoCorretoras(String ticker) {
  final holding = mockCarteira.firstWhere((h) => h.ticker == ticker);
  // Simular distribuição: 60% na corretora principal, resto distribuído
  return {
    holding.corretora: (holding.quantidade * 0.6).toInt(),
    'XP': (holding.quantidade * 0.25).toInt(),
    'Clear': (holding.quantidade * 0.15).toInt(),
  };
}
