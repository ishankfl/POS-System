class Category {
  final int id; // Add an id field
  final String name;
  final String description;

  Category({
    required this.id,
    required this.name,
    required this.description,
  });

  // Factory method to create a Category instance from JSON
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? 0, // Handle id from JSON
      name: json['name'] ?? '',
      description: json['description'] ?? '',
    );
  }

  // Method to convert a Category instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id, // Include id in JSON
      'name': name,
      'description': description,
    };
  }

  @override
  String toString() {
    return 'Category(id: $id, name: $name, description: $description)';
  }
}
