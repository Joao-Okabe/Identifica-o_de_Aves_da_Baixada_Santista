import 'package:flutter/material.dart';
import 'package:identificao_de_aves/widgets/drawer.dart';
import 'package:provider/provider.dart';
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
      appBar: AppBar(
        title: const Text("Página Inicial"),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        padding:
          EdgeInsets.symmetric(horizontal: 16.0),
        children: [
          SizedBox(height: 50,),
          SearchBar(
            leading: const Icon(Icons.search),
            trailing: <Widget>[
              Icon(Icons.close),
            ]
          ),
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