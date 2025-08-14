abstract class CategoryEvent {}

class CategoryAddButtonPressed extends CategoryEvent {
  final String name;
  final String description;

  CategoryAddButtonPressed({required this.name, required this.description});
}

class CategoryPageOpened extends CategoryEvent {}

class CategoryEditButtonPressed extends CategoryEvent {
  final int id;
  final String name;
  final String description;

  CategoryEditButtonPressed(
      {required this.id, required this.name, required this.description});
}

class CategoryDeleteButtonPressed extends CategoryEvent {
  final int id;

  CategoryDeleteButtonPressed({required this.id});
}

class LogoutButtonPressed extends CategoryEvent {}
