
import 'dart:math';

import 'diffusion.dart';

/// Génère aléatoirement les diffusions d'une émission.
class DiffusionGenerator {
  static final Random _random = Random();

  /// Génère une liste de diffusions.
  static List<Diffusion> genererDiffusions({
    int nombre = 5,
  }) {
    return List.generate(nombre, (index) {
      final date = DateTime.now().add(
        Duration(days: _random.nextInt(30)),
      );

      return Diffusion(
        id: index + 1,
        date: date,
        duree: 20 + _random.nextInt(41),
      );
    });
  }
}
