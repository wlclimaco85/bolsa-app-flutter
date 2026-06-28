import 'package:flutter/material.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/services/sugestoes_service.dart';
import 'package:bolsa_app/models/sugestao_compra_model.dart';

class SugestoesScreen extends StatefulWidget {
  const SugestoesScreen({Key? key}) : super(key: key);

  @override
  State<SugestoesScreen> createState() => _SugestoesScreenState();
}

class _SugestoesScreenState extends State<SugestoesScreen> {
  late final SugestoesService _sugestoesService;
  late Future<List<SugestaoCompraModel>> _sugestoesFuture;

  @override
  void initState() {
    super.initState();
    _sugestoesService = SugestoesService();
    _carregarSugestoes();
  }

  void _carregarSugestoes() {
    _sugestoesFuture = _sugestoesService.obterSugestoes();
  }

  Future<void> _refresh() async {
    setState(() {
      _carregarSugestoes();
    });
    await _sugestoesFuture;
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sugestões de Investimento'),
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<List<SugestaoCompraModel>>(
          future: _sugestoesFuture,
          builder: (context, snapshot) {
            // Carregando
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            // Erro
            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: GridColors.decline,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Erro ao carregar sugestões',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      snapshot.error.toString(),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: GridColors.textSecondary,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: _refresh,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Tentar Novamente'),
                    ),
                  ],
                ),
              );
            }

            // Sem dados
            final sugestoes = snapshot.data ?? [];
            if (sugestoes.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.trending_up,
                      size: 64,
                      color: GridColors.textSecondary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Nenhuma sugestão disponível',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: _refresh,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Atualizar'),
                    ),
                  ],
                ),
              );
            }

            // Sucesso — lista de sugestões
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: List.generate(
                  sugestoes.length,
                  (index) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _buildSugestaoCard(
                      sugestoes[index],
                      isMobile,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSugestaoCard(SugestaoCompraModel sugestao, bool isMobile) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Ticker + Nome + Badge de confiança
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sugestao.simbolo,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        sugestao.nome,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: GridColors.textSecondary,
                            ),
                      ),
                      if (sugestao.setor != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          'Setor: ${sugestao.setor}',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: GridColors.textSecondary,
                                fontStyle: FontStyle.italic,
                              ),
                        ),
                      ],
                    ],
                  ),
                ),
                _buildScoreBadge(sugestao.confianca),
              ],
            ),
            const SizedBox(height: 12),

            // Motivo/Justificativa
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: GridColors.lightSand,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                sugestao.motivo,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            const SizedBox(height: 12),

            // Preço
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Preço Atual',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Text(
                  'R\$ ${sugestao.preco.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: GridColors.growth,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // CTA: Comprar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/form-compra',
                    arguments: sugestao.simbolo,
                  );
                },
                icon: const Icon(Icons.shopping_cart),
                label: Text('Comprar ${sugestao.simbolo}'),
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
