import 'package:client/constants/exports.dart';
import 'package:client/features/catetory/bloc/category_bloc.dart';
import 'package:client/features/catetory/bloc/category_event.dart';
import 'package:client/features/catetory/bloc/category_state.dart';
import 'package:client/features/catetory/category%20screen/add_category.dart';
import 'package:client/features/catetory/category%20screen/edit_category.dart';
import 'package:client/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:sidebarx/sidebarx.dart';
import 'package:client/widgets/custom_app_bar.dart';
import 'package:client/widgets/custom_side_bar.dart';

class CategoryView extends StatelessWidget {
  CategoryView({super.key});

  final _controller = SidebarXController(selectedIndex: 0, extended: true);
  final _key = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    String userType = '';
    context.read<CategoryBloc>().add(CategoryPageOpened());

    return BlocListener<CategoryBloc, CategoryState>(
      listener: (context, state) {
        if (state is CategoryDeleteSuccess) {
          CustomSnackbar.showSuccess(context, state.message);
        }
        if (state is CategoryDeleteFailure) {
          CustomSnackbar.showError(context, state.error);
        }
      },
      child: Scaffold(
        drawer: CustomSidebar(
          controller: _controller,
          key: _key,
        ),
        appBar: CustomAppBar.customAppBar(
            needBackBtn: true, context: context, title: 'Category'),
        body: BlocBuilder<LoginBloc, LoginState>(
          builder: (context, state) {
            if (state is LoginSuccess) {
              userType = state.user.userType;
            }
            return BlocBuilder<CategoryBloc, CategoryState>(
              builder: (context, state) {
                if (state is CategoryLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is CategoryFetchSuccess) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListView.builder(
                      itemCount: state.categories.length,
                      itemBuilder: (context, index) {
                        var category = state.categories[index];
                        return Dismissible(
                          key: Key(category.id.toString()),
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
                            child:
                                const Icon(Icons.delete, color: Colors.white),
                          ),
                          onDismissed: (direction) {
                            // Call your delete function here
                            _deleteCategory(category.id);
                            context.read<CategoryBloc>().add(
                                CategoryDeleteButtonPressed(id: category.id));
                          },
                          child: Card(
                            margin: const EdgeInsets.symmetric(vertical: 8.0),
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(16.0),
                              title: Text(
                                category.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(category.description),
                              trailing: IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () {
                                  if (userType == 'admin') {
                                    CategoryEdit.showEditCategoryDialog(
                                        context, category);
                                  } else {
                                    CustomSnackbar.showInfo(context,
                                        "Only Admin can edit categories");
                                  }
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }
                if (state is CategoryFailure) {
                  return const Center(
                    child: Text("Error"),
                  );
                }
                context.read<CategoryBloc>().add(CategoryPageOpened());
                return const CustomElevatedButton(text: "Retry");
              },
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            if (userType == 'admin') {
              AddCategory.showAddCategoryDialog(context);
            } else {
              CustomSnackbar.showInfo(context, "Only Admin can add categories");
            }
          },
          tooltip: 'Add Category',
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  void _deleteCategory(int id) {
    // Implement your delete functionality here
    print('Deleting category with id: $id');
  }
}
