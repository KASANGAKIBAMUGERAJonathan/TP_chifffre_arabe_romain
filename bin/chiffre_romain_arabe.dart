import 'dart:io';
import 'package:chiffre_romain_arabe/chiffre_romain_arabe.dart';
import 'package:chiffre_romain_arabe/conversion.dart';

void main() {
  print("=== Convertisseur Arabe ↔ Romain ===");

  bool continuer = true;

  while (continuer) {
    print("\nTape 1 pour Arabe → Romain");
    print("\nTape 2 pour Romain → Arabe");
    print("\nTape 0 pour quitter");

    String? choix = stdin.readLineSync();

    if (choix == "1") {
      print("Écris un nombre arabe : ");
      int nombre = int.parse(stdin.readLineSync()!);
      String romain = arabeVersRomain(nombre);
      print("$nombre en romain = $romain");
    } else if (choix == "2") {
      print("Écris un chiffre romain : ");
      String romain = stdin.readLineSync()!.toUpperCase();
      int arabe = romainVersArabe(romain);
      print("$romain en arabe = $arabe");
    } else if (choix == "0") {
      print("Merci d'avoir utilisé le convertisseur. À bientôt !");
      continuer = false;
    } else {
      print("Choix invalide, réessaie.");
    }
  }

  // Tests internes pour montrer que ça fonctionne
  print("\nTests internes :");
  print("1999 → ${arabeVersRomain(1999)}");
  print("MCMXCIX → ${romainVersArabe('MCMXCIX')}");
}
