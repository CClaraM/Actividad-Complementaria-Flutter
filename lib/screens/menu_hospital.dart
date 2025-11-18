import 'package:flutter/material.dart';
import 'citas_medicas_screen.dart';

class MenuHospital extends StatelessWidget {
  final Color primary = Color(0xFFF57C00); // naranja
  
  final List<Map<String, dynamic>> servicios = [
    {"icon": Icons.local_hospital, "title": "Citas Médicas"},
    {"icon": Icons.emergency, "title": "Urgencias"},
    {"icon": Icons.people, "title": "Especialistas"},
    {"icon": Icons.local_pharmacy, "title": "Farmacia"},
    {"icon": Icons.person, "title": "Pacientes"},
    {"icon": Icons.healing, "title": "Terapias"},
    {"icon": Icons.biotech, "title": "Laboratorio"},
    {"icon": Icons.bloodtype, "title": "Sangre"},
    {"icon": Icons.accessibility_new, "title": "Rehabilitación"},
    {"icon": Icons.assignment, "title": "Consultas"},
    {"icon": Icons.insert_drive_file, "title": "Informes"},
    {"icon": Icons.calendar_month, "title": "Calendario"},
    {"icon": Icons.payments, "title": "Pagos"},
    {"icon": Icons.contact_mail, "title": "Contactos"},
    {"icon": Icons.info, "title": "Información"},
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: Text("Menu Hospital"),
        backgroundColor: primary,
      ),

      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // 3 columnas como la imagen
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: servicios.length,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                if (servicios[index]["title"] == "Citas Médicas") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CitasMedicasScreen(),
                    ),
                  );
                }
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(servicios[index]["icon"],
                      size: 35, color: primary),
                  SizedBox(height: 7),
                  Text(
                    servicios[index]["title"],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: primary,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
