// Define HomeState classes
import 'package:client/features/home/data/home_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeFetchSuccess extends HomeState {
  final HomeModel homes; // Changed to camelCase

  HomeFetchSuccess({required this.homes});
}

class HomeFetchFailure extends HomeState {
  final String error;

  HomeFetchFailure({required this.error});
}