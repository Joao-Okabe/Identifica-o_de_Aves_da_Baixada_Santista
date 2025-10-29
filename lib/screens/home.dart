import 'package:flutter/material.dart';
import 'package:identificao_de_aves/widgets/drawer.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});
  final String title;

  @override
  State<HomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MenuLateral(),
      body: ListView(
        padding:
          EdgeInsets.symmetric(horizontal: 16.0),
        children: [
          SizedBox(
            height: 100,
            child: Card(
                clipBehavior: Clip.hardEdge,
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                child: InkWell(
                  splashColor: Colors.blue.withAlpha(30),
                  onTap: () {
                    debugPrint('Card tapped.');
                  },
                  child: Center(child: const Text('Aqui tem uma foto')),
                )
            ),
          ),
        ],
      ),
    );
  }
}