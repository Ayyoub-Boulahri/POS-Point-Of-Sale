import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pos/controllers/ventes_controllers/add_item_vente_controller.dart';
import 'package:pos/model/payment_type.dart';

class VentePaymentController extends GetxController {
  final AddItemVenteController addItemVenteController =
      Get.find<AddItemVenteController>();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController montantPresenteController =
      TextEditingController(text: "0");
  Rx<PaymentType> paymentType = PaymentType.cash.obs;

  Rx<double> montantAPayer = 0.0.obs;
  Rx<double> totalPayments = 0.0.obs;

  Rx<HashMap<PaymentType, double>> payments =
      HashMap<PaymentType, double>().obs;

  @override
  void onInit() {
    super.onInit();
    montantAPayer.value = addItemVenteController.getTotal();
  }

  void setPaymentType(PaymentType paymentType) {
    this.paymentType.value = paymentType;
    update();
  }

  void addPayment() {
    if (payments.value.containsKey(paymentType.value)) {
      payments.value[paymentType.value] =
          double.parse(montantPresenteController.text) +
              payments.value[paymentType.value]!;
    } else {
      payments.value[paymentType.value] =
          double.parse(montantPresenteController.text);
    }

    montantAPayer.value -= double.parse(montantPresenteController.text);
    totalPayments.value += double.parse(montantPresenteController.text);

    montantPresenteController.text = "0";

    update();
    print(payments.value);
  }

  void removePayment(PaymentType type) {
    double somme = payments.value[type]!;
    montantAPayer.value += somme;
    totalPayments.value -= somme;
    payments.value.remove(type);
    update();
  }
}
