import 'package:flutter/material.dart';
import '../models/libro.dart';

class Pagina12 extends StatelessWidget {
  final Libro libro;
  const Pagina12({super.key, required this.libro});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black, iconTheme: const IconThemeData(color: Colors.white)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // AQUÍ APARECE TU IMAGEN
            Image.asset(libro.imagenRuta, width: double.infinity, height: 300, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(libro.titulo, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                  Text('Por ${libro.autor}', style: const TextStyle(color: Colors.orange, fontSize: 18)),
                  const SizedBox(height: 20),
                  Text(libro.descripcion, style: const TextStyle(color: Colors.white70, fontSize: 16)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}