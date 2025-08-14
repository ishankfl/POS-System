

import 'package:client/constants/app_urls.dart';
import 'package:client/features/home/data/home_model.dart';
import 'package:client/utils/shared_preferences.dart';
import 'package:dio/dio.dart';

class HomeRepository {
  final Dio dio = Dio();

  HomeRepository() {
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

  Future<HomeModel> fetchHome() async {
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';

    Response response = await dio
        .get(
          AppUrls.home,
        )
        .timeout(const Duration(seconds: 20));
    print("Home plus button view");
    print(response.data);

    // Check if the response data is a Map (which is expected for a single object)
    if (response.data is Map<String, dynamic>) {
      // Convert the response data to a HomeModel
      HomeModel home =
          HomeModel.fromJson(response.data as Map<String, dynamic>);
      return home;
    } else {
      // Handle the case where the response data is not a map
      throw Exception('Unexpected response format');
    }
  }
}
