import 'package:flutter_test/flutter_test.dart';
import 'package:getue/main.dart';

void main() {
  group('Tests de la classe PageAccueil', () {
    //  Test 1 : calcul de la moyenne
    test('La moyenne doit être correcte', () {
      //  Créer une instance de PageAccueil
      final page = PageAccueil();

      // Récupérer la liste d'étudiants
      final etudiants = page.etudiants;

      //  Calculer la moyenne
      final moyenne = page.calculateMoyenne(etudiants);

      // Vérifier le résultat attendu
      // Moyenne = (17.25 + 16.5 + 11.75 + 12.75 + 13.5) / 5 = 14.35
      expect(moyenne, closeTo(14.35, 0.001));
    });

    // Test 2 : la liste d'étudiants ne doit pas être vide
    test('La liste des étudiants doit contenir des éléments', () {
      final page = PageAccueil();
      expect(page.etudiants.isNotEmpty, true);
      expect(page.etudiants.length, equals(5));
    });

    //  Test 3 : vérifie les noms
    test('Les étudiants doivent avoir un nom et une moyenne positive', () {
      final page = PageAccueil();

      for (final e in page.etudiants) {
        expect(e.nom.isNotEmpty, true);
        expect(e.moyenne, greaterThan(0));
      }
    });
  });
}
