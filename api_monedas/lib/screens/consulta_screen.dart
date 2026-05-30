import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/moneda.dart';
import '../models/cambio_moneda.dart';

class ConsultaScreen extends StatefulWidget {
  final ApiService apiService;
  const ConsultaScreen({super.key, required this.apiService});

  @override
  State<ConsultaScreen> createState() => _ConsultaScreenState();
}

class _ConsultaScreenState extends State<ConsultaScreen> {
  List<Moneda> _monedas = [];
  String? _monedaSeleccionada;
  
  final _desdeController = TextEditingController(text: "2025-01-01");
  final _hastaController = TextEditingController(text: "2025-01-31");
  
  List<CambioMoneda> _historial = [];
  bool _cargandoMonedas = true;
  bool _cargandoHistorial = false;

  @override
  void initState() {
    super.initState();
    _cargarMonedas();
  }

  void _cargarMonedas() async {
    try {
      final res = await widget.apiService.obtenerMonedas();
      setState(() {
        _monedas = res;
        if (_monedas.isNotEmpty) _monedaSeleccionada = _monedas.first.nombre;
        _cargandoMonedas = false;
      });
    } catch (e) {
      setState(() => _cargandoMonedas = false);
    }
  }

  void _consultarPeriodo() async {
    if (_monedaSeleccionada == null) return;
    setState(() => _cargandoHistorial = true);
    try {
      final res = await widget.apiService.listarPorPeriodo(
        _monedaSeleccionada!,
        _desdeController.text.trim(),
        _hastaController.text.trim(),
      );
      setState(() {
        _historial = res;
        _cargandoHistorial = false;
      });
    } catch (e) {
      setState(() => _cargandoHistorial = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Consulta de Cambios de Mone...")),
      body: _cargandoMonedas
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    value: _monedaSeleccionada,
                    items: _monedas.map((m) {
                      return DropdownMenuItem(value: m.nombre, child: Text(m.nombre));
                    }).toList(),
                    onChanged: (val) => setState(() => _monedaSeleccionada = val),
                    decoration: const InputDecoration(labelText: "Moneda"),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _desdeController,
                    decoration: const InputDecoration(labelText: "Desde (YYYY-MM-DD)"),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _hastaController,
                    decoration: const InputDecoration(labelText: "Hasta (YYYY-MM-DD)"),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _consultarPeriodo,
                    child: const Text("Consultar Cambios"),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: _cargandoHistorial
                        ? const Center(child: CircularProgressIndicator())
                        : ListView.builder(
                            itemCount: _historial.length,
                            itemBuilder: (context, index) {
                              final item = _historial[index];
                              return ListTile(
                                title: Text("Fecha: ${item.fecha}"),
                                subtitle: Text("Valor: ${item.valor}"),
                              );
                            },
                          ),
                  )
                ],
              ),
            ),
    );
  }
}