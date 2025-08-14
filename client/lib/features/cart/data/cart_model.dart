// import 'package:client/features/food/data/food_mode.dart';

// class CartItemModel {
//   int id; // Changed from String to int
//   Food food;
//   int quantity;
//   int totalPrice;
//   int cartNo; // Changed from String to int

//   CartItemModel({
//     required this.id,
//     required this.food,
//     this.quantity = 0,
//     this.totalPrice = 0,
//     required this.cartNo,
//   });

//   factory CartItemModel.fromJson(Map<String, dynamic> json) {
//     return CartItemModel(
//       id: json['id'],
//       food: json[
//           'food'], // Assuming 'food' is properly handled in Food.fromJson()
//       quantity: json['quantity'] ?? 0,
//       totalPrice: json['total_price'] ?? 0,
//       cartNo: json['cart_no'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'food_id': food, // Assuming 'food' can be serialized properly
//       'quantity': quantity,
//       'total_price': totalPrice,
//       'cart_no': cartNo,
//     };
//   }
// }
import 'package:client/features/food/data/food_mode.dart';

class CartItemModel {
  int id;
  Food food;
  int quantity;
  int totalPrice;
  int cartNo;

  CartItemModel({
    required this.id,
    required this.food,
    this.quantity = 0,
    this.totalPrice = 0,
    required this.cartNo,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'],
      food: Food.fromJson(
          json['food']), // Correctly parse food using Food.fromJson()
      quantity: json['quantity'] ?? 0,
      totalPrice: json['total_price'] ?? 0,
      cartNo: json['cart_no'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'food': food.toJson(), // Convert Food object to JSON
      'quantity': quantity,
      'total_price': totalPrice,
      'cart_no': cartNo,
    };
  }
}
