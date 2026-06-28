import 'package:flutter/material.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/models/mock_data.dart';
import 'package:intl/intl.dart';

class GridCarteiraScreen extends StatefulWidget {
  const GridCarteiraScreen({Key? key}) : super(key: key);

  @override
  State<GridCarteiraScreen> createState() => _GridCarteiraScreenState();
}

class _GridCarteiraScreenState extends State<GridCarteiraScreen> {
  late List<MockHolding> _holdings;
  String _filtroCorretora = 'Todas';
  String _filtroSetor = 'Todos';

  @override
  void initState() {
    super.initState();
    _holdings = List.from(mockCarteira);
    _aplicarFiltros();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minha Carteira'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Filtros
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    value: _filtroCorretora,
                    isExpanded: true,
                    items: ['Todas', 'Nuinvest', 'Clear', 'XP']
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _filtroCorretora = value ?? 'Todas';
                        _aplicarFiltros();
                      });
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButton<String>(
                    value: _filtroSetor,
                    isExpanded: true,
                    items: [
                      'Todos',
                      'Energia',
                      'Mineração',
                      'Indústria',
                      'Financeiro',
                      'Alimentos'
                    ]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _filtroSetor = value ?? 'Todos';
                        _aplicarFiltros();
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          // Grid
          Expanded(
            child: isMobile ? _buildGridMobile() : _buildGridWeb(),
          ),
        ],
      ),
    );
  }

  void _aplicarFiltros() {
    _holdings = mockCarteira.where((h) {
      final passaCorretora = _filtroCorretora == 'Todas' || h.corretora == _filtroCorretora;
      final passaSetor = _filtroSetor == 'Todos' || h.setor == _filtroSetor;
      return passaCorretora && passaSetor;
    }).toList();

    // Ordenar por PNL desc
    _holdings.sort((a, b) => b.pnlPercentual.compareTo(a.pnlPercentual));
  }

  Widget _buildGridMobile() {
    return ListView.builder(
      itemCount: _holdings.length,
      itemBuilder: (context, index) {
        final holding = _holdings[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${holding.quantidade} ações',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Text(
                        'R\$ ${holding.precoAtual.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        holding.corretora,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: GridColors.textHint,
                            ),
                      ),
                      Text(
                        holding.setor,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: GridColors.textHint,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGridWeb() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('Ticker')),
          DataColumn(label: Text('Nome')),
          DataColumn(label: Text('Qtd')),
          DataColumn(label: Text('Preço Médio')),
          DataColumn(label: Text('Preço Atual')),
          DataColumn(label: Text('PNL %')),
          DataColumn(label: Text('Corretora')),
        ],
        rows: _holdings.map((holding) {
          return DataRow(
            onSelectChanged: (_) => Navigator.pushNamed(
              context,
              '/detalhe-ativo',
              arguments: holding.ticker,
            ),
            cells: [
              DataCell(Text(holding.ticker)),
              DataCell(Text(holding.nome)),
              DataCell(Text('${holding.quantidade}')),
              DataCell(Text('R\$ ${holding.precoMedio.toStringAsFixed(2)}')),
              DataCell(Text('R\$ ${holding.precoAtual.toStringAsFixed(2)}')),
              DataCell(
                Text(
                  '${holding.pnlPercentual.toStringAsFixed(2)}%',
                  style: TextStyle(
                    color: holding.pnlPercentual >= 0
                        ? GridColors.growth
                        : GridColors.decline,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              DataCell(Text(holding.corretora)),
            ],
          );
        }).toList(),
      ),
    );
  }
}
