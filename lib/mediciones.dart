import 'package:flutter/material.dart';
import 'base_datos.dart';

class Mediciones extends StatefulWidget {
  const Mediciones({super.key});

  @override
  State<Mediciones> createState() => _MedicionesState();
}

class _MedicionesState extends State<Mediciones> {
  List<Map<String, dynamic>> _brujula = [];
  List<Map<String, dynamic>> _presion = [];

  @override
  void initState() {
    super.initState();
    _cargarMediciones();
  }

  Future<void> _cargarMediciones() async {
    final db = await abrirBD();
    final brujula = await db.query('brujula');
    final presion = await db.query('presion');
    setState(() {
      _brujula = brujula;
      _presion = presion;
    });
  }

  Widget _listaBrujula() {
    return Column(
      children: [
        const Text(
          'Medición de brújula',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Expanded(
          child: _brujula.isEmpty
              ? const Text('Sin mediciones')
              : ListView.builder(
                  itemCount: _brujula.length,
                  itemBuilder: (context, index) {
                    final medicion = _brujula[index];
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.explore),
                        title: Text(
                          'X: ${(medicion['x'] as num).toStringAsFixed(1)} Y: ${(medicion['y'] as num).toStringAsFixed(1)} Z: ${(medicion['z'] as num).toStringAsFixed(1)} µT',
                        ),
                        subtitle: Text('${medicion['fecha_hora']}'),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _listaPresion() {
    return Column(
      children: [
        const Text(
          'Medición de presión',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Expanded(
          child: _presion.isEmpty
              ? const Text('Sin mediciones')
              : ListView.builder(
                  itemCount: _presion.length,
                  itemBuilder: (context, index) {
                    final medicion = _presion[index];
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.speed),
                        title: Text(
                          '${(medicion['presion'] as num).toStringAsFixed(1)} hPa',
                        ),
                        subtitle: Text('${medicion['fecha_hora']}'),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _construirListas(BuildContext context) {
    if (MediaQuery.of(context).orientation == Orientation.landscape) {
      return Row(
        children: [
          Expanded(child: _listaBrujula()),
          const SizedBox(width: 16),
          Expanded(child: _listaPresion()),
        ],
      );
    } else {
      return Column(
        children: [
          Expanded(child: _listaBrujula()),
          const SizedBox(height: 16),
          Expanded(child: _listaPresion()),
        ],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Mediciones guardadas'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _construirListas(context),
      ),
    );
  }
}
