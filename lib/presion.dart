import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:sqflite/sqflite.dart';
import 'base_datos.dart';

class Presion extends StatefulWidget {
  const Presion({super.key});

  @override
  State<Presion> createState() => _PresionState();
}

class _PresionState extends State<Presion> {
  BarometerEvent? _eventoBarometro;
  String _mensajeSensor = '';
  final _suscripciones = <StreamSubscription<dynamic>>[];
  late Database _db;

  @override
  void initState() {
    super.initState();
    _abrirBase();
    _suscripciones.add(
      barometerEventStream().listen(
        (BarometerEvent evento) {
          setState(() {
            _eventoBarometro = evento;
          });
        },
        onError: (e) {
          setState(() {
            _mensajeSensor = 'Este teléfono no tiene barómetro';
          });
        },
        cancelOnError: true,
      ),
    );
  }

  Future<void> _abrirBase() async {
    _db = await abrirBD();
  }

  @override
  void dispose() {
    for (final suscripcion in _suscripciones) {
      suscripcion.cancel();
    }
    super.dispose();
  }

  Future<void> _guardarMedicion() async {
    final mensajero = ScaffoldMessenger.of(context);
    final evento = _eventoBarometro;
    if (evento == null) {
      mensajero.showSnackBar(
        const SnackBar(
          content: Text('Aún no hay lectura del barómetro'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    await _db.insert('presion', {
      'presion': evento.pressure,
      'fecha_hora': DateTime.now().toString(),
    });
    mensajero.showSnackBar(
      const SnackBar(
        content: Text('Medición de presión guardada'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Presión atmosférica'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              children: [
                const Icon(Icons.speed, size: 80),
                const SizedBox(height: 16),
                const Text(
                  'Presión atmosférica (hPa)',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Text(
                  'Presión: ${_eventoBarometro?.pressure.toStringAsFixed(1) ?? '?'} hPa',
                  style: const TextStyle(fontSize: 28),
                ),
                const SizedBox(height: 8),
                Text(_mensajeSensor),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _guardarMedicion,
                  icon: const Icon(Icons.speed),
                  label: const Text('Guardar medición'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
