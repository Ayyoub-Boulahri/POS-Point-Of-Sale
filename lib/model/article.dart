// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:pos/model/article_type.dart';
import 'package:pos/model/inventaire_type.dart';

class Article {
  int itemId;
  String itemNumber;
  String name;
  String category;
  String? description;
  double costPrice;
  double unitPrice;
  int quantity;
  String? entrepiseName;
  double taxesPercent;
  String emplacement;
  String image;
  int? reorder_level = 1;
  int? receiving_quantity = 0;
  String? articleType = ArticleType.regulier.value;
  bool? is_serialized = false;
  String? inventaireType = InventaireType.inventaire.value;

  Article({
    required this.itemId,
    required this.itemNumber,
    required this.name,
    required this.category,
    this.description,
    required this.costPrice,
    required this.unitPrice,
    required this.quantity,
    this.entrepiseName,
    this.taxesPercent = 20,
    required this.emplacement,
    required this.image,
    this.reorder_level = 1,
    this.receiving_quantity = 0,
    this.articleType = "Régulier",
    this.is_serialized = false,
    this.inventaireType = "inventaire",
  });

  Article copyWith({
    int? itemId,
    String? itemNumber,
    String? name,
    String? category,
    String? description,
    double? costPrice,
    double? unitPrice,
    int? quantity,
    String? entrepiseName,
    double? taxesPercent,
    String? emplacement,
    String? image,
    int? reorder_level,
    int? receiving_quantity,
    String? articleType,
    bool? is_serialized,
    String? inventaireType,
  }) {
    return Article(
      itemId: itemId ?? this.itemId,
      itemNumber: itemNumber ?? this.itemNumber,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      costPrice: costPrice ?? this.costPrice,
      unitPrice: unitPrice ?? this.unitPrice,
      quantity: quantity ?? this.quantity,
      entrepiseName: entrepiseName ?? this.entrepiseName,
      taxesPercent: taxesPercent ?? this.taxesPercent,
      emplacement: emplacement ?? this.emplacement,
      image: image ?? this.image,
      reorder_level: reorder_level ?? this.reorder_level,
      receiving_quantity: receiving_quantity ?? this.receiving_quantity,
      articleType: articleType ?? this.articleType,
      is_serialized: is_serialized ?? this.is_serialized,
      inventaireType: inventaireType ?? this.inventaireType,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'itemId': itemId,
      'itemNumber': itemNumber,
      'name': name,
      'category': category,
      'description': description,
      'costPrice': costPrice,
      'unitPrice': unitPrice,
      'quantity': quantity,
      'entrepiseName': entrepiseName,
      'taxesPercent': taxesPercent,
      'emplacement': emplacement,
      'image': image,
      'reorder_level': reorder_level,
      'receiving_quantity': receiving_quantity,
      'articleType': articleType,
      'is_serialized': is_serialized,
      'inventaireType': inventaireType,
    };
  }

  factory Article.fromMap(Map<String, dynamic> map) {
    return Article(
      itemId: map['itemId'] as int,
      itemNumber: map['itemNumber'] as String,
      name: map['name'] as String,
      category: map['category'] as String,
      description:
          map['description'] != null ? map['description'] as String : null,
      costPrice: map['costPrice'] as double,
      unitPrice: map['unitPrice'] as double,
      quantity: map['quantity'] as int,
      entrepiseName:
          map['entrepiseName'] != null ? map['entrepiseName'] as String : null,
      taxesPercent: map['taxesPercent'] as double,
      emplacement: map['emplacement'] as String,
      image: map['image'] as String,
      reorder_level:
          map['reorder_level'] != null ? map['reorder_level'] as int : null,
      receiving_quantity: map['receiving_quantity'] != null
          ? map['receiving_quantity'] as int
          : null,
      articleType:
          map['articleType'] != null ? map['articleType'] as String : null,
      is_serialized:
          map['is_serialized'] != null ? map['is_serialized'] as bool : null,
      inventaireType: map['inventaireType'] != null
          ? map['inventaireType'] as String
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  // factory Article.fromJson(String source) => Article.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return itemNumber;
  }
}
