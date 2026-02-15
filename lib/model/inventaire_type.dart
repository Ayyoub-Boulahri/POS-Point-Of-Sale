enum InventaireType {
  inventaire,
  nonInventorie;
}

extension InventaireTypeExtension on InventaireType {
  String get value {
    switch (this) {
      case InventaireType.inventaire:
        return "Inventaire";
      case InventaireType.nonInventorie:
        return "Non-inventorié";
    }
  }
}
