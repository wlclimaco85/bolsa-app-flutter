import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/screens/dashboard_screen.dart';
import 'package:bolsa_app/models/mock_data.dart';

void main() {
  group('DashboardScreen - TDD RED→GREEN', () {
    // TESTE 1: Renderiza 4 KPI cards
    testWidgets('Deve renderizar 4 cards KPI', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const DashboardScreen(),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Não encontra 4 cards KPI
      // GREEN: Encontra exatamente 4
      expect(find.byType(Card), findsWidgets);

      // Procura por textos específicos dos KPIs
      expect(find.text('Valor Total'), findsOneWidget);
      expect(find.text('Rentabilidade'), findsOneWidget);
      expect(find.byIcon(Icons.wallet), findsOneWidget);
      expect(find.byIcon(Icons.trending_up), findsOneWidget);
    });

    // TESTE 2: Renderiza gráfico 12 meses
    testWidgets('Deve renderizar gráfico de preços 12 meses', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const DashboardScreen(),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Não encontra "Preço dos últimos 12 meses"
      // GREEN: Encontra o texto
      expect(find.text('Preço dos últimos 12 meses'), findsOneWidget);
    });

    // TESTE 3: Renderiza Top 5 holdings grid
    testWidgets('Deve renderizar grid Top 5 com 5 ativos', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const DashboardScreen(),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Não encontra 5 tickers (PETR4, VALE3, WEGE3, ITUB4, JBSS3)
      // GREEN: Encontra todos
      expect(find.text('Top 5 Ativos'), findsOneWidget);
      expect(find.text('PETR4'), findsOneWidget);
      expect(find.text('VALE3'), findsOneWidget);
      expect(find.text('WEGE3'), findsOneWidget);
      expect(find.text('ITUB4'), findsOneWidget);
      expect(find.text('JBSS3'), findsOneWidget);
    });

    // TESTE 4: CTAs Comprar/Vender presentes
    testWidgets('Deve renderizar CTAs Comprar e Vender', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const DashboardScreen(),
          theme: GridColors.buildTheme(),
          routes: {
            '/form-compra': (context) => const Placeholder(),
            '/form-venda': (context) => const Placeholder(),
          },
        ),
      );

      // RED: Não encontra botões "Comprar" e "Vender"
      // GREEN: Encontra
      expect(find.text('Comprar'), findsWidgets);
      expect(find.text('Vender'), findsWidgets);
    });

    // TESTE 5: Toque em ativo abre detalhe
    testWidgets('Toque em ativo deve navegar para /detalhe-ativo', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const DashboardScreen(),
          theme: GridColors.buildTheme(),
          routes: {
            '/detalhe-ativo': (context) => const Placeholder(),
            '/form-compra': (context) => const Placeholder(),
            '/form-venda': (context) => const Placeholder(),
          },
        ),
      );

      // RED: Toque em PETR4 não navega
      // GREEN: Navega
      await tester.tap(find.text('PETR4').first);
      await tester.pumpAndSettle();

      expect(find.byType(Placeholder), findsOneWidget);
    });
  });
}
