import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pos/model/article.dart';
import 'package:pos/model/article_en_kit.dart';

class ArticleEnKitControllers extends GetxController {
  List<ArticleEnKit> articleEnKits = <ArticleEnKit>[].obs;
  var searchQuery = ''.obs;
  var searchBarCodeController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    getAllArticlesEnKit();
  }

  void getAllArticlesEnKit() async {
    final String response =
        await rootBundle.loadString('assets/data/article_en_kit.json');
    final data = await json.decode(response);
    final List<ArticleEnKit> articleEnKitList = (data as List).map((article) {
      List<Article> articles = (article['articleList'] as List)
          .map((e) => Article.fromMap(e))
          .toList();
      return ArticleEnKit(
        itemKitId: article['itemKitId'],
        itemKitNumber: article['itemKitNumber'],
        name: article['name'],
        kitDiscount: article['kitDiscount'],
        kitDiscountType: article['kitDiscountType'],
        priceOption: article['priceOption'],
        printOption: article['printOption'],
        description: article['description'],
        articleList: articles,
      );
    }).toList();

    // Assuming articleEnKits is a variable in your class that holds the list.
    articleEnKits.assignAll(
        articleEnKitList); // This depends on how you're managing state in your app.
  }

  int getMinimumQuantity(ArticleEnKit articleEnKit) {
    int? minQuantity = articleEnKit.articleList![0].quantity;
    for (Article article in articleEnKit.articleList!) {
      if (article.quantity < minQuantity!) {
        minQuantity = article.quantity;
      }
    }

    return minQuantity ?? 0;
  }

  double getPackPrixGros(ArticleEnKit articleEnKit) {
    double prixGros = 0;
    for (var article in articleEnKit.articleList!) {
      prixGros += article.costPrice;
    }
    return prixGros;
  }

  double getPackPrixDetails(ArticleEnKit articleEnKit) {
    double unitPrice = 0;
    for (var article in articleEnKit.articleList!) {
      unitPrice += article.unitPrice;
    }
    return unitPrice;
  }

  List<ArticleEnKit> get filterArticles {
    if (searchQuery.isEmpty) {
      return articleEnKits;
    } else {
      return articleEnKits.where((articleEnKit) {
        return articleEnKit.itemKitNumber!.contains(searchQuery) ||
            articleEnKit.name.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }
  }

  bool findCodeBar(String codeBar) {
    for (var articleEnKit in articleEnKits) {
      if (articleEnKit.itemKitNumber == codeBar) return true;
    }
    return false;
  }

  void searchArticle(String searchQuery) {
    this.searchQuery.value = searchQuery;
    searchBarCodeController.text = searchQuery;
    update();
  }
}
