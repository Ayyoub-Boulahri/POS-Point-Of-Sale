import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pos/controllers/auth_controller.dart';
import 'package:pos/controllers/entree_stock_controllers/add_item_stock_controller.dart';
import 'package:pos/controllers/entree_stock_controllers/entree_stock_extra_infos_controller.dart';
import 'package:pos/model/payment_type.dart';
import 'package:pos/model/supplier.dart';
import 'package:pos/routes/routes_names.dart';
import 'package:pos/widget/printing_recu.dart';
import 'package:printing/printing.dart';

class ReceiptController extends GetxController {
  EntreeStockExtraInfosController entreeStockExtraInfosController =
      Get.find<EntreeStockExtraInfosController>();
  AddItemStockController addItemStockController =
      Get.find<AddItemStockController>();
  AuthController authController = Get.find<AuthController>();

  String? date;
  double? total;
  double? monnaieRendue = 0;
  double montantPresente = 0;
  String? typePayment;
  String? reference;
  String? employeeName;
  Supplier? fournisseur;

  @override
  void onInit() {
    super.onInit();
    date = DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());
    total = addItemStockController.getTotal();
    typePayment = entreeStockExtraInfosController.paymentType.value.value;
    montantPresente = double.parse(
        entreeStockExtraInfosController.montantPresenteController.text);
    monnaieRendue = total! - montantPresente;
    reference = entreeStockExtraInfosController.referenceController.text;
    employeeName =
        "${authController.currentUser.value!.firstName} ${authController.currentUser.value!.lastName}";
    fournisseur = entreeStockExtraInfosController.supplier?.copyWith();
  }

  void saveToStock() {
    // TODO: Implement the logic of the adding to stock after getting the API
    Get.toNamed(RoutesNames.entreeStock);
  }

  Future downloadPdf() async {
    Uint8List logoBytes =
        await getImage('assets/medyouin_logo/medyouin_logo.png');
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        build: (pw.Context context) => [
          printingRecu(this, logoBytes),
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
}
