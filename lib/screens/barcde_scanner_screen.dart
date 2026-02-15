import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/controllers/barcode_scanner_controller.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

class BarcodeScannerScreen extends StatelessWidget {
  Function(
          String scannedCode, BarcodeScannerController barcodeScannerController)
      onCodeScanned = (ScannedCode, barcodeScannerController) {};
  BarcodeScannerScreen({required this.onCodeScanned, super.key});

  @override
  Widget build(BuildContext context) {
    final BarcodeScannerController barcodeScannerController =
        Get.put(BarcodeScannerController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scanne produit'),
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            flex: 4,
            child: QRView(
              key: barcodeScannerController.qrKey,
              onQRViewCreated: (qrController) =>
                  barcodeScannerController.onQRViewCreated(
                qrController,
                onCodeScanned,
              ),
              overlay: QrScannerOverlayShape(
                borderColor: Colors.red,
                borderRadius: 10,
                borderLength: 30,
                borderWidth: 10.w,
                cutOutWidth: 300.w,
                cutOutHeight: 140.h,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
