import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pos/controllers/articles_screen_controller.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

class BarcodeScannerController extends GetxController {
  late QRViewController qrController;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'barcode');
  final ArticlesScreenController articlesScreenController =
      Get.put(ArticlesScreenController());
  bool isCodeProcessed = false;
  String? oldCode;

  void onQRViewCreated(
      QRViewController controller,
      Function(String scannedCode,
              BarcodeScannerController barcodeScannerController)
          onCodeScanned) {
    qrController = controller;
    qrController.scannedDataStream.listen((scanData) {
      String? scannedQR = scanData.code;
      onCodeScanned(scannedQR!, this);
    });
  }

  @override
  void onClose() {
    qrController.dispose();
    super.onClose();
  }
}
