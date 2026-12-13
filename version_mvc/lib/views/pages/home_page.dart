
import 'package:flutter/material.dart';
import 'detail_page.dart';

import '../../controllers/emission_controller.dart';
import '../../models/emission.dart';
import '../widgets/grille_emissions.dart';

/// Écran principal de l'application.
class HomePage extends StatefulWidget {
  final EmissionController controller;

  const HomePage({
    super.key,
    required this.controller,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Index de l'élément sélectionné dans la navigation inférieure.
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    // Demande au contrôleur de charger les émissions.
    widget.controller.loadEmissions();
  }

  /// Gère la sélection dans la navigation inférieure.
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  /// Affiche un message pour les fonctions non encore implémentées.
  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre supérieure.
      appBar: AppBar(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
        elevation: 2,

        leading: IconButton(
          icon: const Icon(Icons.search),
          tooltip: 'Recherche',
          onPressed: () {
            _showMessage('La recherche sera disponible prochainement.');
          },
        ),

        title: const Text(
          'Vos émissions en streaming',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),

        centerTitle: true,

        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            tooltip: 'Liste',
            onPressed: () {
              _showMessage('Affichage en liste prochainement.');
            },
          ),
        ],
      ),

      // Corps principal.
      body: Center(
        child: ValueListenableBuilder<List<Emission>>(
          valueListenable: widget.controller.emissionsNotifier,

          builder: (context, emissions, child) {
            if (emissions.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            return GrilleEmissions(
              emissions: emissions,
             
onTap: (emission) {
  final emissionSelectionnee =
      widget.controller.onEmissionSelected(emission);

  final diffusions =
      widget.controller.getDiffusions(emissionSelectionnee);

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => DetailPage(
        emission: emissionSelectionnee,
        diffusions: diffusions,
      ),
    ),
  );
},

            );
          },
        ),
      ),

      // Navigation inférieure.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Recherche',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
