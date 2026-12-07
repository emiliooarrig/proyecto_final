import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

Future<Database> abrirBD() async {
  String path = join(await getDatabasesPath(), 'bitacora.db');
  return await openDatabase(
    path,
    version: 1,
    onCreate: (db, version) {
      db.execute('CREATE TABLE excursionistas (id INTEGER PRIMARY KEY AUTOINCREMENT, nombre TEXT, ruta TEXT, edad INTEGER, telefono TEXT, fecha TEXT)');
      db.execute('CREATE TABLE brujula (id INTEGER PRIMARY KEY AUTOINCREMENT, x REAL, y REAL, z REAL, fecha_hora TEXT)');
      db.execute('CREATE TABLE presion (id INTEGER PRIMARY KEY AUTOINCREMENT, presion REAL, fecha_hora TEXT)');
    },
  );
}
