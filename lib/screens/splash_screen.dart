import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../controllers/splash_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SplashController splashController = Get.put(SplashController());

    return Scaffold(
        body: AnimatedBuilder(
      animation: splashController.animationController,
      builder: (context, child) {
        return Container(
          //Decoration qui integre la gradiation des couleur
          /*decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
            splashController.backgroundColorAnimation.value ?? Colors.white,
            AppColors.secondaryColor,
            AppColors.primaryColor
          ], begin: Alignment.topRight, end: Alignment.bottomLeft)),*/
          color: Colors.white,
          child: Center(
              child: FadeTransition(
                  opacity: splashController.fadeAnimation,
                  child: Lottie.asset(
                      'assets/lottie/animation_welcome_new_color.json'))
          ),
        );
      },
    ));
    //Cette partie responsable d'une annimation non utuliser pour le moment
    /*return Scaffold(
        body: AnimatedBuilder(
          animation: splashController.animationController,
          builder: (context, child) {
            return Container(
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    splashController.backgroundColorAnimation.value ?? Colors.white,
                    AppColors.secondaryColor,
                    AppColors.primaryColor
                  ], begin: Alignment.topRight, end: Alignment.bottomLeft)),
              child: Center(
                  child: FadeTransition(
                      opacity: splashController.fadeAnimation,
                      child: Image.asset('assets/medyouin_logo/medyouin_logo.png')
                  )),
            );
          },
        ));*/
  }
}
