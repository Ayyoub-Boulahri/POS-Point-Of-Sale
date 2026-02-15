import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/articles_controllers/add_new_article_controller.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/widget/snackbars.dart';
import 'package:pos/widget/next_button.dart';

class AddArticleCodebar extends StatelessWidget {
  const AddArticleCodebar({super.key});

  @override
  Widget build(BuildContext context) {
    final FocusNode focusNode = FocusNode();
    final GlobalKey autocompleteKey = GlobalKey();
    AddNewArticleController addNewArticleController =
        Get.put(AddNewArticleController());
    return Scaffold(
      appBar: AppBar(
        title: const Text("New Article"),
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
              TextFormField(
                focusNode: focusNode,
                controller: addNewArticleController.codeBarController,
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
                  suffixIcon: IconButton(
                    icon: const Icon(
                      Icons.qr_code_scanner,
                      size: 30,
                      color: AppColors.primaryColor,
                    ),
                    onPressed: () {
                      Get.toNamed(RoutesNames.scan, arguments: {
                        "onCodeScanned":
                            (scanndCode, barcodeScannerController) {
                          if (!addNewArticleController.articlesScreenController
                                  .findCodeBar(scanndCode) &&
                              !barcodeScannerController.isCodeProcessed) {
                            addNewArticleController.codeBarController.text =
                                scanndCode;
                            barcodeScannerController.isCodeProcessed = true;
                            Get.back();
                          }
                        }
                      });
                    },
                  ),
                ),
              ),
              16.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  NextButton(
                    onPressed: () {
                      if (addNewArticleController.articlesScreenController
                          .findCodeBar(
                              addNewArticleController.codeBarController.text)) {
                        SnackBars.showErrorSnackBar(content: "Barcode already exists");
                      } else if (addNewArticleController
                          .codeBarController.text.isEmpty) {
                        SnackBars.showErrorSnackBar(content: "code bar field is empty");
                      } else {
                        Get.toNamed(RoutesNames.newArticleInfos);
                      }
                    },
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
