import '../../../core/database/database_service.dart';
import '../../estado/models/estado.dart';
import '../../categoria/models/categoria.dart';
import '../models/chispa.dart';
import '../models/chispa_completa.dart';

class ChispaService {
  final DatabaseService _db = DatabaseService();

  Future<Chispa> crear(String texto, {List<int> categoriaIds = const []}) async {
    final db = await _db.database;
    final ahora = DateTime.now();

    // 1. Crear la chispa
    final chispaId = await db.insert('chispa', {
      'texto': texto,
      'creada_en': ahora.toIso8601String(),
    });

    // 2. Asignar estado inicial "pendiente"
    final estadoPendiente = await db.query(
      'estado',
      where: 'nombre = ?',
      whereArgs: ['pendiente'],
    );
    
    await db.insert('historial_estado', {
      'chispa_id': chispaId,
      'estado_id': estadoPendiente.first['id'],
      'fecha_cambio': ahora.toIso8601String(),
    });

    // 3. Asignar categorías si las hay
    for (final categoriaId in categoriaIds) {
      await db.insert('chispa_categoria', {
        'chispa_id': chispaId,
        'categoria_id': categoriaId,
      });
    }

    return Chispa(id: chispaId, texto: texto, creadaEn: ahora);
  }

  Future<Estado> obtenerEstadoActual(int chispaId) async {
    final db = await _db.database;
    
    final resultado = await db.rawQuery('''
      SELECT e.* FROM estado e
      INNER JOIN historial_estado h ON h.estado_id = e.id
      WHERE h.chispa_id = ?
      ORDER BY h.fecha_cambio DESC
      LIMIT 1
    ''', [chispaId]);

    return Estado.fromMap(resultado.first);
  }

  Future<List<Categoria>> obtenerCategorias(int chispaId) async {
    final db = await _db.database;

    final resultado = await db.rawQuery('''
      SELECT c.* FROM categoria c
      INNER JOIN chispa_categoria cc ON cc.categoria_id = c.id
      WHERE cc.chispa_id = ?
      ORDER BY c.nombre ASC
    ''', [chispaId]);

    return resultado.map((map) => Categoria.fromMap(map)).toList();
  }

  Future<ChispaCompleta> obtenerCompleta(int chispaId) async {
    final db = await _db.database;
    
    final chispaMap = await db.query(
      'chispa',
      where: 'id = ?',
      whereArgs: [chispaId],
    );

    final chispa = Chispa.fromMap(chispaMap.first);
    final estado = await obtenerEstadoActual(chispaId);
    final categorias = await obtenerCategorias(chispaId);

    return ChispaCompleta(
      chispa: chispa,
      estadoActual: estado,
      categorias: categorias,
    );
  }

  Future<List<ChispaCompleta>> obtenerPorEstado(String nombreEstado) async {
    final db = await _db.database;

    // Chispas cuyo estado más reciente coincide
    final chispasIds = await db.rawQuery('''
      SELECT h.chispa_id FROM historial_estado h
      INNER JOIN estado e ON e.id = h.estado_id
      WHERE h.id = (
        SELECT h2.id FROM historial_estado h2
        WHERE h2.chispa_id = h.chispa_id
        ORDER BY h2.fecha_cambio DESC
        LIMIT 1
      )
      AND e.nombre = ?
    ''', [nombreEstado]);

    final resultado = <ChispaCompleta>[];
    for (final row in chispasIds) {
      final completa = await obtenerCompleta(row['chispa_id'] as int);
      resultado.add(completa);
    }

    return resultado;
  }

  Future<List<ChispaCompleta>> obtenerPendientes() async {
    return obtenerPorEstado('pendiente');
  }

  Future<List<ChispaCompleta>> obtenerCompletadas() async {
    return obtenerPorEstado('completada');
  }

  Future<void> cambiarEstado(int chispaId, String nombreEstado) async {
    final db = await _db.database;

    final estado = await db.query(
      'estado',
      where: 'nombre = ?',
      whereArgs: [nombreEstado],
    );

    await db.insert('historial_estado', {
      'chispa_id': chispaId,
      'estado_id': estado.first['id'],
      'fecha_cambio': DateTime.now().toIso8601String(),
    });
  }

  Future<void> completar(int chispaId) async {
    await cambiarEstado(chispaId, 'completada');
  }

  Future<void> descartar(int chispaId) async {
    await cambiarEstado(chispaId, 'descartada');
  }

  Future<void> reabrir(int chispaId) async {
    await cambiarEstado(chispaId, 'pendiente');
  }

  Future<void> eliminar(int chispaId) async {
    final db = await _db.database;
    await db.delete(
      'chispa',
      where: 'id = ?',
      whereArgs: [chispaId],
    );
    // CASCADE elimina historial y categorías automáticamente
  }
}