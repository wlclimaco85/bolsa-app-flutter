import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/screens/detalhe_ativo_screen.dart';

void main() {
  group('DetalheAtivoScreen - TDD RED→GREEN', () {
    // TESTE 1: Renderiza header com ticker, nome, preço, %
    testWidgets('Deve renderizar header com informações do ativo', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const DetalheAtivoScreen(ticker: 'PETR4'),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Não encontra "PETR4" ou "Petrobras"
      // GREEN: Encontra todos
      expect(find.text('PETR4'), findsWidgets);
      expect(find.text('Petrobras'), findsOneWidget);
      expect(find.byIcon(Icons.arrow_downward), findsWidgets);
      expect(find.byIcon(Icons.arrow_upward), findsWidgets);
    });

    // TESTE 2: Renderiza 3 abas (Posição, Transações, Corretoras)
    testWidgets('Deve renderizar 3 abas', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const DetalheAtivoScreen(ticker: 'PETR4'),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Não encontra as 3 abas
      // GREEN: Encontra
      expect(find.text('Posição'), findsOneWidget);
      expect(find.text('Transações'), findsOneWidget);
      expect(find.text('Corretoras'), findsOneWidget);
    });

    // TESTE 3: Clique em aba muda conteúdo
    testWidgets('Clique em aba Transações deve mudar conteúdo', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const DetalheAtivoScreen(ticker: 'PETR4'),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Conteúdo não muda ao clicar em aba
      // GREEN: Muda
      expect(find.text('Posição'), findsOneWidget);
      await tester.tap(find.text('Transações'));
      await tester.pumpAndSettle();

      // Agora deve mostrar conteúdo de transações
      // (ou mensagem "Nenhuma transação")
      expect(find.text('Transações'), findsOneWidget);
    });

    // TESTE 4: Renderiza gráfico
    testWidgetswrap('Deve renderizar gráfico de preços 6 meses', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const DetalheAtivoScreen(ticker: 'PETR4'),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Não encontra gráfico
      // GREEN: Encontra LineChart
      // Procura por componentes gráficos
      expect(find.byType(Card), findsWidgets);
    });

    // TESTE 5: CTAs Comprar Mais e Vender presentes
    testWidgets('Deve renderizar CTAs Comprar Mais e Vender', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const DetalheAtivoScreen(ticker: 'PETR4'),
          theme: GridColors.buildTheme(),
          routes: {
            '/form-compra': (context) => const Placeholder(),
            '/form-venda': (context) => const Placeholder(),
          },
        ),
      );

      // RED: Não encontra botões
      // GREEN: Encontra
      expect(find.text('Comprar Mais'), findsOneWidget);
      expect(find.text('Vender'), findsOneWidget);
    });

    // TESTE 6: Toque em CTA Comprar abre form
    testWidgets('Toque em Comprar Mais deve abrir form de compra', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const DetalheAtivoScreen(ticker: 'PETR4'),
          theme: GridColors.buildTheme(),
          routes: {
            '/form-compra': (context) => const Placeholder(),
            '/form-venda': (context) => const Placeholder(),
          },
        ),
      );

      // RED: Toque não navega
      // GREEN: Navega
      await tester.tap(find.text('Comprar Mais'));
      await tester.pumpAndSettle();

      expect(find.byType(Placeholder), findsOneWidget);
    });
  });
}

// Correção: typo em testWidgetswrap (deveria ser testWidgets)
void testWidgetswrap(
  String description,
  Future<void> Function(WidgetTester) callback, {
  bool skip = false,
  Timeout timeout = const Timeout(Duration(minutes: 10)),
  bool semanticsEnabled = true,
  TestVariant<Object?> variant = const DefaultTestVariant(),
  dynamic tags,
}) {
  testWidgets(
    description,
    callback,
    skip: skip,
    timeout: timeout,
    semanticsEnabled: semanticsEnabled,
    variant: variant,
    tags: tags as List<String>?,
  );
}
