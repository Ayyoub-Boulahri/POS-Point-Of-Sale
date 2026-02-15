import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/articles_controllers/add_new_article_controller.dart';
import 'package:pos/model/article_type.dart';
import 'package:pos/model/inventaire_type.dart';
import 'package:pos/widget/text_field_infos.dart';

class NewArticleInfosScreen extends StatelessWidget {
  const NewArticleInfosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AddNewArticleController addNewArticleController =
        Get.find<AddNewArticleController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("New Article"),
      ),
      bottomNavigationBar: BottomAppBar(
        child: ElevatedButton(
          onPressed: () {
            if (addNewArticleController.formKey.currentState!.validate()) {
              addNewArticleController.updateMode
                  ? addNewArticleController.updateArticle()
                  : addNewArticleController.addNewArticle();
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.secondaryColor,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.save,
                color: Colors.white,
              ),
              14.horizontalSpace,
              Text(
                "Save",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18.sp,
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Center(
            child: Column(
              children: [
                Column(
                  children: [
                    Obx(
                      () {
                        return InkWell(
                          onTap: addNewArticleController.chooseImage,
                          child: Container(
                            width: 180.w,
                            height: 180.w,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: addNewArticleController
                                        .articleImage.value.path.isNotEmpty
                                    ? FileImage(addNewArticleController
                                        .articleImage.value)
                                    : const AssetImage(
                                            "assets/images/article-placeholder.jpg")
                                        as ImageProvider,
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.all(Radius.circular(
                                  90.w)), // Using half of the width/height
                              border: Border.all(
                                color: AppColors.primaryColor,
                                width: 2.0,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    40.verticalSpace,
                    Form(
                      key: addNewArticleController.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          textFieldInfos(
                            label: "Nom",
                            hintText: "Nom",
                            controller: addNewArticleController.nomController,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Nom is required";
                              }
                              return null;
                            },
                            isRequired: true,
                          ),
                          14.verticalSpace,
                          textFieldInfos(
                            label: "Category",
                            hintText: "Category",
                            controller:
                                addNewArticleController.categoryController,
                            icon: Icons.category,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Category is required";
                              }
                              return null;
                            },
                            isRequired: true,
                          ),
                          14.verticalSpace,
                          buildTwoRadioSelector(
                            label: "Type d'inventaire",
                            selector: addNewArticleController.inventaireType,
                            firstTitle: "Inventaire",
                            firstValue: InventaireType.inventaire.value,
                            secondTitle: "Non-inventorié",
                            secondValue: InventaireType.nonInventorie.value,
                          ),
                          14.verticalSpace,
                          buildTwoRadioSelector(
                            label: "Type d'article",
                            selector: addNewArticleController.articleType,
                            firstTitle: "Régulier",
                            firstValue: ArticleType.regulier.value,
                            secondTitle: "Ensemble",
                            secondValue: ArticleType.ensemble.value,
                          ),
                          14.verticalSpace,
                          textFieldInfos(
                            label: "Prix de gros",
                            hintText: "Prix de gros",
                            controller:
                                addNewArticleController.costPriceController,
                            inputType: TextInputType.number,
                            icon: Icons.attach_money,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "prix gros is required";
                              }
                              return null;
                            },
                            isRequired: true,
                          ),
                          14.verticalSpace,
                          textFieldInfos(
                            label: "Prix de détail",
                            hintText: "Prix de détail",
                            controller:
                                addNewArticleController.unitPriceController,
                            inputType: TextInputType.number,
                            icon: Icons.attach_money,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "prix détail is required";
                              }
                              return null;
                            },
                            isRequired: true,
                          ),
                          14.verticalSpace,
                          textFieldInfos(
                            label: "Quantité reçue",
                            hintText: "Quantité reçue",
                            controller:
                                addNewArticleController.receivingQntController,
                            inputType: TextInputType.number,
                            icon: Icons.production_quantity_limits,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Quantité reçu is required";
                              }
                              return null;
                            },
                            isRequired: true,
                          ),
                          14.verticalSpace,
                          textFieldInfos(
                            label: "Niveau de réapprovisionnement",
                            hintText: "Niveau de réapprovisionnement",
                            controller:
                                addNewArticleController.reorderLevelController,
                            inputType: TextInputType.number,
                            icon: Icons.keyboard_double_arrow_right,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return "Niveau de réapprovisionnement is required";
                              }
                              return null;
                            },
                            isRequired: true,
                          ),
                          14.verticalSpace,
                          textFieldInfos(
                              label: "Description",
                              hintText: "Description",
                              controller:
                                  addNewArticleController.descriptionController,
                              inputType: TextInputType.multiline,
                              maxLines: 4),
                          20.verticalSpace,
                          buildCheckboxListTile(
                            "L'article a un numéro de série",
                            addNewArticleController.is_serialized,
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTwoRadioSelector(
      {required Rx selector,
      required String firstTitle,
      required String secondTitle,
      required firstValue,
      required secondValue,
      required String label}) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
            ),
          ),
          10.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: RadioListTile<String>(
                  title: Text(
                    firstTitle,
                    style: TextStyle(
                      fontSize: 16.0.sp, // Use scalable size for responsiveness
                      fontWeight: FontWeight.bold,
                      color: selector.value == firstValue
                          ? AppColors.primaryColor
                          : Colors.grey[600],
                    ),
                  ),
                  value: firstValue,
                  groupValue: selector.value,
                  onChanged: (value) => selector.value = value!,
                  controlAffinity: ListTileControlAffinity.trailing,
                  activeColor:
                      AppColors.primaryColor, // Highlight color when selected
                  toggleable:
                      true, // Allow tapping the entire list tile to change value
                  // selectedTileColor: AppColors.primaryColor.withOpacity(0.1),
                  selected: selector.value == firstValue,
                ),
              ),
              Expanded(
                child: RadioListTile<String>(
                  title: Text(
                    secondTitle,
                    style: TextStyle(
                      fontSize: 16.0.sp,
                      fontWeight: FontWeight.bold,
                      color: selector.value == secondValue
                          ? AppColors.primaryColor
                          : Colors.grey[600],
                    ),
                  ),
                  value: secondValue,
                  groupValue: selector.value,
                  onChanged: (value) => selector.value = value!,
                  controlAffinity: ListTileControlAffinity.trailing,
                  activeColor: AppColors.primaryColor,
                  toggleable: true,
                  // selectedTileColor: AppColors.accentColor.withOpacity(0.1),
                  selected: selector.value == secondValue,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildCheckboxListTile(String title, RxBool value) {
    return Obx(
      () => CheckboxListTile(
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16.sp, // Scalable text size for consistency
            fontWeight:
                FontWeight.w500, // Medium weight for clearer readability
            color: Colors
                .grey[800], // Dark grey color for the text for better contrast
          ),
        ),
        value: value.value,
        onChanged: (bool? newValue) {
          if (newValue != null) {
            value.value = newValue;
          }
        },
        controlAffinity:
            ListTileControlAffinity.leading, // Checkbox on the left side
        activeColor:
            AppColors.primaryColor, // Color for the checkbox when active
        checkColor: Colors.white, // Color of the check icon
        contentPadding: EdgeInsets.symmetric(
            vertical: 4.h, horizontal: 8.w), // Padding for better touch area
        dense: true, // Makes the list tile a bit smaller
        tileColor:
            AppColors.textFieldLightBg, // Slightly transparent white background
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(10), // Rounded corners for the tile
          side: BorderSide(
              color: AppColors.primaryColor
                  .withOpacity(0.5)), // Subtle border color when not selected
        ),
        selectedTileColor:
            AppColors.primaryColor.withOpacity(0.2), // Background when selected
        selected: value.value, // Whether this tile is selected
      ),
    );
  }
}
