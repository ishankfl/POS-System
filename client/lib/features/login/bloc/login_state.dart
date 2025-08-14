// import 'package:client/features/login/data/login_model.dart';

// abstract class LoginState {}

// class LoginInitial extends LoginState {}

// class LoginLoading extends LoginState {}

// class LoginSuccess extends LoginState {
//   final User user;

//   LoginSuccess({required this.user});
// }

// class LoginFailure extends LoginState {
//   final String error;

//   LoginFailure({required this.error});
// }

import 'package:client/features/login/data/login_model.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final User user;

  LoginSuccess({required this.user});
}

class LoginFailure extends LoginState {
  final String error;

  LoginFailure({required this.error});
}

class LogOut extends LoginState {
  // final String error;

  // LoginFailure({required this.error});
}
