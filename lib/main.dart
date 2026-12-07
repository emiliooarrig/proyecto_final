import 'package:flutter/material.dart';
import 'bienvenida.dart';
import 'registro.dart';
import 'registros.dart';
import 'brujula.dart';
import 'presion.dart';
import 'mediciones.dart';
import 'foto.dart';
import 'creador.dart';

void main() => runApp(const BitacoraApp());

class BitacoraApp extends StatelessWidget {
  const BitacoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bitácora de Senderismo',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.green)),
      routes: {
        '/': (context) => const Bienvenida(),
        '/registro': (context) => const Registro(),
        '/registros': (context) => const Registros(),
        '/brujula': (context) => const Brujula(),
        '/presion': (context) => const Presion(),
        '/mediciones': (context) => const Mediciones(),
        '/foto': (context) => const Foto(),
        '/creador': (context) => const Creador(),
      },
    );
  }
}
