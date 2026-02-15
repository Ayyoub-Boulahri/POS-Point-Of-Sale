import 'package:get/get.dart';
import 'package:pos/controllers/ventes_controllers/add_item_vente_controller.dart';
import 'package:pos/model/client.dart';
import 'package:pos/model/payment_type.dart';
import 'package:pos/model/saving_mode.dart';
import 'package:pos/model/type_page.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/widget/snackbars.dart';

class ChooseClientController extends GetxController {
  Rx<Client> client = Client(
          id: 0,
          firstName: "",
          lastName: "",
          email: "",
          totalPurchases: 0,
          outstandingBalance: 0,
          paymentType: PaymentType.cash)
      .obs;

  SavingMode savingMode = SavingMode.recuVentes;

  final AddItemVenteController addItemVenteController =
      Get.put(AddItemVenteController());

  void setClient(Client newClient) {
    client.value = newClient.copyWith();
    print(client);
    update();
  }

  void goToNextPage() {
    if (client.value.id != 0) {
      Get.toNamed(RoutesNames.addItemStock, arguments: {
        "controller": addItemVenteController,
        "typePage": Typepage.vente
      });
    } else {
      SnackBars.showErrorSnackBar(content: "you must choose a client");
    }
  }
}
