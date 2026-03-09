import 'package:flutter/material.dart';
import 'pagina10.dart'; // Importamos la carga para vincular el flujo

class Pagina9 extends StatefulWidget {
  const Pagina9({super.key});

  @override
  State<Pagina9> createState() => _Pagina9State();
}

class _Pagina9State extends State<Pagina9> {
  String pronombreSeleccionado = "Pronombre (opcional)";

  void _mostrarPronombres() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: ['Él', 'Ella', 'Elle'].map((opcion) => ListTile(
            title: Text(opcion, style: const TextStyle(color: Colors.white)),
            onTap: () {
              setState(() => pronombreSeleccionado = opcion);
              Navigator.pop(context);
            },
          )).toList(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black, iconTheme: const IconThemeData(color: Color(0xFFFF9BE1))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Registro', style: TextStyle(color: Color(0xFFFF9BE1), fontSize: 24, fontWeight: FontWeight.bold)),
            _inputRegistro('Correo'),
            _inputRegistro('Nombre'),
            _inputRegistro('Contraseña', isPassword: true),
            const SizedBox(height: 25),
            const Text('¿Fecha de Nacimiento?', style: TextStyle(color: Colors.white)),
            const SizedBox(height: 10),
            Row(
              children: [
                _fechaInput('MM', 2), const SizedBox(width: 10),
                _fechaInput('DD', 2), const SizedBox(width: 10),
                _fechaInput('AAAA', 4),
              ],
            ),
            const SizedBox(height: 30),
            GestureDetector(
              onTap: _mostrarPronombres,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFFF9BE1)))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(pronombreSeleccionado, style: const TextStyle(color: Colors.grey)),
                    const Icon(Icons.keyboard_arrow_down, color: Color(0xFFFF9BE1)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 50),
            Center(
              child: ElevatedButton(
                // VINCULACIÓN: Al registrar, va a la pantalla de carga 10
                onPressed: () => Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (context) => const Pagina10())
                ),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.white24, minimumSize: const Size(200, 50)),
                child: const Text('Continuar', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputRegistro(String label, {bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey),
        enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFFF9BE1))),
      ),
    );
  }

  Widget _fechaInput(String hint, int max) {
    return SizedBox(
      width: hint == 'AAAA' ? 80 : 60,
      child: TextField(
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: max,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(counterText: "", hintText: hint, hintStyle: const TextStyle(color: Colors.grey)),
      ),
    );
  }
}