import 'package:flutter/material.dart';
import 'package:identificao_de_aves/colors.dart';
import '../routes.dart';
import 'app_controller.dart';

class AppWidget extends StatelessWidget {
  final String title;

  const AppWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppController.instance,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'Identificador de Aves',
          theme: ThemeData(
            primarySwatch: myBlueSwatch,
            brightness: AppController.instance.isDarkTheme
                ? Brightness.dark : Brightness.light,),
          routerConfig: appRouter,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}