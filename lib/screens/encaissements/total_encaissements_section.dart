
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/encaissements_controllers/encaissements_controller.dart';

class TotalEncaissementsSection extends StatelessWidget {

  const TotalEncaissementsSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EncaissementsController>();

    //final paddingVertical = GetPlatform.isIOS ? 40 : 16;
    final double paddingVertical;
    GetPlatform.isIOS ? paddingVertical = 40 : paddingVertical = 16;

    return Container(
      padding: EdgeInsets.symmetric(vertical: paddingVertical, horizontal: 16),
      color: Colors.grey[200],
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Total en caisse:',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          Obx(() => Text(
            '${controller.totalEncaissements.value.toStringAsFixed(2)} MAD',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.green,
            ),
          )),
          /*Text(
            '${totalEncaissements.toStringAsFixed(2)} MAD',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.green,
            ),*/
        ],
      ),
    );
  }
}