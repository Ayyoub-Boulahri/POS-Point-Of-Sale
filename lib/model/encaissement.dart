
import 'dart:convert';

import 'package:intl/intl.dart';

class Encaissement {
  int id;
  double montant;
  double transfer;
  DateTime dateOuverture;
  DateTime? dateFermeture;
  bool estOuvert;
  String ouvertPar;
  String? fermePar;
  double? especes;
  double? carte;
  double? cheque;
  String notes;

  Encaissement({
    required this.id,
    required this.montant,
    required this.transfer,
    required this.dateOuverture,
    this.dateFermeture,
    this.estOuvert = true,
    required this.ouvertPar,
    this.fermePar,
    this.especes,
    this.carte,
    this.cheque,
    this.notes = '',
  });

  String get formattedDateOuverture => DateFormat('dd/MM/yyyy HH:mm').format(dateOuverture);
  String get formattedDateFermeture => dateFermeture != null ? DateFormat('dd/MM/yyyy HH:mm').format(dateFermeture!) : '';

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'montant': montant,
      'transfer': transfer,
      'dateOuverture': dateOuverture.toIso8601String(),
      'dateFermeture': dateFermeture?.toIso8601String(),
      'estOuvert': estOuvert,
      'ouvertPar': ouvertPar,
      'fermePar': fermePar,
      'especes' : especes,
      'carte' : carte,
      'cheque' : cheque,
      'notes': notes,
    };
  }

  factory Encaissement.fromMap(Map<String, dynamic> map) {
    return Encaissement(
      id: map['id'] as int,
      montant: map['montant'] as double,
      transfer: map['magasin'] as double,
      dateOuverture: DateTime.parse(map['dateOuverture'] as String),
      dateFermeture: map['dateFermeture'] != null ? DateTime.parse(map['dateFermeture']) : null,
      estOuvert: map['estOuvert'] as bool,
      ouvertPar: map['ouvertPar'] as String,
      fermePar: map['fermePar'] as String?,
      especes : map['especes'] as double,
      carte : map['carte'] as double,
      cheque : map['cheque'] as double,
      notes: map['notes'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Encaissement.fromJson(String source) => Encaissement.fromMap(json.decode(source) as Map<String, dynamic>);
}
