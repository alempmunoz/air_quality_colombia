import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/moneda.dart';
import '../models/cambio_moneda.dart';

class ApiService {
  // IP especial para el emulador de Android de cara al localhost de tu PC
  final String baseUrl = "http://10.0.2.2:8080";
  String? _token;

  // POST o GET /api/usuarios/validar/{usuario}/{clave}
  Future<bool> login(String usuario, String clave) async {
    final url = Uri.parse('$baseUrl/api/usuarios/validar/$usuario/$clave');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        // Almacenamos el token en memoria para las peticiones posteriores
        _token = response.body; 
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // GET /api/monedas/listar
  Future<List<Moneda>> obtenerMonedas() async {
    final url = Uri.parse('$baseUrl/api/monedas/listar');
    final response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $_token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => Moneda.fromJson(item)).toList();
    } else {
      throw Exception("Error al cargar monedas");
    }
  }

  // POST /api/monedas/listarporperiodo
  Future<List<CambioMoneda>> listarPorPeriodo(String moneda, String desde, String hasta) async {
    final url = Uri.parse('$baseUrl/api/monedas/listarporperiodo');
    final response = await http.post(
      url,
      headers: {
        'Authorization': 'Bearer $_token',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'moneda': moneda,
        'desde': desde,
        'hasta': hasta,
      }),
    );

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => CambioMoneda.fromJson(item)).toList();
    } else {
      throw Exception("Error al consultar período");
    }
  }
}