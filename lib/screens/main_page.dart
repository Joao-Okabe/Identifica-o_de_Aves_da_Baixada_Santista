import 'package:flutter/material.dart';
import 'package:identificao_de_aves/screens/home.dart';
import 'package:identificao_de_aves/screens/tensorflow_screen.dart';
import '../widgets/bottom_navigation_bar.dart';
import '../widgets/drawer.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(title: 'Página Inicial',),
    TensorflowScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MenuLateral(),
      appBar: AppBar(
        title: Text(['Início', 'Câmera', 'Perfil'][_currentIndex]),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _pages[_currentIndex],
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
