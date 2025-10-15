import 'package:flutter/material.dart';
import 'routes.dart'; // Importa o GoRouter configurado

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Identificador de Aves',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      routerConfig: appRouter, // Usa o GoRouter do routes.dart
      debugShowCheckedModeBanner: false,
    );
  }
}
