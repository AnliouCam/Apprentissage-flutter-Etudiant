// Test de base pour l'application TD1
// Vérifie que la page d'accueil s'affiche correctement

import 'package:flutter_test/flutter_test.dart';

import 'package:dev_test/main.dart';

void main() {
  testWidgets('Page d\'accueil affiche le menu principal', (WidgetTester tester) async {
    // Construit l'application et déclenche un rendu
    await tester.pumpWidget(const MenuPrincipal());

    // Vérifie que le titre "Bienvenue !" est affiché
    expect(find.text('Bienvenue !'), findsOneWidget);

    // Vérifie que les 4 exercices sont présents
    expect(find.text('Exercice 1'), findsOneWidget);
    expect(find.text('Exercice 2'), findsOneWidget);
    expect(find.text('Exercice 3'), findsOneWidget);
    expect(find.text('Exercice 4'), findsOneWidget);
  });
}
