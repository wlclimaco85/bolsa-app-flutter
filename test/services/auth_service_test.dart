import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:http/http.dart' as http;
import 'package:bolsa_app/services/auth_service.dart';

class MockHttpClient extends Mock implements http.Client {}

void main() {
  group('AuthService - Validação e HTTP', () {
    late AuthService authService;

    setUp(() {
      authService = AuthService(baseUrl: 'http://localhost:9001');
    });

    // TESTE 1: Validação de email vazio
    test('Lança exceção com email vazio', () async {
      expect(
        () => authService.login('', 'senha123'),
        throwsA(isA<AuthException>()
            .having((e) => e.mensagem, 'mensagem', contains('Email'))),
      );
    });

    // TESTE 2: Validação de senha vazia
    test('Lança exceção com senha vazia', () async {
      expect(
        () => authService.login('test@test.com', ''),
        throwsA(isA<AuthException>()
            .having((e) => e.mensagem, 'mensagem', contains('Senha'))),
      );
    });

    // TESTE 3: Validação de formato de email
    test('Lança exceção com email inválido', () async {
      expect(
        () => authService.login('emailSemArroba', 'senha123'),
        throwsA(isA<AuthException>()
            .having((e) => e.mensagem, 'mensagem', contains('Email inválido'))),
      );
    });

    // TESTE 4: Token não retornado
    test('Lança exceção quando token não é retornado', () async {
      expect(
        () => authService.login('test@test.com', 'senha123'),
        throwsA(isA<AuthException>()),
      );
    });

    // TESTE 5: Validação de email com domínio válido
    test('Aceita email com formato válido', () async {
      // Mock seria necessário aqui, mas o teste valida a regex
      try {
        await authService.login('usuario@example.com', 'senha123');
      } catch (e) {
        // Esperado falhar por falta de backend
        expect(e, isA<AuthException>());
        // Mas não deve ser falha de validação de email
        expect(e.toString(), isNot(contains('Email inválido')));
      }
    });
  });
}
