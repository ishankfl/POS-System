import 'package:client/constants/exports.dart';
import 'package:client/features/cart/bloc/cart_event.dart';
import 'package:client/features/cart/bloc/cart_state.dart';
import 'package:client/features/cart/data/cart_item_mode.dart';
import 'package:client/features/cart/data/cart_model.dart';
import 'package:client/features/cart/data/cart_repo.dart';

import 'package:dio/dio.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial()) {
    on<CartEvent>((event, emit) => getCart(event, emit));
  }

  CartRepository cartRepo = CartRepository();
  void getCart(CartEvent event, Emitter<CartState> emit) async {
    if (event is CartPageOpened) {
      emit(CartLoading());
      try {
        CartModel categoryList = await cartRepo.fetchCart();
        emit(CartFetchSuccess(carts: categoryList));
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(CartFetchFailure(
                  error: 'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // emit(TokenExpired());
            } else {
              emit(CartFetchFailure(error: error.response?.data["message"][0]));
            }
          } else {
            print(error);
            emit(CartFetchFailure(
                error: "Something went wrong, please try again later."));
          }
        } else {
          print(error);

          emit(CartFetchFailure(
              error: "Something went wrong, please try again laterrrr."));
        }
      }
    } else if (event is CartItemQuantityChange) {
      emit(CartChangeQuantityLoading());
      try {
        await cartRepo.changeQuantity(
            cartItemId: event.cartitemId,
            foodId: event.foodId,
            quantity: event.quantity);
        emit(CartChangeQuantitySuccess(successMessage: ""));
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(CartChangeQuantityFailure(
                  error: 'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // emit(TokenExpired());
            } else {
              emit(CartChangeQuantityFailure(
                  error: error.response?.data["message"][0]));
            }
          } else {
            print(error);
            emit(CartChangeQuantityFailure(
                error: "Something went wrong, please try again later."));
          }
        } else {
          print(error);

          emit(CartChangeQuantityFailure(
              error: "Something went wrong, please try again laterrrr."));
        }
      }
    } else if (event is CartItemAddClicked) {
      emit(CartItemAddLoading());
      try {
        CartItemModel itemModel = await cartRepo.addItemCart(
          food: event.food,
        );
        emit(CartItemAddSuccess(cartItem: itemModel));
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(CartItemAddFailure(
                  error: 'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // emit(TokenExpired());
            } else {
              emit(CartItemAddFailure(
                  error: error.response?.data["message"][0]));
            }
          } else {
            print(error);
            emit(CartItemAddFailure(
                error: "Something went wrong, please try again later."));
          }
        } else {
          print(error);

          emit(CartItemAddFailure(
              error: "Something went wrong, please try again laterrrr."));
        }
      }
    }
  }
}
