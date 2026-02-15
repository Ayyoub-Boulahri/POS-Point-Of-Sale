import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'package:pos/widget/no_connection_dialog.dart';

class NetworkController extends GetxController {
  final Connectivity _connectivity = Connectivity();

  @override
  void onInit() {
    super.onInit();
    _connectivity.onConnectivityChanged
        .listen((List<ConnectivityResult>? connectionResults) {
      if (connectionResults != null && connectionResults.isNotEmpty) {
        _updateConnectionStatus(connectionResults.first);
      }
    });
  }

  void _updateConnectionStatus(ConnectivityResult connectionResult) {
    if (connectionResult == ConnectivityResult.none) {
      Get.dialog(
        const NoConnectionDialog(),
        barrierDismissible: false,
      );
    } else if (Get.isDialogOpen!) {
      Get.back();
    }
  }
}
