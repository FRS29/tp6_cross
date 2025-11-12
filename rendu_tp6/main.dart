import 'package:flutter/material.dart';
import 'home_page.dart';
import 'person_form.dart';
import 'calculator_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mes Exercices Flutter',
      theme: ThemeData(primarySwatch: Colors.teal),
      // 🔹 Définition des routes
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/formulaire': (context) => const PersonFormPage(),
        '/calculatrice': (context) => const CalculatorPage(),
      },
    );
  }
}
