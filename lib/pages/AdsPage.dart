import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/Packages/sharedPreferences.dart';
import 'package:tenders/PagesBodies/AllAdsBody.dart';
import 'package:tenders/PagesBodies/MyAdsBody.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/pages/AddAdPage.dart';
import 'package:tenders/pages/AuthPages/SignUpPage.dart';
import 'package:tenders/widgets/BottomBar/BottomBar.dart';
import 'package:tenders/widgets/DrawerWidgets/Drawer.dart';

class AdsPage extends StatefulWidget {
  static String id = "AdsPage";

  @override
  State<AdsPage> createState() => _AdsPageState();
}

class _AdsPageState extends State<AdsPage> with SingleTickerProviderStateMixin {
  TabController? tabController;
  int selectedIndex = 1;
  int _selectedItemBottomBar = 0;
  bool isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    tabController = TabController(vsync: this, length: 2);
    _checkLoginStatus();
  }

  void _checkLoginStatus() async {
    bool loggedIn = await SharedPreferencesServices().getLoginState();
    setState(() {
      isLoggedIn = loggedIn;
      // Provider.of<ProviderService>(context).login();
    });
  }

  @override
  void dispose() {
    tabController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(24),
          ),
          child: AppBar(
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(48),
              child: Material(
                color: Colors.white,
                child: TabBar(
                  controller: tabController,
                  labelColor: kThemeColor,
                  unselectedLabelColor: Colors.grey.shade700,
                  indicatorColor: kThemeColor,
                  tabs: [
                    Tab(text: "All Ads"),
                    Tab(text: "My Ads"),
                  ],
                ),
              ),
            ),

            elevation: 100,
            backgroundColor: Color.fromARGB(255, 84, 137, 180),
            iconTheme: IconThemeData(color: Colors.white),
            automaticallyImplyLeading: true,
            title: Text("Ads", style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [AllAdsBody(), Myadsbody()],
      ),
      drawer: DrawerSideBar(selectedIndex: selectedIndex),
      floatingActionButton: Container(
        height: 60,
        width: 60,
        decoration: BoxDecoration(
          color: buttonCardColor,
          borderRadius: BorderRadius.circular(40),
        ),
        child: IconButton(
          onPressed: () {
            handleAddAd(context);
          },
          icon: Icon(Icons.add, color: Colors.white),
        ),
      ),
      bottomNavigationBar: BottomBar(
        selectedItemBottomBar: _selectedItemBottomBar,
      ),
    );
  }

  void handleAddAd(BuildContext context) async {
    // bool loggedIn = await SharedPreferencesServices().getLoginState();
    final cubit = context.read<AuthCubit>();
    final authState = cubit.state;
    if (authState is LogInSuccess) {
      Navigator.pushNamed(context, AddAdPage.id);
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Sign in is required"),
          content: Text("please Sign in to add new ad"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: kThemeColor),
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, SignUpPage.id);
              },
              child: Text("Sign In", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      );
    }
  }
}
