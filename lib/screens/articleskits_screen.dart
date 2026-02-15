import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/article_en_kit_controllers/article_en_kit_controllers.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/widget/app_drawer.dart';
import 'package:pos/widget/articleskits_card.dart';
import 'package:pos/widget/snackbars.dart';

import '../controllers/widget_controller/app_drawer_controller.dart';

class ArticlesKitsScreen extends StatelessWidget {
  ArticlesKitsScreen({super.key});

  final drawerController = Get.find<AppDrawerController>();

  @override
  Widget build(BuildContext context) {
    ArticleEnKitControllers articleEnKitControllers =
        Get.put(ArticleEnKitControllers());
    return PopScope(
        canPop: false,
        onPopInvoked: (didPop) {
          if (!didPop) {
            Get.offNamed(RoutesNames.home);
            drawerController.selectedScreen('Accueil');
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: Text('Articles En Kits', style: TextStyle(fontSize: 22.sp)),
          ),
          drawer: const AppDrawer(),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // the search part

                Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(left: 5),
                          child: TextField(
                            controller:
                                articleEnKitControllers.searchBarCodeController,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Rechercher...",
                            ),
                            onChanged: (value) {
                              articleEnKitControllers.searchArticle(value);
                            },
                          ),
                        ),
                      ),
                      const Spacer(),
                      Expanded(
                        child: IconButton(
                          onPressed: () {
                            Get.toNamed(
                              RoutesNames.scan,
                              arguments: {
                                "onCodeScanned":
                                    (scanndCode, barcodeScannerController) {
                                  if (articleEnKitControllers
                                          .findCodeBar(scanndCode) &&
                                      !barcodeScannerController
                                          .isCodeProcessed) {
                                    articleEnKitControllers
                                        .searchArticle(scanndCode);
                                    barcodeScannerController.isCodeProcessed =
                                        true;
                                    Get.back();
                                  } else if (scanndCode !=
                                          barcodeScannerController.oldCode &&
                                      !articleEnKitControllers
                                          .findCodeBar(scanndCode)) {
                                    SnackBars.showErrorSnackBar(
                                        content: "Code Not exist");
                                    barcodeScannerController.oldCode =
                                        scanndCode;
                                  }
                                }
                              },
                            );
                          },
                          icon: const Icon(
                            Icons.qr_code_scanner,
                            size: 30,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                      // const Spacer(),
                    ],
                  ),
                ),
                20.verticalSpace,
                const Text(
                  "Articles  En Kits List",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),

                // list part

                Obx(
                  () => Expanded(
                    child: ListView.builder(
                      itemCount: articleEnKitControllers.filterArticles.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: articleskits_card(
                            articleEnKit:
                                articleEnKitControllers.filterArticles[index],
                          ),
                        );
                      },
                    ),
                  ),
                )
              ],
            ),
          ),
        ));
  }
}
