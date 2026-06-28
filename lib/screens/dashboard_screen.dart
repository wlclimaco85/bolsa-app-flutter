import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/models/mock_data.dart';
import 'package:intl/intl.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late final double valorTotal;
  late final double rentabilidade;
  late final MockHolding melhorAtivo;
  late final MockHolding piorAtivo;

  @override
  void initState() {
    super.initState();
    valorTotal = calcularValorTotal();
    rentabilidade = calcularRentabilidade();
    melhorAtivo = getMelhorAtivo();
    piorAtivo = getPiorAtivo();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minha Carteira'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // KPIs
            isMobile ? _buildKpisMobile() : _buildKpisWeb(),
            const SizedBox(height: 24),

            // Gráfico
            Text(
              'Preço dos últimos 12 meses',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildChart(),
            const SizedBox(height: 24),

            // Top 5 Holdings
            Text(
              'Top 5 Ativos',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            _buildTop5Grid(isMobile),
            const SizedBox(height: 24),

            // CTAs
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pushNamed(context, '/form-compra'),
                    icon: const Icon(Icons.add),
                    label: const Text('Comprar'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: GridColors.growth,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.pushNamed(context, '/form-venda'),
                    icon: const Icon(Icons.remove),
                    label: const Text('Vender'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKpisMobile() {
    return Column(
      children: [
        _buildKpiCard(
          titulo: 'Valor Total',
          valor: 'R\$ ${NumberFormat.currency(locale: 'pt_BR', symbol: '').format(valorTotal)}',
          icone: Icons.wallet,
        ),
        const SizedBox(height: 12),
        _buildKpiCard(
          titulo: 'Rentabilidade',
          valor: '${rentabilidade.toStringAsFixed(2)}%',
          icone: Icons.trending_up,
          cor: rentabilidade >= 0 ? GridColors.growth : GridColors.decline,
        ),
        const SizedBox(height: 12),
        _buildKpiCard(
          titulo: 'Melhor: ${melhorAtivo.ticker}',
          valor: '${melhorAtivo.pnlPercentual.toStringAsFixed(2)}%',
          icone: Icons.arrow_upward,
          cor: GridColors.growth,
        ),
        const SizedBox(height: 12),
        _buildKpiCard(
          titulo: 'Pior: ${piorAtivo.ticker}',
          valor: '${piorAtivo.pnlPercentual.toStringAsFixed(2)}%',
          icone: Icons.arrow_downward,
          cor: GridColors.decline,
        ),
      ],
    );
  }

  Widget _buildKpisWeb() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      children: [
        _buildKpiCard(
          titulo: 'Valor Total',
          valor: 'R\$ ${NumberFormat.currency(locale: 'pt_BR', symbol: '').format(valorTotal)}',
          icone: Icons.wallet,
        ),
        _buildKpiCard(
          titulo: 'Rentabilidade',
          valor: '${rentabilidade.toStringAsFixed(2)}%',
          icone: Icons.trending_up,
          cor: rentabilidade >= 0 ? GridColors.growth : GridColors.decline,
        ),
        _buildKpiCard(
          titulo: 'Melhor: ${melhorAtivo.ticker}',
          valor: '${melhorAtivo.pnlPercentual.toStringAsFixed(2)}%',
          icone: Icons.arrow_upward,
          cor: GridColors.growth,
        ),
        _buildKpiCard(
          titulo: 'Pior: ${piorAtivo.ticker}',
          valor: '${piorAtivo.pnlPercentual.toStringAsFixed(2)}%',
          icone: Icons.arrow_downward,
          cor: GridColors.decline,
        ),
      ],
    );
  }

  Widget _buildKpiCard({
    required String titulo,
    required String valor,
    required IconData icone,
    Color cor = GridColors.sage,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  titulo,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Icon(icone, color: cor, size: 24),
              ],
            ),
            Text(
              valor,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: cor,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChart() {
    final precos = getGraficoPrecos12Meses('PETR4');
    final linhas = List<FlSpot>.generate(
      precos.length,
      (i) => FlSpot(i.toDouble(), precos[i]),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          height: 250,
          child: LineChart(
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
          ),
        ),
      ),
    );
  }

  Widget _buildTop5Grid(bool isMobile) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isMobile ? 1 : 2,
        childAspectRatio: isMobile ? 1.2 : 1.5,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemCount: mockCarteira.length,
      itemBuilder: (context, index) {
        final holding = mockCarteira[index];
        return Card(
          child: InkWell(
            onTap: () => Navigator.pushNamed(
              context,
              '/detalhe-ativo',
              arguments: holding.ticker,
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        holding.ticker,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        '${holding.pnlPercentual.toStringAsFixed(2)}%',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: holding.pnlPercentual >= 0
                                  ? GridColors.growth
                                  : GridColors.decline,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                  Text(
                    holding.nome,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    '${holding.quantidade} ações',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Text(
                    'R\$ ${holding.precoAtual.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
