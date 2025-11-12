class Personne {
  String nom;
  int anneeNaissance;
  String statut;
  bool accepteTermes;

  Personne({
    required this.nom,
    required this.anneeNaissance,
    required this.statut,
    required this.accepteTermes,
  });

  int get age => DateTime.now().year - anneeNaissance;

  @override
  String toString() {
    return 'Nom : $nom\nAnnée : $anneeNaissance\nStatut : $statut\nTermes acceptés : ${accepteTermes ? "Oui" : "Non"}';
  }
}
