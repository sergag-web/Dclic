
import 'package:flutter/material.dart';

import 'controllers/emission_controller.dart';
import 'views/pages/home_page.dart';

/// Point d'entrée de l'application.
void main() {
  runApp(const MonApplication());
}

/// Classe principale de l'application.
class MonApplication extends StatefulWidget {
  const MonApplication({super.key});

  @override
  State<MonApplication> createState() => _MonApplicationState();
}

class _MonApplicationState extends State<MonApplication> {
  // Création du contrôleur central.
  late final EmissionController controller;

  @override
  void initState() {
    super.initState();
    controller = EmissionController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Émissions en streaming',

      // Définition du thème.
      theme: ThemeData(
        primarySwatch: Colors.amber,
        useMaterial3: true,
      ),

      // Écran principal.
      home: HomePage(
        controller: controller,
      ),
    );
  }
}
