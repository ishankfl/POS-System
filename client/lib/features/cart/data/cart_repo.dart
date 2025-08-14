import 'package:client/constants/app_urls.dart';
import 'package:client/features/cart/data/cart_item_mode.dart';
import 'package:client/features/cart/data/cart_model.dart';
import 'package:client/features/food/data/food_mode.dart';
import 'package:client/utils/shared_preferences.dart';
import 'package:dio/dio.dart';

class CartRepository {
  final Dio dio = Dio();

  CartRepository() {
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

  // Future<CartModel> fetchCart() async {
  //   String bearerToken = await SharedUtils.getToken();
  //   dio.options.headers['Authorization'] = 'Bearer $bearerToken';

  //   Response response = await dio
  //       .get(
  //         AppUrls.cart,
  //       )
  //       .timeout(const Duration(seconds: 20));
  //   print(response.data);
  //   // Check if the response data is a list
  //   if (response.data is List) {
  //     // Convert the response data to a List<Cart>
  //     CartModel cart = CartModel.fromJson(response.data);
  //     // (response.data as List).map((item) => );
  //     return cart;
  //   } else {
  //     // Handle the case where the response data is not a list
  //     throw Exception('Unexpected response format');
  //   }
  // }

  Future<CartModel> fetchCart() async {
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';

    Response response = await dio
        .get(
          AppUrls.cart,
        )
        .timeout(const Duration(seconds: 20));
    print("Cart plus button view");
    print(response.data);

    // Check if the response data is a Map (which is expected for a single object)
    if (response.data is Map<String, dynamic>) {
      // Convert the response data to a CartModel
      CartModel cart =
          CartModel.fromJson(response.data as Map<String, dynamic>);
      SharedUtils.saveCartId(cart.id.toString());
      return cart;
    } else {
      // Handle the case where the response data is not a map
      throw Exception('Unexpected response format');
    }
  }

  Future<String> deleteCart(int id) async {
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';

    Response response = await dio.post(
      AppUrls.addUser,
      data: {
        'id': id,
      },
    ).timeout(const Duration(seconds: 20));

    // Convert the response data to an Cart object
    String addUserResponse = (response.data);
    return addUserResponse;
  }

  Future changeQuantity(
      {required int cartItemId,
      required int foodId,
      required int quantity}) async {
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';

    Response response = await dio.put(AppUrls.cartitem, data: {
      'cartItemId': cartItemId,
      'food_id': foodId,
      'quantity': quantity,
    }).timeout(const Duration(seconds: 20));

    print(response.data);
  }

  Future<CartItemModel> addItemCart({required Food food}) async {
    String bearerToken = await SharedUtils.getToken();
    String cartId = await SharedUtils.getCartId();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';

    Response response = await dio.post(AppUrls.cartitem, data: {
      'food_id': food.id,
      'quantity': 1,
      'cart_id': cartId
    }).timeout(const Duration(seconds: 20));
    CartItemModel cartItem =
        CartItemModel.fromJson(response.data as Map<String, dynamic>);
    // SharedUtils.saveCartId(cartItem.id.toString());
    return cartItem;
  }
  // Future<String> editCart({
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

  // Future<String> editCart({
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

  //     // '', description));
  //   }
  //   if (price != null) {
  //     formData.fields.add(MapEntry('price', price.toString()));
  //   }
  //   if (category != null) {
  //     formData.fields.add(MapEntry('category', category.toString()));
  //   }
  //   if (isVegitarian != null) {
  //     formData.fields.add(MapEntry('is_vegeterian', isVegitarian.toString()));
  //   }
  //   if (imagepath != null && imagepath.isNotEmpty) {
  //     // Add the image file to the FormData
  //     formData.files.add(
  //       MapEntry(
  //         'image',
  //         await MultipartFile.fromFile(
  //           imagepath,
  //           filename: imagepath.split('/').last,
  //         ),
  //       ),
  //     );
  //   }

  //   try {
  //     // Send a POST request to update the food item
  //     Response response = await dio
  //         .post(
  //           AppUrls.updateCart,
  //           data: formData,
  //         )
  //         .timeout(const Duration(seconds: 20));

  //     // Convert the response data to a string response
  //     String editCartResponse = response.data.toString();
  //     return editCartResponse;
  //   } on DioException catch (e) {
  //     // Handle Dio-specific exceptions here
  //     return 'Failed to update food: ${e.message}';
  //   } catch (e) {
  //     // Handle any other exceptions
  //     return 'An unknown error occurred.';
  //   }
  // }
}
