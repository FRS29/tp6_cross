import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({Key? key}) : super(key: key);

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _num1Controller = TextEditingController();
  final TextEditingController _num2Controller = TextEditingController();
  String _result = "";

  void _calculate(String operation) {
    final text1 = _num1Controller.text;
    final text2 = _num2Controller.text;

    if (text1.isEmpty || text2.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez saisir deux nombres.")),
      );
      return;
    }

    double num1 = double.tryParse(text1) ?? 0;
    double num2 = double.tryParse(text2) ?? 0;
    double result = 0;

    switch (operation) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case '*':
        result = num1 * num2;
        break;
      case '/':
        if (num2 == 0) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Division par zéro interdite.")),
          );
          return;
        }
        result = num1 / num2;
        break;
    }

    setState(() {
      _result = "Résultat : $result";
    });
  }

  void _clearFields() {
    setState(() {
      _num1Controller.clear();
      _num2Controller.clear();
      _result = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculatrice")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _num1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Premier nombre",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _num2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Deuxième nombre",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton(onPressed: () => _calculate('+'), child: const Text("+")),
                ElevatedButton(onPressed: () => _calculate('-'), child: const Text("-")),
                ElevatedButton(onPressed: () => _calculate('*'), child: const Text("*")),
                ElevatedButton(onPressed: () => _calculate('/'), child: const Text("/")),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _clearFields,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              child: const Text("Effacer"),
            ),
            const SizedBox(height: 30),
            Text(
              _result,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
