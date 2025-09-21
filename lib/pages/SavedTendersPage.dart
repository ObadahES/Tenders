import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tenders/Bloc/Cubits/TendersCubit.dart';
import 'package:tenders/Bloc/States/TendersStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/widgets/BottomBar/BottomBar.dart';
import 'package:tenders/widgets/DrawerWidgets/Drawer.dart';
import 'package:tenders/widgets/tenderContainer.dart';

class SavedTendersPage extends StatelessWidget {
  SavedTendersPage({super.key});
  static String id = 'SavedTendersPage';
  int selectedIndex = 3;
  int _selectedItemBottomBar = 0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TendersCubit()..GetSavedTenders(),
      child: Scaffold(
        appBar: AppBar(
          elevation: 100,
          backgroundColor: const Color.fromARGB(255, 84, 137, 180),
          iconTheme: const IconThemeData(color: Colors.white),
          title: const Text(
            "Saved Tenders",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: BlocBuilder<TendersCubit, TendersStates>(
          builder: (context, state) {
            if (state is GetSavedTendersLoaing) {
              return Center(
                child: CircularProgressIndicator(color: kThemeColor),
              );
            } else if (state is GetSavedTendersFailure) {
              return Center(child: Text("${state.message}"));
            }
            if (state is GetSavedTendersSuccess) {
              final tenders = state.tenders;
              if (tenders.isEmpty) {
                return Center(
                  child: Text(
                    "No Saved Tenders",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                );
              }
              return ListView.builder(
                itemCount: tenders.length,

                itemBuilder: (context, index) {
                  final tender = tenders[index];

                  return TenderCard(tender: tender);
                },
              );
            } else {
              return Center(child: Text("Something went wrong"));
            }
          },
        ),

        drawer: DrawerSideBar(selectedIndex: selectedIndex),
        bottomNavigationBar: BottomBar(
          selectedItemBottomBar: _selectedItemBottomBar,
        ),
      ),
    );
  }
}
