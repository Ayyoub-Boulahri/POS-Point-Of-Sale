enum SavingMode {
  recuVentes,
  offre,
  facture,
  reprise,
}

extension SavingModeExtension on SavingMode {
  String get value {
    switch (this) {
      case SavingMode.recuVentes:
        return "Reçu de ventes";
      case SavingMode.offre:
        return "Offre";
      case SavingMode.facture:
        return "Facture";
      case SavingMode.reprise:
        return "Reprise";
    }
  }
}
