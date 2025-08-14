import 'package:client/features/cart/data/cart_item_mode.dart';
import 'package:client/features/cart/data/cart_model.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartFetchSuccess extends CartState {
  final CartModel carts;

  CartFetchSuccess({required this.carts});
}

class CartFetchFailure extends CartState {
  final String error;

  CartFetchFailure({required this.error});
}

class CartChangeQuantityInitial extends CartState {}

class CartChangeQuantityLoading extends CartState {}

class CartChangeQuantitySuccess extends CartState {
  final String successMessage;

  CartChangeQuantitySuccess({required this.successMessage});
}

class CartChangeQuantityFailure extends CartState {
  final String error;

  CartChangeQuantityFailure({required this.error});
}

//Cart Item Add

class CartItemAddInitial extends CartState {}

class CartItemAddLoading extends CartState {}

class CartItemAddSuccess extends CartState {
  final CartItemModel cartItem;

  CartItemAddSuccess({required this.cartItem});
}

class CartItemAddFailure extends CartState {
  final String error;

  CartItemAddFailure({required this.error});
}
