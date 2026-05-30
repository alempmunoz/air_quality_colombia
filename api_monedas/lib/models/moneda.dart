class Moneda {
  final int id;
  final String nombre;

  Moneda({required this.id, required this.nombre});

  // Convierte el JSON que viene de /api/monedas/listar en un objeto Dart
  factory Moneda.fromJson(Map<String, dynamic> json) {
    return Moneda(
      id: json['id'] ?? 0,
      nombre: json['nombre'] ?? '',
    );
  }
}