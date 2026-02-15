import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pos/dependency_injection.dart';
import 'package:pos/routes/routes_names.dart';

import '../constants/app_colors.dart';
import 'auth_controller.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Color?> backgroundColorAnimation;
  late Animation<double> fadeAnimation;
  final AuthController authController = Get.put(AuthController());

  @override
  void onInit() {
    super.onInit();

    animationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    backgroundColorAnimation = ColorTween(
      begin: Colors.white,
      end: AppColors.primaryColor,
    ).animate(animationController);

    fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(animationController);

    animationController.forward().then((value) {
      Future.delayed(const Duration(milliseconds: 500), navigateToNextPage);
    });
  }

  void navigateToNextPage() {
    if (authController.isUserLoggedIn.value) {
      Get.offNamed(RoutesNames.home);
      DependencyInjection.init();
    } else {
      Get.offNamed(RoutesNames.login);
      DependencyInjection.init();
    }
  }

  @override
  void onClose() {
    animationController.dispose();
    authController.dispose();
    super.onClose();
  }
}
