import 'package:news_app_bootcamp/domain/noticia.dart';

class NoticiaModel implements Noticia {
  @override
  final String descripcion;

  @override
  final String fuente;

  @override
  final String titulo;

  @override
  final DateTime publicadaEl;

  NoticiaModel({
    required this.descripcion,
    required this.fuente,
    required this.titulo,
    required this.publicadaEl,
  });

  factory NoticiaModel.fromJson(Map<String, dynamic> json) {
    return NoticiaModel(
      descripcion: json['description'] ?? '',
      fuente: json['source']['name'] ?? '',
      titulo: json['title'] ?? '',
      publicadaEl: DateTime.parse(json['publishedAt'] ?? DateTime.now().toIso8601String()),
    );
  }
}