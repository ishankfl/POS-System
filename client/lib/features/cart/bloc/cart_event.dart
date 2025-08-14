import 'package:client/features/food/data/food_mode.dart';

abstract class CartEvent {}

class CartPageOpened extends CartEvent {}

class CartPage extends CartEvent {}

class CartItemQuantityChange extends CartEvent {
  int cartitemId;
  int quantity;
  int foodId;
  CartItemQuantityChange(
      {required this.cartitemId, required this.quantity, required this.foodId});
}

class CartItemAddClicked extends CartEvent {
  Food food;
  CartItemAddClicked({
    required this.food,
  });
}
