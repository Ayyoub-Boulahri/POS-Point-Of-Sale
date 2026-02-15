import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/entree_stock_controllers/add_item_stock_controller.dart';
import 'package:pos/controllers/entree_stock_controllers/entree_stock_extra_infos_controller.dart';
import 'package:pos/model/payment_type.dart';
import 'package:pos/model/supplier.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/widget/bottomBarButton.dart';
import 'package:pos/widget/text_field_infos.dart';

class EntreeStockExtraInfosScreen extends StatelessWidget {
  const EntreeStockExtraInfosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    EntreeStockExtraInfosController entreeStockExtraInfosController =
        Get.put(EntreeStockExtraInfosController());

    AddItemStockController addItemStockController =
        Get.find<AddItemStockController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Entrée Stock"),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            bottomBarButton(
              bgColor: AppColors.accentColor,
              icon: Icons.clear_outlined,
              text: "Annuler",
              onPressed: () => showConfirmationDialog(context),
            ),
            bottomBarButton(
              bgColor: AppColors.secondaryColor,
              icon: Icons.check,
              text: "Terminer",
              onPressed: () {
                if (entreeStockExtraInfosController.formKey.currentState!
                    .validate()) {
                  Get.toNamed(RoutesNames.receiptStock);
                }
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Form(
            key: entreeStockExtraInfosController.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Fournisseur",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),

                10.verticalSpace,

                // suppliers text field with autocomplete

                Autocomplete<Supplier>(
                  optionsBuilder: (TextEditingValue textEditingValue) {
                    if (textEditingValue.text == "") {
                      return const Iterable.empty();
                    }
                    return entreeStockExtraInfosController.suppliers
                        .where((supplier) {
                      return supplier.firstName
                              .toLowerCase()
                              .contains(textEditingValue.text.toLowerCase()) ||
                          supplier.lastName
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
                      validator: (value) {
                        if (value!.isEmpty) {
                          entreeStockExtraInfosController.supplier = null;
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.textFieldBackgroundColor,
                          hintText: "choose a supplier (facultatif)",
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(10.r)),
                            borderSide: BorderSide.none,
                          ),
                          prefixIcon: const Icon(Icons.local_shipping_rounded)),
                    );
                  },
                  onSelected: (supplier) {
                    entreeStockExtraInfosController.supplier = supplier;
                  },
                ),

                20.verticalSpace,
                textFieldInfos(
                  label: "Commentaire",
                  hintText: "write a description for this entree stock",
                  inputType: TextInputType.multiline,
                  maxLines: 6,
                  controller:
                      entreeStockExtraInfosController.commentaireController,
                ),
                20.verticalSpace,
                textFieldInfos(
                  label: "Référence",
                  hintText: "Référence",
                  icon: Icons.key,
                  controller:
                      entreeStockExtraInfosController.referenceController,
                ),
                20.verticalSpace,
                Text(
                  "Type Paiement",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),

                10.verticalSpace,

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
                  value: entreeStockExtraInfosController.paymentType.value,
                  onChanged: (value) {
                    entreeStockExtraInfosController
                        .setPaymentType(value as PaymentType);
                  },
                  items: PaymentType.values
                      .map((option) => DropdownMenuItem(
                          value: option,
                          child: Text(option.value)))
                      .toList(),
                ),

                20.verticalSpace,
                textFieldInfos(
                  label: "Montant Présenté",
                  hintText: "Montant Présenté",
                  inputType: TextInputType.number,
                  icon: Icons.attach_money,
                  suffixText: "DH",
                  controller:
                      entreeStockExtraInfosController.montantPresenteController,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "the montant can be empty";
                    }
                    try {
                      double prix = double.parse(value);
                      if (prix < 0) {
                        return "the montant must not be negative";
                      }
                      if (prix > addItemStockController.getTotal()) {
                        return "the montant must be less than or equal to ${addItemStockController.getTotal()}";
                      }
                      return null;
                    } catch (e) {
                      return "the montant must be a number";
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  showConfirmationDialog(BuildContext context) {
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
                Get.toNamed(RoutesNames.entreeStock);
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
