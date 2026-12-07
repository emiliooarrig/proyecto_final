import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';

class Foto extends StatefulWidget {
  const Foto({super.key});

  @override
  State<Foto> createState() => _FotoState();
}

class _FotoState extends State<Foto> {
  File? _fotoActual;
  final ImagePicker _selector = ImagePicker();
  String _mensajeEstado = '';

  Future<void> _tomarYGuardarFoto() async {
    // 1. Tomar la foto con la cámara
    final XFile? foto = await _selector.pickImage(source: ImageSource.camera);

    if (foto == null) return;

    // 2. Guardar la foto en la galería del dispositivo
    final resultado = await ImageGallerySaverPlus.saveFile(
      foto.path,
      name: 'foto_${DateTime.now().millisecondsSinceEpoch}',
    );

    setState(() {
      _fotoActual = File(foto.path);
      if (resultado['isSuccess'] == true) {
        _mensajeEstado = '¡Foto del paisaje guardada en la galería con éxito!';
      } else {
        _mensajeEstado = 'Error al guardar: ${resultado['error'] ?? 'Desconocido'}';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Foto del paisaje'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              children: [
                Container(
                  width: 280,
                  height: 350,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: _fotoActual != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(_fotoActual!, fit: BoxFit.cover),
                        )
                      : const Center(
                          child: Text(
                            'Toma una foto del paisaje de la ruta',
                            textAlign: TextAlign.center,
                          ),
                        ),
                ),
                const SizedBox(height: 16),
                Text(
                  _mensajeEstado,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: _mensajeEstado.contains('éxito')
                        ? Colors.green
                        : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _tomarYGuardarFoto,
                  icon: const Icon(Icons.add_a_photo),
                  label: const Text('Tomar foto del paisaje'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
