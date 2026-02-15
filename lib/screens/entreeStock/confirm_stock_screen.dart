import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/entree_stock_controllers/add_item_stock_controller.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/screens/entreeStock/entree_stock_extra_infos_screen.dart';
import 'package:pos/widget/next_button.dart';
import 'package:pos/widget/stock_item_card.dart';

class ConfirmStockScreen extends StatelessWidget {
  const ConfirmStockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AddItemStockController addItemStockController =
        Get.find<AddItemStockController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Entrée Stock"),
      ),
      bottomNavigationBar: BottomAppBar(
        notchMargin: 0,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GetBuilder<AddItemStockController>(
              builder: (controller) {
                return Text(
                  "Total : ${addItemStockController.getTotal().toString()} DH",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
            NextButton(
              onPressed: () =>
                  Get.toNamed(RoutesNames.entreeStockExtraInfos),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "Items List",
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            20.verticalSpace,
            Obx(
              () => Expanded(
                child: ListView.builder(
                  itemCount: addItemStockController.articles.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 6.h),
                      child: StockItemCard(
                          article: addItemStockController.articles[index]),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
