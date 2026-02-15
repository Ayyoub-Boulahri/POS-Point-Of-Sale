import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/entree_stock_controllers/add_item_stock_controller.dart';
import 'package:pos/model/article.dart';

class StockItemCard extends StatelessWidget {
  final Article article;
  const StockItemCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final AddItemStockController addItemStockController = Get.find();
    final TextEditingController qntTxt =
        TextEditingController(text: article.quantity.toString());
    final TextEditingController prixTxt =
        TextEditingController(text: article.costPrice.toString());

    return Slidable(
      endActionPane: ActionPane(
        motion: const StretchMotion(),
        children: [
          SlidableAction(
            onPressed: (context) =>
                showConfirmationDialog(context, addItemStockController),
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'delete',
          ),
        ],
      ),
      child: Card(
        elevation: 2,
        shadowColor: AppColors.textLightColor.withOpacity(0.2),
        color: Colors.white,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Image.asset(
                  article.image,
                  width: 80.w,
                  height: 80.h,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      article.name,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    2.verticalSpace,
                    Text(
                      "Code : ${article.itemNumber}",
                      style: TextStyle(
                          fontSize: 12.sp, color: AppColors.textLightColor),
                    ),
                    4.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _priceField(article, prixTxt, addItemStockController),
                        _quantitySelector(
                            addItemStockController, qntTxt, article),
                      ],
                    ),
                    4.verticalSpace,
                    _totalPrice(article),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _priceField(Article articlen, TextEditingController prixTxt,
      AddItemStockController addItemStockController) {
    return Row(
      children: [
        Container(
          width: 60.w,
          alignment: Alignment.center,
          child: TextFormField(
            keyboardType: TextInputType.number,
            controller: prixTxt,
            textAlign: TextAlign.center,
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(vertical: 0),
              isDense: true,
              border: InputBorder.none,
              filled: true,
              fillColor: AppColors.textFieldLightBg,
            ),
            validator: (value) {
              if (value!.isEmpty || double.parse(value) == 0) {
                return "price must not be empty or 0";
              }
              return null;
            },
            onChanged: (value) {
              try {
                if (value.isNotEmpty && double.parse(value) >= 0) {
                  addItemStockController.updateCostPrix(
                      article.itemNumber, double.parse(value));
                }
              } catch (e) {}
            },
          ),
        ),
        4.horizontalSpace,
        Text("DH",
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _quantitySelector(AddItemStockController addItemStockController,
      TextEditingController qntTxt, Article article) {
    return Row(
      children: [
        _selectorButton(
          Icons.remove,
          () {
            if (article.quantity > 1) {
              addItemStockController.decrementQnt(article.itemNumber);
              qntTxt.text = (int.parse(qntTxt.text) - 1).toString();
            }
          },
          AppColors.accentColor,
        ),
        Container(
          width: 40.w,
          alignment: Alignment.center,
          child: TextFormField(
            controller: qntTxt,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(vertical: 0),
              isDense: true,
              border: InputBorder.none,
              filled: true,
              fillColor: AppColors.textFieldLightBg,
            ),
            validator: (value) {
              if (value!.isEmpty || int.parse(value) == 0) {
                return "quantity must not be empty or 0";
              }
              return null;
            },
            onChanged: (value) {
              try {
                int qnt = int.parse(value);
                if (qnt > 0) {
                  addItemStockController.updateQnt(article.itemNumber, qnt);
                }
              } catch (e) {}
            },
          ),
        ),
        _selectorButton(
          Icons.add,
          () {
            addItemStockController.incrementQnt(article.itemNumber);
            qntTxt.text = (int.parse(qntTxt.text) + 1).toString();
          },
          AppColors.secondaryColor,
        ),
      ],
    );
  }

  Widget _selectorButton(IconData icon, VoidCallback onPressed, Color color) {
    return InkWell(
      onTap: onPressed,
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Icon(icon, color: color, size: 24.sp),
      ),
    );
  }

  Widget _totalPrice(Article article) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Total :",
          style: TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 14.sp,
          ),
        ),
        GetBuilder<AddItemStockController>(
          builder: (controller) => Text(
            "${((article.costPrice * article.quantity) * 100) / 100} DH",
            style: TextStyle(
              color: AppColors.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 16.sp,
            ),
          ),
        )
      ],
    );
  }

  showConfirmationDialog(
      BuildContext context, AddItemStockController addItemStockController) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm'),
          content: const Text('Are you sure you want to remove this item'),
          actions: <Widget>[
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                addItemStockController.removeArticle(article.itemNumber);
                Get.back();
                if (addItemStockController.isArtilcesEmpty()) Get.back();
              },
              child: const Text(
                'Yes',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.textFieldBackgroundColor,
              ),
              onPressed: () {
                Get.back();
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
