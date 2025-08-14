// ignore_for_file: must_be_immutable, avoid_print

import 'package:choice/choice.dart';
import 'package:client/constants/exports.dart';
import 'package:client/features/add_user/cubit/password_show_cubit.dart';
import 'package:client/widgets/custom_app_bar.dart';
import 'package:client/widgets/custom_elevated_button.dart';
import 'package:client/widgets/custom_side_bar.dart';
import 'package:client/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sidebarx/sidebarx.dart';

class AddUser extends StatelessWidget {
  AddUser({super.key});

  final List<String> choices = ['Admin', 'Staff'];
  String? selectedValue;

  void setSelectedValue(String? value) {
    selectedValue = value;
  }

  final _controller = SidebarXController(selectedIndex: 0, extended: true);
  final _key = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    TextEditingController passwordController = TextEditingController();
    TextEditingController emailController = TextEditingController();

    return BlocProvider(
      create: (_) => PasswordShowCubit(),
      child: BlocListener<AddUserBloc, AddUserState>(
        listener: (context, state) {
          if (state is AddUserFailure) {
            return CustomSnackbar.showError(context, state.error);
          }
          if (state is AddUserSuccess) {
            return CustomSnackbar.showSuccess(
                context, "Successfully added new user");
          }
        },
        child: Scaffold(
          drawer: CustomSidebar(
            controller: _controller,
            key: _key,
          ),
          appBar: CustomAppBar.customAppBar(
            context: context,
            needBackBtn: true,
            title: "Add User",
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    "Add a New User",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Please enter the new user's details below. This information will be used to create a new account for the user. Make sure the credentials are accurate.",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    "Email Address",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 5),
                  CustomTextFormField(
                    controller: emailController,
                    context: context,
                    hintText: "Enter user email",
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Password",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 5),
                  BlocBuilder<PasswordShowCubit, bool>(
                    builder: (context, state) {
                      return CustomTextFormField(
                        controller: passwordController,
                        context: context,
                        obscureText: !state,
                        hintText: "Enter password",
                        suffix: GestureDetector(
                          onTap: () {
                            context
                                .read<PasswordShowCubit>()
                                .togglePasswordVisibility();
                          },
                          child: Icon(
                            state ? Icons.visibility : Icons.visibility_off,
                            size: 20,
                            color: Colors.grey,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "User Type",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 5),
                  Choice<String>.inline(
                    clearable: true,
                    value: ChoiceSingle.value(selectedValue),
                    onChanged: ChoiceSingle.onChanged(setSelectedValue),
                    itemCount: choices.length,
                    itemBuilder: (state, i) {
                      return ChoiceChip(
                        selected: state.selected(choices[i]),
                        onSelected: state.onSelected(choices[i]),
                        label: Text(choices[i]),
                      );
                    },
                    listBuilder: ChoiceList.createScrollable(
                      spacing: 10,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 25,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  CustomElevatedButton(
                    text: "Add User",
                    backgroundColorBtn: Theme.of(context).colorScheme.primary,
                    onPressed: () {
                      print(selectedValue);
                      print("Add Staff Clicked...");
                      context.read<AddUserBloc>().add(AddUserButtonPressed(
                          email: emailController.text,
                          userType:
                              selectedValue == "Admin" ? "admin" : "staff",
                          password: passwordController.text));
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
