import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';

class CalculatorProviderScreen extends StatefulWidget {
  const CalculatorProviderScreen({super.key});

  @override
  State<CalculatorProviderScreen> createState() =>
      _CalculatorProviderScreenState();
}

class _CalculatorProviderScreenState extends State<CalculatorProviderScreen> {
  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CalculatorProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator Provider")),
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
                ElevatedButton(
                    onPressed: () => provider.calculate(
                        double.tryParse(num1.text) ?? 0,
                        double.tryParse(num2.text) ?? 0,
                        "+"),
                    child: const Text("+")),
                ElevatedButton(
                    onPressed: () => provider.calculate(
                        double.tryParse(num1.text) ?? 0,
                        double.tryParse(num2.text) ?? 0,
                        "-"),
                    child: const Text("-")),
                ElevatedButton(
                    onPressed: () => provider.calculate(
                        double.tryParse(num1.text) ?? 0,
                        double.tryParse(num2.text) ?? 0,
                        "×"),
                    child: const Text("×")),
                ElevatedButton(
                    onPressed: () => provider.calculate(
                        double.tryParse(num1.text) ?? 0,
                        double.tryParse(num2.text) ?? 0,
                        "÷"),
                    child: const Text("÷")),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              "Hasil: ${provider.result}",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
