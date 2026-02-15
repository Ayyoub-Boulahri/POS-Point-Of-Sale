import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/ventes_controllers/add_item_vente_controller.dart';
import 'package:pos/controllers/ventes_controllers/vente_payment_controller.dart';
import 'package:pos/model/payment_type.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/widget/bottomBarButton.dart';
import 'package:pos/widget/payment_card.dart';
import 'package:pos/widget/text_field_infos.dart';

class VentePayementScreen extends StatelessWidget {
  const VentePayementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    VentePaymentController ventePaymentController =
        Get.put(VentePaymentController());

    AddItemVenteController addItemVenteController =
        Get.find<AddItemVenteController>();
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
              text: "Facture",
              onPressed: () {
                Get.toNamed(RoutesNames.factureVente);
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              tickeText(
                  title: "Nombres des articles",
                  content:
                      addItemVenteController.getNombresArticles().toString()),
              tickeText(
                  title: "Quantité des articles",
                  content:
                      addItemVenteController.getQuantityArticles().toString()),
              tickeText(
                  title: "Sous-total",
                  content: "${addItemVenteController.getSousTotal()} Dhs"),
              tickeText(
                  title: "20% TVA",
                  content: "${addItemVenteController.getPrixTVA()} Dhs"),
              tickeText(
                  title: "Total",
                  content: "${addItemVenteController.getTotal()} Dhs"),
              const Divider(
                endIndent: 4,
              ),
              Obx(() {
                return Column(
                  children: [
                    tickeText(
                        title: "Total Payment",
                        content:
                            "${ventePaymentController.totalPayments.value} Dhs"),
                    tickeText(
                        title: "Montant à payer",
                        content:
                            "${(ventePaymentController.montantAPayer.value * 100).round() / 100} Dhs"),
                  ],
                );
              }),
              const Divider(
                endIndent: 4,
              ),
              20.verticalSpace,
              Form(
                key: ventePaymentController.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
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
                      value: ventePaymentController.paymentType.value,
                      onChanged: (value) {
                        ventePaymentController
                            .setPaymentType(value as PaymentType);
                      },
                      items: PaymentType.values
                          .map((option) => DropdownMenuItem(
                              value: option, child: Text(option.value)))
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
                          ventePaymentController.montantPresenteController,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "the montant can be empty";
                        }
                        try {
                          double prix = double.parse(value);
                          if (((ventePaymentController.montantAPayer.value *
                                          100)
                                      .round() /
                                  100) ==
                              0.0) {
                            return "Payment complete";
                          }
                          if (prix < 0) {
                            return "the montant must not be negative";
                          }
                          if (prix >
                              (ventePaymentController.montantAPayer.value * 100)
                                      .round() /
                                  100) {
                            return "the montant must be less than or equal to ${(ventePaymentController.montantAPayer.value * 100).round() / 100}";
                          }
                          return null;
                        } catch (e) {
                          return "the montant must be a number";
                        }
                      },
                    ),
                    10.verticalSpace,
                    ElevatedButton(
                      onPressed: () {
                        if (ventePaymentController.formKey.currentState!
                            .validate()) {
                          ventePaymentController.addPayment();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.secondaryColor,
                          padding: const EdgeInsets.all(10)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.payment,
                            color: Colors.white,
                          ),
                          10.horizontalSpace,
                          Text(
                            "Ajouter Payement",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              20.verticalSpace,
              GetBuilder<VentePaymentController>(
                builder: (controller) {
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: ventePaymentController.payments.value
                        .length, 
                    itemBuilder: (context, index) {
                      final entry = ventePaymentController
                          .payments.value.entries
                          .elementAt(index);

                      final type = entry.key;
                      final somme = entry.value;
                      return PaymentCard(
                        type: type,
                        somme: somme,
                        onDelete: () {
                          ventePaymentController.removePayment(type);
                        },
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget tickeText({required String title, required String content}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16.sp,
          ),
        ),
        Text(
          content,
          style: TextStyle(
            fontSize: 16.sp,
          ),
        ),
      ],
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
                Get.toNamed(RoutesNames.chooseClient);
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
