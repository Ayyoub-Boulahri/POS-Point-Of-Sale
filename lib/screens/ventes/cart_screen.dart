import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/ventes_controllers/add_item_vente_controller.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/screens/ventes/vente_payement_screen.dart';
import 'package:pos/widget/cart_item_card.dart';
import 'package:pos/widget/next_button.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AddItemVenteController addItemVenteController =
        Get.find<AddItemVenteController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("cart"),
      ),
      bottomNavigationBar: BottomAppBar(
        notchMargin: 0,
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GetBuilder<AddItemVenteController>(
              builder: (controller) {
                return Text(
                  "Total : ${addItemVenteController.getTotal().toString()} DH",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
            NextButton(
              onPressed: () => Get.toNamed(RoutesNames.ventePayment),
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
                  itemCount: addItemVenteController.articles.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 6.h),
                      child: CartItemCard(
                        article: addItemVenteController.articles[index],
                      ),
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
