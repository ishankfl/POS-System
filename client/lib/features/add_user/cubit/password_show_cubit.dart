import 'package:flutter_bloc/flutter_bloc.dart';

class PasswordShowCubit extends Cubit<bool> {
  PasswordShowCubit() : super(false);

  void togglePasswordVisibility() => emit(!state);
}
