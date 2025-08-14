import 'dart:io';
import 'package:client/constants/exports.dart';
import 'package:image_picker/image_picker.dart';

class ImageCubit extends Cubit<File?> {
  final ImagePicker _picker = ImagePicker();

  ImageCubit() : super(null);

  Future<void> selectImage() async {
    final XFile? pickedImage =
        await _picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      emit(File(pickedImage.path));
    }
  }

  void clearImage() {
    emit(null); // Reset image to null
  }
}
