import 'package:app_flutter/PageHome/PageHome.dart';
import 'package:app_flutter/PageHome/PageProfile.dart';
import 'package:app_flutter/PageHome/PageReserve.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late int _paginaActual = 0;

  final List<Widget> _paginas = [
    const PageHome(),
    const PageReserve(),
    const PageProfile()
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        //appBar: null,

        body: _paginas[_paginaActual],
        bottomNavigationBar: BottomNavigationBar(
          selectedIconTheme: IconThemeData(color: Colors.green[200]),
          iconSize: 30,
          fixedColor: Colors.green[300],
          onTap: (index) {
            setState(() {
              _paginaActual = index;
            });
          },
          currentIndex: _paginaActual,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.search), label: "Buscar"),
            BottomNavigationBarItem(
                icon: Icon(Icons.train_sharp), label: "Reservas"),
            BottomNavigationBarItem(icon: Icon(Icons.person_2), label: "Perfil")
          ],
        ),
      ),
    );
  }
}
