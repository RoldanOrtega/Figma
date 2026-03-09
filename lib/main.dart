import 'package:flutter/material.dart';
import 'widgets/pagina1.dart';
import 'widgets/pagina2.dart';
import 'widgets/pagina3.dart';
import 'widgets/pagina4.dart';
import 'widgets/pagina5.dart';
import 'widgets/pagina8.dart'; // Login

void main() => runApp(const LecturasRoldanApp());

class LecturasRoldanApp extends StatelessWidget {
  const LecturasRoldanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        primaryColor: const Color.fromARGB(255, 255, 155, 225),
      ),
      // Inicia en la pantalla de Login
      home: const Pagina8(), 
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _paginas = [
    const Pagina1(), 
    const Pagina5(), 
    const Pagina2(), 
    const Pagina3(), 
    const Pagina4(), 
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _paginas),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black,
        selectedItemColor: const Color.fromARGB(255, 255, 155, 225),
        unselectedItemColor: Colors.grey[600],
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book, size: 26), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.edit_note, size: 30), label: ''),
          BottomNavigationBarItem(icon: Badge(label: Text('4'), child: Icon(Icons.notifications_none)), label: ''),
        ],
      ),
    );
  }
}