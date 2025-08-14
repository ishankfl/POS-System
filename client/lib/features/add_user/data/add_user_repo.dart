// import 'package:client/constants/app_urls.dart';
// import 'package:client/features/add_user/data/add_user_mode.dart';
// import 'package:dio/dio.dart';

// class AddUserRepository {
//   final Dio dio = Dio();

//   Future<AddUserModel> addUser(
//       String email, String password, String userType) async {
//     Response response = await dio.post(
//       AppUrls.addUser,

//       data: {
//         'phone_key': 'phone_key',
//         'device_name': 'device_name',
//         'email': email,
//         'password': password,
//         'user_type': userType
//       },
//     ).timeout(const Duration(seconds: 20));
//     AddUserModel addUserResponse = AddUserModel.fromJson(response.data);
//     return addUserResponse;
//   }
// }

import 'package:client/constants/app_urls.dart';
import 'package:client/features/add_user/data/add_user_mode.dart';
import 'package:client/utils/shared_preferences.dart';
import 'package:dio/dio.dart';

class AddUserRepository {
  final Dio dio = Dio();

  AddUserRepository() {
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

  Future<AddUserModel> addUser(
      String email, String password, String userType) async {
    String bearerToken = await SharedUtils.getToken();
    dio.options.headers['Authorization'] = 'Bearer $bearerToken';
    print(dio.options.headers['Authorization']);

    print("Authorizationn");
    Response response = await dio.post(
      AppUrls.addUser,
      data: {
        'phone_key': 'phone_key',
        'device_name': 'device_name',
        'email': email,
        'password': password,
        'user_type': userType,
      },
    ).timeout(const Duration(seconds: 20));
    print(response.data);

    // Convert the response data to an AddUserModel object
    AddUserModel addUserResponse = AddUserModel.fromMap(response.data);
    return addUserResponse;
  }
}
