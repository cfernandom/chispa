class HistorialEstado {
  final int? id;
  final int chispaId;
  final int estadoId;
  final DateTime fechaCambio;

  HistorialEstado({
    this.id,
    required this.chispaId,
    required this.estadoId,
    required this.fechaCambio,
  });

  factory HistorialEstado.fromMap(Map<String, dynamic> map) {
    return HistorialEstado(
      id: map['id'] as int,
      chispaId: map['chispa_id'] as int,
      estadoId: map['estado_id'] as int,
      fechaCambio: DateTime.parse(map['fecha_cambio'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'chispa_id': chispaId,
      'estado_id': estadoId,
      'fecha_cambio': fechaCambio.toIso8601String(),
    };
  }
}