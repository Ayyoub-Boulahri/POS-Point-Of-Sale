import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pos/controllers/entree_stock_controllers/receipt_controller.dart';
import 'package:pos/model/article.dart';

pw.Widget printingRecu(
    ReceiptController receiptController, Uint8List imageBytes) {
  return pw.Padding(
    padding: const pw.EdgeInsets.all(20.0),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: <pw.Widget>[
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.center,
          children: [
            // Image part

            pw.Image(pw.MemoryImage(imageBytes)),
            pw.SizedBox(height: 20),

            // Medyouin infos part

            pw.Text('Med You in (TEK)',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 10),
            pw.Text(
              '485, MAG 5, LOT RIYAD AL ISMAILIYA 1, TRE - MEKNES',
              textAlign: pw.TextAlign.center,
              style: pw.TextStyle(
                fontSize: 14.sp,
              ),
            ),
            pw.Text('Télé : 0532303042'),
            pw.Divider(),

            // Recu de réception
            pw.Text('Reçu de réception',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
            pw.Text(receiptController.date.toString()),
            pw.Divider(),
          ],
        ),

        // Reception infos
        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('ID Réception: RECV 23'),
            if (receiptController.reference != null)
              pw.Text("Référence: ${receiptController.reference}"),
            pw.Text('Employé: ${receiptController.employeeName}'),
            if (receiptController.fournisseur != null)
              pw.Text("Fournisseur: ${receiptController.fournisseur}")
          ],
        ),

        pw.SizedBox(height: 20),
        articlesTable(
            articles: receiptController.addItemStockController.articles),

        pw.Divider(),

        // Total part
        endTextWidget(
            title: 'Total', contenue: "${receiptController.total} Dhs"),
        pw.SizedBox(height: 10),

        // Type payment part
        endTextWidget(
          title: 'Type Payment',
          contenue: receiptController.typePayment!,
        ),
        pw.SizedBox(height: 10),

        // montant présenté part
        endTextWidget(
            title: 'Montant Présenté',
            contenue: "${receiptController.montantPresente} Dhs"),

        pw.SizedBox(height: 10),

        // monnaie rendue
        endTextWidget(
            title: 'Monnaie Rendue',
            contenue: '(${receiptController.monnaieRendue} Dhs)'),
      ],
    ),
  );
}

pw.Widget endTextWidget({required String title, required String contenue}) {
  return pw.Row(
    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
    children: <pw.Widget>[
      pw.Text(
        title,
        style: pw.TextStyle(
          fontWeight: pw.FontWeight.bold,
        ),
      ),
      pw.Text(
        contenue,
        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
      ),
    ],
  );
}

pw.Table articlesTable({required List<Article> articles}) {
  return pw.Table(
    columnWidths: {
      0: pw.FixedColumnWidth(160.w),
      1: pw.FixedColumnWidth(80.w), // Adjust the width as needed
      2: pw.FixedColumnWidth(50.w), // Adjust the width as needed
      3: pw.FixedColumnWidth(100.w), // Adjust the width as needed
    },
    children: [
      tableHeader(),
      ...articles.map((article) => articleRow(article: article)),
    ],
  );
}

pw.TableRow tableHeader() {
  const List<String> headers = ["Article", "Prix", "Qnt", "Total"];
  return pw.TableRow(
    children: headers.map(
      (header) {
        return pw.Container(
          padding: const pw.EdgeInsets.only(right: 8.0),
          alignment: pw.Alignment.centerLeft,
          child: pw.Text(
            header,
            style: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
            ),
          ),
        );
      },
    ).toList(),
  );
}

pw.TableRow articleRow({required Article article}) {
  final double total = article.costPrice * article.quantity;
  return pw.TableRow(
    children: [
      articleTableCell(text: article.name),
      articleTableCell(text: article.costPrice.toString()),
      articleTableCell(text: article.quantity.toString()),
      articleTableCell(text: total.toString()),
    ],
  );
}

pw.Widget articleTableCell({required String text}) {
  String displayText = text.length > 20 ? '${text.substring(0, 20)}...' : text;
  return pw.Container(
    padding: const pw.EdgeInsets.only(right: 8.0),
    child: pw.Text(displayText),
  );
}
