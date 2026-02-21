// Convertit un nombre arabe en chiffre romain
String arabeVersRomain(int nombre) {
  List<int> chiffres = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];
  List<String> symboles = [
    "M",
    "CM",
    "D",
    "CD",
    "C",
    "XC",
    "L",
    "XL",
    "X",
    "IX",
    "V",
    "IV",
    "I",
  ];
  String resultat = "";

  for (int i = 0; i < chiffres.length; i++) {
    while (nombre >= chiffres[i]) {
      resultat += symboles[i];
      nombre -= chiffres[i];
    }
  }

  return resultat;
}

// Convertit un chiffre romain en nombre arabe
int romainVersArabe(String romain) {
  Map<String, int> valeurs = {
    'I': 1,
    'V': 5,
    'X': 10,
    'L': 50,
    'C': 100,
    'D': 500,
    'M': 1000,
  };
  int total = 0;

  for (int i = 0; i < romain.length; i++) {
    int actuel = valeurs[romain[i]]!;
    int suivant = (i + 1 < romain.length) ? valeurs[romain[i + 1]]! : 0;
    if (actuel < suivant) {
      total -= actuel;
    } else {
      total += actuel;
    }
  }

  return total;
}
