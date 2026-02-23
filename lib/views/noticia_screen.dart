import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_app_bootcamp/constants.dart';
import 'package:news_app_bootcamp/data/noticia_repository.dart';
import 'package:news_app_bootcamp/domain/noticia.dart';
import 'package:news_app_bootcamp/services/noticia_service.dart'; 

class NoticiaScreen extends StatefulWidget {
  const NoticiaScreen({Key? key}) : super(key: key);

  @override
  _NoticiaScreenState createState() => _NoticiaScreenState();
}

class _NoticiaScreenState extends State<NoticiaScreen> {
  final ScrollController _scrollController = ScrollController();
  final NoticiaService _noticiaService = NoticiaService(NoticiaRepository());
  
  final List<Noticia> _noticias = [];
  bool _estaCargando = false;
  int _paginaActual = 1;
  String? _errorActual;

  @override
  void initState() {
    super.initState();
    _cargarNoticias();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 100) {
        _cargarNoticias();
      }
    });
  }

  Future<void> _cargarNoticias() async {
    if (_estaCargando) return;

    setState(() {
      _estaCargando = true;
      _errorActual = null;
    });

    try {
      final nuevas = await _noticiaService.obtenerNoticiasPaginadas(
        pageIndex: _paginaActual,
      );

      setState(() {
        _noticias.addAll(nuevas);
        _paginaActual++;
        _estaCargando = false;
      });
    } catch (e) {
      setState(() {
        _estaCargando = false;
        _errorActual = Constants.mensajeError;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Constants.tituloApp),
      ),
      body: _construirCuerpo(),
    );
  }

  Widget _construirCuerpo() {
    
    // 1. Estado de carga inicial (lista vacía y cargando)
    if (_noticias.isEmpty && _estaCargando) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(Constants.mensajeCargando),
          ],
        ),
      );
    }

    // 2. Estado de error (si no hay datos)
    if (_noticias.isEmpty && _errorActual != null) {
      return Center(child: Text(_errorActual!));
    }

    // 3. Estado de lista vacía
    if (_noticias.isEmpty) {
      return Center(child: Text(Constants.listaVacia));
    }

    // 4. Lista con datos
    return ListView.builder(
      controller: _scrollController,
      // Sumamos 1 al conteo para mostrar el spinner al final si está cargando más
      itemCount: _noticias.length + (_estaCargando ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == _noticias.length) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final noticia = _noticias[index];
        
        // Uso de Constants.formatoFecha
        final fechaFormateada = DateFormat(Constants.formatoFecha)
            .format(noticia.publicadaEl);

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: ListTile(
            title: Text(noticia.titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(noticia.descripcion),
                const SizedBox(height: 5),
                Text(fechaFormateada, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            trailing: Chip(
              label: Text(noticia.fuente, style: const TextStyle(fontSize: 10)),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}