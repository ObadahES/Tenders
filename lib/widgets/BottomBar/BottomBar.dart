import 'package:flutter/material.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/pages/AccountPage.dart';
import 'package:tenders/pages/NotificationsPage.dart';
import 'package:tenders/pages/homePage.dart';

class BottomBar extends StatefulWidget {
  BottomBar({required this.selectedItemBottomBar});
  int selectedItemBottomBar;

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  void _onBottomItemTapped(int index) {
    if (widget.selectedItemBottomBar == index) {
      return;
    }
    setState(() {
      widget.selectedItemBottomBar = index;
    });
    if (widget.selectedItemBottomBar == 0) {
      Navigator.pushReplacementNamed(context, HomePage.id);
    } else if (widget.selectedItemBottomBar == 1) {
      Navigator.pushReplacementNamed(context, NotificationsPage.id);
    } else if (widget.selectedItemBottomBar == 2) {
      Navigator.pushReplacementNamed(context, AccountPage.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Colors.white,
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications_sharp),
          label: 'Natifications',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
      ],
      currentIndex: widget.selectedItemBottomBar,
      selectedItemColor: kThemeColor,
      unselectedItemColor: Colors.grey.shade700,
      onTap: _onBottomItemTapped,
    );
  }
}
