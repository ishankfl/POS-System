import 'dart:io';

import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';

import 'package:pdf/widgets.dart' as pw;
import 'package:http/http.dart' as http;
import 'package:printing/printing.dart';

class ReportGeneration extends StatelessWidget {
  const ReportGeneration({super.key});
  void generatePdf(PdfPageFormat pageFormat) async {
    final pdf = pw.Document();

    final font = await PdfGoogleFonts.robotoRegular();
    final boldFont = await PdfGoogleFonts.robotoBold();

    // Sample data for the bill
    final List<Map<String, String>> items = [
      {'name': 'Product 1', 'quantity': '2', 'price': '15.00'},
      {'name': 'Product 2', 'quantity': '1', 'price': '30.00'},
      {'name': 'Product 3', 'quantity': '5', 'price': '8.00'},
    ];

    final String customerName = 'John Doe';
    final String transactionDate = '01-09-2024';
    final String transactionId = 'TX123456789';

    // Adding content to the PDF
    pdf.addPage(
      pw.Page(
        pageFormat: pageFormat,
        build: (context) {
          return pw.Padding(
            padding: pw.EdgeInsets.all(20),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text('POS Receipt',
                    style: pw.TextStyle(font: boldFont, fontSize: 24)),
                pw.SizedBox(height: 20),
                pw.Text('Customer Name: $customerName',
                    style: pw.TextStyle(font: font, fontSize: 12)),
                pw.Text('Transaction Date: $transactionDate',
                    style: pw.TextStyle(font: font, fontSize: 12)),
                pw.Text('Transaction ID: $transactionId',
                    style: pw.TextStyle(font: font, fontSize: 12)),
                pw.SizedBox(height: 20),
                pw.Text('Items Purchased:',
                    style: pw.TextStyle(font: boldFont, fontSize: 14)),
                pw.Table.fromTextArray(
                  context: context,
                  data: <List<String>>[
                    <String>['Item Name', 'Quantity', 'Price'],
                    ...items.map((item) =>
                        [item['name']!, item['quantity']!, item['price']!]),
                  ],
                  headerStyle: pw.TextStyle(font: boldFont, fontSize: 12),
                  cellStyle: pw.TextStyle(font: font, fontSize: 12),
                ),
                pw.SizedBox(height: 20),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.end,
                  children: [
                    pw.Text('Total: ',
                        style: pw.TextStyle(font: boldFont, fontSize: 14)),
                    pw.Text('\$${calculateTotal(items)}',
                        style: pw.TextStyle(font: boldFont, fontSize: 14)),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );

    // Saving the PDF to a file
    final output = File("/storage/emulated/0/Download/pos_receipt.pdf");
    await output.writeAsBytes(await pdf.save());

    print("PDF saved to ${output.path}");
  }

  double calculateTotal(List<Map<String, String>> items) {
    return items.fold(0.0, (previousValue, item) {
      final price = double.tryParse(item['price'] ?? '0') ?? 0;
      final quantity = int.tryParse(item['quantity'] ?? '0') ?? 0;
      return previousValue + (price * quantity);
    });
  }

  void downloadFile() async {
    try {
      var time = DateTime.now().microsecondsSinceEpoch;
      var path = "/storage/emulated/0/Download/image-$time.pdf";
      // var res = await http.get()
      var file = File(path);
      var response = await http.get(Uri.parse(
          "https://i0.wp.com/picjumbo.com/wp-content/uploads/beautiful-spring-summer-day-in-green-nature-mountains-free-image.jpg?w=600&quality=80 "));
      file.writeAsBytes(response.bodyBytes);
    } catch (e) {
      print("Error downloading file $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ElevatedButton(
            child: Text("Hello"),
            onPressed: () {
              // main();
              generatePdf(PdfPageFormat.a3);
            },
          )
        ],
      ),
    );
  }
}
