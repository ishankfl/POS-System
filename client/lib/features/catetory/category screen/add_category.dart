import 'package:client/constants/exports.dart';
import 'package:client/features/catetory/bloc/category_bloc.dart';
import 'package:client/features/catetory/bloc/category_event.dart';
import 'package:client/features/catetory/bloc/category_state.dart';
import 'package:client/features/food/food_screen/view_food.dart';
import 'package:flutter/material.dart';

class AddCategory {
  static void showAddCategoryDialog(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();
    void addCategory(String name, String description) {
      // Implement your add category functionality here
      print('Adding category: $name with description: $description');
    }

    showDialog(
      context: context,
      builder: (context) {
        return BlocListener<CategoryBloc, CategoryState>(
          listener: (context, state) {
            if (state is CategoryAddSuccess) {
              CustomSnackbar.showSuccess(context, state.success);
              Navigator.of(context).pop();
            }
            if (state is CategoryAddFailure) {
              CustomSnackbar.showError(context, state.error);
            }

            // TODO: implement listener
          },
          child: AlertDialog(
            title: const Text('Add New Category'),
            content: Form(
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
                    decoration: const InputDecoration(labelText: 'Description'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a description';
                      }
                      return null;
                    },
                  ),
                ],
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

                    // Implement functionality to add the new category
                    // addCategory(name, description);

                    context.read<CategoryBloc>().add(CategoryAddButtonPressed(
                        name: name, description: description));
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
