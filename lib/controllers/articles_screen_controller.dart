import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pos/model/article.dart';

class ArticlesScreenController extends GetxController {
  // articles list
  var articles = <Article>[].obs;
  var searchQuery = ''.obs;
  var searchBarCodeController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    getAllArticles();
  }

  void getAllArticles() async {
    final String response =
        await rootBundle.loadString('assets/data/articles.json');
    final data = await json.decode(response);
    final List<Article> articlesList =
        (data as List).map((article) => Article.fromMap(article)).toList();
    articles.assignAll(articlesList);
  }

  void searchArticle(String searchQuery) {
    this.searchQuery.value = searchQuery;
    searchBarCodeController.text = searchQuery;
    update();
  }

  List<Article> get filterArticles {
    if (searchQuery.isEmpty) {
      return articles;
    } else {
      return articles.where((article) {
        return article.itemNumber.contains(searchQuery) ||
            article.name.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }
  }

  bool findCodeBar(String codeBar) {
    for (var article in articles) {
      if (article.itemNumber == codeBar) return true;
    }
    return false;
  }

  Article? getArticleByCodeBar(String codeBar) {
    for (var article in articles) {
      if (article.itemNumber == codeBar) return article;
    }
    return null;
  }

  void removeArticle(Article article) {
    articles.removeWhere((ar) => ar.itemId == article.itemId);
  }
}
