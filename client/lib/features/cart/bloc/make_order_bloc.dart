import 'dart:io';

import 'package:client/constants/exports.dart';
import 'package:client/features/cart/bloc/make_order_event.dart';
import 'package:client/features/cart/bloc/make_order_state.dart';
import 'package:client/features/cart/data/make_order_repo.dart';
import 'package:client/utils/shared_preferences.dart';

import 'package:dio/dio.dart';

class MakeOrderBloc extends Bloc<MakeOrderEvent, MakeOrderState> {
  MakeOrderBloc() : super(MakeOrderInitial()) {
    on<MakeOrderEvent>((event, emit) => getMakeOrder(event, emit));
  }

  MakeOrderRepository makeOrderRepo = MakeOrderRepository();
  void getMakeOrder(MakeOrderEvent event, Emitter<MakeOrderState> emit) async {
    if (event is MakeOrderBtnClicked) {
      emit(MakeOrderLoading());
      try {
        await makeOrderRepo.makeOrder(
            customerName: event.fullName,
            discountPercent: event.discountPercent);
        emit(MakeOrderSuccess(message: "Successfully Orderd Items"));
        await SharedUtils.clearCartId();
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(MakeOrderFailure(
                  errorMessage:
                      'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // emit(TokenExpired());
            } else {
              emit(MakeOrderFailure(
                  errorMessage: error.response?.data["message"][0]));
            }
          } else {
            print(error);
            emit(MakeOrderFailure(
                errorMessage: "Something went wrong, please try again later."));
          }
        } else {
          print(error);

          emit(MakeOrderFailure(
              errorMessage:
                  "Something went wrong, please try again laterrrr."));
        }
      }
    }
  }
}
