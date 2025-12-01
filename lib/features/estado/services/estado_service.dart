import '../../../core/database/database_service.dart';
import '../models/estado.dart';

class EstadoService {
  final DatabaseService _db = DatabaseService();

  Future<List<Estado>> obtenerTodos() async {
    final db = await _db.database;
    final resultado = await db.query('estado');
    
    return resultado.map((map) => Estado.fromMap(map)).toList();
  }

  Future<Estado?> obtenerPorId(int id) async {
    final db = await _db.database;
    final resultado = await db.query(
      'estado',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (resultado.isEmpty) return null;
    return Estado.fromMap(resultado.first);
  }

  Future<Estado?> obtenerPorNombre(String nombre) async {
    final db = await _db.database;
    final resultado = await db.query(
      'estado',
      where: 'nombre = ?',
      whereArgs: [nombre],
    );

    if (resultado.isEmpty) return null;
    return Estado.fromMap(resultado.first);
  }
}