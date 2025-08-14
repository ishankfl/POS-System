import 'package:client/constants/exports.dart';
import 'package:client/features/order/bloc/fetch_order_event.dart';
import 'package:client/features/order/bloc/fetch_order_state.dart';
import 'package:client/features/order/data/order_model.dart';
import 'package:client/features/order/data/order_repo.dart';
import 'package:dio/dio.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc() : super(OrderInitial()) {
    on<OrderEvent>((event, emit) => getOrder(event, emit));
  }

  OrderRepository orderRepo = OrderRepository();
  void getOrder(OrderEvent event, Emitter<OrderState> emit) async {
    if (event is FetchOrdersEvent) {
      emit(OrderLoading());
      try {
        List<OrderModel> orderList = await orderRepo.fetchOrders();
        emit(FetchOrderSuccess(orderList: orderList));
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(FetchOrderFailure(
                  error: 'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // emit(TokenExpired());
            } else {
              emit(
                  FetchOrderFailure(error: error.response?.data["message"][0]));
            }
          } else {
            print(error);
            emit(FetchOrderFailure(
                error: "Something went wrong, please try again later."));
          }
        } else {
          print(error);

          emit(FetchOrderFailure(
              error: "Something went wrong, please try again laterrrr."));
        }
      }
    }
  }
}
