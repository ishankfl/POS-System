import 'package:client/features/add_user/data/add_user_repo.dart';
import 'package:client/features/cart/bloc/cart_bloc.dart';
import 'package:client/features/cart/bloc/make_order_bloc.dart';
import 'package:client/features/catetory/bloc/category_bloc.dart';
import 'package:client/features/food/bloc/dropdown_bloc.dart';
import 'package:client/features/food/bloc/food_bloc.dart';
import 'package:client/features/food/bloc/image_cubit.dart';
import 'package:client/features/home/bloc/home_bloc.dart';
import 'package:client/features/home/data/home_repo.dart';
import 'package:client/features/order/bloc/fetch_order_bloc.dart';
import 'package:client/themes/theme_provider.dart';
import 'package:client/utils/app_bar_cubit.dart';
import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'constants/exports.dart';
import 'features/login/data/login_repo.dart';

void main() async {
  final loginRepository = LoginRepository(); // Initialize your repository
  WidgetsFlutterBinding.ensureInitialized();
  final directory = await getApplicationDocumentsDirectory();

  // Initialize HydratedStorage
  final storage = await HydratedStorage.build(storageDirectory: directory);
  HydratedBloc.storage = storage;
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => LoginBloc(loginRepository: loginRepository),
        ),
        BlocProvider(
          create: (context) => AddUserBloc(repository: AddUserRepository()),
        ),
        BlocProvider(
          create: (context) => CategoryBloc(),
        ),
        BlocProvider(
          create: (context) => FoodBloc(),
        ),
        BlocProvider(
          create: (context) => ImageCubit(),
        ),
        BlocProvider(
          create: (context) => CategoryCubit(),
        ),
        BlocProvider(
          create: (context) => CartBloc(),
        ),
        BlocProvider(
          create: (context) => MakeOrderBloc(),
        ),
        BlocProvider(
          create: (context) => OrderBloc(),
        ),
        BlocProvider(create: (context) => HomeBloc(homeRepo: HomeRepository())),
        BlocProvider(create: (context) => AppBarTitleCubit()),
        // BlocProvider(create: (context) => ThemeProvider()),
        // Add other providers here if needed
        // ChangeNotifierProvider(
      ],
      child: ChangeNotifierProvider(
          create: (context) => ThemeProvider(), child: MyApp()),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: Provider.of<ThemeProvider>(context).themeData,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      onGenerateRoute: GeneratedRoute().onGeneratedRoute,
      // home: const OnBoardingScreen(), // Uncomment if needed
    );
  }
}
