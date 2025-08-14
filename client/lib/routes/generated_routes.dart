import 'package:client/constants/exports.dart';
import 'package:client/features/add_user/add_user.dart';
import 'package:client/features/cart/cart_screen.dart';
import 'package:client/features/catetory/category%20screen/view_category.dart';
import 'package:client/features/food/food_screen/view_food.dart';
import 'package:client/features/login/login.dart';
import 'package:client/widgets/navigation_bar.dart';
import 'package:flutter/material.dart';

class GeneratedRoute {
  Route onGeneratedRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case "/":
        // return MaterialPageRoute(builder: (_) => const LoginPage());

        // print(logicLgin());
        return logicLgin();
      case "/addstaff":
        // return MaterialPageRoute(builder: (_) => const LoginPage());

        // print(logicLgin());
        return MaterialPageRoute(builder: (_) => AddUser());
      case "/login":
        // return MaterialPageRoute(builder: (_) => const LoginPage());

        // print(logicLgin());
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case "/viewcategory":

        // print(logicLgin());
        return MaterialPageRoute(builder: (_) => CategoryView());
      case "/viewfood":

        // print(logicLgin());
        return MaterialPageRoute(builder: (_) => ViewFood());

      case "/home":
        return MaterialPageRoute(
            builder: (_) => const CustomBottomNavigationBar());

      case "/cart_screen":
        return MaterialPageRoute(builder: (_) => const CartItemView());

      // return MaterialPageRoute(
      //   builder: (context) => const CustomBottomNavigationBar(),
      // );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("This route\n\n\n/n ${routeSettings.name} doesn't exist")
              ],
            ),
          ),
        );
    }
  }

  MaterialPageRoute<dynamic> logicLgin() {
    return MaterialPageRoute(
      builder: (context) {
        try {
          var loginState = context.read<LoginBloc>().state;
          print("Loggedin user dataaa");
          print(loginState);
          // var

          if (loginState is LoginSuccess) {
            return const CustomBottomNavigationBar();
          }
          // }
          print("Loggedin user dataaa lastt un available");
          return const LoginPage();
        } catch (ees) {
          print("Loggedin user dataaa lastt un error got");

          return const LoginPage();
        }
      },

      //
    );
  }
}
