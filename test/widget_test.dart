// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gestion_redacteurs/main.dart';

void main() {
  group('Tests de l\'application Gestion des Rédacteurs', () {
    testWidgets('Test d\'affichage initial', (WidgetTester tester) async {
      // Construction de l'application
      await tester.pumpWidget(MonApplication());

      // Vérification du titre de l'application
      expect(find.text('Gestion des Rédacteurs'), findsOneWidget);

      // Vérification des champs de saisie
      expect(find.byType(TextField), findsNWidgets(3));
    });

    testWidgets('Test des champs de saisie', (WidgetTester tester) async {
      await tester.pumpWidget(MonApplication());

      // Test de saisie dans les champs
      await tester.enterText(find.byType(TextField).at(0), 'Dupont');
      await tester.enterText(find.byType(TextField).at(1), 'Jean');
      await tester.enterText(find.byType(TextField).at(2), 'jean.dupont@email.com');

      // Vérification des valeurs saisies
      expect(find.text('Dupont'), findsOneWidget);
      expect(find.text('Jean'), findsOneWidget);
      expect(find.text('jean.dupont@email.com'), findsOneWidget);
    });

    testWidgets('Test de validation des champs vides', (WidgetTester tester) async {
      await tester.pumpWidget(MonApplication());

      // Recherche du bouton d'ajout
      final addButton = find.byType(ElevatedButton);
      expect(addButton, findsOneWidget);

      // Appui sur le bouton sans remplir les champs
      await tester.tap(addButton);
      await tester.pump();

      // Vérification du message d'erreur
      expect(find.text('Veuillez remplir tous les champs'), findsOneWidget);
    });

    testWidgets('Test de validation email', (WidgetTester tester) async {
      await tester.pumpWidget(MonApplication());

      // Remplissage avec un email invalide
      await tester.enterText(find.byType(TextField).at(0), 'Dupont');
      await tester.enterText(find.byType(TextField).at(1), 'Jean');
      await tester.enterText(find.byType(TextField).at(2), 'email_invalide');

      // Appui sur le bouton d'ajout
      await tester.tap(find.byType(ElevatedButton));
      await tester.pump();

      // Vérification du message d'erreur
      expect(find.text('Veuillez entrer une adresse email valide'), findsOneWidget);
    });
  });
}
