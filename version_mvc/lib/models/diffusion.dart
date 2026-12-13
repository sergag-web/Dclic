
/// Modèle représentant une diffusion d'une émission.
class Diffusion {
  // Identifiant de la diffusion.
  final int id;

  // Date et heure de la diffusion.
  final DateTime date;

  // Durée de la diffusion en minutes.
  final int duree;

  /// Constructeur de la classe Diffusion.
  const Diffusion({
    required this.id,
    required this.date,
    required this.duree,
  });
}
