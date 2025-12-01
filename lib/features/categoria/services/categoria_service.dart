import '../../../core/database/database_service.dart';
import '../models/categoria.dart';

class CategoriaService {
  final DatabaseService _db = DatabaseService();

  Future<List<Categoria>> obtenerTodas() async {
    final db = await _db.database;
    final resultado = await db.query('categoria', orderBy: 'nombre ASC');

    return resultado.map((map) => Categoria.fromMap(map)).toList();
  }

  Future<Categoria?> obtenerPorId(int id) async {
    final db = await _db.database;
    final resultado = await db.query(
      'categoria',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (resultado.isEmpty) return null;
    return Categoria.fromMap(resultado.first);
  }

  Future<Categoria> crear(String nombre) async {
    final db = await _db.database;
    final id = await db.insert('categoria', {'nombre': nombre});

    return Categoria(id: id, nombre: nombre);
  }

  Future<void> eliminar(int id) async {
    final db = await _db.database;
    await db.delete(
      'categoria',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<Categoria?> obtenerPorNombre(String nombre) async {
    final db = await _db.database;
    final resultado = await db.query(
      'categoria',
      where: 'nombre = ?',
      whereArgs: [nombre],
    );

    if (resultado.isEmpty) return null;
    return Categoria.fromMap(resultado.first);
  }

  Future<Categoria> obtenerOCrear(String nombre) async {
    final existente = await obtenerPorNombre(nombre);
    if (existente != null) return existente;
    
    return await crear(nombre);
  }
}