import 'package:flutter/material.dart';

void main() => runApp(const AppConstruccion());

class AppConstruccion extends StatelessWidget {
  const AppConstruccion({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Empleados(),
    );
  }
} //Fin clase aplicacion construccion

class Empleados extends StatelessWidget {
  const Empleados({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edificios de don Darío',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true, // Centra el título
        backgroundColor: Colors.black, // Fondo azul
        leading: const Icon(
          Icons.camera_alt, // Icono de cámara
          color: Colors.white,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.deepOrange), // Icono de corazón
            onPressed: () {
              // Acción al presionar el corazón
            },
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.deepOrange), // Icono de lápiz
            onPressed: () {
              // Acción al presionar el lápiz
            },
          ),
        ],
      ),
      body: const ListaTarjetas(),
    );
  }
}

class ListaTarjetas extends StatelessWidget {
  const ListaTarjetas({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos el color verde menta personalizado
    const Color mentaColor = Colors.deepOrange;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Tarjeta 1
          crearTarjeta('Juan Pérez', 'Desarrollador Flutter',
              'https://raw.githubusercontent.com/dariorojas0335/Imagenes-para-flutter-6J-11febrero-2026/refs/heads/main/empleado%202.jpg', mentaColor),
          const SizedBox(height: 10), // Espacio entre tarjetas

          // Tarjeta 2
          crearTarjeta('María García', 'Diseñadora UX/UI',
              'https://raw.githubusercontent.com/dariorojas0335/Imagenes-para-flutter-6J-11febrero-2026/refs/heads/main/empleado%201.jpg', mentaColor),
          const SizedBox(height: 10),

          // Tarjeta 3
          crearTarjeta('Alex Smith', 'Project Manager',
              'https://raw.githubusercontent.com/dariorojas0335/Imagenes-para-flutter-6J-11febrero-2026/refs/heads/main/empleado%203.jpg', mentaColor),
        ],
      ),
    );
  } //Fin clase empleados
}

Widget crearTarjeta(String nombre, String puesto, String avatarUrl, Color color) {
  return Card(
    color: color,
    elevation: 5,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15.0),
    ),
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(avatarUrl),
            radius: 30,
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                nombre,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                puesto,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}