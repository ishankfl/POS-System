// import 'package:client/features/Category/data/Category_model.dart';

// abstract class CategoryState {}

// class CategoryInitial extends CategoryState {}

// class CategoryLoading extends CategoryState {}

// class CategorySuccess extends CategoryState {
//   final User user;

//   CategorySuccess({required this.user});
// }

// class CategoryFailure extends CategoryState {
//   final String error;

//   CategoryFailure({required this.error});
// }

import 'package:client/features/catetory/data/category_model.dart';

abstract class CategoryState {}

class CategoryInitial extends CategoryState {}

class CategoryLoading extends CategoryState {}

class CategoryAddSuccess extends CategoryState {
  final String success;

  CategoryAddSuccess({required this.success});
}

class CategoryFetchSuccess extends CategoryState {
  final List<Category> categories;

  CategoryFetchSuccess({required this.categories});
}

class CategoryDeleteSuccess extends CategoryState {
  final String message;
  CategoryDeleteSuccess({required this.message});
}

class CategoryDeleteFailure extends CategoryState {
  final String error;

  CategoryDeleteFailure({required this.error});
}

class CategoryFailure extends CategoryState {
  final String error;

  CategoryFailure({required this.error});
}

class CategoryAddFailure extends CategoryState {
  final String error;

  CategoryAddFailure({required this.error});
}

class CategoryEditFailure extends CategoryState {
  final String error;

  CategoryEditFailure({required this.error});
}

class CategoryEditSuccess extends CategoryState {
  final String message;

  CategoryEditSuccess({required this.message});
}
