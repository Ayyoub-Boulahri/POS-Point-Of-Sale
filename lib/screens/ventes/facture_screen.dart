import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import 'package:pos/controllers/ventes_controllers/facture_vente_controller.dart';
import 'package:pos/model/article.dart';
import 'package:pos/model/payment_type.dart';

class FactureScreen extends StatelessWidget {
  const FactureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    FactureController factureController = Get.put(FactureController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Reçu"),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.secondaryColor,
        child: const Icon(Icons.download, color: Colors.white),
        onPressed: () {
          factureController.downloadPdf();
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
            factureController.effectuerVente();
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
                  Text(factureController.date.toString()),
                  const Divider(),
                ],
              ),

              // Reception infos
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('ID Réception: RECV 23'),
                  Text('Employé: ${factureController.employeeName}'),
                  Text("Client: ${factureController.client}"),
                ],
              ),
              20.verticalSpace,

              endTextWidget(
                title: "Nombre des Articles",
                contenue: factureController.nombreArticles.toString(),
              ),

              endTextWidget(
                title: "quantité des Articles",
                contenue: factureController.quantityArticles.toString(),
              ),

              20.verticalSpace,
              articlesTable(
                  articles: factureController.addItemVenteController.articles),
              const Divider(),

              // Total part

              endTextWidget(
                title: 'Sous-total',
                contenue: "${factureController.sousTotal} Dhs",
              ),
              endTextWidget(
                title: '20% TVA',
                contenue: "${factureController.tvaTotal} Dhs",
              ),
              endTextWidget(
                title: 'Total',
                contenue: "${factureController.total} Dhs",
              ),

              const Divider(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    "Montant rendue",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
                  ),
                  Text(
                    "${factureController.montantAPayer} Dhs",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
                  ),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    "Total Payments",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                  Text(
                    "${factureController.totalPayments} Dhs",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
              const Divider(),
              Text(
                "Payments",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.sp,
                ),
              ),
              10.verticalSpace,
              factureController.ventePaymentController.payments.value.isEmpty
                  ? const Text("no payments effectuer")
                  : displayPayments(
                      factureController.ventePaymentController.payments.value),
              60.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }

  Widget displayPayments(HashMap<PaymentType, double> payments) {
    return Column(
      children: [
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: payments.length,
          itemBuilder: (context, index) {
            final entry = payments.entries.elementAt(index);

            final type = entry.key;
            final somme = entry.value;
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  type.value,
                  style: const TextStyle(),
                ),
                Text(
                  "$somme Dhs",
                  style: const TextStyle(),
                ),
              ],
            );
          },
        )
      ],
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
    double total = article.unitPrice * article.quantity;
    return TableRow(children: [
      articleTableCell(text: article.name),
      articleTableCell(text: article.unitPrice.toString()),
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
