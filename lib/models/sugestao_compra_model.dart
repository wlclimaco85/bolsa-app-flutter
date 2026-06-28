/// Modelo de dados para Sugestão de Compra
/// Espelha SugestaoAtivoBolsaDto do backend
class SugestaoCompraModel {
  final String simbolo; // ticker
  final String nome; // nome da empresa
  final double preco;
  final String motivo; // justificativa/motivo da sugestão
  final double confianca; // 0-100, score de confiabilidade
  final String? setor; // campo opcional para setor

  SugestaoCompraModel({
    required this.simbolo,
    required this.nome,
    required this.preco,
    required this.motivo,
    required this.confianca,
    this.setor,
  });

  /// Factory constructor para desserializar JSON do backend
  factory SugestaoCompraModel.fromJson(Map<String, dynamic> json) {
    return SugestaoCompraModel(
      simbolo: json['simbolo'] as String? ?? '',
      nome: json['nome'] as String? ?? '',
      preco: (json['preco'] is num) ? (json['preco'] as num).toDouble() : 0.0,
      motivo: json['motivo'] as String? ?? '',
      confianca: (json['confianca'] is num) ? (json['confianca'] as num).toDouble() : 0.0,
      setor: json['setor'] as String?,
    );
  }

  /// Converte para JSON
  Map<String, dynamic> toJson() => {
        'simbolo': simbolo,
        'nome': nome,
        'preco': preco,
        'motivo': motivo,
        'confianca': confianca,
        'setor': setor,
      };
}
