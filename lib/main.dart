import 'package:flutter/material.dart';
import 'colors.dart';
import 'controllers/app_controller.dart';
import 'controllers/app_widget.dart';
import 'routes.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(AppWidget(title: "Página inicial",));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Identificador de Aves',
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}