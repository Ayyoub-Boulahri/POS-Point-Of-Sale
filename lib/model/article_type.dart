enum ArticleType {
  ensemble,
  regulier,
}

extension ArticleTypeExtension on ArticleType {
  String get value {
    switch (this) {
      case ArticleType.ensemble:
        return "Ensemble";
      case ArticleType.regulier:
        return "Régulier";
    }
  }
}
