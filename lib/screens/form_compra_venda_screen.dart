import 'package:flutter/material.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/models/mock_data.dart';
import 'package:intl/intl.dart';

class FormCompraVendaScreen extends StatefulWidget {
  final bool ehCompra;
  final String? tickerInicial;

  const FormCompraVendaScreen({
    Key? key,
    required this.ehCompra,
    this.tickerInicial,
  }) : super(key: key);

  @override
  State<FormCompraVendaScreen> createState() => _FormCompraVendaScreenState();
}

class _FormCompraVendaScreenState extends State<FormCompraVendaScreen> {
  late final TextEditingController _ativoController;
  late final TextEditingController _qtdController;
  late final TextEditingController _precoController;
  late final TextEditingController _dataController;

  String _corretoraSelecionada = 'Nuinvest';
  String _tipoSelecionado = 'COMPRA';

  @override
  void initState() {
    super.initState();
    _ativoController = TextEditingController(text: widget.tickerInicial ?? '');
    _qtdController = TextEditingController();
    _precoController = TextEditingController();
    _dataController = TextEditingController(
      text: DateFormat('dd/MM/yyyy').format(DateTime.now()),
    );
    _tipoSelecionado = widget.ehCompra ? 'COMPRA' : 'VENDA';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.ehCompra ? 'Comprar Ativo' : 'Vender Ativo'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tipo (se aberto sem pré-seleção)
            if (widget.tickerInicial == null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tipo de Operação',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          title: const Text('Compra'),
                          value: 'COMPRA',
                          groupValue: _tipoSelecionado,
                          onChanged: (value) {
                            setState(() => _tipoSelecionado = value ?? 'COMPRA');
                          },
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          title: const Text('Venda'),
                          value: 'VENDA',
                          groupValue: _tipoSelecionado,
                          onChanged: (value) {
                            setState(() => _tipoSelecionado = value ?? 'VENDA');
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),

            // Ativo
            Text(
              'Ativo (Ticker)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Autocomplete<String>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return mockCarteira.map((h) => h.ticker).toList();
                }
                return mockCarteira
                    .map((h) => h.ticker)
                    .where(
                      (ticker) => ticker.toUpperCase().contains(
                            textEditingValue.text.toUpperCase(),
                          ),
                    )
                    .toList();
              },
              onSelected: (String selection) {
                _ativoController.text = selection;
              },
              fieldViewBuilder: (context, textEditingController, focusNode, onFieldSubmitted) {
                _ativoController.text = widget.tickerInicial ?? '';
                return TextField(
                  controller: _ativoController,
                  focusNode: focusNode,
                  decoration: const InputDecoration(
                    hintText: 'Digite ou selecione o ticker',
                    prefixIcon: Icon(Icons.trending_up),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),

            // Quantidade
            Text(
              'Quantidade de Ações',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _qtdController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: '0',
                prefixIcon: Icon(Icons.list_alt),
              ),
            ),
            const SizedBox(height: 24),

            // Preço
            Text(
              'Preço Unitário (R\$)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _precoController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                hintText: '0,00',
                prefixIcon: Icon(Icons.money),
              ),
            ),
            const SizedBox(height: 24),

            // Corretora
            Text(
              'Corretora',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            DropdownButton<String>(
              value: _corretoraSelecionada,
              isExpanded: true,
              items: ['Nuinvest', 'Clear', 'XP']
                  .map(
                    (e) => DropdownMenuItem(value: e, child: Text(e)),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() => _corretoraSelecionada = value ?? 'Nuinvest');
              },
            ),
            const SizedBox(height: 24),

            // Data
            Text(
              'Data da Operação',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _dataController,
              readOnly: true,
              onTap: () async {
                final data = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now(),
                );
                if (data != null) {
                  _dataController.text = DateFormat('dd/MM/yyyy').format(data);
                }
              },
              decoration: const InputDecoration(
                hintText: 'Selecione a data',
                prefixIcon: Icon(Icons.calendar_today),
              ),
            ),
            const SizedBox(height: 32),

            // Resumo
            Card(
              color: GridColors.lightSand,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Resumo da Operação',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    _buildResumoLinha('Ativo', _ativoController.text.isEmpty ? '—' : _ativoController.text),
                    _buildResumoLinha('Quantidade', _qtdController.text.isEmpty ? '—' : '${_qtdController.text} ações'),
                    _buildResumoLinha('Preço', _precoController.text.isEmpty ? '—' : 'R\$ ${_precoController.text}'),
                    _buildResumoLinha('Total', _calcularTotal()),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Botão Submit
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _validarESubmeter,
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.ehCompra ? GridColors.growth : GridColors.decline,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  'Confirmar ${widget.ehCompra ? 'Compra' : 'Venda'}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResumoLinha(String label, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
          Text(
            valor,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }

  String _calcularTotal() {
    if (_qtdController.text.isEmpty || _precoController.text.isEmpty) {
      return '—';
    }
    try {
      final qtd = int.parse(_qtdController.text);
      final preco = double.parse(_precoController.text);
      final total = qtd * preco;
      return 'R\$ ${total.toStringAsFixed(2)}';
    } catch (e) {
      return '—';
    }
  }

  void _validarESubmeter() {
    if (_ativoController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecione um ativo')),
      );
      return;
    }
    if (_qtdController.text.isEmpty || int.parse(_qtdController.text) <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Quantidade deve ser maior que zero')),
      );
      return;
    }
    if (_precoController.text.isEmpty || double.parse(_precoController.text) <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Preço deve ser maior que zero')),
      );
      return;
    }

    // Mock: chamar API ou local DB
    _exibirConfirmacao();
  }

  void _exibirConfirmacao() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Confirmar ${widget.ehCompra ? 'Compra' : 'Venda'}'),
        content: Text(
          '${_qtdController.text} ações de ${_ativoController.text} '
          'por R\$ ${_precoController.text}?\n\n'
          'Total: ${_calcularTotal()}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _submitForm();
            },
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  void _submitForm() {
    // Mock: POST /api/bolsa/transacao
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${widget.ehCompra ? 'Compra' : 'Venda'} registrada com sucesso!',
        ),
        backgroundColor: GridColors.growth,
      ),
    );
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _ativoController.dispose();
    _qtdController.dispose();
    _precoController.dispose();
    _dataController.dispose();
    super.dispose();
  }
}
