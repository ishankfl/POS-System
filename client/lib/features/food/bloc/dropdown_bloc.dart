import 'package:client/constants/exports.dart';

class CategoryCubit extends Cubit<int> {
  CategoryCubit() : super(0); // Initial index is 0

  void selectCategory(int index) {
    emit(index); // Emit the new selected index
  }
}
