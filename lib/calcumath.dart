import 'package:flutter/material.dart';
import 'dart:math';

class CalcuMath extends StatefulWidget {
  const CalcuMath({super.key});

  @override
  State<CalcuMath> createState() => _CalcuMathState();
}

class _CalcuMathState extends State<CalcuMath> {
  final TextEditingController _montoController = TextEditingController();
  final TextEditingController _tasaController = TextEditingController();
  final TextEditingController _plazoController = TextEditingController();

  String _resultado = '';

  void _calcularPago() {
    final String textoMonto = _montoController.text.trim();
    final String textoTasa = _tasaController.text.trim();
    final String textoPlazo = _plazoController.text.trim();

    // Validaciones
    if (textoMonto.isEmpty || textoTasa.isEmpty || textoPlazo.isEmpty) {
      setState(() {
        _resultado = 'Por favor, completa todos los campos';
      });
      return;
    }

    final double? monto = double.tryParse(textoMonto);
    final double? tasaAnual = double.tryParse(textoTasa);
    final int? plazoAnios = int.tryParse(textoPlazo);

    if (monto == null || tasaAnual == null || plazoAnios == null) {
      setState(() {
        _resultado = 'Por favor, ingresa valores numéricos válidos';
      });
      return;
    }

    final double tasaMensual = (tasaAnual / 100) / 12;
    final int meses = plazoAnios * 12;

    // Fórmula del pago mensual
    final double numerador = tasaMensual * pow((1 + tasaMensual), meses);
    final double denominador = pow((1 + tasaMensual), meses) - 1;
    final double pagoMensual = monto * (numerador / denominador);

    setState(() {
      _resultado = 'Pago mensual: \$${pagoMensual.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora Matemática'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextField(
                  controller: _montoController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Monto del préstamo',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _tasaController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Tasa de interés anual (%)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _plazoController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Plazo en años',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                  onPressed: _calcularPago,
                  child: const Text('Calcular pago mensual'),
                ),
                const SizedBox(height: 30),
                Text(
                  _resultado,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}