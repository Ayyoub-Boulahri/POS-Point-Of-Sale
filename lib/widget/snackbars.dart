import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';

class SnackBars {
  static void showErrorSnackBar(
      {String title = "something went wrong", String content = ""}) {
    Get.snackbar(
      title,
      content,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(10),
    );
  }

  static void showSuccessSnackBar({String title = "", String content = ""}) {
    Get.snackbar(
      title,
      content,
      backgroundColor: AppColors.secondaryColor,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(10),
    );
  }
}
