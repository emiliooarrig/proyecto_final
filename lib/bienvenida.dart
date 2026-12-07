import 'package:flutter/material.dart';

class Bienvenida extends StatelessWidget {
  const Bienvenida({super.key});

  Widget _botonRuta(BuildContext context, String texto, IconData icono, String ruta) {
    return ElevatedButton.icon(
      onPressed: () => Navigator.pushNamed(context, ruta),
      icon: Icon(icono),
      label: Text(texto),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Bitácora de Senderismo'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              children: [
                const Icon(Icons.hiking, size: 80),
                const SizedBox(height: 16),
                const Text(
                  'Bitácora de Senderismo',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset('assets/senderismo.jpg'),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Foto: The Alaska Landmine (Flickr), licencia CC BY 2.0',
                  style: TextStyle(fontSize: 12),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Esta aplicación es la bitácora de un club de excursionistas. '
                  'Permite registrar a cada excursionista con su ruta y la fecha de la excursión, '
                  'tomar mediciones de campo con la brújula (magnetómetro) y con el barómetro '
                  'para conocer la presión atmosférica, y guardar fotos del paisaje de la ruta. '
                  'Toda la información se guarda en el teléfono para consultarla después.',
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 12),
                const Text(
                  'La aplicación se desarrolló como Proyecto Final de la materia '
                  'Programación para dispositivos móviles de la Universidad Anáhuac. '
                  'Está hecha con Flutter y pone en práctica lo visto en el curso: '
                  'navegación con rutas nombradas, formularios, base de datos SQLite, '
                  'sensores del teléfono, uso de la cámara y diseño según la orientación de la pantalla.',
                textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 24),
                _botonRuta(context, 'Registrar excursionista', Icons.hiking, '/registro'),
                const SizedBox(height: 12),
                _botonRuta(context, 'Lista de excursionistas', Icons.list, '/registros'),
                const SizedBox(height: 12),
                _botonRuta(context, 'Brújula', Icons.explore, '/brujula'),
                const SizedBox(height: 12),
                _botonRuta(context, 'Presión atmosférica', Icons.speed, '/presion'),
                const SizedBox(height: 12),
                _botonRuta(context, 'Mediciones guardadas', Icons.terrain, '/mediciones'),
                const SizedBox(height: 12),
                _botonRuta(context, 'Foto del paisaje', Icons.add_a_photo, '/foto'),
                const SizedBox(height: 12),
                _botonRuta(context, 'Creador de la app', Icons.person, '/creador'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
