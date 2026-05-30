class CambioMoneda {
  final String fecha;
  final double valor;

  CambioMoneda({required this.fecha, required this.valor});

  // Convierte el JSON de /api/monedas/listarporperiodo
  factory CambioMoneda.fromJson(Map<String, dynamic> json) {
    return CambioMoneda(
      fecha: json['fecha'] ?? '',
      valor: (json['valor'] as num).toDouble(),
    );
  }
}