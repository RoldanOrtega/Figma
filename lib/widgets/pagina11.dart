import 'package:flutter/material.dart';
import 'dart:async';
import '../main.dart'; // <--- IMPORTANTE: Importa tu archivo main para ver el MainNavigation

class Pagina11 extends StatefulWidget {
  const Pagina11({super.key});

  @override
  State<Pagina11> createState() => _Pagina11State();
}

class _Pagina11State extends State<Pagina11> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        // Al terminar el cargado del libro, entra al menú principal
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MainNavigation()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            colors: [
              Color(0xFFFFB6C1),
              Color(0xFFADD8E6),
              Color(0xFFE0FFFF),
              Color(0xFF98FB98),
            ],
            stops: [0.2, 0.5, 0.8, 1.0],
          ),
        ),
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.menu_book, 
              size: 85, 
              color: Colors.black87
            ),
          ),
        ),
      ),
    );
  }
}