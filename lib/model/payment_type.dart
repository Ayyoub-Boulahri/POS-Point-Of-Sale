enum PaymentType {
  cash,
  creditCard,
  debitCard,
  cheque,
}

extension PaymentTypeExtension on PaymentType {
  String get value {
    switch (this) {
      case PaymentType.cash:
        return "Espèce";
      case PaymentType.creditCard:
        return "Carte de credit";
      case PaymentType.debitCard:
        return "Carte de débit";
      case PaymentType.cheque:
        return "Chèque";
    }
  }
}
