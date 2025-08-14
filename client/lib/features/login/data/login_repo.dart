import 'package:client/constants/app_urls.dart';
import 'package:client/features/login/data/login_model.dart';
import 'package:client/utils/shared_preferences.dart';
import 'package:dio/dio.dart';

class LoginRepository {
  final Dio dio = Dio();

  Future<User> loginUser(String email, String password) async {
    // NotificationServices notificationservice = NotificationServices();
    // var phone_key = await notificationservice.getDeviceToken();
    // AndroidDeviceInfo device = await DeviceInformation.androidInfo();
    // String device_name = device.brand;

    Response response = await dio.post(
      AppUrls.login,
      data: {
        'phone_key': 'phone_key',
        'device_name': 'device_name',
        'email': email,
        'password': password,
      },
    ).timeout(const Duration(seconds: 20));
    User user = User.fromJson(response.data);
    await SharedUtils.saveToken(user.accessToken);
    return user;
  }

  Future<void> logoutUser() async {
    await SharedUtils.clearToken();
    // NotificationServices notificationservice = NotificationServices();
    // var phone_key = await notificationservice.getDeviceToken();

    try {
      await dio.post(
        AppUrls.logout,
        data: {
          'phone_key': 'phone_key',
        },
      );
    } catch (error) {
      throw Exception(error);
    }
  }
}
