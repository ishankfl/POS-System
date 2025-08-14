import 'package:client/constants/app_urls.dart';
import 'package:client/features/food/data/food_mode.dart';
import 'package:client/utils/shared_preferences.dart';
import 'package:dio/dio.dart';

class FoodRepository {
  final Dio dio = Dio();

  FoodRepository() {
    // Set up Dio to include the Bearer token in every request
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Retrieve the token (You might fetch this token from a secure storage or a global state management solution)
        String bearerToken = await SharedUtils.getToken();
        // Add the token to the request headers
        options.headers['Authorization'] = 'Bearer $bearerToken';

        // Continue with the request
        return handler.next(options);
      },
      onError: (DioException e, handler) {
        // Handle errors globally if necessary
        return handler.next(e);
      },
      onResponse: (response, handler) {
        // Handle responses globally if necessary
        return handler.next(response);
      },
    ));
  }

  Future<List<Food>> fetchFood() async {
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';

    Response response = await dio
        .post(
          AppUrls.fetchfood,
        )
        .timeout(const Duration(seconds: 20));

    // Check if the response data is a list
    if (response.data is List) {
      // Convert the response data to a List<Food>
      List<Food> foodList =
          (response.data as List).map((item) => Food.fromJson(item)).toList();
      return foodList;
    } else {
      // Handle the case where the response data is not a list
      throw Exception('Unexpected response format');
    }
  }

  Future<Food> addFood({
    required String name,
    required String description,
    required String image, // Path to the image file
    required bool isVegiterian,
    required int price,
    required int category,
  }) async {
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';

    // Prepare FormData for the request
    FormData formData = FormData.fromMap({
      'name': name,
      'description': description,
      'isVegiterian': isVegiterian,
      'price': price,
      'category': category,
      'image': await MultipartFile.fromFile(
          image), // Properly upload the image as a file
    });

    Response response = await dio
        .post(
          AppUrls.addfood,
          data: formData,
          options: Options(
            headers: {
              'Authorization': 'Bearer $bearerToken',
              'Content-Type':
                  'multipart/form-data', // Indicate the form-data type
            },
          ),
        )
        .timeout(const Duration(seconds: 20));

    // Convert the response data to a Food object
    Food addUserResponse = Food.fromJson(response.data);
    return addUserResponse;
  }

  Future<String> deleteFood(int id) async {
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';

    Response response = await dio.post(
      AppUrls.addUser,
      data: {
        'id': id,
      },
    ).timeout(const Duration(seconds: 20));

    // Convert the response data to an Food object
    String addUserResponse = (response.data);
    return addUserResponse;
  }

  // Future<String> editFood({
  //   required int? id,
  //   String? name,
  //   String? description,
  //   int? price,
  //   String? imagepath,
  //   int? category,
  //   bool? isVegitarian,
  // }) async {
  //   // Get the Bearer token
  //   String bearerToken = await SharedUtils.getToken();
  //   dio.options.headers['Authorization'] = 'Bearer $bearerToken';
  //   print(dio.options.headers['Authorization']);
  //   print("Authorization");

  //   // Create FormData to handle both fields and files
  //   FormData formData = FormData.fromMap({
  //     'id': id, // ID should always be present
  //   });

  //   // Add fields to the request data if they are not null or empty
  //   if (name != null && name.isNotEmpty) {
  //     formData.fields.add(MapEntry('name', name));
  //   }
  //   if (description != null && description.isNotEmpty) {
  //     formData.fields.add(MapEntry('description', description));
  //   }
  //   if (price != null) {
  //     formData.fields.add(MapEntry('price', price.toString()));
  //   }
  //   if (imagepath != null && imagepath.isNotEmpty) {
  //     // Create MultipartFile for the image
  //     formData.files.add(MapEntry(
  //       'image',
  //       await MultipartFile.fromFile(imagepath,
  //           filename: imagepath.split('/').last),
  //     ));
  //   }
  //   if (category != null) {
  //     formData.fields.add(MapEntry('category', category.toString()));
  //   }
  //   if (isVegitarian != null) {
  //     formData.fields.add(MapEntry('is_vegeterian', isVegitarian.toString()));
  //   }

  Future<String> editFood({
    required int? id,
    String? name,
    String? description,
    int? price,
    String? imagepath,
    int? category,
    bool? isVegitarian,
  }) async {
    // Get the Bearer token
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';

    // Create FormData to handle both fields and files
    FormData formData = FormData.fromMap({
      'id': id, // ID should always be present
    });

    // Add fields to the request data if they are not null or empty
    if (name != null && name.isNotEmpty) {
      formData.fields.add(MapEntry('name', name));
    }
    if (description != null && description.isNotEmpty) {
      formData.fields.add(MapEntry('description', description));

      // '', description));
    }
    if (price != null) {
      formData.fields.add(MapEntry('price', price.toString()));
    }
    if (category != null) {
      formData.fields.add(MapEntry('category', category.toString()));
    }
    if (isVegitarian != null) {
      formData.fields.add(MapEntry('is_vegeterian', isVegitarian.toString()));
    }
    if (imagepath != null && imagepath.isNotEmpty) {
      // Add the image file to the FormData
      formData.files.add(
        MapEntry(
          'image',
          await MultipartFile.fromFile(
            imagepath,
            filename: imagepath.split('/').last,
          ),
        ),
      );
    }

    try {
      // Send a POST request to update the food item
      Response response = await dio
          .post(
            AppUrls.updateFood,
            data: formData,
          )
          .timeout(const Duration(seconds: 20));

      // Convert the response data to a string response
      String editFoodResponse = response.data.toString();
      return editFoodResponse;
    } on DioException catch (e) {
      // Handle Dio-specific exceptions here
      return 'Failed to update food: ${e.message}';
    } catch (e) {
      // Handle any other exceptions
      return 'An unknown error occurred.';
    }
  }
}
