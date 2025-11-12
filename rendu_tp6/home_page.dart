import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil - Mes Exercices Flutter'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Bienvenue 👋\nChoisissez un exercice à ouvrir :',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22),
              ),
              const SizedBox(height: 40),

              // 🔹 Bouton vers Formulaire Personne
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/formulaire');
                },
                icon: const Icon(Icons.person),
                label: const Text('Formulaire Personne'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Bouton vers Calculatrice
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/calculatrice');
                },
                icon: const Icon(Icons.calculate),
                label: const Text('Calculatrice'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
