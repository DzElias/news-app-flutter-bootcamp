import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:news_app_bootcamp/data/noticia_model.dart';
import 'package:news_app_bootcamp/domain/noticia.dart';

abstract class NoticiaRepository {
  Future<List<Noticia>> obtenerNoticias({required int pageIndex, required int pageSize});
}


class NoticiaRepositoryFake implements NoticiaRepository {

  

  @override
  Future<List<Noticia>> obtenerNoticias({required int pageIndex, required int pageSize}) async {
    await Future.delayed(const Duration(seconds: 2)); 

    List<Noticia> noticias = [];

    for (int i = (pageIndex - 1) * pageSize + 1; i <= pageIndex * pageSize; i++) {
      noticias.add(Noticia(
        titulo: 'Noticia $i',
        descripcion: 'Descripción de la noticia $i',
        fuente: 'Fuente $i',
        publicadaEl: DateTime.now().subtract(Duration(days: i)),
      ));
    }
    return noticias;
  }


}

class NoticiaRepositoryDio implements NoticiaRepository {
  final Dio _dio;

  NoticiaRepositoryDio(this._dio);

  @override
  Future<List<Noticia>> obtenerNoticias({required int pageIndex, required int pageSize}) async {
    try {
      final response = await _dio.get(
        dotenv.env['CRUDCRUD_API_URL']!,
        queryParameters: {
          'page': pageIndex,
          'limit': pageSize,
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => NoticiaModel.fromJson(json).toEntity()).toList();
      } else {
        throw Exception('Error al obtener noticias: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error al obtener noticias: $e');
    }
  }
}