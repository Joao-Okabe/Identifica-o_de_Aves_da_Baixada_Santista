import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:identificao_de_aves/widgets/bottom_navigation_bar.dart';
import 'package:identificao_de_aves/widgets/tensorflow.dart';

import 'views/home.dart';
import 'views/profile.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return _IndexedShell(child: child);
      },
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) => const HomePage(title: 'Home'),
        ),
        GoRoute(
          path: '/tensorflow',
          builder: (context, state) => const Tensorflow(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const Profile(),
        ),
      ],
    ),
  ],
);

/// Widget que mantém as abas carregadas e exibe a BottomNavigationBar
class _IndexedShell extends StatefulWidget {
  final Widget child;
  const _IndexedShell({required this.child});

  @override
  State<_IndexedShell> createState() => _IndexedShellState();
}

class _IndexedShellState extends State<_IndexedShell> {
  int _currentIndex = 0;

  // Lista das telas correspondentes às abas
  final _pages = const [
    HomePage(title: 'Home'),
    Tensorflow(),
    Profile(),
  ];

  void _onTap(int index, BuildContext context) {
    setState(() => _currentIndex = index);

    // Navega para a rota correspondente
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/tensorflow');
        break;
      case 2:
        context.go('/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (i) => _onTap(i, context),
      ),
    );
  }
}