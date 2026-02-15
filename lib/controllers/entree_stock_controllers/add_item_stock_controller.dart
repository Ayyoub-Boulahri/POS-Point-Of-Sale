import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pos/controllers/articles_screen_controller.dart';
import 'package:pos/model/article.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/screens/entreeStock/confirm_stock_screen.dart';
import 'package:pos/widget/snackbars.dart';

class AddItemStockController extends GetxController {
  var codeBarController = TextEditingController();
  var prixController = TextEditingController();
  var quantityController = TextEditingController();
  var articleScreenController = Get.put(ArticlesScreenController());
  var searchCode = ''.obs;

  RxList<Article> articles = <Article>[].obs;

  void searchCodeBar(String codeBar) {
    codeBarController.text = codeBar;
    searchCode.value = codeBar;
    if (isCodeBarFound()) {
      prixController.text = articleScreenController
          .getArticleByCodeBar(codeBar)!
          .costPrice
          .toString();
      quantityController.text = 1.toString();
    }
    update();
  }

  void addToStock() {
    if (isCodeBarFound() &&
        quantityController.text.isNotEmpty &&
        prixController.text.isNotEmpty) {
      if (isCodeAlreadyExist(searchCode.value)) {
        updateStock();
      } else {
        addItem();
      }

      emptyAllFields();

      SnackBars.showSuccessSnackBar(
          title: "Ajout Success", content: "item added to stock successfully");
    } else {
      SnackBars.showErrorSnackBar(content: "Fill all Information correctly");
    }

    update();
  }

  void emptyAllFields() {
    searchCode.value = "";
    codeBarController.text = "";
    quantityController.text = "";
    prixController.text = "";
  }

  updateStock() {
    for (var article in articles) {
      if (article.itemNumber == searchCode.value) {
        article.costPrice = double.parse(prixController.text);
        article.quantity = int.parse(quantityController.text);
      }
    }
  }

  addItem() {
    Article? article =
        articleScreenController.getArticleByCodeBar(searchCode.value);
    if (article != null) {
      article.costPrice = double.parse(prixController.text);
      article.quantity = int.parse(quantityController.text);
      articles.add(article);
    }
  }

  confirmAddingStock() {
    if (isArtilcesEmpty()) {
      SnackBars.showErrorSnackBar(content: "you must add at least one item");
    } else {
      Get.toNamed(RoutesNames.confirmStock);
    }
  }

  bool isCodeAlreadyExist(String codeBar) {
    for (var article in articles) {
      if (article.itemNumber == codeBar) return true;
    }
    return false;
  }

  getArticle(String codeBar) {
    for (var article in articles) {
      if (article.itemNumber == codeBar) return article;
    }
    return null;
  }

  void incrementQnt(String barCode) {
    for (var a in articles) {
      if (a.itemNumber == barCode) {
        a.quantity++;
        break;
      }
    }
    update();
  }

  void decrementQnt(String barCode) {
    for (var a in articles) {
      if (a.itemNumber == barCode) {
        a.quantity--;
        break;
      }
    }
    update();
  }

  void updateCostPrix(String codeBar, double newPrice) {
    for (Article article in articles) {
      if (article.itemNumber == codeBar) {
        article.costPrice = newPrice;
        break;
      }
    }
    update();
  }

  void updateQnt(String codeBar, int qnt) {
    for (Article article in articles) {
      if (article.itemNumber == codeBar) {
        article.quantity = qnt;
        break;
      }
    }
    update();
  }

  void removeArticle(String codeBar) {
    articles.removeWhere((article) => article.itemNumber == codeBar);
    update();
  }

  double getTotal() {
    double total = 0;
    for (var article in articles) {
      total += (article.quantity * article.costPrice);
    }
    return total;
  }

  bool isArtilcesEmpty() {
    return articles.isEmpty;
  }

  bool isCodeBarFound() {
    return articleScreenController.findCodeBar(searchCode.value);
  }
}
