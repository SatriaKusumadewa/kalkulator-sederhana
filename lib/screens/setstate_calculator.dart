import 'package:flutter/material.dart';

class CalculatorSetState extends StatefulWidget {
  const CalculatorSetState({super.key});

  @override
  State<CalculatorSetState> createState() => _CalculatorSetStateState();
}

class _CalculatorSetStateState extends State<CalculatorSetState> {
  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();
  double result = 0;

  void hitung(String operator) {
    double a = double.tryParse(num1.text) ?? 0;
    double b = double.tryParse(num2.text) ?? 0;

    setState(() {
      if (operator == "+") result = a + b;
      if (operator == "-") result = a - b;
      if (operator == "×") result = a * b;
      if (operator == "÷") result = b != 0 ? a / b : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator SetState")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: num1,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Bilangan 1"),
            ),
            TextField(
              controller: num2,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Bilangan 2"),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(onPressed: () => hitung("+"), child: const Text("+")),
                ElevatedButton(onPressed: () => hitung("-"), child: const Text("-")),
                ElevatedButton(onPressed: () => hitung("×"), child: const Text("×")),
                ElevatedButton(onPressed: () => hitung("÷"), child: const Text("÷")),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              "Hasil: $result",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
