
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../routes/routes_names.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    //  accéder à  AuthController ici pour vérifier si l'utilisateur est connecté
    final AuthController authController = Get.find<AuthController>();
    if (!authController.isUserLoggedIn.value) {
      // Si l'utilisateur n'est pas connecté, redirigez-le vers la page de connexion
      return const RouteSettings(name: RoutesNames.login);
    }
    print('Current user is : name : ${authController.currentUser.value?.firstName}');
    // Laissez passer si l'utilisateur est connecté
    return null;
  }
}
