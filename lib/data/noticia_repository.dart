import 'package:news_app_bootcamp/domain/noticia.dart';

class NoticiaRepository {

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