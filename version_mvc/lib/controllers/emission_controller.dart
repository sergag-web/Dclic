
import 'package:flutter/foundation.dart';

import '../models/emission.dart';
import '../models/diffusion.dart';
import '../models/diffusion_generator.dart';

/// Contrôleur principal de l'application.
///
/// Il coordonne les données des émissions et les actions
/// effectuées par les vues.
class EmissionController {
  // Liste privée contenant les émissions.
  final List<Emission> _emissions = [];

  // Liste observable permettant à la vue de suivre les changements.
  final ValueNotifier<List<Emission>> emissionsNotifier =
      ValueNotifier<List<Emission>>([]);

  /// Charge les émissions de démonstration.
  void loadEmissions() {
    _emissions.clear();

    _emissions.addAll([
      const Emission(
        id: 1,
        nom: 'Documentaires',
        chaine: 'Radio 4',
        imagePath: 'assets/images/documentaires.jpg',
      ),
      const Emission(
        id: 2,
        nom: 'Tendances Mode',
        chaine: 'Radio 6',
        imagePath: 'assets/images/tendances_mode.jpg',
      ),
      const Emission(
        id: 3,
        nom: 'Enquêtes Criminelles',
        chaine: 'Radio 2',
        imagePath: 'assets/images/enquetes.jpg',
      ),
      const Emission(
        id: 4,
        nom: 'Match de Foot',
        chaine: 'Radio 5',
        imagePath: 'assets/images/football.jpg',
      ),
      const Emission(
        id: 5,
        nom: 'Streaming Météo',
        chaine: 'Radio 1',
        imagePath: 'assets/images/meteo.jpg',
      ),
      const Emission(
        id: 6,
        nom: 'Que des news',
        chaine: 'Radio 4',
        imagePath: 'assets/images/news.jpg',
      ),
    ]);

    // Actualise les données observables par la vue.
    emissionsNotifier.value = List.unmodifiable(_emissions);
  }

  /// Retourne la liste des émissions.
  List<Emission> getEmissions() {
    return List.unmodifiable(_emissions);
  }

  /// Retourne l'émission sélectionnée par l'utilisateur.
  ///
  /// La navigation sera effectuée par la vue,
  /// et non directement par le contrôleur.
  Emission onEmissionSelected(Emission emission) {
    return emission;
  }

  /// Génère les diffusions d'une émission.
  List<Diffusion> getDiffusions(Emission emission) {
    return DiffusionGenerator.genererDiffusions();
  }

  /// Libère les ressources du notifier.
  void dispose() {
    emissionsNotifier.dispose();
  }
}
