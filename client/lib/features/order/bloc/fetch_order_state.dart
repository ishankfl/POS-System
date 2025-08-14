import 'package:client/features/order/data/order_model.dart';

abstract class OrderState {}

class OrderInitial extends OrderState {}

class OrderLoading extends OrderState {}

class FetchOrderSuccess extends OrderState {
  final List<OrderModel> orderList;

  FetchOrderSuccess({required this.orderList});
}

class FetchOrderFailure extends OrderState {
  final String error;

  FetchOrderFailure({required this.error});
}
