import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/user.dart';

class AuthController extends GetxController {
  final formKeyAuth = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final double commonHeight = 65.h;
  final double commonWidth = 340.w;

  var isUserLoggedIn = false.obs;
  var currentUser = Rxn<User>();
  var passwordVisible = true.obs;

  @override
  void onInit() async {
    super.onInit();
    final prefs = await SharedPreferences.getInstance();
    isUserLoggedIn.value = prefs.getBool('isLoggedIn') ?? false;
    if (isUserLoggedIn.value) {
      String? userName = prefs.getString('userName');
      String? firstName = prefs.getString('firstName');
      String? lastName = prefs.getString('lastName');
      String? role = prefs.getString('role');

      if ([userName, firstName, lastName, role].any((element) => element == null)) {
        print("Une des valeurs essentielles est nulle.");
        return;
      }

      currentUser.value = User(
        userName: userName!,
        firstName: firstName!,
        lastName: lastName!,
        password: '',
        role: role!,
      );
      print("Utilisateur connecté: ${currentUser.value?.firstName} ${currentUser.value?.lastName}");
    }
  }



  void togglePasswordVisibility() => passwordVisible.toggle();

  void login(String email, String password) async {
    final user = listUsers.firstWhereOrNull((p) => p.userName.toLowerCase() == email.toLowerCase() && p.password == password);
    if (user != null) {
      print("Logging in with user: ${user.firstName} ${user.lastName}"); // Ajouter pour le débogage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('userName', user.userName);
      await prefs.setString('firstName', user.firstName);
      await prefs.setString('lastName', user.lastName);
      await prefs.setString('role', user.role);

      currentUser.value = user;
      isUserLoggedIn.value = true;
      Get.offAllNamed(RoutesNames.home);
    } else {
      Get.snackbar("Échec de la connexion", "Identifiants ou mot de passe incorrects", snackPosition: SnackPosition.BOTTOM);
    }
  }

  void confirmSignOut() {
    Get.dialog(
      AlertDialog(
        backgroundColor: Colors.white, // Utilisez votre couleur de fond préférée
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text('Confirmer la Déconnexion', style: TextStyle(color: Colors.black)),
        content: Text('Êtes-vous sûr de vouloir vous déconnecter?', style: TextStyle(color: Colors.grey[600])),
        actions: <Widget>[
          TextButton(
            onPressed: () => Get.back(), // Ferme la boîte de dialogue
            child: Text('Annuler', style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () {
              // Ajoutez ici votre logique pour gérer la déconnexion effective
              Get.back(); // Ferme la boîte de dialogue après la confirmation
              logout(); // Supposons que cette méthode gère la déconnexion
            },
            child: Text('Confirmer', style: TextStyle(color: Colors.green)),
          ),
        ],
      ),
    );
  }


  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn');
    isUserLoggedIn.value = false;
    Get.offAllNamed(RoutesNames.login);
  }

  bool verifyLogin(String email, String password) {
    final user = listUsers.firstWhereOrNull((p) => p.userName.toLowerCase() == email.toLowerCase() && p.password == password);
    return user != null;
  }
}

List<User> listUsers = [
  User(userName: "johndoe@example.com", password: "password123", firstName: "John", lastName: "Doe", role: 'Admin'),
  User(userName: "azer@aa.com", password: "azer", firstName: "aze", lastName: "rty", role: 'Vendeur'),
  User(userName: "a@a.aa", password: "a", firstName: "a", lastName: "a", role: 'admin'),
];
