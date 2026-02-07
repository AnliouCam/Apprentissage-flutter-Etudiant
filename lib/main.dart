// ============================================================================
// PAGE PRINCIPALE - MENU DES EXERCICES
// ============================================================================
// Cette page affiche un menu permettant de naviguer vers les 4 exercices du TD
// ============================================================================

// Importe la bibliothèque Flutter pour créer des interfaces graphiques
import 'package:flutter/material.dart';

// Importation des fichiers des exercices
import 'exercice1.dart';  // Table de multiplication de 5
import 'exercice2.dart';  // Table de multiplication dynamique
import 'exercice3.dart';  // Mini calculatrice
import 'exercice4.dart';  // Gestion de notes

// ============================================================================
// Fonction principale : point d'entrée de l'application
// ============================================================================
void main() {
  // Lance l'application Flutter et affiche le widget MenuPrincipal
  runApp(const MenuPrincipal());
}

// ============================================================================
// Widget racine de l'application (statique)
// ============================================================================
class MenuPrincipal extends StatelessWidget {
  // Constructeur constant (optimisation Flutter)
  const MenuPrincipal({super.key});

  // Méthode build : décrit l'interface graphique
  @override
  Widget build(BuildContext context) {
    // MaterialApp : configuration générale de l'application
    // C'est le widget de base pour toute application Flutter avec Material Design
    return MaterialApp(
      // Titre de l'application (affiché dans le gestionnaire de tâches)
      title: 'TD1 - Développement Mobile',

      // Thème de l'application (couleurs, styles, etc.)
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),

      // Page d'accueil affichée au lancement
      home: const PageAccueil(),

      // Désactive la bannière de debug en haut à droite
      debugShowCheckedModeBanner: false,
    );
  }
}

// ============================================================================
// Widget représentant la page d'accueil avec la liste des exercices
// ============================================================================
class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold : structure de base d'un écran Flutter
    // Fournit AppBar (barre du haut), Body (corps), etc.
    return Scaffold(
      // ========================================================================
      // APPBAR : Barre supérieure de l'application
      // ========================================================================
      appBar: AppBar(
        // Titre affiché dans la barre
        title: const Text('TD1 - Menu Principal'),
        // Centre le titre
        centerTitle: true,
      ),

      // ========================================================================
      // BODY : Corps de l'écran
      // ========================================================================
      body: Padding(
        padding: const EdgeInsets.all(16.0),

        // Column : Organise les widgets verticalement
        child: Column(
          // Centre le contenu verticalement
          mainAxisAlignment: MainAxisAlignment.center,
          // Étend la colonne sur toute la largeur
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            // ==============================================================
            // TITRE DE BIENVENUE
            // ==============================================================
            const Text(
              'Bienvenue !',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 10),

            // ==============================================================
            // SOUS-TITRE
            // ==============================================================
            const Text(
              'Choisissez un exercice',
              style: TextStyle(
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),

              // ==============================================================
              // BOUTON EXERCICE 1 : Table de multiplication de 5
              // ==============================================================
              _buildExerciceButton(
                context,
                numeroExercice: '1',
                titre: 'Table de multiplication de 5',
                description: 'Affiche la table de 5 × 1 à 5 × 10',
                // Navigation vers l'exercice 1 au clic
                onTap: () {
                  // Navigator.push : Permet de naviguer vers une nouvelle page
                  // context : Le contexte actuel de l'application
                  // MaterialPageRoute : Route avec animation de transition
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Exercice1(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 15),

              // ==============================================================
              // BOUTON EXERCICE 2 : Table de multiplication dynamique
              // ==============================================================
              _buildExerciceButton(
                context,
                numeroExercice: '2',
                titre: 'Table de multiplication dynamique',
                description: 'Entrez un nombre et affichez sa table',
                // Navigation vers l'exercice 2 au clic
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Exercice2(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 15),

              // ==============================================================
              // BOUTON EXERCICE 3 : Mini Calculatrice
              // ==============================================================
              _buildExerciceButton(
                context,
                numeroExercice: '3',
                titre: 'Mini Calculatrice',
                description: 'Calculatrice simple (+, -, ×, ÷)',
                // Navigation vers l'exercice 3 au clic
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Exercice3(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 15),

              // ==============================================================
              // BOUTON EXERCICE 4 : Gestion de notes
              // ==============================================================
              _buildExerciceButton(
                context,
                numeroExercice: '4',
                titre: 'Gestion de notes',
                description: 'Ajouter, afficher, calculer moyenne et mention',
                // Navigation vers l'exercice 4 au clic
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Exercice4(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
    );
  }

  // ==========================================================================
  // FONCTION HELPER : Construction d'un bouton d'exercice
  // ==========================================================================

  Widget _buildExerciceButton(
    BuildContext context, {
    required String numeroExercice,
    required String titre,
    required String description,
    required VoidCallback onTap,
  }) {
    return Container(
      // Bordure simple autour du bouton
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
      ),

      // InkWell : Rend le conteneur cliquable
      child: InkWell(
        // Action à effectuer au clic
        onTap: onTap,

        // Contenu du bouton
        child: Padding(
          padding: const EdgeInsets.all(16.0),

          // Column : Organise les éléments verticalement
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Numéro de l'exercice
              Text(
                'Exercice $numeroExercice',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              // Titre de l'exercice
              Text(
                titre,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              // Description de l'exercice
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
