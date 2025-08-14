// ignore_for_file: avoid_print

import 'package:client/widgets/custom_elevated_button.dart';
import 'package:client/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';

import '../../constants/exports.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController usernameController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    bool showPassword = false;

    return BlocListener<LoginBloc, LoginState>(
      listener: (context, state) {
        if (state is LoginFailure) {
          CustomSnackbar.showError(context, state.error);
        }
        if (state is LoginSuccess) {
          Navigator.pushReplacementNamed(context, '/home');
          CustomSnackbar.showSuccess(context, "Successfully Logged in.");
        }
      },
      child: Scaffold(
        // bottomNavigationBar: CustomBottomNavigationBar(),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Welcome back, Let's sign you in ;)"),
                const SizedBox(height: 80),
                CustomTextFormField(
                  controller: usernameController,
                  hintText: "Username",
                  context: context,
                ),
                const SizedBox(height: 20),
                CustomTextFormField(
                  controller: passwordController,
                  context: context,
                  obscureText: !showPassword,
                  hintText: "Password",
                  suffix: GestureDetector(
                    onTap: () {
                      showPassword = !showPassword;
                    },
                    child: Icon(
                      // ignore: dead_code
                      showPassword ? Icons.visibility : Icons.visibility_off,
                      size: 20,
                      color: Colors.grey,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                CustomElevatedButton(
                  text: "Login",
                  // backgroundColorBtn: Theme.of(context).colorScheme.primary,
                  onPressed: () {
                    print("Login CLicked...  ");
                    context.read<LoginBloc>().add(LoginButtonPressed(
                        email: usernameController.text,
                        password: passwordController.text));
                  },
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    // Navigator.push(
                    //   context,
                    //   GeneratedRoute().onGeneratedRoute(
                    //     const RouteSettings(arguments: '', name: '/signup'),
                    //   ),
                    // );
                  },
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Text(
                      "Forgot password?",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
