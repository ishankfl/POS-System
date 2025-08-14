abstract class FoodEvent {}

class FoodAddButtonPressed extends FoodEvent {
  final String name;
  final String description;
  final String image;
  final int price;
  final bool isVegiterian;
  final int category;

  FoodAddButtonPressed({
    required this.name,
    required this.description,
    required this.image,
    required this.price,
    required this.isVegiterian,
    required this.category,
  });
}

class FoodPageOpened extends FoodEvent {}

class FoodDeleteButtonPressed extends FoodEvent {
  final int id;

  FoodDeleteButtonPressed({required this.id});
}

class FoodEditBttonPressed extends FoodEvent {
  final int? id;
  final String? name;
  final String? description;
  final String? image;
  final int? price;
  final bool? isVegiterian;
  final int? category;

  FoodEditBttonPressed({
    this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.price,
    required this.isVegiterian,
    required this.category,
  });
}
