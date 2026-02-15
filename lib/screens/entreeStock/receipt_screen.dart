import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/entree_stock_controllers/receipt_controller.dart';
import 'package:pos/model/article.dart';

class ReceiptScreen extends StatelessWidget {
  const ReceiptScreen({super.key});
  @override
  Widget build(BuildContext context) {
    ReceiptController receiptController = Get.put(ReceiptController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Reçu"),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.secondaryColor,
        child: const Icon(Icons.download, color: Colors.white),
        onPressed: () {
          receiptController.downloadPdf();
        },
      ),
      bottomNavigationBar: BottomAppBar(
        notchMargin: 0,
        color: Colors.white,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.secondaryColor,
          ),
          onPressed: () {
            receiptController.saveToStock();
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check,
                color: Colors.white,
              ),
              10.horizontalSpace,
              Text(
                "Terminer",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16.sp,
                ),
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Image part
                  Image.asset('assets/medyouin_logo/medyouin_logo.png'),
                  20.verticalSpace,

                  // Medyouin infos part

                  const Text('Med You in (TEK)',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  10.verticalSpace,
                  Text(
                    '485, MAG 5, LOT RIYAD AL ISMAILIYA 1, TRE - MEKNES',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                    ),
                  ),
                  const Text('Télé : 0532303042'),
                  const Divider(),

                  // Recu de réception
                  const Text('Reçu de réception',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(receiptController.date.toString()),
                  const Divider(),
                ],
              ),

              // Reception infos
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('ID Réception: RECV 23'),
                  Visibility(
                    visible: receiptController.reference!.isNotEmpty &&
                        receiptController.reference != null,
                    child: Text("Référence: ${receiptController.reference}"),
                  ),
                  Text('Employé: ${receiptController.employeeName}'),
                  Visibility(
                    visible: receiptController.fournisseur != null,
                    child: Text(
                        "Fournisseur: ${receiptController.fournisseur.toString()}"),
                  ),
                ],
              ),
              20.verticalSpace,
              articlesTable(
                  articles: receiptController.addItemStockController.articles),
              const Divider(),

              // Total part
              endTextWidget(
                  title: 'Total', contenue: "${receiptController.total} Dhs"),
              10.verticalSpace,

              // Type payment part
              endTextWidget(
                title: 'Type Payment',
                contenue: receiptController.typePayment!,
              ),
              10.verticalSpace,

              // montant présenté part
              endTextWidget(
                  title: 'Montant Présenté',
                  contenue: "${receiptController.montantPresente} Dhs"),

              10.verticalSpace,

              // monnaie rendue
              endTextWidget(
                  title: 'Monnaie Rendue',
                  contenue: '(${receiptController.monnaieRendue} Dhs)'),
            ],
          ),
        ),
      ),
    );
  }

  Widget endTextWidget({required String title, required String contenue}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          contenue,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Table articlesTable({required List<Article> articles}) {
    return Table(
      columnWidths: {
        0: FixedColumnWidth(160.w),
        1: FixedColumnWidth(80.w), // Adjust the width as needed
        2: FixedColumnWidth(50.w), // Adjust the width as needed
        3: FixedColumnWidth(100.w), // Adjust the width as needed
      },
      children: [
        tableHeader(),
        ...articles.map((article) => articleRow(article: article)),
      ],
    );
  }

  TableRow tableHeader() {
    List<String> headers = <String>["Article", "Prix", "Qnt", "Total"];
    return TableRow(
      children: headers.map(
        (header) {
          return TableCell(
            child: Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: Text(
                header,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ).toList(),
    );
  }

  TableRow articleRow({required Article article}) {
    double total = article.costPrice * article.quantity;
    return TableRow(children: [
      articleTableCell(text: article.name),
      articleTableCell(text: article.costPrice.toString()),
      articleTableCell(text: article.quantity.toString()),
      articleTableCell(text: total.toString()),
    ]);
  }

  TableCell articleTableCell({required String text}) {
    return TableCell(
      child: Padding(
        padding: EdgeInsets.only(right: 8.w),
        child: Text(
          text,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
