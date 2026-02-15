enum ReceptionMode{
  receptionner,
  retour,
  requisition,
}

extension ReceptionModeExtension on ReceptionMode {
  String get value {
    switch (this) {
      case ReceptionMode.receptionner:
        return "receptionner";
      case ReceptionMode.retour:
        return "retour";
      case ReceptionMode.requisition:
        return "requisition";
    }
  }
}