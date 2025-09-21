import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/Cubits/TendersCubit.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/Bloc/States/TendersStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/models/Tender.dart';
import 'package:tenders/widgets/tenderContainer.dart';

class AllTendersBody extends StatefulWidget {
  const AllTendersBody({super.key});

  @override
  State<AllTendersBody> createState() => _AllTendersBodyState();
}

class _AllTendersBodyState extends State<AllTendersBody> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider<TendersCubit>(
      create: (_) {
        final cubit = TendersCubit();
        final authCubit = context.read<AuthCubit>();
        final state = authCubit.state;
        // print(state);
        // String? token;
        if (state is LogInSuccess) {
          // token = state.token;
          cubit.Get_All_Tenders();
        }
        return cubit;
      },
      child: BlocBuilder<TendersCubit, TendersStates>(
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
            if (tenders.isEmpty) {
              return Center(child: Text("No tenders available."));
            }
            return Column(
              children: [
                // Container(
                //   margin: EdgeInsets.symmetric(vertical: 20),
                //   padding: EdgeInsets.all(16),
                //   decoration: BoxDecoration(
                //     color: Colors.white,
                //     borderRadius: BorderRadius.circular(12),
                //     boxShadow: [
                //       BoxShadow(
                //         color: Colors.black12,
                //         blurRadius: 6,
                //         offset: Offset(0, 3),
                //       ),
                //     ],
                //   ),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //     children: [
                //       Column(
                //         mainAxisSize: MainAxisSize.min,
                //         children: [
                //           statItem("12.5M", "Total visits", Colors.green),
                //           SizedBox(height: 20),
                //           statItem("24", "Active competitions", Colors.black),
                //         ],
                //       ),
                //       Column(
                //         mainAxisSize: MainAxisSize.min,
                //         children: [
                //           statItem(
                //             "6",
                //             "Various classifications",
                //             Colors.purple,
                //           ),
                //           SizedBox(height: 20),
                //           statItem(
                //             "8",
                //             "Average advertising days",
                //             Colors.blue,
                //           ),
                //         ],
                //       ),
                //     ],
                //   ),
                // ),
                Expanded(
                  child: ListView.builder(
                    itemCount: tenders.length,
                    itemBuilder: (context, index) {
                      return TenderCard(tender: tenders[index]);
                    },
                  ),
                ),
              ],
            );
          } else if (state is TendersFailed) {
            return Center(child: Text(state.message));
          } else {
            return Center(child: Text("Try Later"));
          }
        },
      ),
    );
  }

  Widget statItem(String value, String label, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 14, color: Colors.black87)),
      ],
    );
  }
}
