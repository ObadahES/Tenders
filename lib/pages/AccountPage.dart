import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/pages/CreateCompanyAccountPage.dart';
import 'package:tenders/pages/NotificationsPage.dart';
import 'package:tenders/pages/homePage.dart';
import 'package:tenders/widgets/BottomBar/BottomBar.dart';
import 'package:tenders/widgets/CardAccount.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});
  static String id = "AccountPage";
  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  int _selectedItemBottomBar = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        backgroundColor: kThemeColor,
        automaticallyImplyLeading: false,
        title: Text(
          "My Profile",
          style: TextStyle(color: Colors.white, fontFamily: "Pacifico"),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          SizedBox(height: 50),
          CircleAvatar(
            radius: 100,
            backgroundColor: kThemeColor,
            child: CircleAvatar(
              radius: 95,
              backgroundImage: AssetImage("assets/profile2.png"),
            ),
          ),
          SizedBox(height: 20),
          Center(child: Text("Obadah Saadah", style: TextStyle(fontSize: 25))),
          SizedBox(height: 20),
          CardAccount(
            onTap: () {},
            text: "Personal Details",
            iconData: Icons.key,
          ),
          CardAccount(
            onTap: () {
              Navigator.pushNamed(context, CreateCompanyAccountPage.id);
            },
            text: "Create Company Account",
            iconData: Icons.business,
          ),
          // CardAccount(
          //   onTap: () async {
          //     await SharedPreferencesServices().removeLoginState();
          //     Navigator.pushNamed(context, HomePage.id);
          //   },
          //   text: "Log Out",
          //   iconData: Icons.output,
          //   cardColor: Colors.red,
          //   iconTextColor: Colors.white,
          // ),
        ],
      ),
      bottomNavigationBar: BottomBar(
        selectedItemBottomBar: _selectedItemBottomBar,
      ),
    );
  }
}
