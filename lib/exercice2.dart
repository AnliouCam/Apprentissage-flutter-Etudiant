import 'package:flutter/material.dart';

class TableMultiplication extends StatefulWidget {
  const TableMultiplication({super.key});

  @override
  _TableMultiplicationState createState() => _TableMultiplicationState();
}

// Classe qui gère l'état (valeurs dynamiques)
class _TableMultiplicationState extends State<TableMultiplication> {
  // Contrôleur pour récupérer le nombre saisi
  TextEditingController controller = TextEditingController();

  // Variable qui stocke le nombre entré
  int nombre = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Table de multiplication"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Marge intérieure
        child: Column(
          children: [
            // Champ de saisie du nombre
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Entrez un nombre",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10), // Espace vertical

            // Bouton pour afficher la table
            ElevatedButton(
              onPressed: () {
                setState(() {
                  // Conversion du texte en entier
                  nombre = int.parse(controller.text);
                });
              },
              child: Text("Afficher la table"),
            ),
            SizedBox(height: 10),

            // Zone qui affiche la table de multiplication
            Expanded(
              child: ListView.builder(
                itemCount: 10, // 10 lignes (1 à 10)
                itemBuilder: (context, index) {
                  int i = index + 1;
                  return ListTile(
                    title: Text(
                      "$nombre x $i = ${nombre * i}",
                      style: TextStyle(fontSize: 18),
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

// Widget utilisé pour la navigation depuis le menu principal
class Exercice2 extends StatelessWidget {
  const Exercice2({super.key});

  @override
  Widget build(BuildContext context) {
    return const TableMultiplication();
  }
}
