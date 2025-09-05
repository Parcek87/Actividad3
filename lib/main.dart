import 'package:flutter/material.dart';
import 'pages/pokemon_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Actividad 3',
      theme: ThemeData(primarySwatch: Colors.red),
      home: const PokemonPage(),
    );
  }
}
