import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pos/model/payment_type.dart';
import 'package:pos/model/supplier.dart';

class EntreeStockExtraInfosController extends GetxController {
  RxList<Supplier> suppliers = <Supplier>[].obs;
  Supplier? supplier;
  Rx<PaymentType> paymentType = PaymentType.cash.obs;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController supplierController = TextEditingController();
  final TextEditingController commentaireController = TextEditingController();
  final TextEditingController referenceController = TextEditingController();
  final TextEditingController montantPresenteController =
      TextEditingController(text: "0");

  @override
  void onInit() {
    super.onInit();
    getAllSupplierss();
  }

  void getAllSupplierss() async {
    final String response =
        await rootBundle.loadString('assets/data/suppliers.json');
    final data = await json.decode(response);
    final List<Supplier> articlesList =
        (data as List).map((article) => Supplier.fromMap(article)).toList();
    suppliers.assignAll(articlesList);
  }

  void setPaymentType(PaymentType paymentType) {
    this.paymentType.value = paymentType;
    update();
  }
}
