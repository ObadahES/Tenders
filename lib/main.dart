import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tenders/Bloc/Cubits/AdsCubit.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/Cubits/CompanyAccoutCubit.dart';
import 'package:tenders/Bloc/Cubits/OffersCubit.dart';
import 'package:tenders/Bloc/Cubits/TendersCubit.dart';
import 'package:tenders/Bloc/Cubits/UserSelectionCubit.dart';
import 'package:tenders/pages/AccountPage.dart';
import 'package:tenders/pages/AdDetailsPage.dart';
import 'package:tenders/pages/AddAdPage.dart';
import 'package:tenders/pages/AddTenderPage.dart';
import 'package:tenders/pages/AdsPage.dart';
import 'package:tenders/pages/AppliedTendersPage.dart';
import 'package:tenders/pages/CreateCompanyAccountPage.dart';
import 'package:tenders/pages/HelpPage.dart';
import 'package:tenders/pages/AuthPages/LoginPage2.dart';
import 'package:tenders/pages/NotificationsPage.dart';
import 'package:tenders/pages/OfferPages/FinancialEnvelopePage.dart';
import 'package:tenders/pages/OfferPages/TechnicalEnvelopePage.dart';
import 'package:tenders/pages/OffersPage.dart';
import 'package:tenders/pages/SavedTendersPage.dart';
import 'package:tenders/pages/AuthPages/SignUpPage.dart';
import 'package:tenders/pages/TenderDetailsPage2.dart';
import 'package:tenders/pages/TenderEditPage.dart';
import 'package:tenders/pages/UsersPage.dart';
import 'package:tenders/pages/homePage.dart';

void main() async {
  runApp(TenderApp());
}

class TenderApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            return AuthCubit();
          },
        ),
        BlocProvider(create: (_) => UserSelectionCubit()),
        BlocProvider(create: (_) => TendersCubit()),
        BlocProvider(
          create: (context) {
            return AdsCubit();
          },
        ),
        BlocProvider(
          create: (context) {
            return OfferCubit();
          },
        ),
        BlocProvider(
          create: (context) {
            return CompanyAccountCubit();
          },
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          LoginPage2.id: (context) => LoginPage2(),
          SignUpPage.id: (context) => SignUpPage(),
          HomePage.id: (context) => HomePage(),
          AdsPage.id: (context) => AdsPage(),
          AdDetailsPage.id: (context) => AdDetailsPage(),
          AddAdPage.id: (context) => AddAdPage(),
          AccountPage.id: (context) => AccountPage(),
          NotificationsPage.id: (context) => NotificationsPage(),
          UsersPage.id: (context) => UsersPage(),
          TenderDetailsPage2.id: (context) => TenderDetailsPage2(),
          TenderEditPage.id: (context) => TenderEditPage(),
          OffersPage.id: (context) => OffersPage(),
          HelpPage.id: (context) => HelpPage(),
          AddTenderPage.id: (context) => AddTenderPage(),
          // EvaluationPage.id: (context) => EvaluationPage(),
          // ApplyTenderPage.id: (context) => ApplyTenderPage(),
          FinancialEnvelopePage.id: (context) => FinancialEnvelopePage(),
          TechnicalEnvelopePage.id: (context) => TechnicalEnvelopePage(),
          AppliedTendersPage.id: (context) => AppliedTendersPage(),
          SavedTendersPage.id: (context) => SavedTendersPage(),
          CreateCompanyAccountPage.id: (context) => CreateCompanyAccountPage(),
        },
        initialRoute: LoginPage2.id,
      ),
    );
  }
}
