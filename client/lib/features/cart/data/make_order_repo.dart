import 'package:client/constants/app_urls.dart';
import 'package:client/utils/shared_preferences.dart';
import 'package:dio/dio.dart';

class MakeOrderRepository {
  final Dio dio = Dio();

  MakeOrderRepository() {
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

  Future makeOrder(
      {required String customerName, required int discountPercent}) async {
    String bearerToken = await SharedUtils.getToken();
    String cartId = await SharedUtils.getCartId();

    dio.options.headers['Authorization'] = 'Bearer $bearerToken';

    Response response = await dio.post(AppUrls.makeOrder, data: {
      'cartId': cartId,
      'customer_name': customerName,
      'discount_percent': discountPercent
    }).timeout(const Duration(seconds: 20));
    print(response.data);
    // Check if the response data is a list
  }
}
