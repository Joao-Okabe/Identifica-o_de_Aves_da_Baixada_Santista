import 'package:flutter/material.dart';
import 'package:identificao_de_aves/screens/main_page.dart';
import 'colors.dart';
import 'controllers/app_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppController.instance,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Meu App',
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: AppController.instance.isDarkTheme
              ? ThemeMode.dark
              : ThemeMode.light,
          home: MainPage(),
        );
      },
    );
  }
}
