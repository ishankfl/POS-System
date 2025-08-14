abstract class MakeOrderState {}

class MakeOrderInitial extends MakeOrderState {}

class MakeOrderLoading extends MakeOrderState {}

class MakeOrderSuccess extends MakeOrderState {
  final String message;

  MakeOrderSuccess({required this.message});
}

class MakeOrderFailure extends MakeOrderState {
  final String errorMessage;

  MakeOrderFailure({required this.errorMessage});
  // final MakeOrderModel MakeOrders;

  // MakeOrderFetchSuccess({required this.MakeOrders});
}
