import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:pos/controllers/articles_screen_controller.dart';
import 'package:pos/model/article.dart';
import 'package:pos/model/article_type.dart';
import 'package:pos/model/inventaire_type.dart';
import 'package:pos/services/image_picker_service.dart';

class AddNewArticleController extends GetxController {
  bool updateMode = false;
  ArticlesScreenController articlesScreenController =
      Get.find<ArticlesScreenController>();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController codeBarController = TextEditingController();
  TextEditingController nomController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController costPriceController =
      TextEditingController(text: "0.00");
  TextEditingController unitPriceController =
      TextEditingController(text: "0.00");
  TextEditingController receivingQntController =
      TextEditingController(text: "0");
  TextEditingController descriptionController = TextEditingController();
  TextEditingController reorderLevelController =
      TextEditingController(text: "1");

  Rx<File> articleImage = File("").obs;
  RxString articleType = ArticleType.regulier.value.obs;
  RxString inventaireType = InventaireType.inventaire.value.obs;
  RxBool is_serialized = false.obs;

  void chooseImage() async {
    final image = await pickImage();
    articleImage.value = File(image.path);
    update();
  }

  void addNewArticle() {
    Article newArticle = Article(
        itemId: 1,
        itemNumber: codeBarController.text,
        name: nomController.text,
        category: categoryController.text,
        costPrice: double.parse(costPriceController.text),
        unitPrice: double.parse(unitPriceController.text),
        quantity: int.parse(receivingQntController.text),
        emplacement: "Marjane",
        image: basename(articleImage.value.path),
        description: descriptionController.text,
        articleType: inventaireType.value,
        receiving_quantity: int.parse(receivingQntController.text),
        is_serialized: is_serialized.value,
        reorder_level: int.parse(reorderLevelController.text),
        inventaireType: inventaireType.value);
    articlesScreenController.articles.add(newArticle);
    Get.back();
    Get.back();
  }

  void initializeModifyArticle(Article modifyArticle) {
    codeBarController.text = modifyArticle.itemNumber;
    nomController.text = modifyArticle.name;
    categoryController.text = modifyArticle.category;
    costPriceController.text = modifyArticle.costPrice.toString();
    unitPriceController.text = modifyArticle.unitPrice.toString();
    receivingQntController.text = modifyArticle.quantity.toString();
    descriptionController.text = modifyArticle.description.toString();
    reorderLevelController.text = modifyArticle.reorder_level == null
        ? 0.toString()
        : modifyArticle.reorder_level.toString();
    is_serialized.value = modifyArticle.is_serialized == null
        ? false
        : modifyArticle.is_serialized!;
  }

  void updateArticle() {
    // TODO: update article logic
    print("article updated");
  }
}
