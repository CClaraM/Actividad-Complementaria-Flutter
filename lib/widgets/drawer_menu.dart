import 'package:flutter/material.dart';
import '../screens/home_news.dart';
import '../screens/tabs_app.dart';
import '../screens/menu_hospital.dart';
import '../screens/login_screen.dart';

class DrawerMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text(
              "Menú Principal",
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
          ),

          ListTile(
            leading: Icon(Icons.newspaper),
            title: Text("Noticias"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HomeNews()),
              );
            },
          ),

          ListTile(
            leading: Icon(Icons.tab),
            title: Text("App con Tabs"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => TabsApp()),
              );
            },
          ),

          ListTile(
            leading: Icon(Icons.local_hospital),
            title: Text("Hospital"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MenuHospital()),
              );
            },
          ),

          ListTile(
            leading: Icon(Icons.login),
            title: Text("Login"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            },
          ),

          ListTile(
            leading: Icon(Icons.exit_to_app),
            title: Text("Salir"),
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
