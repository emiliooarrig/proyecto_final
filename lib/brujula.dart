import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:sqflite/sqflite.dart';
import 'base_datos.dart';

class Brujula extends StatefulWidget {
  const Brujula({super.key});

  @override
  State<Brujula> createState() => _BrujulaState();
}

class _BrujulaState extends State<Brujula> {
  MagnetometerEvent? _eventoMagnetometro;
  String _mensajeSensor = '';
  final _suscripciones = <StreamSubscription<dynamic>>[];
  late Database _db;

  @override
  void initState() {
    super.initState();
    _abrirBase();
    _suscripciones.add(
      magnetometerEventStream().listen(
        (MagnetometerEvent evento) {
          setState(() {
            _eventoMagnetometro = evento;
          });
        },
        onError: (e) {
          setState(() {
            _mensajeSensor = 'Este teléfono no tiene magnetómetro';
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
    final evento = _eventoMagnetometro;
    if (evento == null) {
      mensajero.showSnackBar(
        const SnackBar(
          content: Text('Aún no hay lectura del magnetómetro'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    await _db.insert('brujula', {
      'x': evento.x,
      'y': evento.y,
      'z': evento.z,
      'fecha_hora': DateTime.now().toString(),
    });
    mensajero.showSnackBar(
      const SnackBar(
        content: Text('Medición de brújula guardada'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Brújula'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              children: [
                const Icon(Icons.explore, size: 80),
                const SizedBox(height: 16),
                const Text(
                  'Campo magnético (µT)',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Text(
                  'X: ${_eventoMagnetometro?.x.toStringAsFixed(1) ?? '?'} µT',
                  style: const TextStyle(fontSize: 28),
                ),
                const SizedBox(height: 8),
                Text(
                  'Y: ${_eventoMagnetometro?.y.toStringAsFixed(1) ?? '?'} µT',
                  style: const TextStyle(fontSize: 28),
                ),
                const SizedBox(height: 8),
                Text(
                  'Z: ${_eventoMagnetometro?.z.toStringAsFixed(1) ?? '?'} µT',
                  style: const TextStyle(fontSize: 28),
                ),
                const SizedBox(height: 8),
                Text(_mensajeSensor),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _guardarMedicion,
                  icon: const Icon(Icons.explore),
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
