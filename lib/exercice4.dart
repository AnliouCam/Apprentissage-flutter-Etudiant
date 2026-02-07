// ============================================================================
// EXERCICE 4 : GESTION DE NOTES
// ============================================================================
// Objectif : Créer une application de gestion de notes permettant de :
//   - Saisir une note (0 à 20)
//   - Ajouter la note à une liste
//   - Afficher toutes les notes
//   - Calculer et afficher la moyenne
//   - Afficher une mention selon la moyenne
//   - Supprimer une note (par item)
//   - Réinitialiser toutes les notes
// ============================================================================

// Importe la bibliothèque Flutter pour créer des interfaces graphiques
import 'package:flutter/material.dart';

// ============================================================================
// Widget principal de l'exercice 4
// ============================================================================
class Exercice4 extends StatelessWidget {
  const Exercice4({super.key});

  @override
  Widget build(BuildContext context) {
    // Retourne directement la page de gestion des notes
    return const PageGestionNotes();
  }
}

// ============================================================================
// Widget StatefulWidget : PageGestionNotes
// ============================================================================
// StatefulWidget : Widget qui peut changer d'état
// Utilisé ici car la liste des notes, la moyenne et la mention changent
// ============================================================================
class PageGestionNotes extends StatefulWidget {
  const PageGestionNotes({super.key});

  @override
  _PageGestionNotesState createState() => _PageGestionNotesState();
}

// ============================================================================
// Classe d'état associée à PageGestionNotes
// ============================================================================
class _PageGestionNotesState extends State<PageGestionNotes> {

  // --------------------------------------------------------------------------
  // VARIABLES D'ÉTAT
  // --------------------------------------------------------------------------

  // TextEditingController : Permet de récupérer et contrôler le texte saisi
  TextEditingController noteController = TextEditingController();

  // Liste pour stocker toutes les notes saisies
  // List<double> signifie "une liste qui contient des nombres décimaux"
  List<double> listeNotes = [];

  // Variable pour stocker la moyenne calculée
  double moyenne = 0.0;

  // Variable pour stocker la mention (Très bien, Bien, Assez bien, etc.)
  String mention = '';

  // --------------------------------------------------------------------------
  // MÉTHODES DE GESTION DES NOTES
  // --------------------------------------------------------------------------

