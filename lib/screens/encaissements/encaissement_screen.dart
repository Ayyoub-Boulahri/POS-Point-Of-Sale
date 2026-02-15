
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/screens/encaissements/total_encaissements_section.dart';

import '../../controllers/encaissements_controllers/encaissements_controller.dart';
import '../../controllers/widget_controller/app_drawer_controller.dart';
import '../../widget/app_drawer.dart';
import 'encaissement_card.dart';

class EncaissementScreen extends StatelessWidget {
  EncaissementScreen({super.key});

  // Initialisation du contrôleur avec GetX
  final EncaissementsController controller = Get.put(EncaissementsController());

  final drawerController = Get.find<AppDrawerController>();

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false,
        onPopInvoked: (didPop) {
          if(!didPop){
            Get.offNamed(RoutesNames.home);
            drawerController.selectedScreen('Accueil');
          }
        },
        child: Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text('Encaissements', style: TextStyle(fontSize: 22.sp)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => controller.nouvelEncaissement(),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.encaissements.isEmpty) {
                return const Center(child: Text('Aucun encaissement à afficher.'));
              }
              return ListView.builder(
                itemCount: controller.encaissements.length,
                itemBuilder: (context, index) {
                  final encaissement = controller.encaissements[index];
                  return EncaissementCard(
                    encaissement: encaissement,
                    onCardTap: () {
                      Get.toNamed(RoutesNames.encaissementDetail, arguments: encaissement);
                    },
                    onCloseTap: () => controller.showCloseDialog(encaissement),
                  );
                },
              );
            }),
          ),
          const TotalEncaissementsSection(),
        ],
      ),
      drawer: const  AppDrawer(),
    )
    );
  }
}
