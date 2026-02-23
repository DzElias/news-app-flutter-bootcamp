import 'package:news_app_bootcamp/domain/noticia.dart';

class NoticiaModel {
  final String title;
  final String description;
  final String sourceName;
  final String date;

  NoticiaModel({ required this.title, required this.description, required this.sourceName, required this.date});

  factory NoticiaModel.fromJson(Map<String, dynamic> json) {
    return NoticiaModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      sourceName: json['source']['name'] ?? '',
      date: json['publishedAt'] ?? '',
    );
  }

  // MÉTODO CLAVE: Transforma el modelo sucio de la API en la entidad limpia
  Noticia toEntity() {
    return Noticia(
      titulo: title,
      descripcion: description,
      fuente: sourceName,
      publicadaEl: DateTime.tryParse(date) ?? DateTime.now(),
    );
  }
}