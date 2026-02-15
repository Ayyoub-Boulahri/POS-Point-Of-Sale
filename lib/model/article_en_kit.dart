// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:pos/model/article.dart';

class ArticleEnKit {
  int itemKitId;
  String? itemKitNumber;
  String name;
  double kitDiscount;
  int kitDiscountType;
  int priceOption;
  int printOption;
  String? description;
  List<Article>? articleList;

  ArticleEnKit({
    required this.itemKitId,
    this.itemKitNumber,
    required this.name,
    this.kitDiscount = 0,
    this.kitDiscountType = 0,
    this.priceOption = 0,
    this.printOption = 0,
    this.description,
    this.articleList,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'itemKitId': itemKitId,
      'itemKitNumber': itemKitNumber,
      'name': name,
      'kitDiscount': kitDiscount,
      'kitDiscountType': kitDiscountType,
      'priceOption': priceOption,
      'printOption': printOption,
      'description': description,
      'articleList': articleList!.map((x) => x.toMap()).toList(),
    };
  }

  factory ArticleEnKit.fromMap(Map<String, dynamic> map) {
    return ArticleEnKit(
      itemKitId: map['itemKitId'] as int,
      itemKitNumber:
          map['itemKitNumber'] != null ? map['itemKitNumber'] as String : null,
      name: map['name'] as String,
      kitDiscount: map['kitDiscount'] as double,
      kitDiscountType: map['kitDiscountType'] as int,
      priceOption: map['priceOption'] as int,
      printOption: map['printOption'] as int,
      description:
          map['description'] != null ? map['description'] as String : null,
      articleList: map['articleList'] != null
          ? List<Article>.from(
              (map['articleList'] as List<int>).map<Article?>(
                (x) => Article.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  // factory ArticleEnKit.fromJson(String source) => ArticleEnKit.fromMap(json.decode(source) as Map<String, dynamic>);

  ArticleEnKit copyWith({
    int? itemKitId,
    String? itemKitNumber,
    String? name,
    double? kitDiscount,
    int? kitDiscountType,
    int? priceOption,
    int? printOption,
    String? description,
    List<Article>? articleList,
  }) {
    return ArticleEnKit(
      itemKitId: itemKitId ?? this.itemKitId,
      itemKitNumber: itemKitNumber ?? this.itemKitNumber,
      name: name ?? this.name,
      kitDiscount: kitDiscount ?? this.kitDiscount,
      kitDiscountType: kitDiscountType ?? this.kitDiscountType,
      priceOption: priceOption ?? this.priceOption,
      printOption: printOption ?? this.printOption,
      description: description ?? this.description,
      articleList: articleList ?? this.articleList,
    );
  }
}
