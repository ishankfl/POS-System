// ignore_for_file: deprecated_member_use, prefer_const_constructors, depend_on_referenced_packages, avoid_print

import 'dart:io';
import 'package:client/features/home/data/home_model.dart';
import 'package:client/features/order/data/order_model.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart'; // For date formatting

class PdfGenerator {
  Future<void> generateOrderReceipt(OrderModel order) async {
    try {
      final pdf = pw.Document();
      final font = await PdfGoogleFonts.robotoRegular();
      final boldFont = await PdfGoogleFonts.robotoBold();

      // Define the page size for 58mm thermal printer
      final pageSize =
          PdfPageFormat(58 * (72 / 25.4), double.infinity); // Width: 58mm

      // Add a new page with the order details
      pdf.addPage(
        pw.Page(
          pageFormat: pageSize,
          build: (context) {
            return pw.Padding(
              padding: pw.EdgeInsets.all(10), // Reduced padding for 58mm width
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('POS',
                      style: pw.TextStyle(font: boldFont, fontSize: 18)),
                  pw.SizedBox(height: 10),
                  pw.Text('Order Receipt',
                      style: pw.TextStyle(font: boldFont, fontSize: 14)),
                  pw.SizedBox(height: 5),
                  pw.Text('Transaction Code: ${order.transactionCode}',
                      style: pw.TextStyle(font: font, fontSize: 10)),
                  pw.Text('Customer Name: ${order.customerName}',
                      style: pw.TextStyle(font: font, fontSize: 10)),
                  pw.Text(
                      'Order Date: ${DateFormat('yyyy-MM-dd HH:mm').format(order.dateTime.toLocal())}',
                      style: pw.TextStyle(font: font, fontSize: 10)),
                  pw.SizedBox(height: 10),

                  // Cart Items Table
                  pw.Text('Cart Items:',
                      style: pw.TextStyle(font: boldFont, fontSize: 12)),
                  pw.SizedBox(height: 5),
                  pw.Table.fromTextArray(
                    context: context,
                    data: <List<String>>[
                      <String>['Item', 'Qty', 'Price', 'Total'],
                      ...order.cart.cartItems.map((item) => [
                            item.food.name,
                            item.quantity.toString(),
                            '\$${item.food.price.toStringAsFixed(2)}',
                            '\$${(item.quantity * item.food.price).toStringAsFixed(2)}',
                          ]),
                    ],
                    headerStyle: pw.TextStyle(font: boldFont, fontSize: 10),
                    cellStyle: pw.TextStyle(font: font, fontSize: 10),
                    border: pw.TableBorder.all(),
                    headerDecoration:
                        pw.BoxDecoration(color: PdfColors.grey300),
                  ),
                  pw.SizedBox(height: 10),

                  // Summary
                  pw.Text('Total Items: ${order.cart.cartItems.length}',
                      style: pw.TextStyle(font: font, fontSize: 10)),
                  pw.Text('Total Quantity: ${order.cart.cartItems.length}',
                      style: pw.TextStyle(font: font, fontSize: 10)),
                  pw.Text(
                      'Subtotal: \$${order.cart.grandTotal.toStringAsFixed(2)}',
                      style: pw.TextStyle(font: font, fontSize: 10)),
                  pw.Text(
                      'Discount: \$${order.discountedPrice.toStringAsFixed(2)}',
                      style: pw.TextStyle(font: font, fontSize: 10)),
                  pw.Text(
                      'Total Price: \$${order.cart.grandTotal.toStringAsFixed(2)}',
                      style: pw.TextStyle(font: boldFont, fontSize: 12)),
                  pw.SizedBox(height: 10),

                  pw.Text('Thank you for your purchase!',
                      style: pw.TextStyle(font: boldFont, fontSize: 12)),
                ],
              ),
            );
          },
        ),
      );

      // Save the PDF to the device
      const directory = '/storage/emulated/0/Download/';
      final file =
          File('$directory/order_receipt_${order.transactionCode}.pdf');
      await file.writeAsBytes(await pdf.save());

      // Optionally, display a message to the user
      print("Order receipt PDF saved to ${file.path}");
      CustomSnackBar.success(
          message: "Receipt saved successfully: ${file.path}");

