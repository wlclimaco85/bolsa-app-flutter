import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/models/mock_data.dart';
import 'package:intl/intl.dart';

class DetalheAtivoScreen extends StatefulWidget {
  final String ticker;

  const DetalheAtivoScreen({
    Key? key,
    required this.ticker,
  }) : super(key: key);

  @override
  State<DetalheAtivoScreen> createState() => _DetalheAtivoScreenState();
}

class _DetalheAtivoScreenState extends State<DetalheAtivoScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late MockHolding _holding;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _holding = mockCarteira.firstWhere((h) => h.ticker == widget.ticker);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_holding.ticker),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Header
          _buildHeader(),

          // Gráfico
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SizedBox(
              height: 200,
              child: _buildChart(),
            ),
          ),

          // Tabs
          TabBar(
            controller: _tabController,
            labelColor: GridColors.sage,
            unselectedLabelColor: GridColors.textSecondary,
            indicatorColor: GridColors.sage,
            tabs: const [
              Tab(text: 'Posição'),
              Tab(text: 'Transações'),
              Tab(text: 'Corretoras'),
            ],
          ),

          // Conteúdo das abas
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAbaPosicao(),
                _buildAbaTransacoes(),
                _buildAbaCorretoras(),
              ],
            ),
          ),

          // CTAs
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      '/form-compra',
                      arguments: widget.ticker,
                    ),
                    icon: const Icon(Icons.add),
                    label: const Text('Comprar Mais'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: GridColors.growth,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      '/form-venda',
                      arguments: widget.ticker,
                    ),
                    icon: const Icon(Icons.remove),
                    label: const Text('Vender'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _holding.ticker,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      _holding.nome,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'R\$ ${_holding.precoAtual.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      '${_holding.pnlPercentual.toStringAsFixed(2)}% hoje',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: _holding.pnlPercentual >= 0
                                ? GridColors.growth
                                : GridColors.decline,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _holding.setor,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: GridColors.textHint,
                      ),
                ),
                Text(
                  _holding.corretora,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: GridColors.textHint,
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChart() {
    final precos = getGraficoPrecos6Meses(widget.ticker);
    final linhas = List<FlSpot>.generate(
      precos.length,
      (i) => FlSpot(i.toDouble(), precos[i]),
    );

    return LineChart(
      LineChartData(
        lineBarsData: [
          LineChartBarData(
            spots: linhas,
            isCurved: true,
            color: GridColors.sage,
            barWidth: 3,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: GridColors.sage.withValues(alpha: 0.2),
            ),
          ),
        ],
        borderData: FlBorderData(show: false),
        gridData: const FlGridData(show: true),
      ),
    );
  }

  Widget _buildAbaPosicao() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildInfoTile('Quantidade', '${_holding.quantidade} ações'),
          _buildInfoTile('Preço Médio', 'R\$ ${_holding.precoMedio.toStringAsFixed(2)}'),
          _buildInfoTile('Preço Atual', 'R\$ ${_holding.precoAtual.toStringAsFixed(2)}'),
          _buildInfoTile(
            'Valor Investido',
            'R\$ ${(_holding.precoMedio * _holding.quantidade).toStringAsFixed(2)}',
          ),
          _buildInfoTile(
            'Valor Atual',
            'R\$ ${(_holding.precoAtual * _holding.quantidade).toStringAsFixed(2)}',
            destaque: true,
          ),
          _buildInfoTile(
            'Lucro/Perda',
            'R\$ ${_holding.pnlAbsoluto.toStringAsFixed(2)}',
            cor: _holding.pnlAbsoluto >= 0 ? GridColors.growth : GridColors.decline,
            destaque: true,
          ),
        ],
      ),
    );
  }

  Widget _buildAbaTransacoes() {
    final transacoes = mockTransacoes[widget.ticker] ?? [];
    if (transacoes.isEmpty) {
      return Center(
        child: Text(
          'Nenhuma transação',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: transacoes.length,
      itemBuilder: (context, index) {
        final transacao = transacoes[index];
        return Card(
          child: ListTile(
            leading: Icon(
              transacao.tipo == 'COMPRA'
                  ? Icons.arrow_downward
                  : Icons.arrow_upward,
              color: transacao.tipo == 'COMPRA'
                  ? GridColors.growth
                  : GridColors.decline,
            ),
            title: Text(
              '${transacao.tipo} - ${transacao.quantidade} ações',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            subtitle: Text(
              DateFormat('dd/MM/yyyy').format(transacao.data),
            ),
            trailing: Text(
              'R\$ ${transacao.preco.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAbaCorretoras() {
    final distribuicao = getDistribuicaoCorretoras(widget.ticker);
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: distribuicao.length,
      itemBuilder: (context, index) {
        final corretora = distribuicao.keys.toList()[index];
        final qtd = distribuicao[corretora]!;
        final percentual = (qtd / _holding.quantidade * 100).toStringAsFixed(1);

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      corretora,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      '$percentual%',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: qtd / _holding.quantidade,
                    minHeight: 6,
                    backgroundColor: GridColors.grey200,
                    valueColor: AlwaysStoppedAnimation(GridColors.sage),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$qtd ações',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoTile(
    String label,
    String valor, {
    bool destaque = false,
    Color cor = GridColors.textPrimary,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: destaque ? GridColors.lightSand : null,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text(
              valor,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: cor,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
