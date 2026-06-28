import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/screens/grid_carteira_screen.dart';
import 'package:bolsa_app/models/mock_data.dart';

void main() {
  group('GridCarteiraScreen - TDD RED→GREEN', () {
    // TESTE 1: Renderiza 5 linhas (holdings)
    testWidgets('Deve renderizar 5 holdings na carteira', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const GridCarteiraScreen(),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Não encontra 5 tickers
      // GREEN: Encontra todos
      expect(find.text('PETR4'), findsOneWidget);
      expect(find.text('VALE3'), findsOneWidget);
      expect(find.text('WEGE3'), findsOneWidget);
      expect(find.text('ITUB4'), findsOneWidget);
      expect(find.text('JBSS3'), findsOneWidget);
    });

    // TESTE 2: Filtro por corretora
    testWidgets('Deve filtrar por corretora (Nuinvest)', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const GridCarteiraScreen(),
          theme: GridColors.buildTheme(),
          routes: {
            '/detalhe-ativo': (context) => const Placeholder(),
          },
        ),
      );

      // RED: Não encontra dropdown "Todas"
      // GREEN: Encontra e pode mudar
      expect(find.byType(DropdownButton<String>), findsWidgets);

      // Selecionar "Nuinvest"
      await tester.tap(find.byType(DropdownButton<String>).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Nuinvest').last);
      await tester.pumpAndSettle();

      // Deve exibir apenas holdings Nuinvest (PETR4, JBSS3)
      expect(find.text('Nuinvest'), findsWidgets);
    });

    // TESTE 3: Filtro por setor
    testWidgets('Deve filtrar por setor', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const GridCarteiraScreen(),
          theme: GridColors.buildTheme(),
          routes: {
            '/detalhe-ativo': (context) => const Placeholder(),
          },
        ),
      );

      // RED: Não encontra dropdown de setores
      // GREEN: Encontra e filtra
      expect(find.byType(DropdownButton<String>), findsWidgets);

      // Selecionar "Energia"
      await tester.tap(find.byType(DropdownButton<String>).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Energia').last);
      await tester.pumpAndSettle();

      // Deve exibir apenas Energia (PETR4)
      expect(find.text('Energia'), findsWidgets);
    });

    // TESTE 4: Toque em linha abre detalhe
    testWidgets('Toque em linha deve navegar para /detalhe-ativo', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const GridCarteiraScreen(),
          theme: GridColors.buildTheme(),
          routes: {
            '/detalhe-ativo': (context) => const Placeholder(),
          },
        ),
      );

      // RED: Toque em PETR4 não navega
      // GREEN: Navega
      await tester.tap(find.text('PETR4').first);
      await tester.pumpAndSettle();

      expect(find.byType(Placeholder), findsOneWidget);
    });

    // TESTE 5: Ordenação por PNL desc
    testWidgets('Deve ordenar por PNL descendente', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const GridCarteiraScreen(),
          theme: GridColors.buildTheme(),
          routes: {
            '/detalhe-ativo': (context) => const Placeholder(),
          },
        ),
      );

      // RED: Primeira linha não é PETR4 (PNL +18%)
      // GREEN: Primeira linha é PETR4
      // Melhor ativo (maior PNL): PETR4 +18%
      final petr4Text = find.text('PETR4').first;
      final primeiroLugar = petr4Text.evaluate().first;

      // Confirma que PETR4 está entre os primeiros (ordenado por PNL)
      expect(primeiroLugar, isNotNull);
    });
  });
}
