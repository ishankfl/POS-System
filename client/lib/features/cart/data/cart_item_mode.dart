import 'package:client/features/cart/data/cart_model.dart';

class CartModel {
  final int id;
  final int cartUserId;
  final int grandTotal;
  final bool ordered;
  final List<CartItemModel> cartItems;

  CartModel({
    required this.id,
    required this.cartUserId,
    this.grandTotal = 0,
    this.ordered = false,
    required this.cartItems,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'],
      cartUserId: json['cart_user'],
      grandTotal: json['grand_total'],
      ordered: json['ordered'],
      cartItems: (json['cart_item'] as List<dynamic>)
          .map((item) => CartItemModel.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cart_user': cartUserId,
      'grand_total': grandTotal,
      'ordered': ordered,
      'cart_item': cartItems.map((item) => item.toJson()).toList(),
    };
  }
}
