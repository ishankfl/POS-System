import 'package:client/constants/exports.dart';
import 'package:client/features/food/bloc/food_event.dart';
import 'package:client/features/food/bloc/food_state.dart';
import 'package:client/features/food/data/food_repo.dart';
import 'package:client/features/food/data/food_mode.dart';
import 'package:dio/dio.dart';

class FoodBloc extends Bloc<FoodEvent, FoodState> {
  FoodBloc() : super(FoodInitial()) {
    on<FoodEvent>((event, emit) => getFood(event, emit));
  }

  FoodRepository categoryRepo = FoodRepository();
  void getFood(FoodEvent event, Emitter<FoodState> emit) async {
    if (event is FoodPageOpened) {
      emit(FoodLoading());
      try {
        List<Food> categoryList = await categoryRepo.fetchFood();
        emit(FoodFetchSuccess(foods: categoryList));
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(FoodFailure(
                  error: 'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // emit(TokenExpired());
            } else {
              emit(FoodFailure(error: error.response?.data["message"][0]));
            }
          } else {
            print(error);
            emit(FoodFailure(
                error: "Something went wrong, please try again later."));
          }
        } else {
          print(error);

          emit(FoodFailure(
              error: "Something went wrong, please try again laterrrr."));
        }
      }
    } else if (event is FoodAddButtonPressed) {
      emit(FoodLoading());
      try {
        await categoryRepo.addFood(
            category: event.category,
            description: event.description,
            image: event.image,
            isVegiterian: event.isVegiterian,
            name: event.name,
            price: event.price);
        print("helooo bloc bloc");
        emit(FoodAddSuccess(success: 'Food Added Successfully'));
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(FoodFailure(
                  error: 'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // emit(TokenExpired());
            } else if (statusCode == 400) {
              emit(FoodFailure(error: "Food with this name already exists."));
              // emit(TokenExpired());
            } else {
              emit(FoodFailure(error: error.response?.data["message"][0]));
            }
          } else {
            emit(FoodFailure(
                error: "Something went wrong, please try again later."));
          }
        } else {
          emit(FoodFailure(
              error: "Something went wrong, please try again laterrrr."));
        }
      }
    } else if (event is FoodEditBttonPressed) {
      emit(FoodLoading());
      try {
        await categoryRepo.editFood(
            category: event.category,
            description: event.description,
            imagepath: event.image,
            isVegitarian: event.isVegiterian,
            name: event.name,
            price: event.price,
            id: event.id);
        emit(FoodEditSuccess(message: 'Category Deleted Successfully'));
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(FoodEditFailure(
                  error: 'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // emit(TokenExpired());
            } else {
              emit(FoodEditFailure(error: "UnExpected error occured"));
            }
          } else {
            emit(FoodEditFailure(
                error: "Something went wrong, please try again later."));
          }
        } else {
          emit(FoodEditFailure(
              error: "Something went wrong, please try again laterrrr."));
        }
      }
    } else if (event is FoodDeleteButtonPressed) {
      emit(FoodLoading());
      try {
        await categoryRepo.deleteFood(event.id);
        emit(FoodDeleteSuccess(message: 'Food Deleted Successfully'));
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(FoodFailure(
                  error: 'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // emit(TokenExpired());
            } else {
              emit(FoodFailure(error: error.response?.data["message"][0]));
            }
          } else {
            emit(FoodFailure(
                error: "Something went wrong, please try again later."));
          }
        } else {
          emit(FoodFailure(
              error: "Something went wrong, please try again laterrrr."));
        }
      }
    }
  }
}
