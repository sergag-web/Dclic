
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

/// ======================================================
/// 1. CLASSE PRINCIPALE : MONAPPLICATION
/// ======================================================

void main() {
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vos émissions en streaming',
      theme: ThemeData(
        primarySwatch: Colors.amber,
        useMaterial3: true,
      ),
      home: const MapremierePage(),
    );
  }
}

/// ======================================================
/// 2. PAGE D'ACCUEIL : MAPREMIEREPAGE
/// ======================================================

class MapremierePage extends StatefulWidget {
  const MapremierePage({super.key});

  @override
  State<MapremierePage> createState() => _MapremierePageState();
}

class _MapremierePageState extends State<MapremierePage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
        elevation: 2,
        title: const Text(
          'Vos émissions en streaming',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.search),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Recherche des émissions'),
              ),
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Liste des émissions'),
                ),
              );
            },
          ),
        ],
      ),

      // Corps de la page : grille des émissions.
      body: Center(
        child: partieGrilleImage(),
      ),

      // Barre de navigation inférieure.
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.amber[800],
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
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

/// ======================================================
/// 3. IDENTIFICATION D'UNE EMISSION :
/// IDENTIFICATIONSTREAMING
/// ======================================================

class IdentificationStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String NomStream;
  final String ChaineRadio;

  const IdentificationStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.NomStream,
    required this.ChaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AlbumStreaming(
              tagStream: tagStream,
              imageStream: imageStream,
              NomStream: NomStream,
              ChaineRadio: ChaineRadio,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 7,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image de l'émission avec animation Hero.
              Expanded(
                child: Hero(
                  tag: tagStream,
                  child: Image.asset(
                    imageStream,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.amber.shade100,
                        child: const Icon(
                          Icons.radio,
                          size: 55,
                          color: Colors.amber,
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Informations de l'émission.
              Container(
                padding: const EdgeInsets.all(10),
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      NomStream,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.radio,
                          size: 16,
                          color: Colors.amber,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            ChaineRadio,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ======================================================
/// 4. GRILLE RESPONSIVE : PARTIEGRILLEIMAGE
/// ======================================================

class partieGrilleImage extends StatelessWidget {
  partieGrilleImage({super.key});

  // Liste des émissions disponibles.
 
final List<Map<String, String>> emissions = [
  {
    'tag': 'stream_documentaires',
    'image': 'assets/images/documentaires.jpg',
    'nom': 'Documentaires',
    'chaine': 'Radio 4',
  },
  {
    'tag': 'stream_tendances',
    'image': 'assets/images/tendances_mode.jpg',
    'nom': 'Tendances Mode',
    'chaine': 'Radio 6',
  },
  {
    'tag': 'stream_enquetes',
    'image': 'assets/images/enquetes.jpg',
    'nom': 'Enquêtes Criminelles',
    'chaine': 'Radio 2',
  },
  {
    'tag': 'stream_football',
    'image': 'assets/images/football.jpg',
    'nom': 'Match de Foot',
    'chaine': 'Radio 5',
  },
  {
    'tag': 'stream_meteo',
    'image': 'assets/images/meteo.jpg',
    'nom': 'Streaming météo',
    'chaine': 'Radio 1',
  },
  {
    'tag': 'stream_news',
    'image': 'assets/images/news.jpg',
    'nom': 'Que des news',
    'chaine': 'Radio 4',
  },
];


  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      desiredItemWidth: 160,
      minSpacing: 12,
      children: emissions.map((emission) {
        return SizedBox(
          height: 230,
          child: IdentificationStreaming(
            tagStream: emission['tag']!,
            imageStream: emission['image']!,
            NomStream: emission['nom']!,
            ChaineRadio: emission['chaine']!,
          ),
        );
      }).toList(),
    );
  }
}

/// ======================================================
/// 5. PAGE DE DETAILS : ALBUMSTREAMING
/// ======================================================

class AlbumStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String NomStream;
  final String ChaineRadio;

  const AlbumStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.NomStream,
    required this.ChaineRadio,
  });

  // Génération de diffusions aléatoires.
  List<Map<String, dynamic>> genererDiffusions() {
    final random = Random();
    final maintenant = DateTime.now();

    final nomsDiffusions = [
      'Première diffusion',
      'Rediffusion du matin',
      'Émission spéciale',
      'Le grand rendez-vous',
      'Édition du soir',
      'Programme exclusif',
    ];

    return List.generate(6, (index) {
      final date = maintenant.subtract(
        Duration(days: random.nextInt(30)),
      );

      final duree = 20 + random.nextInt(100);

      return {
        'nom': nomsDiffusions[index],
        'date': date,
        'duree': duree,
      };
    });
  }

  // Formatage de la date.
  String formaterDate(DateTime date) {
    final jour = date.day.toString().padLeft(2, '0');
    final mois = date.month.toString().padLeft(2, '0');
    final annee = date.year;

    return '$jour/$mois/$annee';
  }

  @override
  Widget build(BuildContext context) {
    final diffusions = genererDiffusions();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
        title: Text(
          NomStream,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image principale avec animation Hero.
            SizedBox(
              height: 260,
              child: Hero(
                tag: tagStream,
                child: Image.asset(
                  imageStream,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.amber.shade100,
                      child: const Icon(
                        Icons.radio,
                        size: 80,
                        color: Colors.amber,
                      ),
                    );
                  },
                ),
              ),
            ),

            // Informations de l'émission.
            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    NomStream,
                    style: const TextStyle(
                      fontSize: 23,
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
                        ChaineRadio,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.fromLTRB(16, 22, 16, 12),
              child: Text(
                'Historique des diffusions',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Liste des diffusions.
            ...diffusions.map((diffusion) {
              final DateTime date = diffusion['date'];
              final int duree = diffusion['duree'];

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                elevation: 2,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.amber.shade100,
                    child: IconButton(
                      icon: const Icon(
                        Icons.volume_up,
                        color: Colors.black87,
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Diffusion : ${diffusion['nom']}',
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  title: Text(
                    diffusion['nom'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    'Date : ${formaterDate(date)}',
                  ),
                  trailing: Text(
                    '$duree min',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                  ),
                ),
              );
            }),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
