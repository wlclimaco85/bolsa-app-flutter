import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Serviço de autenticação com POST /api/login do backend AppAcademia
class AuthService {
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'auth_user';

  final String _baseUrl;

  AuthService({String? baseUrl})
      : _baseUrl = baseUrl ?? (dotenv.env['BACKEND_URL'] ?? 'http://localhost:9001');

  /// Realiza login com email e senha
  /// Retorna token em caso de sucesso
  /// Lança AuthException em caso de erro
  Future<String> login(String email, String senha) async {
    if (email.isEmpty) {
      throw AuthException('Email não pode estar vazio');
    }
    if (senha.isEmpty) {
      throw AuthException('Senha não pode estar vazia');
    }

    // Validação básica de formato de email
    if (!_isValidEmail(email)) {
      throw AuthException('Email inválido');
    }

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/api/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'senha': senha}),
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw AuthException('Conexão expirou'),
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final token = body['token'] ?? body['access_token'] ?? '';
        if (token.isEmpty) {
          throw AuthException('Token não retornado pelo servidor');
        }

        // Salva token em SharedPreferences
        await _saveToken(token, email);
        return token;
      } else if (response.statusCode == 401) {
        throw AuthException('Email ou senha inválidos');
      } else {
        final body = jsonDecode(response.body);
        final mensagem = body['mensagem'] ?? body['message'] ?? 'Erro desconhecido';
        throw AuthException(mensagem.toString());
      }
    } catch (e) {
      if (e is AuthException) {
        rethrow;
      }
      throw AuthException('Erro de conexão: ${e.toString()}');
    }
  }

  /// Recupera token salvo em SharedPreferences
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  /// Recupera usuário salvo em SharedPreferences
  Future<String?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userKey);
  }

  /// Realiza logout — remove token e dados do usuário
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_userKey);
  }

  /// Verifica se usuário está autenticado
  Future<bool> isAutenticado() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  /// Valida email com regex básico
  bool _isValidEmail(String email) {
    return RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(email);
  }

  /// Salva token e email em SharedPreferences
  Future<void> _saveToken(String token, String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    await prefs.setString(_userKey, email);
  }
}

/// Exceção customizada para erros de autenticação
class AuthException implements Exception {
  final String mensagem;

  AuthException(this.mensagem);

  @override
  String toString() => mensagem;
}
