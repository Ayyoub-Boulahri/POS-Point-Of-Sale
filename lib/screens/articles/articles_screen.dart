import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/articles_screen_controller.dart';
import 'package:pos/controllers/widget_controller/app_drawer_controller.dart';
import 'package:pos/model/article.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/widget/app_drawer.dart';
import 'package:pos/widget/article_card.dart';
import 'package:pos/widget/snackbars.dart';

class ArticlesScreen extends StatelessWidget {
  ArticlesScreen({super.key});

  final drawerController = Get.find<AppDrawerController>();

  @override
  Widget build(BuildContext context) {
    final ArticlesScreenController articlesScreenController =
        Get.put(ArticlesScreenController());
    final FocusNode focusNode = FocusNode();
    final GlobalKey autocompleteKey = GlobalKey();
    return PopScope(
        canPop: false,
        onPopInvoked: (didPop) {
          if(!didPop){
            Get.offNamed(RoutesNames.home);
            drawerController.selectedScreen('Accueil');
          }
        },
        child: Scaffold(
      appBar: AppBar(
        title: Text('Articles', style: TextStyle(fontSize: 22.sp)),
      ),

      // add new article button

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.secondaryColor,
        child: const Text(
          "+",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 40,
          ),
        ),
        onPressed: () {
          Get.toNamed(RoutesNames.addArticleCodeBar);
        },
      ),

      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // the search part

            RawAutocomplete<Article>(
              focusNode: focusNode,
              key: autocompleteKey,
              textEditingController:
              articlesScreenController.searchBarCodeController,
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text == "") {
                  return const Iterable.empty();
                }
                return articlesScreenController.articles.where((option) {
                  return option.itemNumber
                      .contains(textEditingValue.text.toLowerCase()) ||
                      option.name
                          .toLowerCase()
                          .contains(textEditingValue.text.toLowerCase());
                }).toList();
              },
              fieldViewBuilder: (context, textEditingController, focusNode,
                  onFieldSubmitted) {
                return Container(
                  margin:
                  const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Container(
                    margin: const EdgeInsets.only(left: 5),
                    height: 50,
                    width: 300,
                    child: TextField(
                      focusNode: focusNode,
                      controller:
                      articlesScreenController.searchBarCodeController,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: "Rechercher...",
                        suffixIcon: IconButton(
                          onPressed: () async {
                            Get.toNamed(RoutesNames.scan, arguments: {
                              "onCodeScanned":
                                  (scanndCode, barcodeScannerController) {
                                if (articlesScreenController
                                    .findCodeBar(scanndCode) &&
                                    !barcodeScannerController.isCodeProcessed) {
                                  articlesScreenController
                                      .searchArticle(scanndCode);
                                  barcodeScannerController.isCodeProcessed =
                                  true;
                                  Get.back();
                                } else if (scanndCode !=
                                    barcodeScannerController.oldCode &&
                                    !articlesScreenController
                                        .findCodeBar(scanndCode)) {
                                  SnackBars.showErrorSnackBar(
                                      content: "Code Not exist");
                                  barcodeScannerController.oldCode = scanndCode;
                                }
                              }
                            });
                            focusNode.unfocus();
                          },
                          icon: const Icon(
                            Icons.qr_code_scanner,
                            size: 30,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                      onChanged: (value) =>
                          articlesScreenController.searchArticle(value),
                    ),
                  ),
                );
              },
              onSelected: (option) => {
                articlesScreenController.searchBarCodeController.text =
                    option.itemNumber,
                articlesScreenController.searchArticle(option.itemNumber),
              },
              optionsViewBuilder: (BuildContext context,
                  AutocompleteOnSelected<Article> onSelected,
                  Iterable<Article> options) {
                final List<Article> limitedOptions = options.take(4).toList();

                return Column(
                  children: [
                    Container(
                      color: AppColors
                          .textFieldLightBg, // Set the background color
                      child: ListView(
                        shrinkWrap: true, // Set shrinkWrap to true
                        children: limitedOptions
                            .map((option) => GestureDetector(
                          onTap: () {
                            onSelected(option);
                          },
                          child: ListTile(
                            title: Text(
                                "${option.name} ${option.itemNumber}"),
                          ),
                        ))
                            .toList(),
                      ),
                    ),
                  ],
                );
              },
            ),

            20.verticalSpace,
            const Text(
              "Articles List",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            // list part

            Expanded(
              child: Obx(() {
                if (articlesScreenController.articles.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else {
                  return ListView.builder(
                    itemCount: articlesScreenController.filterArticles.length,
                    itemBuilder: (context, index) {
                      final article =
                      articlesScreenController.filterArticles[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: ArticleCard(article: article),
                      );
                    },
                  );
                }
              }),
            ),
          ],
        ),
      ),
    )
    );
  }
}
