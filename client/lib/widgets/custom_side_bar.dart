import 'package:client/constants/exports.dart';
import 'package:flutter/material.dart';
import 'package:sidebarx/sidebarx.dart';

class CustomSidebar extends StatelessWidget {
  const CustomSidebar({
    super.key,
    required SidebarXController controller,
  }) : _controller = controller;

  final SidebarXController _controller;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        if (state is LoginSuccess) {}
        if (state is LoginFailure) {}
        if (state is LoginSuccess) {
          return SidebarX(
            controller: _controller,
            theme: SidebarXTheme(
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 128, 57),
                borderRadius: BorderRadius.circular(20),
              ),
              hoverColor: scaffoldBackgroundColor,
              textStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
              selectedTextStyle: const TextStyle(color: Colors.white),
              hoverTextStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
              itemTextPadding: const EdgeInsets.only(left: 30),
              selectedItemTextPadding: const EdgeInsets.only(left: 30),
              itemDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: canvasColor),
              ),
              selectedItemDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: actionColor.withOpacity(0.37),
                ),
                gradient: const LinearGradient(
                  colors: [Color.fromARGB(255, 255, 128, 57), canvasColor],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.28),
                    blurRadius: 30,
                  )
                ],
              ),
              iconTheme: IconThemeData(
                color: Colors.white.withOpacity(0.7),
                size: 20,
              ),
              selectedIconTheme: const IconThemeData(
                color: Colors.white,
                size: 20,
              ),
            ),
            extendedTheme: const SidebarXTheme(
              width: 200,
              decoration: BoxDecoration(
                color: canvasColor,
              ),
            ),
            footerDivider: divider,
            headerBuilder: (context, extended) {
              return SizedBox(
                height: 100,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Image.asset('assets/default/burger.png'),
                ),
              );
            },
            items: [
              if (state.user.userType == 'admin')
                SidebarXItem(
                  icon: Icons.add,
                  label: 'Add Staff',
                  onTap: () {
                    Navigator.pushReplacementNamed(context, '/addstaff');

                    // AddUser();
                    debugPrint('Add Staff');
                  },
                ),
              SidebarXItem(
                icon: Icons.search,
                label: 'View Food',
                onTap: () {
                  Navigator.pushReplacementNamed(context, '/viewfood');
                },
              ),
              SidebarXItem(
                onTap: () {
                  Navigator.pushReplacementNamed(context, '/viewcategory');
                },
                icon: Icons.people,
                label: 'View Category',
              ),
              const SidebarXItem(
                icon: Icons.people,
                label: 'Dark Mode',
              ),
              SidebarXItem(
                  icon: Icons.logout_outlined,
                  label: 'Log Out',
                  onTap: () {
                    _logOut(context);
                  }),
            ],
          );
        }
        return Text("Get Error");
      },
    );
  }

  void _showDisabledAlert(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Item disabled for selecting',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
      ),
    );
  }

  _logOut(BuildContext context) {
    context.read<LoginBloc>().add(LogoutButtonPressed());
    Navigator.pushReplacementNamed(context, '/login');
    // context.read<LoginBloc>().stae
  }
}

const primaryColor = Color(0xFF685BFF);
const canvasColor = Color(0xFF2E2E48);
const scaffoldBackgroundColor = Color(0xFF464667);
const accentCanvasColor = Color(0xFF3E3E61);
const white = Colors.white;
final actionColor = const Color(0xFF5F5FA7).withOpacity(0.6);
final divider = Divider(color: white.withOpacity(0.3), height: 1);
