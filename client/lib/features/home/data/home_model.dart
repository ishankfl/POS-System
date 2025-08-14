class HomeModel {
  List<DailySales>? dailySales;
  List<FoodSales>? foodSalesList;

  HomeModel({
    this.dailySales,
    this.foodSalesList,
  });

  // Factory method to create a HomeModel instance from JSON
  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      dailySales: json['dailySales'] != null
          ? (json['dailySales'] as List)
              .map((item) => DailySales.fromJson(item))
              .toList()
          : null,
      foodSalesList: json['foodSalesList'] != null
          ? (json['foodSalesList'] as List)
              .map((item) => FoodSales.fromJson(item))
              .toList()
          : null,
    );
  }

  // Method to convert a HomeModel instance to JSON
  Map<String, dynamic> toJson() {
    return {
      'dailySales': dailySales?.map((item) => item.toJson()).toList(),
      'foodSalesList': foodSalesList?.map((item) => item.toJson()).toList(),
    };
  }
}

class DailySales {
  String date;
  String dayName;
  int totalQuantitySold;

  DailySales({
    required this.date,
    required this.dayName,
    required this.totalQuantitySold,
  });

  factory DailySales.fromJson(Map<String, dynamic> json) {
    return DailySales(
      date: json['date'],
      dayName: json['day_name'],
      totalQuantitySold: json['total_quantity_sold'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'day_name': dayName,
      'total_quantity_sold': totalQuantitySold,
    };
  }
}

class FoodSales {
  String foodName;
  String foodImage;
  int foodPrice;
  int foodCategory;
  int totalQuantitySold;

  FoodSales({
    required this.foodName,
    required this.foodImage,
    required this.foodPrice,
    required this.foodCategory,
    required this.totalQuantitySold,
  });

  factory FoodSales.fromJson(Map<String, dynamic> json) {
    return FoodSales(
      foodName: json['food__name'],
      foodImage: json['food__image'],
      foodPrice: json['food__price'],
      foodCategory: json['food__category'],
      totalQuantitySold: json['total_quantity_sold'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'food__name': foodName,
      'food__image': foodImage,
      'food__price': foodPrice,
      'food__category': foodCategory,
      'total_quantity_sold': totalQuantitySold,
    };
  }
}
