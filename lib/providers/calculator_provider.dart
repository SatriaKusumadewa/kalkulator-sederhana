import 'package:flutter/material.dart';

class CalculatorProvider extends ChangeNotifier {
  double result = 0;

  void calculate(double a, double b, String operator) {
    if (operator == "+") result = a + b;
    if (operator == "-") result = a - b;
    if (operator == "×") result = a * b;
    if (operator == "÷") result = b != 0 ? a / b : 0;

    notifyListeners();
  }
}
