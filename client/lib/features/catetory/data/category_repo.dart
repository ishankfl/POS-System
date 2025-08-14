import 'package:client/constants/app_urls.dart';
import 'package:client/features/catetory/data/category_model.dart';
import 'package:client/utils/shared_preferences.dart';
import 'package:dio/dio.dart';

class CategoryRepository {
  final Dio dio = Dio();

  CategoryRepository() {
    // Set up Dio to include the Bearer token in every request
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Retrieve the token (You might fetch this token from a secure storage or a global state management solution)
        String bearerToken = await SharedUtils.getToken();
        print(bearerToken);
        // Add the token to the request headers
        options.headers['Authorization'] = 'Bearer $bearerToken';

        // Continue with the request
        return handler.next(options);
      },
      onError: (DioError e, handler) {
        // Handle errors globally if necessary
        return handler.next(e);
      },
      onResponse: (response, handler) {
        // Handle responses globally if necessary
        return handler.next(response);
      },
    ));
  }

  Future<List<Category>> fetchCategory() async {
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';
    print(dio.options.headers['Authorization']);

    print("Authorizationn");
    Response response = await dio
        .post(
          AppUrls.fetchcategory,
        )
        .timeout(const Duration(seconds: 20));
    print(response.data);

    // Check if the response data is a list
    if (response.data is List) {
      // Convert the response data to a List<Category>
      List<Category> categories = (response.data as List)
          .map((item) => Category.fromJson(item))
          .toList();
      return categories;
    } else {
      // Handle the case where the response data is not a list
      throw Exception('Unexpected response format');
    }
  }

  Future addCategory(String name, String description) async {
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';
    print(dio.options.headers['Authorization']);

    print("Authorizationn");
    Response response = await dio.post(
      AppUrls.addcategory,
      data: {
        'name': name,
        'description': description,
      },
    ).timeout(const Duration(seconds: 20));
    print(response.data);
    print(AppUrls.addcategory);

    // Convert the response data to an Category object
  }

  Future editCategory(int id, String name, String description) async {
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';
    print(dio.options.headers['Authorization']);

    print("Authorizationn");
    Response response = await dio.post(
      AppUrls.editcategory,
      data: {
        'id': id,
        'name': name,
        'description': description,
      },
    ).timeout(const Duration(seconds: 20));
    print(response.data);
    print(AppUrls.addcategory);

    // Convert the response data to an Category object
  }

  Future deleteCategory(int id) async {
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';
    print(dio.options.headers['Authorization']);

    print("Authorizationn");
    Response response = await dio.post(
      AppUrls.deletecategory,
      data: {
        'id': id,
      },
    ).timeout(const Duration(seconds: 20));
    print(response.data);

    // Convert the response data to an Category object
  }
}
