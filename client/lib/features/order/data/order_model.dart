import 'dart:ffi';

import 'package:client/features/cart/data/cart_item_mode.dart';

class OrderModel {
  final CartModel cart; // Instead of cartId, we use the Cart object
  final String transactionCode;
  final String customerName;
  final String status;
  final double totalPrice;
  final double discountedPrice;
  final DateTime dateTime;

  OrderModel({
    required this.cart,
    required this.transactionCode,
    required this.customerName,
    required this.status,
    required this.totalPrice,
    required this.discountedPrice,
    required this.dateTime,
  });

  // Factory constructor to create an Order object from JSON
  factory OrderModel.fromJson(Map<String, dynamic> json) {
    print(json['total_price'].runtimeType);
    print(json['total_price']);

    // Safely parse totalPrice and discountedPrice as doubles, falling back to 0 if parsing fails.
    final totalPrice = json['total_price'] is String
        ? double.tryParse(json['total_price']) ?? 0
        : json['total_price']?.toString() ?? 0;

    final discountedPrice = json['discounted_price'] is String
        ? double.tryParse(json['discounted_price']) ?? 0
        : json['discounted_price']?.toDouble() ?? 0;

    return OrderModel(
      cart: CartModel.fromJson(
          json['cart']), // Convert nested JSON to Cart object
      transactionCode: json['transaction_code'] as String,
      customerName: json['customer_name'] as String,
      status: json['status'] as String,
      totalPrice: totalPrice as double,
      discountedPrice: discountedPrice as double,
      dateTime: DateTime.parse(json['date_time']),
    );
  }

  // Method to convert Order object to JSON
  Map<String, dynamic> toJson() {
    return {
      'cart': cart.toJson(), // Convert Cart object to JSON
      'transaction_code': transactionCode,
      'customer_name': customerName,
      'status': status,
      'total_price': totalPrice,
      'discounted_price': discountedPrice,
      'date_time': dateTime.toIso8601String(),
    };
  }
}
