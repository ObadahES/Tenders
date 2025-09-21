import 'package:flutter/material.dart';
import 'package:tenders/PagesBodies/AllTendersBody.dart';
import 'package:tenders/PagesBodies/MyTendersBody.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/pages/AddTenderPage.dart';
import 'package:tenders/widgets/BottomBar/BottomBar.dart';
import 'package:tenders/widgets/DrawerWidgets/Drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  static String id = 'HomePage';

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  TabController? tabController;
  int selectedIndex = 0;
  int _selectedItemBottomBar = 0;
  bool isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);

    tabController!.addListener(() {
      if (tabController!.indexIsChanging) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    tabController?.dispose();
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
            elevation: 100,
            backgroundColor: const Color.fromARGB(255, 84, 137, 180),
            iconTheme: const IconThemeData(color: Colors.white),
            title: const Text("Tenders", style: TextStyle(color: Colors.white)),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(48),
              child: Material(
                color: Colors.white,
                child: TabBar(
                  controller: tabController,
                  labelColor: kThemeColor,
                  unselectedLabelColor: Colors.grey.shade700,
                  indicatorColor: kThemeColor,
                  // indicatorSize: TabBarIndicatorSize.tab,
                  tabs: const [
                    Tab(text: "All Tenders"),
                    Tab(text: "My Tenders"),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),

      body: TabBarView(
        controller: tabController,
        children: const [AllTendersBody(), MyTendersBody()],
      ),
      drawer: DrawerSideBar(selectedIndex: selectedIndex),
      bottomNavigationBar: BottomBar(
        selectedItemBottomBar: _selectedItemBottomBar,
      ),

      floatingActionButton: tabController!.index == 1
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.pushNamed(context, AddTenderPage.id);
              },
              backgroundColor: kThemeColor,
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text(
                "Add Tender",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            )
          : null,
    );
  }
}
