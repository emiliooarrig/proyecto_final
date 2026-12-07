import 'package:flutter/material.dart';

class Creador extends StatelessWidget {
  const Creador({super.key});

  // Datos del creador de la app
  final String nombre = 'Emilio Arriaga Guzmán';
  final String matricula = '00478974';
  final String carrera = 'Ingeniería en Sistemas y TI';
  final String materia = 'Programación para dispositivos móviles';
  final String profesor = 'Dr. Hector Selley';
  final String universidad = 'Universidad Anáhuac';
  final String periodo = 'Agosto - Diciembre 2026';

  Widget _datoCreador(String etiqueta, String valor) {
    return ListTile(
      title: Text(etiqueta),
      subtitle: Text(valor, style: const TextStyle(fontSize: 16)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Creador de la app'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Icon(Icons.computer, size: 80),
              const SizedBox(height: 16),
              Text(
                nombre,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Card(
                child: Column(
                  children: [
                    _datoCreador('Nombre', nombre),
                    _datoCreador('Matrícula', matricula),
                    _datoCreador('Carrera', carrera),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: [
                    _datoCreador('Materia', materia),
                    _datoCreador('Profesor', profesor),
                    _datoCreador('Universidad', universidad),
                    _datoCreador('Periodo', periodo),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
