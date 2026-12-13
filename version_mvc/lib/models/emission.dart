
/// Modèle représentant une émission de streaming.
///
/// Cette classe contient uniquement les données d'une émission.
/// Elle ne dépend d'aucun widget Flutter.
class Emission {
  // Identifiant unique de l'émission.
  final int id;

  // Nom de l'émission.
  final String nom;

  // Nom de la chaîne radio.
  final String chaine;

  // Chemin de l'image de l'émission.
  final String imagePath;

  /// Constructeur de la classe Emission.
  const Emission({
    required this.id,
    required this.nom,
    required this.chaine,
    required this.imagePath,
  });
}
