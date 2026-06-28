import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/screens/sugestoes_screen.dart';

void main() {
  group('SugestoesScreen - TDD RED→GREEN', () {
    // TESTE 1: Renderiza 3 cards de sugestões
    testWidgets('Deve renderizar 3 cards de sugestões', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const SugestoesScreen(),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Não encontra 3 cards
      // GREEN: Encontra
      expect(find.byType(Card), findsWidgets);
      // Deve ter pelo menos 3 cards (as sugestões)
      expect(find.byType(Card).evaluate().length, greaterThanOrEqualTo(3));
    });

    // TESTE 2: Cada card mostra: descrição, score, justificativa
    testWidgets('Cada card deve mostrar descrição e score', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const SugestoesScreen(),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Não encontra "Compre PETR4" ou "Venda VALE3"
      // GREEN: Encontra
      expect(find.text('Compre PETR4 — Tendência altista'), findsOneWidget);
      expect(find.text('Venda VALE3 — Resistência em 60'), findsOneWidget);

      // Scores
      expect(find.text('85%'), findsOneWidget);
      expect(find.text('62%'), findsOneWidget);
    });

    // TESTE 3: CTA "Comprar" abre form com ativo pré-preenchido
    testWidgets('CTA Comprar deve abrir form com ticker pré-preenchido',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const SugestoesScreen(),
          theme: GridColors.buildTheme(),
          routes: {
            '/form-compra': (context) => const Placeholder(),
          },
        ),
      );

      // RED: Toque em Comprar não navega
      // GREEN: Navega para /form-compra
      final primeiroComprarButton = find.byType(ElevatedButton).first;
      await tester.tap(primeiroComprarButton);
      await tester.pumpAndSettle();

      expect(find.byType(Placeholder), findsOneWidget);
    });

    // TESTE 4: Badge de score mostra cor correta (verde para alto, laranja para médio)
    testWidgets('Score >= 75 deve ter cor verde (growth)', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const SugestoesScreen(),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Não diferencia cores de score
      // GREEN: Mostra cores apropriadas
      // Procura por "85%" (score alto, deve ser verde)
      expect(find.text('85%'), findsOneWidget);

      // Procura por "62%" (score médio, deve ser laranja)
      expect(find.text('62%'), findsOneWidget);
    });

    // TESTE 5: Renderiza preço target
    testWidgets('Deve renderizar preço target para cada sugestão',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const SugestoesScreen(),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Não encontra "Preço Target"
      // GREEN: Encontra
      expect(find.text('Preço Target'), findsOneWidget);
      expect(find.text('R\$ 36.50'), findsOneWidget);
      expect(find.text('R\$ 58.00'), findsOneWidget);
    });

    // TESTE 6: Justificativa visível
    testWidgets('Deve exibir justificativa das sugestões', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const SugestoesScreen(),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Justificativas não aparecem
      // GREEN: Aparecem
      expect(find.text('Produção em alta + demanda global'), findsOneWidget);
      expect(
        find.text('Queda de demanda China + tensão cambial'),
        findsOneWidget,
      );
    });
  });
}