      // Optionally, print the PDF using a printer
      await Printing.sharePdf(
          bytes: await pdf.save(),
          filename: 'order_receipt_${order.transactionCode}.pdf');
    } catch (e) {
      print("Failed to generate PDF: $e");
      CustomSnackBar.error(message: "Failed to generate receipt.");
    }
  }

  Future<bool> generateDailySalesReport(List<DailySales> dailySales) async {
    try {
      final pdf = pw.Document();
      final font = await PdfGoogleFonts.robotoRegular();
      final boldFont = await PdfGoogleFonts.robotoBold();

      final List<DateTime> lastSevenDays = List.generate(7, (index) {
        return DateTime.now().subtract(Duration(days: 6 - index)).toLocal();
      });

      Map<String, int> salesMap = {};
      for (var sale in dailySales) {
        DateTime saleDate = DateTime.parse(sale.date).toLocal();
        String formattedDate = DateFormat('yyyy-MM-dd').format(saleDate);
        if (lastSevenDays.any((date) =>
            date.year == saleDate.year &&
            date.month == saleDate.month &&
            date.day == saleDate.day)) {
          salesMap[formattedDate] = sale.totalQuantitySold;
        }
      }

      List<int> dailyOrders = List.filled(7, 0);
      for (int i = 0; i < lastSevenDays.length; i++) {
        DateTime date = lastSevenDays[i];
        String formattedDate = DateFormat('yyyy-MM-dd').format(date);
        dailyOrders[i] = salesMap[formattedDate] ?? 0;
      }

      pdf.addPage(
        pw.Page(
          build: (context) {
            return pw.Padding(
              padding: pw.EdgeInsets.all(20),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('Daily Sales Report',
                      style: pw.TextStyle(font: boldFont, fontSize: 24)),
                  pw.SizedBox(height: 20),
                  pw.Text('Daily Orders for the Last Week:',
                      style: pw.TextStyle(font: boldFont, fontSize: 18)),
                  pw.SizedBox(height: 10),
                  pw.Table.fromTextArray(
                    context: context,
                    data: <List<String>>[
                      <String>['Date', 'Orders'],
                      ...List.generate(dailyOrders.length, (index) {
                        final date = lastSevenDays[index];
                        final formattedDate =
                            DateFormat('yyyy-MM-dd').format(date);
                        return [formattedDate, dailyOrders[index].toString()];
                      }),
                    ],
                    headerStyle: pw.TextStyle(font: boldFont, fontSize: 12),
                    cellStyle: pw.TextStyle(font: font, fontSize: 12),
                  ),
                ],
              ),
            );
          },
        ),
      );

      String directory = "/storage/emulated/0/Download/";
      final file = File('$directory/daily_sales_report.pdf');
      await file.writeAsBytes(await pdf.save());

      print("Daily Sales PDF saved to ${file.path}");
      CustomSnackBar.success(
          message:
              "Daily Sales PDF saved successfully with named daily_sales_report.pdf ");
      return true;
    } catch (e) {
      return false;
    }

    // final directory = await getApplicationDocumentsDirectory();
    // final file = File('${directory.path}/daily_sales_report.pdf');
  }

  Future<bool> generateFoodSalesReport(List<FoodSales> foodSalesList) async {
    final pdf = pw.Document();
    final font = await PdfGoogleFonts.robotoRegular();
    final boldFont = await PdfGoogleFonts.robotoBold();
    try {
      pdf.addPage(
        pw.Page(
          build: (context) {
            return pw.Padding(
              padding: const pw.EdgeInsets.all(20),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text('Food Sales Report',
                      style: pw.TextStyle(font: boldFont, fontSize: 24)),
                  pw.SizedBox(height: 20),
                  pw.Text('Most Sold Items:',
                      style: pw.TextStyle(font: boldFont, fontSize: 18)),
                  pw.SizedBox(height: 10),
                  pw.Table.fromTextArray(
                    context: context,
                    data: <List<String>>[
                      <String>['Item Name', 'Quantity Sold'],
                      ...foodSalesList.map((item) =>
                          [item.foodName, item.totalQuantitySold.toString()]),
                    ],
                    headerStyle: pw.TextStyle(font: boldFont, fontSize: 12),
                    cellStyle: pw.TextStyle(font: font, fontSize: 12),
                  ),
                ],
              ),
            );
          },
        ),
      );

      var directory =
          "/storage/emulated/0/Download/image-food_sales_report.pdf";
      // var res = await http.get()
      var file = File(directory);
      // final directory = await getApplicationDocumentsDirectory();
      // final file = File('${directory.path}/food_sales_report.pdf');
      await file.writeAsBytes(await pdf.save());
      print("Food Sales PDF saved to ${file.path}");
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<void> generateFullReport(
      List<DailySales> dailySales, List<FoodSales> foodSalesList) async {
    final pdf = pw.Document();
    // final font = await PdfGoogleFonts.robotoRegular();
    // final boldFont = await PdfGoogleFonts.robotoBold();

    // Generate the daily sales report
    await generateDailySalesReport(dailySales);

    // Generate the food sales report
    await generateFoodSalesReport(foodSalesList);

    // Optionally, you can merge both reports into a single file or generate separate files
    String directory = "/storage/emulated/0/Download/";
    final file = File('$directory/-full-report.pdf');
    await file.writeAsBytes(await pdf.save());

    print("Full PDF report saved to ${file.path}");
  }
}
