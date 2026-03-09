import 'package:flutter/material.dart';
import 'pagina9.dart';
import 'pagina10.dart'; // Importante: necesitamos esta para iniciar la carga

class Pagina8 extends StatelessWidget {
  const Pagina8({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            const SizedBox(height: 100),
            const Text('Librerias Roldan', style: TextStyle(color: Color.fromARGB(255, 245, 33, 209), fontSize: 40, fontWeight: FontWeight.bold)),
            const SizedBox(height: 50),
            
            _inputCampo('Correo'),
            _inputCampo('Contraseña', obscure: true),
            
            const SizedBox(height: 40),
            
            // --- ESTE ES EL BOTÓN QUE DEBEMOS CAMBIAR ---
            ElevatedButton(
              onPressed: () {
                // Al iniciar sesión, siempre enviamos a la Pagina 10 (Ondas)
                Navigator.pushReplacement(
                  context, 
                  MaterialPageRoute(builder: (context) => const Pagina10())
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF9BE1),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text('Inicia Sesión', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            ),
            
            const SizedBox(height: 20),
            
            TextButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Pagina9())),
              child: const Text('¿Aún no tienes cuenta?', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputCampo(String label, {bool obscure = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextField(
        obscureText: obscure,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey),
          enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFFF9BE1))),
        ),
      ),
    );
  }
}