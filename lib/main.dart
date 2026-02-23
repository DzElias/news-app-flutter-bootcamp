import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:news_app_bootcamp/data/noticia_repository.dart';
import 'package:news_app_bootcamp/services/noticia_service.dart';
import 'package:news_app_bootcamp/views/noticia_screen.dart';

void main() async {
  await dotenv.load(fileName: ".env");
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  final NoticiaService noticiaService;
  MainApp({super.key}) : noticiaService = NoticiaService(NoticiaRepositoryFake());
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: NoticiaScreen(noticiaService: noticiaService),
    );
  }
}
