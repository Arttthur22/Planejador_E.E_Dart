import 'package:flutter/material.dart';
import 'pages/configuracao_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Planejador de Evento',
      home: const ConfiguracaoPage(),
    );
  }
}