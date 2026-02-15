import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pos/controllers/auth_controller.dart';
import 'package:pos/controllers/ventes_controllers/add_item_vente_controller.dart';
import 'package:pos/controllers/ventes_controllers/choose_client_controller.dart';
import 'package:pos/controllers/ventes_controllers/vente_payment_controller.dart';
import 'package:pos/model/client.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/widget/printing_facture.dart';
import 'package:printing/printing.dart';

class FactureController extends GetxController {
  ChooseClientController chooseClientController =
      Get.find<ChooseClientController>();
  AddItemVenteController addItemVenteController =
      Get.find<AddItemVenteController>();
  VentePaymentController ventePaymentController =
      Get.find<VentePaymentController>();
  AuthController authController = Get.find<AuthController>();
  String? date;
  int nombreArticles = 0;
  int quantityArticles = 0;
  double sousTotal = 0.0;
  double tvaTotal = 0.0;
  double? total;
  double totalPayments = 0.0;
  double montantAPayer = 0.0;
  String? employeeName;
  Client? client;

  @override
  void onInit() {
    super.onInit();
    date = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    total = addItemVenteController.getTotal();
    nombreArticles = addItemVenteController.getNombresArticles();
    quantityArticles = addItemVenteController.getQuantityArticles();
    sousTotal = addItemVenteController.getSousTotal();
    tvaTotal = addItemVenteController.getPrixTVA();
    totalPayments =
        (ventePaymentController.totalPayments.value * 100).round() / 100;
    montantAPayer =
        (ventePaymentController.montantAPayer.value * 100).round() / 100;

    employeeName =
        "${authController.currentUser.value!.firstName} ${authController.currentUser.value!.lastName}";
    client = chooseClientController.client.value.copyWith();
  }

  Future downloadPdf() async {
    Uint8List logoBytes =
        await getImage('assets/medyouin_logo/medyouin_logo.png');
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        build: (pw.Context context) => [
          printingFacture(this, logoBytes),
        ],
      ),
    );

    // Save the PDF file and print it
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  Future<Uint8List> getImage(String path) async {
    final ByteData data = await rootBundle.load(path);
    return data.buffer.asUint8List();
  }

  void effectuerVente() {
    Get.toNamed(RoutesNames.chooseClient);
  }
}
