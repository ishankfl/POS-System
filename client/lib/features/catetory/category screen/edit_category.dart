import 'package:client/constants/exports.dart';
import 'package:client/features/catetory/bloc/category_bloc.dart';
import 'package:client/features/catetory/bloc/category_event.dart';
import 'package:client/features/catetory/bloc/category_state.dart';
import 'package:client/features/catetory/data/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CategoryEdit {
  static void showEditCategoryDialog(BuildContext context, Category category) {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController(text: category.name);
    final descriptionController =
        TextEditingController(text: category.description);

    showDialog(
      context: context,
      builder: (context) {
        return BlocListener<CategoryBloc, CategoryState>(
          listener: (context, state) {
            if (state is CategoryEditSuccess) {
              CustomSnackbar.showSuccess(
                  context, "Successfully Edited Category");
              Navigator.of(context).pop();
            }
            if (state is CategoryEditFailure) {
              CustomSnackbar.showError(context, state.error);
            }
            // TODO: implement listener
          },
          child: AlertDialog(
            title: const Text('Edit Category'),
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

                    // Implement functionality to update the category
                    // _editCategory(category['id'], name, description);
                    context.read<CategoryBloc>().add(CategoryEditButtonPressed(
                        id: category.id, name: name, description: description));
                    // Navigator.of(context).pop();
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
