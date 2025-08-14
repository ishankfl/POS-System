
import 'package:client/constants/app_urls.dart';
import 'package:client/features/order/data/order_model.dart';
import 'package:client/utils/shared_preferences.dart';
import 'package:dio/dio.dart';

class OrderRepository {
  final Dio dio = Dio();

  OrderRepository() {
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

  Future<List<OrderModel>> fetchOrders() async {
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';

    Response response = await dio
        .get(
          AppUrls.orderList,
        )
        .timeout(const Duration(seconds: 20));
    // print(response.data);
    // Check if the response data is a list
    if (response.data is List) {
      List<OrderModel> orderList = (response.data as List)
          .map((item) => OrderModel.fromJson(item))
          .toList();
      print(orderList);
      return orderList;
    } else {
      print("Errorrrrr");
      // Handle the case where the response data is not a list
      throw Exception('Unexpected response format');
    }
  }
}
