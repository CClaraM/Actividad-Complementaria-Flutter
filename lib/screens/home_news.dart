import 'package:flutter/material.dart';
import '../widgets/drawer_menu.dart';

class HomeNews extends StatefulWidget {
  @override
  _HomeNewsState createState() => _HomeNewsState();
}

class _HomeNewsState extends State<HomeNews> {
  int _selectedIndex = 0;

  // Secciones con título, imagen y descripción
  final List<Map<String, String>> secciones = [
    {
      'titulo': 'Noticias',
      'imagen': 'https://picsum.photos/400?news',
      'descripcion':
          'Últimas noticias nacionales e internacionales de actualidad.'
    },
    {
      'titulo': 'Economía',
      'imagen': 'https://picsum.photos/400?economy',
      'descripcion':
          'Información económica, mercados, empresas y movimientos financieros.'
    },
    {
      'titulo': 'Dinero',
      'imagen': 'https://picsum.photos/400?money',
      'descripcion':
          'Finanzas personales, inversiones, ahorro y manejo del dinero.'
    },
    {
      'titulo': 'Tiempo',
      'imagen': 'https://picsum.photos/400?weather',
      'descripcion':
          'Pronóstico del clima, condiciones actuales y alertas meteorológicas.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("App de Noticias"),backgroundColor: Colors.blue,),
      drawer: DrawerMenu(),

      // contenido según el bottom
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              secciones[_selectedIndex]['titulo']!,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            // Imagen de la sección
            Image.network(
              secciones[_selectedIndex]['imagen']!,
              height: 220,
            ),

            SizedBox(height: 20),

            // Descripción de la sección
            Text(
              secciones[_selectedIndex]['descripcion']!,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),

      // bottomNavigationBar solo cambia el índice, NO navega
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.article),
            label: "Noticias",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monetization_on),
            label: "Economía",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: "Dinero",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cloud),
            label: "Tiempo",
          ),
        ],
      ),
    );
  }
}
