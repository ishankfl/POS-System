abstract class AddUserEvent {}

class AddUserButtonPressed extends AddUserEvent {
  final String email;
  final String password;
  final String userType;

  AddUserButtonPressed(
      {required this.email, required this.userType, required this.password});
}
