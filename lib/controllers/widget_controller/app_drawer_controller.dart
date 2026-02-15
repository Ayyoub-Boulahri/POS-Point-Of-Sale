
import 'package:get/get.dart';

class AppDrawerController extends GetxController {
  RxString selectedScreen = 'Accueil'.obs;

  void changeScreen(String screenName) {
    selectedScreen.value = screenName;
  }
}