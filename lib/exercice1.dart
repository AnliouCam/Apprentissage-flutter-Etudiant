// Importe la bibliothèque Flutter pour créer des interfaces graphiques
import 'package:flutter/material.dart';

// Fonction principale : point d'entrée de l'application
void main() {
  // Lance l'application Flutter et affiche le widget MyApp
  runApp(const MyApp());
}

// Widget racine de l'application (statique)
class MyApp extends StatelessWidget {
  // Constructeur constant (optimisation Flutter)
  const MyApp({super.key});

  // Méthode build : décrit l'interface graphique
  @override
  Widget build(BuildContext context) {
    // MaterialApp : configuration générale de l'application
    return MaterialApp(
      // Page d'accueil affichée au lancement
      home: const MyHomePage(),
    );
  }
}

// Widget représentant l'écran principal
class MyHomePage extends StatelessWidget {
  // Constructeur constant
  const MyHomePage({super.key});

  // Construction de l'interface de la page
  @override
  Widget build(BuildContext context) {
    // Scaffold : structure de base d'un écran Flutter
    return Scaffold(
      // Barre supérieure de l'application
      appBar: AppBar(
        // Titre affiché dans la barre
        title: const Text("Table de multiplication de 5"),
        // Centre le titre
        centerTitle: true,
      ),
      // Corps de l'écran
      body: Center(
        // Centre le contenu au milieu de l'écran
        child: Column(
          // Aligne les éléments verticalement au centre
          mainAxisAlignment: MainAxisAlignment.center,
          // Liste des widgets enfants de la colonne
          children: List.generate(
            10, // Nombre de lignes à générer (1 à 10)
            (index) {
              // index commence à 0 → on ajoute 1
              int i = index + 1;
              // Widget Text pour afficher une ligne de la table
              return Text(
                // Texte affiché avec calcul de la multiplication
                "5 x $i = ${5 * i}",
                // Style du texte (taille)
                style: const TextStyle(fontSize: 18),
              );
            },
          ),
        ),
      ),
    );
  }
}

// Widget utilisé pour la navigation depuis le menu principal
class Exercice1 extends StatelessWidget {
  const Exercice1({super.key});

  @override
  Widget build(BuildContext context) {
    return const MyHomePage();
  }
}
