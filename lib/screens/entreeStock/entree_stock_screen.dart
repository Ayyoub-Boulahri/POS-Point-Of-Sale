import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/entree_stock_controllers/entree_stock_controller.dart';
import 'package:pos/model/reception_mode.dart';
import 'package:pos/widget/app_drawer.dart';
import 'package:pos/widget/next_button.dart';

import '../../controllers/widget_controller/app_drawer_controller.dart';
import '../../routes/routes_names.dart';

class EntreeStockScreen extends StatelessWidget {
  EntreeStockScreen({super.key});

  final drawerController = Get.find<AppDrawerController>();

  @override
  Widget build(BuildContext context) {
    final EntreeStockController entreeStockController =
        Get.put(EntreeStockController());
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
        title: const Text("Entrée Stock"),
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(
                "assets/icons/stock.svg",
                width: 160.w,
                height: 160.h,
              ),
              50.verticalSpace,
              Text(
                "Choisir le mode de Réception",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              30.verticalSpace,

              // reception mode dropdown

              DropdownButtonFormField(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(20.0),
                    ),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  hintStyle: TextStyle(
                    color: AppColors.texthintcolor,
                  ),
                  hintText: "Mode de Réception",
                  fillColor: AppColors.textFieldDarkBg,
                ),
                value: entreeStockController.receptionMode.value,
                onChanged: (value) {
                  entreeStockController
                      .setReceptionMode(value as ReceptionMode);
                },
                items: EntreeStockController.options
                    .map((option) => DropdownMenuItem(
                    value: option, child: Text(option.value)))
                    .toList(),
              ),
              20.verticalSpace,

              // source stock dropdown

              DropdownButtonFormField(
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
                  hintText: "Source de stock",
                  fillColor: AppColors.textFieldDarkBg,
                ),
                value: entreeStockController.sourceStock,
                onChanged: (value) {
                  entreeStockController.setSourceStock(value.toString());
                },
                items: EntreeStockController.places
                    .map((place) =>
                    DropdownMenuItem(value: place, child: Text(place)))
                    .toList(),
              ),

              20.verticalSpace,

              // destination stock dropdown

              Obx(() {
                if (entreeStockController.receptionMode.value ==
                    ReceptionMode.requisition) {
                  return DropdownButtonFormField(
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
                      hintText: "Destination de stock",
                      fillColor: const Color.fromARGB(255, 196, 196, 196),
                    ),
                    value: entreeStockController.destinationStock,
                    onChanged: (value) {
                      entreeStockController
                          .setDestinationStock(value.toString());
                    },
                    items: EntreeStockController.places
                        .map((place) =>
                        DropdownMenuItem(value: place, child: Text(place)))
                        .toList(),
                  );
                }
                return const SizedBox();
              }),
              20.verticalSpace,

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  NextButton(
                    onPressed: () {
                      entreeStockController.validateReceptionInfos();
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    )
    );
  }
}
