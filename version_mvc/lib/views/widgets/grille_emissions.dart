
import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

import '../../models/emission.dart';
import 'carte_emission.dart';

/// Grille responsive affichant les émissions.
class GrilleEmissions extends StatelessWidget {
  final List<Emission> emissions;
  final ValueChanged<Emission> onTap;

  const GrilleEmissions({
    super.key,
    required this.emissions,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      // Largeur souhaitée pour chaque carte.
      desiredItemWidth: 160,

      // Espacement minimal entre les cartes.
      minSpacing: 12,

      // Liste des cartes à afficher.
      children: emissions.map((emission) {
        return SizedBox(
          height: 230,
          child: CarteEmission(
            emission: emission,
            onTap: () => onTap(emission),
          ),
        );
      }).toList(),
    );
  }
}
