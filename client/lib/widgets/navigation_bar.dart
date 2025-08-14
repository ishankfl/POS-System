// ignore_for_file: library_private_types_in_public_api

import 'package:client/features/home/home.dart';
import 'package:client/features/order/ordered_cart.dart';
import 'package:client/features/report/report_gen.dart';
import 'package:client/utils/app_bar_cubit.dart';
import 'package:client/widgets/custom_app_bar.dart';
import 'package:client/widgets/custom_side_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:motion_tab_bar/MotionBadgeWidget.dart';
import 'package:motion_tab_bar/MotionTabBar.dart';
import 'package:motion_tab_bar/MotionTabBarController.dart';
import 'package:sidebarx/sidebarx.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  const CustomBottomNavigationBar({super.key, this.title});

  final String? title;

  @override
  _CustomBottomNavigationBarState createState() =>
      _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar>
    with TickerProviderStateMixin {
  MotionTabBarController? _motionTabBarController;
  final SidebarXController _controller = SidebarXController(
    selectedIndex: 0,
    extended: true,
  );

  @override
  void initState() {
    super.initState();
    _motionTabBarController = MotionTabBarController(
      initialIndex: 0,
      length: 3,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _motionTabBarController?.dispose();
    _controller.dispose();
    super.dispose();
  }

  final GlobalKey<ScaffoldState> _key = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushReplacementNamed(context, '/cart_screen');
        },
        child: const Icon(Icons.add),
      ),
      key: _key,
      drawer: CustomSidebar(
        controller: _controller,
      ),
      appBar: CustomAppBar.customAppBar(
        context: context,
      ),
      bottomNavigationBar: MotionTabBar(
        controller: _motionTabBarController,
        initialSelectedTab: "Dashboard",
        useSafeArea: true,
        labels: const ["Dashboard", "Orders", "Settings"],
        icons: const [Icons.dashboard, Icons.shopping_cart, Icons.history],
        badges: const [
          MotionBadgeWidget(
            textColor: Colors.white,
            color: Colors.red,
            size: 18,
          ),
          null,
          MotionBadgeWidget(
            isIndicator: true,
            color: Colors.red,
            size: 5,
            show: true,
          ),
        ],
        tabSize: 50,
        tabBarHeight: 55,
        textStyle: const TextStyle(
          fontSize: 12,
          color: Colors.black,
          fontWeight: FontWeight.w500,
        ),
        tabIconColor: Colors.blue,
        tabIconSize: 28.0,
        tabIconSelectedSize: 26.0,
        tabSelectedColor: Colors.blue[900],
        tabIconSelectedColor: Colors.white,
        tabBarColor: Colors.white,
        onTabItemSelected: (int value) {
          setState(() {
            _motionTabBarController?.index = value;
          });
        },
      ),
      body: TabBarView(
        physics: const NeverScrollableScrollPhysics(),
        controller: _motionTabBarController,
        children: [HomePage(), const OrderedCart(), const ReportGeneration()],
      ),
    );
  }
}

class MainPageContentComponent extends StatelessWidget {
  const MainPageContentComponent({
    required this.title,
    super.key,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 50),
          const Text('Go to "X" page programmatically'),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              final controller = context
                  .findAncestorStateOfType<_CustomBottomNavigationBarState>()
                  ?._motionTabBarController;
              controller?.index = 0;
            },
            child: const Text('Dashboard Page'),
          ),
          ElevatedButton(
            onPressed: () {
              final controller = context
                  .findAncestorStateOfType<_CustomBottomNavigationBarState>()
                  ?._motionTabBarController;
              controller?.index = 1;
            },
            child: const Text('Home Page'),
          ),
          ElevatedButton(
            onPressed: () {
              final controller = context
                  .findAncestorStateOfType<_CustomBottomNavigationBarState>()
                  ?._motionTabBarController;
              controller?.index = 2;
            },
            child: const Text('Profile Page'),
          ),
          ElevatedButton(
            onPressed: () {
              final controller = context
                  .findAncestorStateOfType<_CustomBottomNavigationBarState>()
                  ?._motionTabBarController;
              controller?.index = 3;
            },
            child: const Text('Settings Page'),
          ),
        ],
      ),
    );
  }
}
