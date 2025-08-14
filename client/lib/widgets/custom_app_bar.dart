import 'package:client/constants/exports.dart';
import 'package:client/utils/app_bar_cubit.dart';
import 'package:flutter/material.dart';

class CustomAppBar {
  // final bool? needBackBtn;
  static AppBar customAppBar(
          {bool? needBackBtn = false,
          required BuildContext context,
          String? title}) =>
      AppBar(
        // tra
        // backgroundColor:ThemeData() ,
        title: context.read<AppBarTitleCubit>().textTitle != null
            ? title != null && title != ""
                ? Text(title)
                : null
            : null,
        automaticallyImplyLeading: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              // Open Side Bar
              // const Drawer();

              // Add your notification action here
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Add your settings action here
            },
          ),
        ],
        leading: needBackBtn == true
            ? InkWell(
                child: const Icon(
                  Icons.arrow_back,
                ),
                onTap: () {
                  Navigator.pushReplacementNamed(context, '/home');
                },
              )
            : null,
      );
}
