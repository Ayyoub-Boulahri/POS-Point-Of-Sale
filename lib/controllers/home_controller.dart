
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  RxBool canPop = false.obs;
  DateTime? lastPressed;

  void handleBackPress() {
    final now = DateTime.now();
    // Check if the back button was last pressed more than two seconds ago.
    if (lastPressed == null || now.difference(lastPressed!) > const Duration(seconds: 2)) {
      lastPressed = now;
      // Display a snackbar warning the user to press again to exit.
      Get.snackbar(
        'Attention',
        'Appuyez à nouveau pour quitter',
        snackPosition: SnackPosition.BOTTOM,
      );
      // Set canPop to false to prevent the app from exiting.
      canPop.value = false;
    } else {
      // If the back button is pressed again within two seconds, allow the app to exit.
      canPop.value = true;
      // Optionally, you can directly invoke closing the app here, depending on your app's design.
      // For instance, if you're on Android, you might call:
      if (Get.context != null) {
        SystemNavigator.pop();
      }
    }
  }
}
