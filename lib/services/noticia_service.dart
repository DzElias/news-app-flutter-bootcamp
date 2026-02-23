import 'package:news_app_bootcamp/constants.dart';
import 'package:news_app_bootcamp/data/noticia_repository.dart';
import 'package:news_app_bootcamp/domain/noticia.dart';

class NoticiaService {

  final NoticiaRepository _noticiaRepository;
  

  NoticiaService(this._noticiaRepository);
  
  Future<List<Noticia>> obtenerNoticiasPaginadas({
    required int pageIndex,
    int pageSize = Constants.pageSizeConst,
  }) async {
    if (pageIndex < 1) {
      throw ArgumentError('El índice de página no puede ser negativo');
    }

    if (pageSize < 1) {
      throw ArgumentError('El tamaño de página debe ser al menos 1');
    }

    List<Noticia> noticias = [];

    try {
      noticias = await _noticiaRepository.obtenerNoticias(pageIndex: pageIndex, pageSize: pageSize);

      for ( var noticia in noticias) {
      
      if (noticia.titulo.isEmpty || noticia.descripcion.isEmpty || noticia.fuente.isEmpty) {
        throw Exception('Datos de noticia incompletos');
      }

      if (noticia.publicadaEl.isAfter(DateTime.now())) {
        throw Exception('La fecha de publicación no puede ser futura');
      }
    }
    } catch (e) {
      throw Exception('Error al obtener noticias: $e');
    }

    return noticias;
  }

}