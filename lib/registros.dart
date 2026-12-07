import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'base_datos.dart';

class Registros extends StatefulWidget {
  const Registros({super.key});

  @override
  State<Registros> createState() => _RegistrosState();
}

class _RegistrosState extends State<Registros> {
  late Database _db;
  List<Map<String, dynamic>> _excursionistas = [];

  @override
  void initState() {
    super.initState();
    _cargarExcursionistas();
  }

  Future<void> _cargarExcursionistas() async {
    _db = await abrirBD();
    final datos = await _db.query('excursionistas');
    setState(() {
      _excursionistas = datos;
    });
  }

  Future<void> _borrarExcursionista(int id) async {
    await _db.delete('excursionistas', where: 'id = ?', whereArgs: [id]);
    _cargarExcursionistas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Lista de excursionistas'),
      ),
      body: _excursionistas.isEmpty
          ? const SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: Text('Aún no hay excursionistas registrados'),
                ),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16),
              child: ListView.builder(
                itemCount: _excursionistas.length,
                itemBuilder: (context, index) {
                  final excursionista = _excursionistas[index];
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.hiking),
                      title: Text('${excursionista['nombre']}'),
                      subtitle: Text(
                        'Ruta: ${excursionista['ruta']} · Edad: ${excursionista['edad']} · Tel: ${excursionista['telefono']} · Fecha: ${excursionista['fecha']}',
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _borrarExcursionista(excursionista['id'] as int),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
