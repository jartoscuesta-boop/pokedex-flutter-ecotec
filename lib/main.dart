import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const PokedexEcotecApp());
}

class PokedexEcotecApp extends StatelessWidget {
  const PokedexEcotecApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokédex Ecotec',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}