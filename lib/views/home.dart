import 'package:flutter/material.dart';
import 'package:identificao_de_aves/tensorflow.dart';
import 'package:identificao_de_aves/views/picture.dart';
import 'package:identificao_de_aves/views/profile.dart';

import '../widgets/bottomNavigationBar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});
  final String title;

  @override
  State<HomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<HomePage> {
  int myIndex = 0;
  List<Widget> widgetList = [
    const HomePage(title: 'title' ),
    Tensorflow(),
    const Profile(),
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
      bottomNavigationBar: CustomBottomNavar()
    );
  }
}