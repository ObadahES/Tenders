import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/pages/AdsPage.dart';
import 'package:tenders/pages/AppliedTendersPage.dart';
import 'package:tenders/pages/CreateCompanyAccountPage.dart';
import 'package:tenders/pages/HelpPage.dart';
import 'package:tenders/pages/AuthPages/LoginPage2.dart';
import 'package:tenders/pages/SavedTendersPage.dart';
import 'package:tenders/pages/UsersPage.dart';
import 'package:tenders/pages/homePage.dart';
import 'package:tenders/widgets/DrawerWidgets/DrawerItem.dart';

class DrawerSideBar extends StatefulWidget {
  DrawerSideBar({required this.selectedIndex});
  int selectedIndex;

  @override
  State<DrawerSideBar> createState() => _DrawerSideBarState();
}

class _DrawerSideBarState extends State<DrawerSideBar> {
  List<String> items = [
    "Home",
    "Ads",
    "Applied Tenders",
    "Saved Tenders",
    "Help ?",
  ];
  List<IconData> icons = [
    Icons.assignment,
    Icons.campaign,
    Icons.send_sharp,
    Icons.save_alt,
    Icons.help_outline,
  ];
  void _onItemTapped(int index) {
    if (widget.selectedIndex == index) {
      Navigator.pop(context);
      return;
    }

    setState(() {
      widget.selectedIndex = index;
    });

    if (index == 0) {
      Navigator.pushReplacementNamed(context, HomePage.id);
    } else if (index == 1) {
      Navigator.pushReplacementNamed(context, AdsPage.id);
    } else if (index == 2) {
      final authCubit = context.read<AuthCubit>();
      final authState = authCubit.state;
      if (authState is LogInSuccess) {
        bool? isHasCompany = authState.user.isHasCompany;
        if (isHasCompany == true) {
          Navigator.pushReplacementNamed(context, AppliedTendersPage.id);
        } else {
          Navigator.pushReplacementNamed(context, CreateCompanyAccountPage.id);
        }
      }
    } else if (index == 3) {
      Navigator.pushReplacementNamed(context, SavedTendersPage.id);
    } else if (index == 4) {
      Navigator.pushReplacementNamed(context, HelpPage.id);
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 260,
      backgroundColor: Colors.white,
      child: Column(
        children: [
          Container(
            height: 160,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 84, 137, 180),
                  Color.fromARGB(255, 64, 117, 160),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage("assets/photos/profile.jpg"),
                  backgroundColor: Colors.white,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Obadah Saadah",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Administrator",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                ...List.generate(
                  items.length,
                  (index) => DrawerItem(
                    icon: icons[index],
                    text: items[index],
                    isSelected: widget.selectedIndex == index,
                    onTap: () => _onItemTapped(index),
                  ),
                ),
              ],
            ),
          ),

          BlocConsumer<AuthCubit, AuthStates>(
            listener: (context, state) {
              if (state is LogOutFailed) {
                final snackBar = SnackBar(content: Text("Failed to logout"));
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              } else if (state is LogInSuccess) {
                Navigator.pushReplacementNamed(context, HomePage.id);
              }
            },
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.all(12.0),
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final authCubit = context.read<AuthCubit>();
                    // final authState = authCubit.state;
                    // if (authState is LogInSuccess) {
                    //   authState.token = "";
                    // }
                    await authCubit.logout();

                    Navigator.pushReplacementNamed(context, LoginPage2.id);
                  },

                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: (state is LogoutLaoding)
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text("Logout"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 84, 137, 180),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 45),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
