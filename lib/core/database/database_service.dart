import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  static Database? _database;

  factory DatabaseService() {
    return _instance;
  }

  DatabaseService._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'chispa.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _crearTablas,
    );
  }

  Future<void> _crearTablas(Database db, int version) async {
    // Tablas independientes
    await db.execute('''
      CREATE TABLE estado (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL UNIQUE
      )
    ''');

    await db.execute('''
      CREATE TABLE categoria (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL UNIQUE
      )
    ''');

    await db.execute('''
      CREATE TABLE chispa (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        texto TEXT NOT NULL,
        creada_en TEXT NOT NULL
      )
    ''');

    // Tablas puente
    await db.execute('''
      CREATE TABLE historial_estado (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        chispa_id INTEGER NOT NULL,
        estado_id INTEGER NOT NULL,
        fecha_cambio TEXT NOT NULL,
        FOREIGN KEY (chispa_id) REFERENCES chispa (id) ON DELETE CASCADE,
        FOREIGN KEY (estado_id) REFERENCES estado (id)
      )
    ''');

    await db.execute('''
      CREATE TABLE chispa_categoria (
        chispa_id INTEGER NOT NULL,
        categoria_id INTEGER NOT NULL,
        PRIMARY KEY (chispa_id, categoria_id),
        FOREIGN KEY (chispa_id) REFERENCES chispa (id) ON DELETE CASCADE,
        FOREIGN KEY (categoria_id) REFERENCES categoria (id)
      )
    ''');

    // Datos iniciales
    await db.insert('estado', {'nombre': 'pendiente'});
    await db.insert('estado', {'nombre': 'completada'});
    await db.insert('estado', {'nombre': 'descartada'});
  }
}