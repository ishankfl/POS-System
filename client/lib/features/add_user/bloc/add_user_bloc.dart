import 'dart:async';

import 'package:client/constants/exports.dart';
import 'package:client/features/add_user/data/add_user_mode.dart';
import 'package:client/features/add_user/data/add_user_repo.dart';
import 'package:dio/dio.dart';

class AddUserBloc extends Bloc<AddUserEvent, AddUserState> {
  final AddUserRepository repository;

  AddUserBloc({required this.repository}) : super(AddUserInitial()) {
    on<AddUserButtonPressed>(_onAddUserButtonPressed);
    // on<LogoutButtonPressed>(_onLogoutButtonPressed);
  }

  Future<void> _onAddUserButtonPressed(
      AddUserButtonPressed event, Emitter<AddUserState> emit) async {
    emit(AddUserLoading());

    try {
      AddUserModel addUserResponseModel =
          await repository.addUser(event.email, event.password, event.userType);
      print(addUserResponseModel.message);
      emit(AddUserSuccess(message: addUserResponseModel.message!));
    } catch (error) {
      if (error is DioException) {
        if (error.response != null) {
          final statusCode = error.response!.statusCode;
          print("Status code " + "${statusCode}");

          if (statusCode == 522) {
            emit(AddUserFailure(
                error: 'Connection timed out. Please try again later.'));
          } else if (statusCode == 401) {
            emit(AddUserFailure(
                error: "You are not allowed to register new user"));
          } else if (statusCode == 503) {
            emit(AddUserFailure(error: 'Account is blacklisted.'));
          } else {
            print("AddUser failure");
            print(error.response?.data);
            emit(AddUserFailure(
                error: error.response?.data["error"] ??
                    'An unexpected error occurred.'));
          }
        } else {
          emit(AddUserFailure(
              error: 'Something went wrong, please try again later.'));
        }
      } else {
        print(error);
        emit(AddUserFailure(
            error: 'Annnn unexpected error occurred. Please try again later.'));
      }
    }
  }
}
