import 'package:flutter/material.dart';
import 'package:identificao_de_aves/tensorflow.dart';
import 'package:identificao_de_aves/views/profile.dart';

import '../widgets/bottom_navigation_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});
  final String title;

  @override
  State<HomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<HomePage> {
  int myIndex = 0;
  List<Widget> widgetList = [
    HomePage(title: 'title' ),
    Tensorflow(),
    Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
        backgroundColor: Colors.green,
      ),
      body: const Center(
        child: Text('Teste'),
      ),
    );
  }
}