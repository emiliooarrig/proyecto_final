import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'base_datos.dart';

class Registro extends StatefulWidget {
  const Registro({super.key});

  @override
  State<Registro> createState() => _RegistroState();
}

class _RegistroState extends State<Registro> {
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _rutaController = TextEditingController();
  final TextEditingController _edadController = TextEditingController();
  final TextEditingController _telefonoController = TextEditingController();
  final TextEditingController _fechaController = TextEditingController();
  late Database _db;

  @override
  void initState() {
    super.initState();
    _abrirBase();
  }

  Future<void> _abrirBase() async {
    _db = await abrirBD();
  }

  Future<void> _guardarExcursionista() async {
    final mensajero = ScaffoldMessenger.of(context);
    if (_nombreController.text.isNotEmpty &&
        _rutaController.text.isNotEmpty &&
        _edadController.text.isNotEmpty &&
        _telefonoController.text.isNotEmpty &&
        _fechaController.text.isNotEmpty) {
      await _db.insert('excursionistas', {
        'nombre': _nombreController.text,
        'ruta': _rutaController.text,
        'edad': int.tryParse(_edadController.text) ?? 0,
        'telefono': _telefonoController.text,
        'fecha': _fechaController.text,
      });
      _nombreController.clear();
      _rutaController.clear();
      _edadController.clear();
      _telefonoController.clear();
      _fechaController.clear();
      mensajero.showSnackBar(
        const SnackBar(
          content: Text('Excursionista registrado'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      mensajero.showSnackBar(
        const SnackBar(
          content: Text('Completa todos los campos'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _elegirFecha() async {
    final DateTime? fecha = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      helpText: 'Fecha de la excursión',
      cancelText: 'Cancelar',
      confirmText: 'Aceptar',
    );
    if (fecha != null) {
      setState(() {
        _fechaController.text = fecha.toString().split(' ')[0];
      });
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _rutaController.dispose();
    _edadController.dispose();
    _telefonoController.dispose();
    _fechaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Registro de excursionista'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: _nombreController,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(labelText: 'Nombre del excursionista'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _rutaController,
                keyboardType: TextInputType.text,
                decoration: const InputDecoration(labelText: 'Ruta o sendero'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _edadController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Edad'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _telefonoController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Teléfono'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _fechaController,
                keyboardType: TextInputType.datetime,
                readOnly: true,
                onTap: _elegirFecha,
                decoration: const InputDecoration(
                  labelText: 'Fecha de la excursión',
                  hintText: 'Toca para elegir la fecha',
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _guardarExcursionista,
                child: const Text('Guardar'),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/registros'),
                icon: const Icon(Icons.list),
                label: const Text('Ver excursionistas'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
