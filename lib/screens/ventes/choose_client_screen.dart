import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/client_controller.dart';
import 'package:pos/controllers/ventes_controllers/choose_client_controller.dart';
import 'package:pos/model/client.dart';
import 'package:pos/model/saving_mode.dart';
import 'package:pos/widget/app_drawer.dart';
import 'package:pos/widget/next_button.dart';

import '../../controllers/widget_controller/app_drawer_controller.dart';
import '../../routes/routes_names.dart';

class ChooseClientScreen extends StatelessWidget {
  ChooseClientScreen({super.key});

  final drawerController = Get.find<AppDrawerController>();

  @override
  Widget build(BuildContext context) {
    ClientController clientController = Get.put(ClientController());
    ChooseClientController chooseClientController =
        Get.put(ChooseClientController());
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
        title: const Text("Vente"),
      ),
      drawer: const AppDrawer(),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            NextButton(
              onPressed: () {
                chooseClientController.goToNextPage();
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // the profile Avatar

                Obx(
                      () {
                    return Column(
                      children: [
                        Container(
                          width: 160.w,
                          height: 160.w,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: chooseClientController.client.value.id != 0
                                  ? NetworkImage(
                                  "https://ui-avatars.com/api/?name=${chooseClientController.client.value.firstName}+${chooseClientController.client.value.lastName}&font-size=0.36&color=233467&background=random")
                                  : const AssetImage(
                                  "assets/images/user_placeholder.jpeg")
                              as ImageProvider,
                              fit: BoxFit.fill,
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(
                                80.w)), // Using half of the width/height
                            border: Border.all(
                              color: AppColors.primaryColor,
                              width: 2.0,
                            ),
                          ),
                        ),
                        10.verticalSpace,
                        Text(
                          chooseClientController.client.value.toString(),
                          style: const TextStyle(
                            fontSize: 22,
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        clientInfos(title: "Rabais : ", content: "0.00%"),
                        clientInfos(
                            title: "Total : ",
                            content:
                            "${chooseClientController.client.value.totalPurchases} DH"),
                      ],
                    );
                  },
                ),

                50.verticalSpace,
                Autocomplete<Client>(
                  optionsBuilder: (TextEditingValue textEditingValue) {
                    if (textEditingValue.text == "") {
                      return const Iterable.empty();
                    }
                    return clientController.clients.where((client) {
                      return client.firstName
                          .toLowerCase()
                          .contains(textEditingValue.text.toLowerCase()) ||
                          client.lastName
                              .toLowerCase()
                              .contains(textEditingValue.text.toLowerCase());
                    });
                  },
                  fieldViewBuilder: (context, textEditingController, focusNode,
                      onFieldSubmitted) {
                    return TextFormField(
                      controller: textEditingController,
                      focusNode: focusNode,
                      onEditingComplete: onFieldSubmitted,
                      decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.textFieldBackgroundColor,
                          hintText: "choose a client (obligatoir)",
                          border: OutlineInputBorder(
                            borderRadius:
                            BorderRadius.all(Radius.circular(10.r)),
                            borderSide: BorderSide.none,
                          ),
                          prefixIcon: const Icon(Icons.person)),
                    );
                  },
                  onSelected: (client) {
                    chooseClientController.setClient(client);
                  },
                ),
                20.verticalSpace,
                DropdownButtonFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10.r)),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    hintStyle: const TextStyle(
                      color: AppColors.texthintcolor,
                    ),
                    hintText: "Type de Payement",
                    fillColor: AppColors.textFieldBackgroundColor,
                    prefixIcon: const Icon(Icons.credit_card),
                  ),
                  value: chooseClientController.savingMode,
                  onChanged: (value) {
                    chooseClientController.savingMode = value!;
                  },
                  items: SavingMode.values
                      .map((option) => DropdownMenuItem(
                      value: option, child: Text(option.value)))
                      .toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    )
    );
  }

  Widget clientInfos({required String title, required String content}) {
    return SizedBox(
      width: 160,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: 'Roboto',
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          Text(
            content,
            style: TextStyle(
              fontFamily: 'Roboto',
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
