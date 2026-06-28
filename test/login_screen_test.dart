import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/screens/login_screen.dart';

void main() {
  group('LoginScreen - TDD RED→GREEN', () {
    // TESTE 1: Renderiza campos de email e senha
    testWidgets('Deve renderizar campos email e senha', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const LoginScreen(),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Campos não encontrados
      // GREEN: Campos encontrados
      expect(find.byIcon(Icons.email), findsOneWidget);
      expect(find.byIcon(Icons.lock), findsOneWidget);
    });

    // TESTE 2: Renderiza botão "Entrar"
    testWidgets('Deve renderizar botão Entrar', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const LoginScreen(),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Botão não encontrado
      // GREEN: Botão encontrado
      expect(find.text('Entrar'), findsOneWidget);
    });

    // TESTE 3: Título "Bolsa App" visível
    testWidgets('Deve exibir título Bolsa App', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const LoginScreen(),
          theme: GridColors.buildTheme(),
        ),
      );

      // RED: Título não aparece
      // GREEN: Título aparece
      expect(find.text('Bolsa App'), findsOneWidget);
      expect(find.text('Gestão de Carteira de Investimentos'), findsOneWidget);
    });

    // TESTE 4: Clique em "Entrar" navega para /dashboard
    testWidgets('Clique em Entrar deve navegar para /dashboard',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const LoginScreen(),
          theme: GridColors.buildTheme(),
          routes: {
            '/dashboard': (context) => const Placeholder(),
          },
        ),
      );

      // RED: Clique não navega
      // GREEN: Navega
      await tester.enterText(find.byIcon(Icons.email), 'usuario@test.com');
      await tester.enterText(find.byIcon(Icons.lock), 'senha123');

      await tester.tap(find.text('Entrar'));
      await tester.pumpAndSettle();

      // Deve navegar para /dashboard (Placeholder)
      expect(find.byType(Placeholder), findsOneWidget);
    });

    // TESTE 5: Validação — não permite login com email vazio
    testWidgets('Não deve fazer login com email vazio',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const LoginScreen(),
          theme: GridColors.buildTheme(),
          routes: {
            '/dashboard': (context) => const Placeholder(),
          },
        ),
      );

      // RED: Permite login vazio
      // GREEN: Não permite
      await tester.enterText(find.byIcon(Icons.lock), 'senha123');

      await tester.tap(find.text('Entrar'));
      await tester.pumpAndSettle();

      // Não deve navegar (Placeholder não deve aparecer)
      expect(find.byType(Placeholder), findsNothing);
    });
  });
}
