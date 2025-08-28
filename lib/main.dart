import 'package:flutter/material.dart';

void main(){
  runApp(const MaterialApp(
    home: Counter()
  ));
}

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int contador = 0;

  void incrementar() {
    setState(() {
      contador++;
    });
  }

  void decrementar() {
    setState(() {
      if (contador > 0) {
        contador--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Controle de pessoas"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Pessoas no prédio:", style: TextStyle(fontSize: 20)),
            Text(
              '$contador',
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: incrementar,
                  child: const Text("Entrada"),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: decrementar,
                  child: const Text("Saída"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
