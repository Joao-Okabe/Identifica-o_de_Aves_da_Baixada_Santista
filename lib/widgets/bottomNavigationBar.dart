import 'package:flutter/material.dart';

import '../tensorflow.dart';
import '../views/home.dart';
import '../views/profile.dart';

class CustomBottomNavar extends StatefulWidget {
  const CustomBottomNavar({super.key});

  @override
  State<CustomBottomNavar> createState() => _CustomBottomNavarState();
}

class _CustomBottomNavarState extends State<CustomBottomNavar> {
    int myIndex = 0;
    List<Widget> widgetList = [
      const HomePage(title: 'title' ),
      Tensorflow(),
      const Profile(),
    ];

    @override
    Widget build(BuildContext context) {
      return BottomNavigationBar(
        backgroundColor: Colors.green,
        showUnselectedLabels: false,
        onTap: (index){
          setState(() {
            myIndex = index;
          });
          },
        currentIndex: myIndex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Picture'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      );
    }
}
