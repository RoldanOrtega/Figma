import 'package:flutter/material.dart';
import 'package:myapp/models/pagina12.dart';
import '../models/libro.dart'; 

class Pagina1 extends StatelessWidget {
  const Pagina1({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> misImagenesAbajo = const [
      'assets/images/lobro4.JPG',
      'assets/images/orgullo.JPG',
      'assets/images/rey.JPG',
      'assets/images/sk.JPG',
      'assets/images/coraline3.0.JPG',
      'assets/images/cumbres.JPG',
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Icon(Icons.auto_stories, color: Color.fromRGBO(255, 182, 193, 1), size: 32),
        actions: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.deepPurple.withAlpha(100),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('Andrea Roldan 6-I', style: TextStyle(fontSize: 12, color: Colors.purpleAccent)),
            ),
          ),
          const IconButton(icon: Icon(Icons.card_giftcard, color: Color.fromARGB(255, 243, 147, 203)), onPressed: null),
          const Padding(
            padding: EdgeInsets.only(right: 15),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/images/PERFIL.JPG'),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset('assets/images/coraline2.0.JPG', height: 140, fit: BoxFit.cover),
          ),
          const SizedBox(height: 20),
          const Text("Historias de los escritores que te gustan", 
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Comic Sans MS')),
          const SizedBox(height: 10),
          _buildDisenoMosaico(context),
          const SizedBox(height: 25),
          const Text("Éxitos Clasicos", 
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Comic Sans MS')),
          const SizedBox(height: 10),
          SizedBox(
            height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: misImagenesAbajo.length,
              itemBuilder: (context, index) => _buildSquareBook(context, misImagenesAbajo[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisenoMosaico(BuildContext context) {
    return SizedBox(
      height: 210,
      child: Row(
        children: [
          Expanded(child: _capa(context, 'assets/images/cumbres.JPG', "Cumbres Borrascosas", "Emily Brontë", "Un clásico de amor y venganza.")),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              children: [
                Expanded(child: Row(children: [
                  Expanded(child: _capa(context, 'assets/images/l.JPG', "Título 1", "Autor 1", "Desc 1")),
                  const SizedBox(width: 8),
                  Expanded(child: _capa(context, 'assets/images/libro2.JPG', "Título 2", "Autor 2", "Desc 2")),
                ])),
                const SizedBox(height: 10),
                Expanded(child: Row(children: [
                  Expanded(child: _capa(context, 'assets/images/libro3.JPG', "Título 3", "Autor 3", "Desc 3")),
                  const SizedBox(width: 8),
                  Expanded(child: _capa(context, 'assets/images/ll.JPG', "Título 4", "Autor 4", "Desc 4")),
                ])),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Mantenemos tus funciones, solo agregamos el GestureDetector para la navegación
  Widget _capa(BuildContext context, String url, String titulo, String autor, String desc) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Pagina12(
              libro: Libro(titulo: titulo, autor: autor, descripcion: desc, imagenRuta: url),
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8), 
          image: DecorationImage(image: AssetImage(url), fit: BoxFit.cover)
        ),
      ),
    );
  }

  Widget _buildSquareBook(BuildContext context, String url) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Pagina12(
              libro: Libro(titulo: "Clásico", autor: "Autor", descripcion: "Detalles del libro", imagenRuta: url),
            ),
          ),
        );
      },
      child: Container(
        width: 95, 
        margin: const EdgeInsets.only(right: 12), 
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8), 
          image: DecorationImage(image: AssetImage(url), fit: BoxFit.cover)
        ),
      ),
    );
  }
}