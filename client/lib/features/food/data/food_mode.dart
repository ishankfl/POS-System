// class Food {
//   int id;
//   String name;
//   String description;
//   String? image;
//   int price;
//   int category; // Change category to int if it represents an ID
//   bool isVegetarian;
//   int createdBy; // Change createdBy to int if it represents a user ID

//   Food({
//     required this.id,
//     required this.name,
//     required this.description,
//     this.image,
//     required this.price,
//     required this.category,
//     required this.isVegetarian,
//     required this.createdBy,
//   });

//   // Factory method to create a Food instance from JSON
//   factory Food.fromJson(Map<String, dynamic> json) {
//     return Food(
//       id: json['id'] ?? 0,
//       name: json['name'] ?? '',
//       description: json['description'] ?? '',
//       image: json['image'], // Can be null
//       price: json['price'] ?? 0,
//       category: json['category'] ?? 0, // Convert to int
//       isVegetarian: json['is_vegeterian'] ?? true,
//       createdBy: json['created_by'] ?? 0, // Convert to int
//     );
//   }

//   // Method to convert a Food instance to JSON
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'description': description,
//       'image': image,
//       'price': price,
//       'category': category,
//       'is_vegeterian': isVegetarian,
//       'created_by': createdBy,
//     };
//   }

//   @override
//   String toString() {
//     return 'Food(id: $id, name: $name, description: $description, image: $image, price: $price, category: $category, isVegetarian: $isVegetarian, createdBy: $createdBy)';
//   }
// }
class Food {
  int id;
  String name;
  String description;
  String? image;
  int price;
  int category;
  bool isVegetarian;
  int createdBy;

  Food({
    required this.id,
    required this.name,
    required this.description,
    this.image,
    required this.price,
    required this.category,
    required this.isVegetarian,
    required this.createdBy,
  });

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      image: json['image'], // Can be null
      price: json['price'] ?? 0,
      category: json['category'] ?? 0, // Convert to int
      isVegetarian: json['is_vegeterian'] ?? true,
      createdBy: json['created_by'] ?? 0, // Convert to int
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image': image,
      'price': price,
      'category': category,
      'is_vegeterian': isVegetarian,
      'created_by': createdBy,
    };
  }
}
