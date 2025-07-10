class User {
  final String email;
  final String nom;
  final String prenom;
  final DateTime dateNaissance;
  final String genre;
  final String taillePull;
  final String pays;
  final String etat;
  final String ville;

  User({
    required this.email,
    required this.nom,
    required this.prenom,
    required this.dateNaissance,
    required this.genre,
    required this.taillePull,
    required this.pays,
    required this.etat,
    required this.ville,
  });

// Ajouter toJson, fromJson, validation, etc. si besoin
}
