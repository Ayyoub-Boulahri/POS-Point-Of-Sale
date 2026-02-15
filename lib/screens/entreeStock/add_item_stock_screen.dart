import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/entree_stock_controllers/add_item_stock_controller.dart';
import 'package:pos/model/article.dart';
import 'package:pos/model/type_page.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/widget/snackbars.dart';

class AddItemStock extends StatelessWidget {
  final AddItemStockController controller;
  final Typepage typePage;
  const AddItemStock(
      {required this.controller, required this.typePage, super.key});

  @override
  Widget build(BuildContext context) {
    final FocusNode focusNode = FocusNode();
    final GlobalKey autocompleteKey = GlobalKey();
    return Scaffold(
      appBar: AppBar(
        title: Text(typePage == Typepage.stock ? "Entrée Stock" : "Vente"),
        actions: [
          InkWell(
            onTap: () {
              controller.confirmAddingStock();
            },
            child: Stack(
              children: [
                IconButton(
                  onPressed: () {
                    controller.confirmAddingStock();
                  },
                  icon: const Icon(
                    Icons.shopping_cart_outlined,
                    size: 30,
                  ),
                ),
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(2),
                      alignment: Alignment.topLeft,
                      decoration: BoxDecoration(
                        color: AppColors.accentColor,
                        borderRadius: BorderRadius.circular(
                          50.r,
                        ),
                      ),
                      child: Obx(
                        () {
                          return Text(
                            controller.articles.length.toString(),
                            style:
                                TextStyle(color: Colors.white, fontSize: 12.sp),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              SvgPicture.asset(
                'assets/icons/barcode_scanner.svg',
                width: 200.w,
                height: 200.h,
              ),
              15.verticalSpace,
              Text(
                'Saisissez ou scanner le Code a bar',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              40.verticalSpace,

              RawAutocomplete<Article>(
                focusNode: focusNode,
                key: autocompleteKey,
                textEditingController: controller.codeBarController,
                optionsBuilder: (TextEditingValue textEditingValue) {
                  if (textEditingValue.text == "") {
                    return const Iterable.empty();
                  }
                  return controller.articleScreenController.articles
                      .where((option) {
                    return option.itemNumber
                            .contains(textEditingValue.text.toLowerCase()) ||
                        option.name
                            .toLowerCase()
                            .contains(textEditingValue.text.toLowerCase());
                  }).toList();
                },
                fieldViewBuilder: (context, textEditingController, focusNode,
                    onFieldSubmitted) {
                  return TextFormField(
                    focusNode: focusNode,
                    controller: textEditingController,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(20.0.r),
                        ),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      hintStyle: const TextStyle(
                        color: AppColors.texthintcolor,
                      ),
                      hintText: "code à bar",
                      fillColor: AppColors.textFieldBackgroundColor,
                    ),
                    onChanged: (value) {
                      controller.searchCodeBar(value);
                    },
                  );
                },
                onSelected: (option) => {
                  controller.codeBarController.text = option.itemNumber,
                  controller.searchCodeBar(option.itemNumber),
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
              12.verticalSpace,
              Obx(() {
                if (controller.isCodeBarFound()) {
                  return Row(
                    children: [
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            typePage == Typepage.vente
                                ? "prix unit"
                                : "prix gros",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          6.verticalSpace,
                          TextFormField(
                            keyboardType: TextInputType.number,
                            controller: controller.prixController,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(20.0.r),
                                ),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              hintStyle: const TextStyle(
                                color: AppColors.texthintcolor,
                              ),
                              hintText: "Prix",
                              fillColor: AppColors.textFieldBackgroundColor,
                            ),
                            onChanged: (value) =>
                                controller.prixController.text = value,
                          ),
                        ],
                      )),
                      20.horizontalSpace,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Quantity",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            6.verticalSpace,
                            TextFormField(
                              keyboardType: TextInputType.number,
                              controller: controller.quantityController,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20.0.r),
                                  ),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                hintStyle: const TextStyle(
                                  color: AppColors.texthintcolor,
                                ),
                                hintText: "Quantity",
                                fillColor: AppColors.textFieldBackgroundColor,
                              ),
                              onChanged: (value) =>
                                  controller.quantityController.text = value,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }
                return const SizedBox();
              }),
              16.verticalSpace,
              Row(
                children: [
                  // ajouter boutton

                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () {
                        controller.addToStock();
                        focusNode.unfocus();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondaryColor,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Ajouter",
                            style:
                                TextStyle(color: Colors.white, fontSize: 18.sp),
                          ),
                        ],
                      ),
                    ),
                  ),

                  20.horizontalSpace,

                  // scan barcode boutton

                  Expanded(
                    flex: 1,
                    child: ElevatedButton(
                      onPressed: () {
                        Get.toNamed(RoutesNames.scan, arguments: {
                          'onCodeScanned':
                              (scannedCodeBar, barcodeScannerController) {
                            if (controller.articleScreenController
                                    .findCodeBar(scannedCodeBar) &&
                                !barcodeScannerController.isCodeProcessed) {
                              controller.searchCodeBar(scannedCodeBar);
                              barcodeScannerController.isCodeProcessed = true;
                              Get.back();
                            } else if (scannedCodeBar !=
                                    barcodeScannerController.oldCode &&
                                !controller.articleScreenController
                                    .findCodeBar(scannedCodeBar)) {
                              SnackBars.showErrorSnackBar(content: "Code Not exist");
                              barcodeScannerController.oldCode = scannedCodeBar;
                            }
                          }
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondaryColor,
                      ),
                      child: Icon(
                        Icons.barcode_reader,
                        color: Colors.white,
                        size: 26.sp,
                      ),
                    ),
                  ),
                ],
              ),

              8.verticalSpace,

              // confirme boutton

              // SizedBox(
              //   width: double.infinity,
              //   child: ElevatedButton(
              //     onPressed: () {
              //       controller.confirmAddingStock();
              //     },
              //     style: ElevatedButton.styleFrom(
              //       backgroundColor: AppColors.accentColor,
              //     ),
              //     child: Text(
              //       "Confirmer",
              //       style: TextStyle(color: Colors.white, fontSize: 18.sp),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
