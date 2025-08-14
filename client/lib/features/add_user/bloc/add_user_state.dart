abstract class AddUserState {}

class AddUserInitial extends AddUserState {}

class AddUserLoading extends AddUserState {}

class AddUserSuccess extends AddUserState {
  final String message;

  AddUserSuccess({required this.message});
}

class AddUserFailure extends AddUserState {
  final String error;

  AddUserFailure({required this.error});
}
