import 'package:flutter_bloc/flutter_bloc.dart';

// class AppBarTitleCubit extends Cubit<bool> {
//   AppBarTitleCubit() : super(false);

//   void togglePasswordVisibility() => emit(!"");
// }

// import 'dart:io';
// import 'package:client/constants/exports.dart';
// import 'package:image_picker/image_picker.dart';

class AppBarTitleCubit extends Cubit<String?> {
  // final ImagePicker _picker = ImagePicker();

  AppBarTitleCubit() : super(null);
  String? textTitle = '';

  Future<void> addTItle({required textTitle}) async {
    emit(textTitle);
  }

  void removeString() {
    emit(""); // Reset image to null
  }
}
