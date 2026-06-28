import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:bolsa_app/theme/grid_colors.dart';
import 'package:bolsa_app/screens/login_screen.dart';
import 'package:bolsa_app/services/auth_service.dart';

// Mock do AuthService
class MockAuthService extends Mock implements AuthService {}

void main() {
  group('LoginScreen - TDD RED→GREEN', () {
    // TESTE 1: Renderiza campos de email e senha
    testWidgets('Deve renderizar campos email e senha', (WidgetTester tester) async {
      final mockAuthService = MockAuthService();

      await tester.pumpWidget(
        MaterialApp(
          home: LoginScreen(authService: mockAuthService),
          theme: GridColors.buildTheme(),
        ),
      );

      expect(find.byIcon(Icons.email), findsOneWidget);
      expect(find.byIcon(Icons.lock), findsOneWidget);
    });

    // TESTE 2: Renderiza botão "Entrar"
    testWidgets('Deve renderizar botão Entrar', (WidgetTester tester) async {
      final mockAuthService = MockAuthService();

      await tester.pumpWidget(
        MaterialApp(
          home: LoginScreen(authService: mockAuthService),
          theme: GridColors.buildTheme(),
        ),
      );

      expect(find.text('Entrar'), findsOneWidget);
    });

    // TESTE 3: Título "Bolsa App" visível
    testWidgets('Deve exibir título Bolsa App', (WidgetTester tester) async {
      final mockAuthService = MockAuthService();

      await tester.pumpWidget(
        MaterialApp(
          home: LoginScreen(authService: mockAuthService),
          theme: GridColors.buildTheme(),
        ),
      );

      expect(find.text('Bolsa App'), findsOneWidget);
      expect(find.text('Gestão de Carteira de Investimentos'), findsOneWidget);
    });

    // TESTE 4: Validação — não permite login com email vazio
    testWidgets('Não deve fazer login com email vazio', (WidgetTester tester) async {
      final mockAuthService = MockAuthService();

      await tester.pumpWidget(
        MaterialApp(
          home: LoginScreen(authService: mockAuthService),
          theme: GridColors.buildTheme(),
          routes: {
            '/dashboard': (context) => const Placeholder(),
          },
        ),
      );

      // Preenche só senha
      final textFields = find.byType(TextField);
      await tester.enterText(textFields.at(1), 'senha123');

      // Clica entrar
      await tester.tap(find.text('Entrar'));
      await tester.pumpAndSettle();

      // Não deve navegar
      expect(find.byType(Placeholder), findsNothing);
      // Deve mostrar erro
      expect(find.byType(SnackBar), findsOneWidget);
    });

    // TESTE 5: Login com sucesso navega para /dashboard
    testWidgets('Login com sucesso navega para /dashboard', (WidgetTester tester) async {
      final mockAuthService = MockAuthService();

      // Mock: login retorna token
      when(() => mockAuthService.login('test@test.com', 'senha123'))
          .thenAnswer((_) async => 'fake-token-123');

      await tester.pumpWidget(
        MaterialApp(
          home: LoginScreen(authService: mockAuthService),
          theme: GridColors.buildTheme(),
          routes: {
            '/dashboard': (context) => const Placeholder(),
          },
        ),
      );

      // Preenche campos
      final textFields = find.byType(TextField);
      await tester.enterText(textFields.at(0), 'test@test.com');
      await tester.enterText(textFields.at(1), 'senha123');

      // Clica entrar
      await tester.tap(find.text('Entrar'));
      await tester.pumpAndSettle();

      // Deve navegar para dashboard
      expect(find.byType(Placeholder), findsOneWidget);
    });

    // TESTE 6: Erro 401 mostra snackbar
    testWidgets('Erro 401 mostra snackbar com mensagem de erro', (WidgetTester tester) async {
      final mockAuthService = MockAuthService();

      // Mock: login falha com 401
      when(() => mockAuthService.login('test@test.com', 'senhaErrada'))
          .thenThrow(AuthException('Email ou senha inválidos'));

      await tester.pumpWidget(
        MaterialApp(
          home: LoginScreen(authService: mockAuthService),
          theme: GridColors.buildTheme(),
          routes: {
            '/dashboard': (context) => const Placeholder(),
          },
        ),
      );

      // Preenche com credenciais erradas
      final textFields = find.byType(TextField);
      await tester.enterText(textFields.at(0), 'test@test.com');
      await tester.enterText(textFields.at(1), 'senhaErrada');

      // Clica entrar
      await tester.tap(find.text('Entrar'));
      await tester.pumpAndSettle();

      // Deve mostrar snackbar com erro
      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('Email ou senha inválidos'), findsOneWidget);

      // Não deve navegar
      expect(find.byType(Placeholder), findsNothing);
    });

    // TESTE 7: Email inválido mostra erro
    testWidgets('Email inválido mostra erro', (WidgetTester tester) async {
      final mockAuthService = MockAuthService();

      // Mock: login rejeita email inválido
      when(() => mockAuthService.login('emailSemArroba', 'senha123'))
          .thenThrow(AuthException('Email inválido'));

      await tester.pumpWidget(
        MaterialApp(
          home: LoginScreen(authService: mockAuthService),
          theme: GridColors.buildTheme(),
        ),
      );

      // Preenche email inválido
      final textFields = find.byType(TextField);
      await tester.enterText(textFields.at(0), 'emailSemArroba');
      await tester.enterText(textFields.at(1), 'senha123');

      // Clica entrar
      await tester.tap(find.text('Entrar'));
      await tester.pumpAndSettle();

      // Deve mostrar snackbar com erro
      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('Email inválido'), findsOneWidget);
    });
  });
}
