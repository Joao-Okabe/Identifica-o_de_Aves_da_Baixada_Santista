import 'package:flutter/material.dart';
import '../widgets/theme_switch.dart';

class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0)
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
            accountName:
            Text('Tonhoka Berghem',
              style: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimaryContainer
              ),
            ),
            accountEmail:
            Text("tonhokaberghem@gmail.com",
              style: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimaryContainer
              ),
            ),
          ),
          ListTile( // ListTile é um widget que representa uma linha de menu
            leading: Icon(Icons.home), // Leading é qualquer coisa que aparece antes do texto nesse caso é um ícone
            onTap: () {// onTap é o que acontece quando o usuário clica no item do menu, igual o onclick
              Navigator.of(context).pushReplacementNamed('/home');
            },
            title:
            Text("Inicio"),
            subtitle: Text("Voltar para a página inicial"),
          ),
          ListTile(
            leading: Icon(Icons.person),
            onTap: () {
              Navigator.of(context).pushReplacementNamed('/profile');
            },
            title: Text("Perfil"),
            subtitle: Text("Personalize seu perfil"),
          ),
          ListTile(
            leading: Icon(Icons.settings),
            onTap: () {
              Navigator.of(context).pushReplacementNamed('/settings');
            },
            title:
            Text("Configurações"),
            subtitle: Text("Ajuste suas preferências"),
          ),
          ListTile(
            leading: Icon(Icons.logout),
            onTap: () {
              Navigator.of(context).pushReplacementNamed('/login');
            },
            title:
            Text("Logout"),
            subtitle: Text("Sair da sua conta"),
          ),
          Spacer(),
          ListTile(
            title: Row(
              children: [
                Icon(Icons.light_mode),
                Icon(Icons.dark_mode),
              ],
            ),
            trailing: ThemeSwitch(),
          ),
          SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }
}