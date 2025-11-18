import 'package:flutter/material.dart';
import 'screens/home_news.dart';
import 'screens/tabs_app.dart';

void main() {
  runApp(AppNoticias());
}

class AppNoticias extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Actividad Complementaria",
      home: HomeNews(),
    );
  }
}
