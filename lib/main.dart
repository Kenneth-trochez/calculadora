import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Ken3000',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CalculadoraPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculadoraPage extends StatefulWidget {
  const CalculadoraPage({super.key});

  @override
  State<CalculadoraPage> createState() => _CalculadoraPageState();
}

class _CalculadoraPageState extends State<CalculadoraPage> {
  final TextEditingController _num1Controller = TextEditingController();
  final TextEditingController _num2Controller = TextEditingController();
  String _resultado = '';

  void _calcular(String operacion) {
    final String texto1 = _num1Controller.text.trim();
    final String texto2 = _num2Controller.text.trim();

    // Validación: comprobar si hay valores numéricos válidos
    if (texto1.isEmpty || texto2.isEmpty) {
      setState(() {
        _resultado = 'Por favor ingresa ambos números';
      });
      return;
    }

    final double? num1 = double.tryParse(texto1);
    final double? num2 = double.tryParse(texto2);

    if (num1 == null || num2 == null) {
      setState(() {
        _resultado = 'Por favor ingresa solo números válidos';
      });
      return;
    }

    double res = 0;

    switch (operacion) {
      case '+':
        res = num1 + num2;
        break;
      case '-':
        res = num1 - num2;
        break;
      case '×':
        res = num1 * num2;
        break;
      case '÷':
        if (num2 == 0) {
          setState(() {
            _resultado = 'No se puede dividir entre 0';
          });
          return;
        }
        res = num1 / num2;
        break;
    }

    setState(() {
      _resultado = 'Resultado: $res';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora Ken3000'),
        backgroundColor: Colors.blueAccent.shade700,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.indigo, Colors.black87],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ====== Fila principal (TextFields + botones) ======
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- TextFields ---
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          TextField(
                            controller: _num1Controller,
                            keyboardType: TextInputType.number,
                            style: const TextStyle(color: Colors.white, fontSize: 18),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.blueGrey.shade800,
                              labelText: 'Número 1',
                              labelStyle: const TextStyle(color: Colors.white70),
                              prefixIcon: const Icon(Icons.looks_one, color: Colors.white70),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: const BorderSide(color: Colors.white24, width: 1.5),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: const BorderSide(color: Colors.cyanAccent, width: 2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          TextField(
                            controller: _num2Controller,
                            keyboardType: TextInputType.number,
                            style: const TextStyle(color: Colors.white, fontSize: 18),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.blueGrey.shade800,
                              labelText: 'Número 2',
                              labelStyle: const TextStyle(color: Colors.white70),
                              prefixIcon: const Icon(Icons.looks_two, color: Colors.white70),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: const BorderSide(color: Colors.white24, width: 1.5),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: const BorderSide(color: Colors.cyanAccent, width: 2),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    // --- Botones verticales ---
                    Column(
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(60, 50),
                          ),
                          onPressed: () => _calcular('+'),
                          child: const Text('+', style: TextStyle(fontSize: 20)),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(60, 50),
                          ),
                          onPressed: () => _calcular('-'),
                          child: const Text('-', style: TextStyle(fontSize: 20)),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(60, 50),
                          ),
                          onPressed: () => _calcular('×'),
                          child: const Text('×', style: TextStyle(fontSize: 20)),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(60, 50),
                          ),
                          onPressed: () => _calcular('÷'),
                          child: const Text('÷', style: TextStyle(fontSize: 20)),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                // ====== Resultado ======
                Text(
                  _resultado,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.cyanAccent,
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
