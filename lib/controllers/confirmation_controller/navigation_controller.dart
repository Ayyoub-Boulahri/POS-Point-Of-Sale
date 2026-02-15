
import 'package:get/get.dart';

class NavigationController extends GetxController {
  DateTime? lastPressed;

  Future<bool> onWillPop() async {
    final now = DateTime.now();
    final backButtonHasNotBeenPressedOrSnackbarHasBeenClosed = lastPressed == null ||
        now.difference(lastPressed!) > const Duration(seconds: 1);

    if (backButtonHasNotBeenPressedOrSnackbarHasBeenClosed) {
      lastPressed = now;
      Get.snackbar(
        'Confirmation',
        'Appuyez de nouveau pour quitter',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
      return false; // false will stop the pop
    }

    return true; // true will allow the pop
  }
}
