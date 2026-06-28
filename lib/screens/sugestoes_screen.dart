import 'package:flutter/material.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/models/mock_data.dart';

class SugestoesScreen extends StatefulWidget {
  const SugestoesScreen({Key? key}) : super(key: key);

  @override
  State<SugestoesScreen> createState() => _SugestoesScreenState();
}

class _SugestoesScreenState extends State<SugestoesScreen> {
  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sugestões de Investimento'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: List.generate(
            mockSugestoes.length,
            (index) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: _buildSugestaoCard(
                mockSugestoes[index],
                isMobile,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSugestaoCard(MockSugestao sugestao, bool isMobile) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sugestao.descricao,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        sugestao.empresa,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: GridColors.textSecondary,
                            ),
                      ),
                    ],
                  ),
                ),
                _buildScoreBadge(sugestao.score),
              ],
            ),
            const SizedBox(height: 12),

            // Justificativa
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: GridColors.lightSand,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                sugestao.justificativa,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            const SizedBox(height: 12),

            // Preço Target
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Preço Target',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  'R\$ ${sugestao.precoTarget.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: GridColors.growth,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // CTA
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/form-compra',
                    arguments: sugestao.ticker,
                  );
                },
                icon: const Icon(Icons.shopping_cart),
                label: Text('Comprar ${sugestao.ticker}'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: GridColors.growth,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreBadge(double score) {
    final color = score >= 75
        ? GridColors.growth
        : score >= 60
            ? GridColors.warningOrange
            : GridColors.decline;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color),
      ),
      child: Text(
        '${score.toStringAsFixed(0)}%',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}
