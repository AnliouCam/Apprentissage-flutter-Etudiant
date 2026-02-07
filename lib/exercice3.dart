// ============================================================================
// EXERCICE 3 : MINI CALCULATRICE
// ============================================================================
// Objectif : Créer une calculatrice simple permettant d'effectuer
//            les 4 opérations de base (+, -, ×, ÷)
// ============================================================================

// Importe la bibliothèque Flutter pour créer des interfaces graphiques
import 'package:flutter/material.dart';

// ============================================================================
// Widget principal de l'exercice 3
// ============================================================================
class Exercice3 extends StatelessWidget {
  const Exercice3({super.key});

  @override
  Widget build(BuildContext context) {
    // Retourne directement la page de la calculatrice
    return const PageCalculatrice();
  }
}

// ============================================================================
// Widget StatefulWidget : PageCalculatrice
// ============================================================================
// StatefulWidget : Widget qui peut changer d'état (valeurs dynamiques)
// Utilisé ici car les nombres saisis et le résultat changent
// ============================================================================
class PageCalculatrice extends StatefulWidget {
  const PageCalculatrice({super.key});

  @override
  _PageCalculatriceState createState() => _PageCalculatriceState();
}

// ============================================================================
// Classe d'état associée à PageCalculatrice
// ============================================================================
// Cette classe contient toutes les variables et méthodes qui gèrent
// les changements d'état de la calculatrice
// ============================================================================
class _PageCalculatriceState extends State<PageCalculatrice> {

  // --------------------------------------------------------------------------
  // VARIABLES D'ÉTAT
  // --------------------------------------------------------------------------

  // TextEditingController : Permet de récupérer et contrôler le texte
  // saisi dans un TextField
  TextEditingController nombre1Controller = TextEditingController();
  TextEditingController nombre2Controller = TextEditingController();

  // Variable qui stocke le résultat à afficher
  String resultat = '';

  // --------------------------------------------------------------------------
  // MÉTHODES POUR LES OPÉRATIONS MATHÉMATIQUES
  // --------------------------------------------------------------------------

  /// Fonction pour effectuer l'addition
  /// Récupère les deux nombres, les additionne et affiche le résultat
  void addition() {
    // Récupère le texte du premier champ et le convertit en nombre décimal
    double num1 = double.parse(nombre1Controller.text);
    // Récupère le texte du deuxième champ et le convertit en nombre décimal
    double num2 = double.parse(nombre2Controller.text);

    // setState() : Indique à Flutter que l'état a changé
    // Flutter va automatiquement reconstruire l'interface
    setState(() {
      // Calcule la somme et stocke le résultat dans la variable
      resultat = 'Résultat: ${num1 + num2}';
    });
  }

  /// Fonction pour effectuer la soustraction
  /// Récupère les deux nombres, les soustrait et affiche le résultat
  void soustraction() {
    double num1 = double.parse(nombre1Controller.text);
    double num2 = double.parse(nombre2Controller.text);
    setState(() {
      // Calcule la différence
      resultat = 'Résultat: ${num1 - num2}';
    });
  }

  /// Fonction pour effectuer la multiplication
  /// Récupère les deux nombres, les multiplie et affiche le résultat
  void multiplication() {
    double num1 = double.parse(nombre1Controller.text);
    double num2 = double.parse(nombre2Controller.text);
    setState(() {
      // Calcule le produit
      resultat = 'Résultat: ${num1 * num2}';
    });
  }

  /// Fonction pour effectuer la division
  /// Récupère les deux nombres, les divise et affiche le résultat
  /// Gère le cas spécial de la division par zéro
  void division() {
    double num1 = double.parse(nombre1Controller.text);
    double num2 = double.parse(nombre2Controller.text);
    setState(() {
      // Vérifie si le diviseur est zéro (division impossible)
      if (num2 == 0) {
        resultat = 'Erreur: Division par zéro';
      } else {
        // Calcule le quotient
        resultat = 'Résultat: ${num1 / num2}';
      }
    });
  }

  /// Fonction pour effacer tous les champs
  /// Réinitialise les champs de saisie et le résultat
  void effacer() {
    setState(() {
      // Vide le premier champ de texte
      nombre1Controller.clear();
      // Vide le deuxième champ de texte
      nombre2Controller.clear();
      // Réinitialise le résultat
      resultat = '';
    });
  }

  // --------------------------------------------------------------------------
  // MÉTHODE BUILD : CONSTRUCTION DE L'INTERFACE
  // --------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    // Scaffold : Structure de base d'un écran Flutter
    // Fournit : AppBar (barre du haut), Body (corps), Drawer (menu latéral), etc.
    return Scaffold(
      // ========================================================================
      // APPBAR : Barre supérieure de l'application
      // ========================================================================
      appBar: AppBar(
        title: const Text('Mini Calculatrice'),
        centerTitle: true,
      ),

      // ========================================================================
      // BODY : Corps principal de l'écran
      // ========================================================================
      body: Padding(
        // Padding : Ajoute des marges intérieures autour du contenu
        padding: const EdgeInsets.all(20.0),

        // Column : Organise les widgets verticalement (les uns au-dessus des autres)
        child: Column(
          // Centre les éléments verticalement
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // ==================================================================
            // CHAMP DE SAISIE 1 : Premier nombre
            // ==================================================================
            TextField(
              // Associe ce champ au contrôleur du premier nombre
              controller: nombre1Controller,
              // Affiche un clavier numérique sur mobile
              keyboardType: TextInputType.number,
              // InputDecoration : Définit l'apparence du champ
              decoration: const InputDecoration(
                // Texte indicatif qui s'affiche au-dessus du champ
                labelText: 'Premier nombre',
              ),
            ),

            // Espace vertical de 20 pixels
            const SizedBox(height: 20),

            // ==================================================================
            // CHAMP DE SAISIE 2 : Deuxième nombre
            // ==================================================================
            TextField(
              controller: nombre2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Deuxième nombre',
              ),
            ),

            const SizedBox(height: 30),

            // ==================================================================
            // BOUTONS DES OPÉRATIONS : Rangés horizontalement
            // ==================================================================
            // Row : Organise les widgets horizontalement (côte à côte)
            Row(
              // Espace les boutons de manière égale
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Bouton Addition
                ElevatedButton(
                  // Fonction appelée au clic
                  onPressed: addition,
                  child: const Text('+'),
                ),
                // Bouton Soustraction
                ElevatedButton(
                  onPressed: soustraction,
                  child: const Text('-'),
                ),
                // Bouton Multiplication
                ElevatedButton(
                  onPressed: multiplication,
                  child: const Text('×'),
                ),
                // Bouton Division
                ElevatedButton(
                  onPressed: division,
                  child: const Text('÷'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ==================================================================
            // BOUTON EFFACER : Pour réinitialiser la calculatrice
            // ==================================================================
            ElevatedButton(
              onPressed: effacer,
              child: const Text('Effacer'),
            ),

            const SizedBox(height: 30),

            // ==================================================================
            // AFFICHAGE DU RÉSULTAT
            // ==================================================================
            Text(
              // Affiche la valeur de la variable 'resultat'
              resultat,
              // Style du texte
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
