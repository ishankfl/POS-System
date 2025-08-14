import 'dart:async';
import 'package:dio/dio.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';
import '../data/login_repo.dart';
import '../data/login_model.dart';

class LoginBloc extends HydratedBloc<LoginEvent, LoginState> {
  final LoginRepository loginRepository;

  LoginBloc({required this.loginRepository}) : super(LoginInitial()) {
    on<LoginButtonPressed>(_onLoginButtonPressed);
    on<LogoutButtonPressed>(_onLogoutButtonPressed);
  }

  Future<void> _onLoginButtonPressed(
      LoginButtonPressed event, Emitter<LoginState> emit) async {
    emit(LoginLoading());

    try {
      User user = await loginRepository.loginUser(event.email, event.password);
      print(user.accessToken + "   " + user.userType);
      emit(LoginSuccess(user: user));
    } catch (error) {
      if (error is DioException) {
        if (error.response != null) {
          final statusCode = error.response!.statusCode;
          print("Status code " + "${statusCode}");

          if (statusCode == 522) {
            emit(LoginFailure(
                error: 'Connection timed out. Please try again later.'));
          } else if (statusCode == 401) {
            emit(LoginFailure(error: 'Invalid credentials.'));
          } else if (statusCode == 503) {
            emit(LoginFailure(error: 'Account is blacklisted.'));
          } else {
            print("Login failure");
            print(error.response?.data);
            emit(LoginFailure(
                error: error.response?.data["message"][0] ??
                    'An unexpected error occurred.'));
          }
        } else {
          emit(LoginFailure(
              error: 'Something went wrong, please try again later.'));
        }
      } else {
        print(error);
        emit(LoginFailure(
            error: 'An unexpected error occurred. Please try again later.'));
      }
    }
  }

  Future<void> _onLogoutButtonPressed(
      LogoutButtonPressed event, Emitter<LoginState> emit) async {
    try {
      // await loginRepository.logoutUser();
      emit(LoginInitial());
    } catch (error) {
      emit(LoginFailure(error: 'Failed to logout. Please try again.'));
    }
  }

  @override
  LoginState? fromJson(Map<String, dynamic> json) {
    try {
      if (json['user'] != null) {
        User user = User.fromJson(json['user']);
        return LoginSuccess(user: user);
      }
      if (json['status'] == 'loading') {
        return LoginLoading();
      }
      if (json['status'] == 'failure') {
        return LoginFailure(error: json['error']);
      }
      return LoginInitial();
    } catch (_) {
      return LoginInitial();
    }
  }

  @override
  Map<String, dynamic>? toJson(LoginState state) {
    if (state is LoginSuccess) {
      return {
        'status': 'success',
        'user': state.user.toJson(),
      };
    }
    if (state is LoginLoading) {
      return {'status': 'loading'};
    }
    if (state is LoginFailure) {
      return {
        'status': 'failure',
        'error': state.error,
      };
    }
    return {};
  }
}
