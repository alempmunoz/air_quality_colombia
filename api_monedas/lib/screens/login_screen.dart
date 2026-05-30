import "package:flutter/material.dart";
import '../services/api_service.dart';
import 'consulta_screen.dart';

class LoginScreen extends StatefulWidget {
  final ApiService apiService;
  const LoginScreen({super.key, required this.apiService});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usuarioController = TextEditingController();
  final _claveController = TextEditingController();
  bool _cargando = false;

  void _intentarLogin() async {
    setState(() => _cargando = true);
    bool exitoso = await widget.apiService.login(
      _usuarioController.text.trim(),
      _claveController.text.trim(),
    );
    setState(() => _cargando = false);

    if (exitoso) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ConsultaScreen(apiService: widget.apiService)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Credenciales incorrectas o error de conexión")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _usuarioController,
              decoration: const InputDecoration(labelText: 'Usuario'),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _claveController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Clave'),
            ),
            const SizedBox(height: 35),
            _cargando
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _intentarLogin,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                    ),
                    child: const Text('Iniciar sesión'),
                  ),
          ],
        ),
      ),
    );
  }
}