  /// Fonction pour ajouter une note à la liste
  /// Vérifie que la note est entre 0 et 20 avant de l'ajouter
  void ajouterNote() {
    // Récupère le texte saisi et le convertit en nombre décimal
    double note = double.parse(noteController.text);

    // Vérifie que la note est valide (entre 0 et 20)
    if (note >= 0 && note <= 20) {
      // setState() : Indique à Flutter que l'état a changé
      setState(() {
        // Ajoute la note à la liste
        listeNotes.add(note);
        // Vide le champ de saisie après l'ajout
        noteController.clear();
        // Recalcule la moyenne et la mention avec les nouvelles notes
        calculerMoyenne();
      });
    } else {
      // Affiche un message d'erreur si la note n'est pas valide
      // SnackBar : Petit message qui s'affiche en bas de l'écran
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('La note doit être entre 0 et 20 !'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  /// Fonction pour calculer la moyenne de toutes les notes
  /// Calcule également la mention correspondante
  void calculerMoyenne() {
    // Vérifie qu'il y a au moins une note dans la liste
    if (listeNotes.isEmpty) {
      // Si la liste est vide, moyenne = 0 et pas de mention
      moyenne = 0.0;
      mention = '';
      return; // Sort de la fonction
    }

    // Calcule la somme de toutes les notes
    // .reduce() parcourt la liste et additionne tous les éléments
    double somme = listeNotes.reduce((a, b) => a + b);

    // Calcule la moyenne : somme ÷ nombre de notes
    moyenne = somme / listeNotes.length;

    // Détermine la mention selon la moyenne
    // Structure conditionnelle en cascade
    if (moyenne >= 16) {
      mention = 'Très Bien ';
    } else if (moyenne >= 14) {
      mention = 'Bien ';
    } else if (moyenne >= 12) {
      mention = 'Assez Bien ';
    } else if (moyenne >= 10) {
      mention = 'Passable ';
    } else {
      mention = 'Insuffisant ';
    }
  }

  /// Fonction pour supprimer une note de la liste
  /// Paramètre : index = position de la note dans la liste
  void supprimerNote(int index) {
    setState(() {
      // Supprime la note à la position 'index'
      listeNotes.removeAt(index);
      // Recalcule la moyenne après suppression
      calculerMoyenne();
    });
  }

  /// Fonction pour réinitialiser toutes les notes
  /// Vide complètement la liste
  void reinitialiser() {
    setState(() {
      // Vide la liste de toutes les notes
      listeNotes.clear();
      // Réinitialise la moyenne à 0
      moyenne = 0.0;
      // Supprime la mention
      mention = '';
      // Vide le champ de saisie
      noteController.clear();
    });
  }

  // --------------------------------------------------------------------------
  // MÉTHODE BUILD : CONSTRUCTION DE L'INTERFACE
  // --------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    // Scaffold : Structure de base d'un écran Flutter
    return Scaffold(
      // ========================================================================
      // APPBAR : Barre supérieure de l'application
      // ========================================================================
      appBar: AppBar(
        title: const Text('Gestion de Notes'),
        centerTitle: true,
      ),

      // ========================================================================
      // BODY : Corps principal de l'écran
      // ========================================================================
      body: Padding(
        padding: const EdgeInsets.all(16.0),

        // Column : Organise les widgets verticalement
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            // ==================================================================
            // SECTION 1 : SAISIE DE NOTE
            // ==================================================================
            const Text(
              'Ajouter une note',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            // Champ de saisie de la note
            TextField(
              controller: noteController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Note (0 à 20)',
              ),
            ),
            const SizedBox(height: 10),

            // Bouton pour ajouter la note
            ElevatedButton(
              onPressed: ajouterNote,
              child: const Text('Ajouter la note'),
            ),

            const SizedBox(height: 10),

            // Bouton pour réinitialiser
            ElevatedButton(
              onPressed: reinitialiser,
              child: const Text('Réinitialiser toutes les notes'),
            ),

            const SizedBox(height: 20),

            // ==================================================================
            // SECTION 2 : AFFICHAGE DE LA MOYENNE ET DE LA MENTION
            // ==================================================================
            if (listeNotes.isNotEmpty) // Affiche seulement s'il y a des notes
              Column(
                children: [
                  Text(
                    'Moyenne : ${moyenne.toStringAsFixed(2)}/20',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    mention,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),

            // ==================================================================
            // SECTION 3 : LISTE DES NOTES
            // ==================================================================
            // Titre de la section
            Text(
              'Liste des notes (${listeNotes.length})',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            // Expanded : Prend tout l'espace vertical restant
            // Permet à la liste de défiler si elle est longue
            Expanded(
              child: listeNotes.isEmpty
                  // Si la liste est vide, affiche un message
                  ? const Center(
                      child: Text(
                        'Aucune note ajoutée',
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    )
                  // Sinon, affiche la liste des notes
                  : ListView.builder(
                      // Nombre d'éléments dans la liste
                      itemCount: listeNotes.length,
                      // Fonction qui construit chaque élément de la liste
                      itemBuilder: (context, index) {
                        // Récupère la note à la position 'index'
                        double note = listeNotes[index];

                        // ListTile pour chaque note
                        return ListTile(
                          // Titre : la note
                          title: Text(
                            '${index + 1}. $note / 20',
                            style: const TextStyle(
                              fontSize: 18,
                            ),
                          ),
                          // Bouton de suppression
                          trailing: TextButton(
                            onPressed: () => supprimerNote(index),
                            child: const Text('Supprimer'),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
