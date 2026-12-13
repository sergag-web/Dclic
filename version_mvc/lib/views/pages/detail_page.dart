
import 'package:flutter/material.dart';

import '../../models/emission.dart';
import '../../models/diffusion.dart';

/// Page affichant les détails d'une émission.
class DetailPage extends StatelessWidget {
  final Emission emission;
  final List<Diffusion> diffusions;

  const DetailPage({
    super.key,
    required this.emission,
    required this.diffusions,
  });

  /// Formate la date pour faciliter sa lecture.
  String _formatDate(DateTime date) {
    final jour = date.day.toString().padLeft(2, '0');
    final mois = date.month.toString().padLeft(2, '0');
    final annee = date.year;

    final heure = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');

    return '$jour/$mois/$annee à $heure:$minute';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text('Détails de l\'émission'),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image avec animation Hero.
            Hero(
              tag: 'emission-${emission.id}',
              child: Image.asset(
                emission.imagePath,
                width: double.infinity,
                height: 240,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 240,
                    width: double.infinity,
                    color: Colors.grey.shade300,
                    child: const Icon(
                      Icons.play_circle_outline,
                      size: 80,
                    ),
                  );
                },
              ),
            ),

            // Informations principales.
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    emission.nom,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(
                        Icons.radio,
                        color: Colors.amber,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        emission.chaine,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'Programmes de diffusion',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Liste des diffusions reçues du contrôleur.
                  if (diffusions.isEmpty)
                    const Center(
                      child: Text('Aucune diffusion disponible.'),
                    )
                  else
                    ...diffusions.map((diffusion) {
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        elevation: 2,
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.amber.shade100,
                            child: const Icon(
                              Icons.volume_up,
                              color: Colors.black87,
                            ),
                          ),

                          title: Text(
                            'Diffusion ${diffusion.id}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          subtitle: Text(
                            '${_formatDate(diffusion.date)}\n'
                            'Durée : ${diffusion.duree} minutes',
                          ),

                          isThreeLine: true,
                        ),
                      );
                    }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
