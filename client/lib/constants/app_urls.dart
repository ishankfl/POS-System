class AppUrls {
  static const baseUrl = "http://10.0.2.2:8000";

  //endpoints
  static const login = '$baseUrl/auth/login/';
  static const logout = '$baseUrl/user/logout/';
  static const addUser = '$baseUrl/auth/register/';
  // Food
  static const fetchfood = '$baseUrl/item/viewfood/';
  static const addfood = '$baseUrl/item/addfood/';
  static const updateFood = '$baseUrl/item/updatefood/';

  // Category
  static const addcategory = '$baseUrl/item/addcategory/';
  static const editcategory = '$baseUrl/item/updatecategory/';
  static const deletecategory = '$baseUrl/item/deletecategory/';
  static const fetchcategory = '$baseUrl/item/viewcategory/';

  // Cart
  static const cart = '$baseUrl/order/cart/';
  static const makeOrder = '$baseUrl/order/makeorder/';
  static const orderList = '$baseUrl/order/orderview/';

  //Cart Item
  static const cartitem = '$baseUrl/order/cartitem/';

  //Home
  static const home = '$baseUrl/order/home/';
  // static const fetchcategory = '$baseUrl/item/viewcategory/';
}
