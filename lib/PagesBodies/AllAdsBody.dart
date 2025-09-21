import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tenders/Bloc/Cubits/AdsCubit.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/States/AdsStates.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/models/Ad.dart'; 
import 'package:tenders/widgets/adCard.dart';

class AllAdsBody extends StatefulWidget {
  const AllAdsBody({super.key});

  @override
  State<AllAdsBody> createState() => _AllAdsBodyState();
}

class _AllAdsBodyState extends State<AllAdsBody> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = AdsCubit();
        final authCubit = context.read<AuthCubit>();
        final state = authCubit.state;
        print(state);
        String? token;
        if (state is LogInSuccess) {
          token = state.token;
          cubit.Get_All_Ads(  );
        }
        return cubit;
      },
      child: BlocBuilder<AdsCubit, AdsStates>(
        builder: (context, state) {
          if (state is AdsLoading) {
            return SizedBox(
              height: 20,
              width: 20,
              child: Center(
                child: CircularProgressIndicator(
                  color: kThemeColor,
                  strokeWidth: 2,
                ),
              ),
            );
          } else if (state is AdsSuccess) {
            List<Ad> ads = [];
            ads = state.ads;
            return ListView.builder(
              itemCount: ads.length,
              itemBuilder: (context, index) {
                return AdCard(ad: ads[index]);
              },
            );
          } else if (state is AdsFailed) {
            return Center(child: Text(state.message));
          } else {
            return Center(child: Text("Try Later"));
          }
        },
      ),
    );
  }
}
