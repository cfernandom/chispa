class Chispa {
  final int? id;
  final String texto;
  final DateTime creadaEn;

  Chispa({
    this.id,
    required this.texto,
    required this.creadaEn,
  });

  factory Chispa.fromMap(Map<String, dynamic> map) {
    return Chispa(
      id: map['id'] as int,
      texto: map['texto'] as String,
      creadaEn: DateTime.parse(map['creada_en'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'texto': texto,
      'creada_en': creadaEn.toIso8601String(),
    };
  }
}