import 'package:shared_preferences/shared_preferences.dart';

class SharedUtils {
  static const String _tokenKey = 'user_token';
  static const String _cartKey = 'cart_token';
  // static const String _idKey = 'id_token';

  // Get saved user token from shared preferences
  static Future<String> getToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey) ?? '';
  }

  // Save user token from shared preferences
  static Future<void> saveToken(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  // Save user token from shared preferences
  static Future<void> saveCartId(String cartId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cartKey, cartId);
  }

  static Future<String> getCartId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_cartKey) ?? '';
  }
  // Save user id from shared preferences
  // static Future<void> saveUserId(int id) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   await prefs.setString(_idKey, id.toString());
  // }

  // Get user id from shared preferences
  // static Future<String> getUserId() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   return prefs.getString(_idKey) ?? '';
  // }

  // Clear saved user token from shared preferences
  static Future<void> clearToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  static Future<void> clearCartId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cartKey);
  }
}
