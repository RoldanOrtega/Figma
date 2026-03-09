import 'package:flutter/material.dart';
import 'dart:async';
import 'pagina11.dart';

class Pagina10 extends StatefulWidget {
  const Pagina10({super.key});

  @override
  State<Pagina10> createState() => _Pagina10State();
}

class _Pagina10State extends State<Pagina10> {
  @override
  void initState() {
    super.initState();
    // Temporizador de 3 segundos
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            // CORRECCIÓN: El pageBuilder debe tener (context, animation, secondaryAnimation)
            pageBuilder: (context, animation, secondaryAnimation) => const Pagina11(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 800),
          ),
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
            center: Alignment.center,
            radius: 0.8,
            colors: [
              Color(0xFFFFB6C1), // Rosa
              Color(0xFFADD8E6), // Azul
              Color(0xFFE0FFFF), // Turquesa
              Color(0xFF98FB98), // Verde
            ],
            stops: [0.2, 0.4, 0.6, 0.9],
          ),
        ),
      ),
    );
  }
}