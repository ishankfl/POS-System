import 'package:client/features/food/data/food_mode.dart';

abstract class FoodState {}

class FoodInitial extends FoodState {}

class FoodLoading extends FoodState {}

class FoodAddSuccess extends FoodState {
  final String success;

  FoodAddSuccess({required this.success});
}

class FoodFetchSuccess extends FoodState {
  final List<Food> foods;

  FoodFetchSuccess({required this.foods});
}

class FoodDeleteSuccess extends FoodState {
  final String message;
  FoodDeleteSuccess({required this.message});
}

class FoodFailure extends FoodState {
  final String error;

  FoodFailure({required this.error});
}

class FoodEditSuccess extends FoodState {
  final String message;
  FoodEditSuccess({required this.message});
}

class FoodEditFailure extends FoodState {
  final String error;

  FoodEditFailure({required this.error});
}
