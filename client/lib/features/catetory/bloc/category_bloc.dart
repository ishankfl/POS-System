import 'package:client/constants/exports.dart';
import 'package:client/features/catetory/bloc/category_event.dart';
import 'package:client/features/catetory/bloc/category_state.dart';
import 'package:client/features/catetory/data/category_model.dart';
import 'package:client/features/catetory/data/category_repo.dart';
import 'package:dio/dio.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  CategoryBloc() : super(CategoryInitial()) {
    on<CategoryEvent>((event, emit) => getCategory(event, emit));
  }

  CategoryRepository categoryRepo = CategoryRepository();
  void getCategory(CategoryEvent event, Emitter<CategoryState> emit) async {
    if (event is CategoryPageOpened) {
      emit(CategoryLoading());
      try {
        List<Category> categoryList = await categoryRepo.fetchCategory();
        emit(CategoryFetchSuccess(categories: categoryList));
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(CategoryFailure(
                  error: 'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // emit(TokenExpired());
            } else {
              emit(CategoryFailure(error: error.response?.data["message"][0]));
            }
          } else {
            print(error);
            emit(CategoryFailure(
                error: "Something went wrong, please try again later."));
          }
        } else {
          print(error);

          emit(CategoryFailure(
              error: "Something went wrong, please try again laterrrr."));
        }
      }
    } else if (event is CategoryAddButtonPressed) {
      emit(CategoryLoading());
      try {
        await categoryRepo.addCategory(event.name, event.description);
        print("helooo bloc bloc");
        emit(CategoryAddSuccess(success: 'Category Added Successfully'));
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(CategoryAddFailure(
                  error: 'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // emit(TokenExpired());
            } else {
              emit(CategoryAddFailure(error: "Unexpected Error occured"));
            }
          } else {
            emit(CategoryAddFailure(
                error: "Something went wrong, please try again later."));
          }
        } else {
          emit(CategoryAddFailure(
              error: "Something went wrong, please try again laterrrr."));
        }
      }
    } else if (event is CategoryEditButtonPressed) {
      emit(CategoryLoading());
      try {
        await categoryRepo.editCategory(
            event.id, event.name, event.description);
        emit(CategoryEditSuccess(message: 'Category Deleted Successfully'));
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(CategoryEditFailure(
                  error: 'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // emit(TokenExpired());
            } else {
              emit(CategoryEditFailure(error: "UnExpected error occured"));
            }
          } else {
            emit(CategoryEditFailure(
                error: "Something went wrong, please try again later."));
          }
        } else {
          emit(CategoryEditFailure(
              error: "Something went wrong, please try again laterrrr."));
        }
      }
    } else if (event is CategoryDeleteButtonPressed) {
      emit(CategoryLoading());
      try {
        await categoryRepo.deleteCategory(event.id);
        emit(CategoryDeleteSuccess(message: 'Category Deleted Successfully'));
      } catch (error) {
        if (error is DioException) {
          if (error.response != null) {
            final statusCode = error.response!.statusCode;
            if (statusCode == 522) {
              emit(CategoryDeleteFailure(
                  error: 'Connection timed out. Please try again later.'));
            } else if (statusCode == 401) {
              // emit(TokenExpired());
            } else {
              emit(CategoryDeleteFailure(error: error.response?.data["error"]));
            }
          } else {
            emit(CategoryDeleteSuccess(message: "Successfully Deleted."));
          }
        } else {
          emit(CategoryDeleteFailure(
              error: "Something went wrong, please try again laterrrr."));
        }
      }
    }
  }
}
