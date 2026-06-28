import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bolsa_app/screens/sugestoes_screen.dart';
import 'package:bolsa_app/models/sugestao_compra_model.dart';

void main() {
  group('SugestoesScreen', () {
    Widget createWidgetUnderTest() {
      return MaterialApp(
        home: const SugestoesScreen(),
        routes: {
          '/form-compra': (_) => const Scaffold(
                body: Center(child: Text('Form Compra')),
              ),
        },
      );
    }

    test('SugestaoCompraModel deserializa JSON corretamente', () {
      final json = {
        'simbolo': 'PETR4',
        'nome': 'Petrobras',
        'preco': 33.70,
        'motivo': 'Tendência altista',
        'confianca': 85.0,
        'setor': 'Energia',
      };

      final sugestao = SugestaoCompraModel.fromJson(json);

      expect(sugestao.simbolo, 'PETR4');
      expect(sugestao.nome, 'Petrobras');
      expect(sugestao.preco, 33.70);
      expect(sugestao.motivo, 'Tendência altista');
      expect(sugestao.confianca, 85.0);
      expect(sugestao.setor, 'Energia');
    });

    test('SugestaoCompraModel trata setor nulo', () {
      final json = {
        'simbolo': 'VALE3',
        'nome': 'Vale',
        'preco': 59.20,
        'motivo': 'Commodities',
        'confianca': 75.0,
      };

      final sugestao = SugestaoCompraModel.fromJson(json);

      expect(sugestao.simbolo, 'VALE3');
      expect(sugestao.setor, isNull);
    });

    test('SugestaoCompraModel converte para JSON', () {
      final sugestao = SugestaoCompraModel(
        simbolo: 'MGLU3',
        nome: 'Magazine Luiza',
        preco: 4.25,
        motivo: 'Recuperação',
        confianca: 78.50,
        setor: 'Varejo',
      );

      final json = sugestao.toJson();

      expect(json['simbolo'], 'MGLU3');
      expect(json['nome'], 'Magazine Luiza');
      expect(json['preco'], 4.25);
      expect(json['motivo'], 'Recuperação');
      expect(json['confianca'], 78.50);
      expect(json['setor'], 'Varejo');
    });

  });
}
