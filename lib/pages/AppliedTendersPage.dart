import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/Cubits/TendersCubit.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/Bloc/States/TendersStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/models/Tender.dart';
import 'package:tenders/widgets/BottomBar/BottomBar.dart';
import 'package:tenders/widgets/DrawerWidgets/Drawer.dart';
import 'package:tenders/widgets/tenderContainer.dart';

class AppliedTendersPage extends StatefulWidget {
  const AppliedTendersPage({super.key});
  static String id = 'AppliedTendersPage';

  @override
  State<AppliedTendersPage> createState() => _AppliedTendersPageState();
}

class _AppliedTendersPageState extends State<AppliedTendersPage>
    with SingleTickerProviderStateMixin {
  int selectedIndex = 2;
  int _selectedItemBottomBar = 0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = TendersCubit();
        final authCubit = context.read<AuthCubit>();
        final state = authCubit.state;

        String? token;
        if (state is LogInSuccess) {
          token = state.token;
          cubit.AppliedTenders();
        }
        return cubit;
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 100,
          backgroundColor: const Color.fromARGB(255, 84, 137, 180),
          iconTheme: const IconThemeData(color: Colors.white),
          title: const Text(
            "Applied Tenders",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: BlocBuilder<TendersCubit, TendersStates>(
          builder: (context, state) {
            if (state is TendersLoading) {
              return Center(
                child: SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: kThemeColor,
                    strokeWidth: 2,
                  ),
                ),
              );
            } else if (state is TendersSuccess) {
              List<Tender> tenders = state.tenders;
              return ListView.builder(
                itemCount: tenders.length,
                itemBuilder: (context, index) {
                  return TenderCard(tender: tenders[index], showButton: false);
                },
              );
            } else if (state is TendersFailed) {
              return Center(child: Text(state.message));
            } else {
              return Center(child: Text("Try Later"));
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
