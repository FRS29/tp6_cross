import 'package:flutter/material.dart';
import 'personne.dart';

class PersonFormPage extends StatefulWidget {
  const PersonFormPage({Key? key}) : super(key: key);

  @override
  State<PersonFormPage> createState() => _PersonFormPageState();
}

class _PersonFormPageState extends State<PersonFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? _nom;
  String? _anneeStr;
  String? _status;
  bool _acceptTerms = false;

  String? _validateNom(String? value) {
    if (value == null || value.trim().isEmpty) return 'Veuillez saisir un nom';
    if (value.trim().length < 3) return 'Le nom doit contenir au moins 3 caractères';
    return null;
  }

  String? _validateAnnee(String? value) {
    if (value == null || value.trim().isEmpty) return 'Veuillez saisir une année de naissance';
    int? annee = int.tryParse(value.trim());
    if (annee == null) return 'Entrez une année valide';
    if (annee < 1900 || annee > DateTime.now().year) return 'Année entre 1900 et ${DateTime.now().year}';
    return null;
  }

  void _onAfficher() {
    final form = _formKey.currentState;
    if (form == null) return;
    if (!form.validate()) return;
    form.save();

    if (!_acceptTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vous devez accepter les termes.')),
      );
      return;
    }

    final p = Personne(
      nom: _nom!.trim(),
      anneeNaissance: int.parse(_anneeStr!.trim()),
      statut: _status ?? 'Non précisé',
      accepteTermes: _acceptTerms,
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Informations de la Personne'),
        content: Text(p.toString()),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Fermer')),
        ],
      ),
    );
  }

  void _onClear() {
    setState(() {
      _formKey.currentState?.reset();
      _nom = null;
      _anneeStr = null;
      _status = null;
      _acceptTerms = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Formulaire Personne')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                initialValue: _nom,
                decoration: const InputDecoration(labelText: 'Nom', border: OutlineInputBorder()),
                validator: _validateNom,
                onSaved: (v) => _nom = v,
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _anneeStr,
                decoration: const InputDecoration(labelText: 'Année de naissance', border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                validator: _validateAnnee,
                onSaved: (v) => _anneeStr = v,
              ),
              const SizedBox(height: 16),
              const Text('Statut :'),
              RadioListTile<String>(
                title: const Text('Célibataire'),
                value: 'Célibataire',
                groupValue: _status,
                onChanged: (v) => setState(() => _status = v),
              ),
              RadioListTile<String>(
                title: const Text('Marié(e)'),
                value: 'Marié(e)',
                groupValue: _status,
                onChanged: (v) => setState(() => _status = v),
              ),
              CheckboxListTile(
                title: const Text('J\'accepte les termes & conditions'),
                value: _acceptTerms,
                onChanged: (v) => setState(() => _acceptTerms = v ?? false),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(onPressed: _onAfficher, child: const Text('Afficher')),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(onPressed: _onClear, child: const Text('Clear')),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
