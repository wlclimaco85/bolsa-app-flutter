import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:bolsa_app/models/sugestao_compra_model.dart';

/// Serviço para obter sugestões de compra do backend
class SugestoesService {
  final String _baseUrl;

  SugestoesService({String? baseUrl})
      : _baseUrl = baseUrl ?? (dotenv.env['BACKEND_URL'] ?? 'http://localhost:9001');

  /// Obtém lista de sugestões de compra
  /// GET /api/bolsa/sugestoes
  /// Retorna lista de SugestaoCompraModel
  /// Lança SugestoesException em caso de erro
  Future<List<SugestaoCompraModel>> obterSugestoes() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/api/bolsa/sugestoes'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw SugestoesException('Conexão expirou'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> body = jsonDecode(response.body);
        return body
            .map((json) => SugestaoCompraModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else if (response.statusCode == 401) {
        throw SugestoesException('Não autorizado');
      } else {
        throw SugestoesException('Erro ao obter sugestões: ${response.statusCode}');
      }
    } catch (e) {
      if (e is SugestoesException) {
        rethrow;
      }
      throw SugestoesException('Erro de conexão: ${e.toString()}');
    }
  }
}

/// Exceção customizada para erros de sugestões
class SugestoesException implements Exception {
  final String mensagem;

  SugestoesException(this.mensagem);

  @override
  String toString() => mensagem;
}
