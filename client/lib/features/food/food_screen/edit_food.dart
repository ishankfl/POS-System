import 'dart:io';

import 'package:client/constants/app_urls.dart';
import 'package:client/constants/exports.dart';
import 'package:client/features/catetory/bloc/category_bloc.dart';
import 'package:client/features/catetory/bloc/category_event.dart';
import 'package:client/features/catetory/bloc/category_state.dart';
import 'package:client/features/food/bloc/dropdown_bloc.dart';
import 'package:client/features/food/bloc/food_bloc.dart';
import 'package:client/features/food/bloc/food_event.dart';
import 'package:client/features/food/bloc/food_state.dart';
import 'package:client/features/food/bloc/image_cubit.dart';
import 'package:client/features/food/data/food_mode.dart';
import 'package:flutter/material.dart';
import '../../../widgets/custom_elevated_button.dart';

class ShowEditFood {
  File? image;

  void showEditFoodDialog(BuildContext context, Food food) {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController(text: food.name);
    final descriptionController = TextEditingController(text: food.description);
    final priceController = TextEditingController(text: food.price.toString());
    final categoryValue = ValueNotifier<int>(food.category);
    final isVegetarianController = ValueNotifier<bool>(food.isVegetarian);

    showDialog(
      context: context,
      builder: (context) {
        return BlocListener<FoodBloc, FoodState>(
          listener: (context, state) {
            if (state is FoodAddSuccess) {
              CustomSnackbar.showSuccess(context, state.success);
            }
          },
          child: AlertDialog(
            title: const Text('Edit Food'),
            content: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: 'Name'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a name';
                        }
                        return null;
                      },
                    ),
                    TextFormField(
                      controller: descriptionController,
                      decoration:
                          const InputDecoration(labelText: 'Description'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a description';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: priceController,
                      decoration: const InputDecoration(labelText: 'Price'),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a price';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Text("Choose a category: "),
                        BlocBuilder<CategoryBloc, CategoryState>(
                          builder: (context, state) {
                            if (state is CategoryFetchSuccess) {
                              // Assuming state.categories is the list of category names fetched successfully
                              List<String> categories = state.categories
                                  .map((category) => category.name)
                                  .toList();

                              // Ensure the selected category index is valid and set it to the current category value
                              if (categoryValue.value <= 0) {
                                categoryValue.value = state.categories[0].id;
                              }

                              return BlocProvider(
                                create: (context) => CategoryCubit(),
                                child: BlocBuilder<CategoryCubit, int>(
                                  builder: (context, selectedIndex) {
                                    // Ensure selectedIndex is within the bounds of categories list
                                    if (selectedIndex >= categories.length) {
                                      selectedIndex = categoryValue.value;
                                    }

                                    return DropdownButton<int>(
                                      value: selectedIndex,
                                      icon: const Icon(Icons.arrow_downward),
                                      elevation: 16,
                                      style: const TextStyle(
                                          color: Colors.deepPurple),
                                      underline: Container(
                                        height: 2,
                                        color: Colors.deepPurpleAccent,
                                      ),
                                      onChanged: (int? newIndex) {
                                        categoryValue.value = newIndex!;
                                        if (newIndex != null) {
                                          context
                                              .read<CategoryCubit>()
                                              .selectCategory(newIndex);
                                        }
                                      },
                                      items:
                                          List<DropdownMenuItem<int>>.generate(
                                        categories.length,
                                        (int index) => DropdownMenuItem<int>(
                                          value: index,
                                          child: Text(categories[index]),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              );
                            }
                            if (state is CategoryFailure) {
                              // Handle the failure case (e.g., show an error message)
                              return const Text('Failed to load categories');
                            }
                            if (state is CategoryLoading) {
                              // Show a loading indicator while fetching categories
                              return const CircularProgressIndicator();
                            }
                            context
                                .read<CategoryBloc>()
                                .add(CategoryPageOpened());
                            return CustomElevatedButton(
                                onPressed: () {
                                  context
                                      .read<CategoryBloc>()
                                      .add(CategoryPageOpened());
                                },
                                text: ("Retry"));
                          },
                        ),
                      ],
                    ),
                    ValueListenableBuilder<bool>(
                      valueListenable: isVegetarianController,
                      builder: (context, isVegetarian, _) {
                        return CheckboxListTile(
                          title: const Text('Is Vegetarian'),
                          value: isVegetarian,
                          onChanged: (value) {
                            isVegetarianController.value = value ?? false;
                          },
                        );
                      },
                    ),
                    const Text("Change Image"),
                    BlocProvider(
                      create: (context) => ImageCubit(),
                      child: BlocBuilder<ImageCubit, File?>(
                        builder: (context, imageFile) {
                          image = imageFile ?? image;
                          return Container(
                            height: 200,
                            width: 300,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.black),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Center(
                                      child: imageFile == null
                                          ? food.image == null ||
                                                  food.image == ""
                                              ? const Text('No image selected.')
                                              : Image.network(
                                                  "${AppUrls.baseUrl}/${food.image}")
                                          : Image.file(imageFile),
                                    ),
                                  ),
                                  CustomElevatedButton(
                                    backgroundColorBtn: null,
                                    width: 160,
                                    height: 35,
                                    onPressed: () async {
                                      context.read<ImageCubit>().selectImage();
                                    },
                                    text: 'Select image',
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  if (formKey.currentState?.validate() ?? false) {
                    final name = nameController.text;
                    final description = descriptionController.text;
                    final price = int.tryParse(priceController.text) ?? 0;
                    final isVegetarian = isVegetarianController.value;

                    context.read<FoodBloc>().add(FoodEditBttonPressed(
                        id: food.id,
                        name: name,
                        description: description,
                        image: image == null ? "" : image!.path,
                        price: price,
                        isVegiterian: isVegetarian,
                        category: food.category));

                    // context.read<FoodBloc>().add(FoodEditButtonPressed(
                    //   food: Food(
                    //     name: name,
                    //     description: description,
                    //     image: image!.path,
                    //     price: price,
                    //     category: categoryValue.value,
                    //     isVegetarian: isVegetarian,
                    //     createdBy: food.createdBy, // Assuming createdBy doesn't change
                    //   ),
                    // ));

                    Navigator.of(context).pop();
                  }
                },
                child: const Text('Save'),
              ),
            ],
          ),
        );
      },
    );
  }
}
