// ignore_for_file: avoid_print

import 'package:client/constants/exports.dart';
import 'package:client/features/home/bloc/home_event.dart';
import 'package:client/features/home/data/home_model.dart';
import 'package:client/features/home/data/home_repo.dart';
import 'package:dio/dio.dart';

import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository homeRepo;

  HomeBloc({required this.homeRepo}) : super(HomeInitial()) {
    on<HomeEvent>((event, emit) => getHome(event, emit));
  }
  // print state
  @override
  void onTransition(Transition<HomeEvent, HomeState> transition) {
    print(transition);
  }

  void getHome(HomeEvent event, Emitter<HomeState> emit) async {
    if (event is HomePageOpened) {
      emit(HomeLoading());
      try {
        HomeModel homeData = await homeRepo.fetchHome();
        emit(HomeFetchSuccess(homes: homeData)); // Changed to camelCase
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(HomeFetchFailure(
                  error: 'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // Emit a specific event if token expired handling is needed
              emit(HomeFetchFailure(error: 'Unauthorized access.'));
            } else {
              emit(HomeFetchFailure(
                  error: error.response?.data["message"][0] ??
                      'Unknown server error.'));
            }
          } else {
            print(error); // Consider using a logger instead
            emit(HomeFetchFailure(
                error: "Something went wrong, please try again later."));
          }
        } else {
          print(error); // Consider using a logger instead
          emit(HomeFetchFailure(
              error: "Something went wrong, please try again later."));
        }
      }
    }
  }
}
