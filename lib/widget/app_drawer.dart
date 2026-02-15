import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/routes/routes_names.dart';

import '../controllers/auth_controller.dart';
import '../controllers/widget_controller/app_drawer_controller.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();

    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white, Colors.grey.shade200],
          ),
        ),
        child: ListView(
          children: [
            _buildDrawerHeader(authController),
            ..._buildDrawerListTiles(),
            const Divider(),
            ListTile(
              leading:
                  const Icon(Icons.logout, color: AppColors.secondaryColor),
              title: const Text('Déconnexion'),
              onTap: () {
                authController.confirmSignOut();
                //Get.offAll(() => const LoginScreen());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerHeader(AuthController authController) {
    return Obx(() {
      final user = authController.currentUser.value;
      return UserAccountsDrawerHeader(
        accountName: Text(
          '${user?.firstName} ${user?.lastName}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        accountEmail: Text(
          user?.userName ?? 'Aucun email',
          style: const TextStyle(fontWeight: FontWeight.normal, fontSize: 12),
        ),
        currentAccountPicture: GestureDetector(
            onTap: () => Get.toNamed(RoutesNames.profile),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2.sp),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 4,
                    offset: const Offset(0, 2), // changes position of shadow
                  ),
                ],
              ),
              child: CircleAvatar(
                backgroundImage: NetworkImage(user != null
                    ? "https://ui-avatars.com/api/?name=${user.firstName}+${user.lastName}&color=23346&background=DBE1FF"
                    : "https://ui-avatars.com/api/?name=Non+Connecté&color=23346&background=DBE1FF"),
              ),
            )),
        decoration: const BoxDecoration(color: AppColors.primaryColor),
      );
    });
  }

  List<Widget> _buildDrawerListTiles() {
    final List<Map<String, dynamic>> drawerItems = [
      {
        "title": "Accueil",
        "icon": Icons.home,
        "onTap": () {
          Get.offNamed(RoutesNames.home);
        }
      },
      {
        "title": "Clients",
        "icon": Icons.person,
        "onTap": () {
          Get.offNamed(RoutesNames.client);
        }
      },
      {
        "title": "Articles",
        "icon": Icons.sell,
        "onTap": () => Get.offNamed(RoutesNames.articles),
      },
      {
        "title": "Articles en Kits",
        "icon": Icons.layers,
        "onTap": () => Get.offNamed(RoutesNames.articlesEnKit)
      },
      {
        "title": "Entrées Stock",
        "icon": Icons.inventory,
        "onTap": () => Get.offNamed(RoutesNames.entreeStock),
      },
      {
        "title": "Ventes",
        "icon": Icons.shopping_bag_sharp,
        "onTap": () => Get.offNamed(RoutesNames.chooseClient),
      },
      {
        "title": "Encaissements",
        "icon": Icons.credit_card_sharp,
        "onTap": () {
          Get.offNamed(RoutesNames.encaissement);
        }
      },
    ];
    return drawerItems.map((item) {
      return listTile(
          title: item["title"], icon: item["icon"], onTap: item["onTap"]);
    }).toList();
  }

  Widget listTile({
    required String title,
    required IconData icon,
    VoidCallback? onTap,
  }) {
    final AppDrawerController drawerController = Get.put(AppDrawerController());

    // Obx pour écouter les changements d'état
    return Obx(() {
      // Vérifiez si l'élément est sélectionné en utilisant le contrôleur
      bool isSelected = drawerController.selectedScreen.value == title;

      return Container(
        //margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.secondaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(0.r),
        ),
        child: ListTile(
          leading: Icon(
            icon,
            color: isSelected ? Colors.white : AppColors.secondaryColor,
            size: 24.sp,
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          onTap: () {
            // Mise à jour de l'élément sélectionné en utilisant le contrôleur
            drawerController.selectedScreen(title);
            if (onTap != null) onTap();
          },
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
          tileColor: Colors.white.withOpacity(0.8),
          hoverColor: AppColors.primaryColor.withOpacity(0.2),
        ),
      );
    });
  }
}
