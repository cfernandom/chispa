class Estado {
  final int? id;
  final String nombre;

  Estado({
    this.id,
    required this.nombre,
  });

  // De base de datos → objeto Dart
  factory Estado.fromMap(Map<String, dynamic> map) {
    return Estado(
      id: map['id'] as int,
      nombre: map['nombre'] as String,
    );
  }

  // De objeto Dart → base de datos
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nombre': nombre,
    };
  }
}