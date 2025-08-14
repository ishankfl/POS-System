import 'dart:io';

import 'package:client/constants/exports.dart';
import 'package:client/features/catetory/bloc/category_bloc.dart';
import 'package:client/features/catetory/bloc/category_event.dart';
import 'package:client/features/catetory/bloc/category_state.dart';
import 'package:client/features/food/bloc/dropdown_bloc.dart';
import 'package:client/features/food/bloc/food_bloc.dart';
import 'package:client/features/food/bloc/food_event.dart';
import 'package:client/features/food/bloc/food_state.dart';
import 'package:client/features/food/bloc/image_cubit.dart';
import 'package:flutter/material.dart';

import '../../../widgets/custom_elevated_button.dart';

class AddFoodScreen {
  File? image;
  int? categoryValue;
  void showAddFoodDialog(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    final priceController = TextEditingController();
    final isVegetarianController = ValueNotifier<bool>(false);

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
            title: const Text('Add New Food'),
            content: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.max,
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
                    // ignore: prefer_const_constructors
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        const Text("Choose a cagtegory: "),
                        BlocBuilder<CategoryBloc, CategoryState>(
                          builder: (context, state) {
                            if (state is CategoryFetchSuccess) {
                              // Assuming state.categories is the list of category names fetched successfully
                              List<String> categories = state.categories
                                  .map((category) => category.name)
                                  .toList();

                              // Track the selected category index
                              categoryValue = state.categories[0].id;
                              ;

                              // Ensure the dropdownIndex is valid and set it to the first category index if not
                              if (categoryValue! <= 0) {
                                categoryValue = state.categories[0]
                                    .id; //   dropdownIndex >= categories.length) {
                                // dropdownIndex =
                                //     0; // Default to first index if invalid
                              }

                              return BlocProvider(
                                create: (context) => CategoryCubit(),
                                child: BlocBuilder<CategoryCubit, int>(
                                  builder: (context, selectedIndex) {
                                    // Ensure selectedIndex is within the bounds of categories list
                                    if (selectedIndex >= categories.length) {
                                      selectedIndex = categoryValue!;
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
                                        categoryValue = newIndex;
                                        if (newIndex != null) {
                                          context
                                              .read<CategoryCubit>()
                                              .selectCategory(newIndex);
                                          print("Cat value ${categoryValue!}");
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

                    const Text("Add Image"),

                    BlocProvider(
                      create: (context) => ImageCubit(),
                      child: BlocBuilder<ImageCubit, File?>(
                        builder: (context, imageFile) {
                          image = imageFile;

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
                                          ? const Text('No image selected.')
                                          : Image.file(imageFile),
                                    ),
                                  ),
                                  CustomElevatedButton(
                                    backgroundColorBtn: null,
                                    width: 160,
                                    height: 35,
                                    onPressed: () async {
                                      context
                                          .read<ImageCubit>()
                                          .selectImage(); // Trigger image selection

                                      // image = imageFile!;
                                    },
                                    text: 'Select image',
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    )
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
                    // final image = imageController.text;
                    final price = (priceController.text);
                    final isVegetarian = isVegetarianController.value;
                    print("Stateee ");
                    if (image != null) {
                      // image = context.read<ImageCubit>().state!;
                    } else {
                      return CustomSnackbar.showError(
                          context, "Please add image first");
                    }

                    // _addFood(name, description, image, price, category,
                    //     isVegetarian, createdBy);
                    if (image == null) {
                      CustomSnackbar.showError(context, "Add image first");
                      return;
                    }
                    print("Cat value ${categoryValue!}");
                    context.read<FoodBloc>().add(FoodAddButtonPressed(
                        image: image!.path,
                        isVegiterian: isVegetarian,
                        price: int.parse(price.toString()),
                        name: name,
                        category: categoryValue!,
                        description: description));
                    Navigator.of(context).pop();
                  }
                },
                child: const Text('Add'),
              ),
            ],
          ),
        );
      },
    );
  }
}
