import 'package:flutter/material.dart';

class CitasMedicasScreen extends StatelessWidget {
  final Color primary = Color(0xFFF57C00);

  final List<String> especialidades = [
    "Medicina General",
    "Odontología",
    "Psicología",
    "Cardiología",
    "Neurología",
    "Ginecología",
    "Dermatología",
    "Pediatría",
    "Oftalmología",
    "Ortopedia",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F4F4),

      appBar: AppBar(
        title: Text("Citas Médicas"),
        backgroundColor: primary,
        elevation: 0,
      ),

      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: especialidades.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: 12),
            padding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(Icons.local_hospital, color: primary),
                SizedBox(width: 15),
                Text(
                  especialidades[index],
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
