// ignore_for_file: must_be_immutable

import 'package:client/constants/app_urls.dart';
import 'package:client/constants/exports.dart';
import 'package:client/features/food/bloc/food_bloc.dart';
import 'package:client/features/food/bloc/food_event.dart';
import 'package:client/features/food/bloc/food_state.dart';
import 'package:client/features/food/data/food_mode.dart';
import 'package:client/features/food/food_screen/add_food.dart';
import 'package:client/features/food/food_screen/edit_food.dart';
import 'package:client/widgets/custom_app_bar.dart';
import 'package:client/widgets/custom_elevated_button.dart';
import 'package:client/widgets/custom_side_bar.dart';
import 'package:flutter/material.dart';
import 'package:sidebarx/sidebarx.dart';

class ViewFood extends StatelessWidget {
  ViewFood({super.key});

  final _controller = SidebarXController(selectedIndex: 0, extended: true);
  final _key = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    String userType = '';

    return Scaffold(
      drawer: CustomSidebar(
        controller: _controller,
        key: _key,
      ),
      appBar: CustomAppBar.customAppBar(
          needBackBtn: true, context: context, title: "Food"),
      body: BlocBuilder<LoginBloc, LoginState>(
        builder: (context, state) {
          if (state is LoginSuccess) {
            userType = state.user.userType;
          }
          return BlocBuilder<FoodBloc, FoodState>(
            builder: (context, state) {
              if (state is FoodLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is FoodFetchSuccess) {
                List<Food> foodList = state.foods;
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    itemCount: foodList.length,
                    itemBuilder: (context, index) {
                      var food = foodList[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8.0),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16.0),
                          leading: food.image != null
                              ? Image.network(
                                  AppUrls.baseUrl + food.image.toString(),
                                  width: 50,
                                  height: 50,
                                )
                              : Container(),
                          title: Text(
                            food.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Text(food.description),
                              const SizedBox(height: 8.0),
                              Text('Price: \$${food.price}'),
                              const SizedBox(height: 4.0),
                              Text(
                                  'Available: ${food.isVegetarian ? 'Yes' : 'No'}'),
                            ],
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () {
                              if (userType == 'admin') {
                                ShowEditFood editfood = ShowEditFood();
                                editfood.showEditFoodDialog(context, food);
                              } else {
                                CustomSnackbar.showInfo(context,
                                    "Only Admin can edit Food details");
                              }
                            },
                          ),
                        ),
                      );
                    },
                  ),
                );
              }
              if (state is FoodFailure) {
                return Center(
                  child: CustomElevatedButton(
                    text: 'Failed to load food list',
                    onPressed: () {
                      context.read<FoodBloc>().add(FoodPageOpened());
                    },
                  ),
                );
              }
              context.read<FoodBloc>().add(FoodPageOpened());
              return const CustomElevatedButton(text: "Retry");
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (userType == 'admin') {
            AddFoodScreen addfood = AddFoodScreen();
            addfood.showAddFoodDialog(context);
          } else {
            CustomSnackbar.showInfo(context, "Only Admin can add Food");
          }
        },
        tooltip: 'Add Food',
        child: const Icon(Icons.add),
      ),
    );
  }
}
