import 'package:get/get.dart';
import 'package:pos/controllers/entree_stock_controllers/add_item_stock_controller.dart';
import 'package:pos/model/reception_mode.dart';
import 'package:pos/model/type_page.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/widget/snackbars.dart';

class EntreeStockController extends GetxController {
  static final List<ReceptionMode> options = [
    ReceptionMode.receptionner,
    ReceptionMode.retour,
    ReceptionMode.requisition,
  ];
  static final List<String> places = ["Marjane", "BMO"];

  Rx<ReceptionMode> receptionMode = ReceptionMode.receptionner.obs;
  String? sourceStock;
  String? destinationStock;
  final AddItemStockController addItemStockController =
      Get.put(AddItemStockController());

  void setReceptionMode(ReceptionMode receptionValue) {
    receptionMode.value = receptionValue;
    update();
  }

  void setSourceStock(String sourceStock) {
    this.sourceStock = sourceStock;
    update();
  }

  void setDestinationStock(String destinationStock) {
    this.destinationStock = destinationStock;
    update();
  }

  validateReceptionInfos() {
    if (sourceStock != null) {
      if (receptionMode.value == ReceptionMode.requisition) {
        if (destinationStock != null) {
          Get.toNamed(RoutesNames.addItemStock, arguments: {
            "controller": addItemStockController,
            "typePage": Typepage.stock
          });
        }
      } else {
        Get.toNamed(RoutesNames.addItemStock, arguments: {
          "controller": addItemStockController,
          "typePage": Typepage.stock
        });
      }
    } else {
      SnackBars.showErrorSnackBar(
          title: "Fill all the required infos first",
          content: "you are miss some infos empty");
    }
  }
}
