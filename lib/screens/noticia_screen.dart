import 'package:flutter/material.dart';

class NoticiaScreen extends StatelessWidget {
  final String titulo;
  final String imagen;
  final String descripcion;

  NoticiaScreen({
    required this.titulo,
    required this.imagen,
    required this.descripcion,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Image.network(imagen, height: 230),
            SizedBox(height: 20),
            Text(
              descripcion,
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
