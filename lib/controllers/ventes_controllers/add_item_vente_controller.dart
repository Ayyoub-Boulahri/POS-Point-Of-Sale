import 'package:get/get.dart';
import 'package:pos/controllers/entree_stock_controllers/add_item_stock_controller.dart';
import 'package:pos/model/article.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/screens/ventes/cart_screen.dart';
import 'package:pos/widget/snackbars.dart';

class AddItemVenteController extends AddItemStockController {
  @override
  void searchCodeBar(String codeBar) {
    codeBarController.text = codeBar;
    searchCode.value = codeBar;
    if (isCodeBarFound()) {
      prixController.text = articleScreenController
          .getArticleByCodeBar(codeBar)!
          .unitPrice
          .toString();
      quantityController.text = 1.toString();
    }
    update();
  }

  @override
  void addToStock() {
    if (!isCodeBarFound()) {
      SnackBars.showErrorSnackBar(content: "Barcode not found");
      return;
    } else if (quantityController.text.isEmpty ||
        !checkQuantity(
            codeBarController.text, int.parse(quantityController.text))) {
      SnackBars.showErrorSnackBar(content: "quantity not available or empty");
      return;
    } else if (prixController.text.isEmpty) {
      SnackBars.showErrorSnackBar(content: "Prix is empty");
      return;
    }

    if (isCodeAlreadyExist(searchCode.value)) {
      updateStock();
    } else {
      addItem();
    }

    super.emptyAllFields();

    SnackBars.showSuccessSnackBar(
        title: "Ajout Success", content: "item added to cart successfully");

    update();
  }

  @override
  updateStock() {
    for (var article in articles) {
      if (article.itemNumber == searchCode.value) {
        article.unitPrice = double.parse(prixController.text);
        article.quantity = int.parse(quantityController.text);
      }
    }
  }

  @override
  addItem() {
    Article? article = articleScreenController
        .getArticleByCodeBar(searchCode.value)!
        .copyWith();
    article.unitPrice = double.parse(prixController.text);
    article.quantity = int.parse(quantityController.text);
    articles.add(article);
  }

  @override
  void confirmAddingStock() {
    if (isArtilcesEmpty()) {
      SnackBars.showErrorSnackBar(content: "you must add at least one item");
    } else {
      Get.toNamed(RoutesNames.cart);
    }
  }

  void updateUnitPrix(String codeBar, double newPrice) {
    for (Article article in articles) {
      if (article.itemNumber == codeBar) {
        article.unitPrice = newPrice;
        break;
      }
    }
    update();
  }

  @override
  double getTotal() {
    double total = 0;
    for (var article in articles) {
      total += (article.quantity * article.unitPrice);
    }
    return (total * 100).round() / 100;
  }

  checkQuantity(String codeBar, int qntDemande) {
    int qnt = articleScreenController.getArticleByCodeBar(codeBar)!.quantity;
    return qntDemande <= qnt;
  }

  int getNombresArticles() {
    return articles.length;
  }

  int getQuantityArticles() {
    int qnt = 0;
    for (var article in articles) {
      qnt += article.quantity;
    }
    return qnt;
  }

  double getSousTotal() {
    // return the sous total rounded by 2 num after vergule
    return (getTotal() / 1.2 * 100).round() / 100;
  }

  double getPrixTVA() {
    // return the prix tva rounded by 2 num after vergule
    return (getSousTotal() * 0.2 * 100).round() / 100;
  }
}
