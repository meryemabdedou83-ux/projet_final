class Profil {
  const Profil({
    required this.nom,
    required this.prenom,
    required this.courriel,
  });

  final String nom;
  final String prenom;
  final String courriel;

  String get nomComplet => '$prenom $nom';
}