import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/Cubits/OffersCubit.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/Bloc/States/OffersStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/models/Tender.dart';
import 'package:tenders/pages/homePage.dart';

class FinancialEnvelopePage extends StatelessWidget {
  static String id = "FinancialEnvelopePage";

  FinancialEnvelopePage({super.key});
  List<TextEditingController> controllers = List.generate(
    2,
    (index) => TextEditingController(),
  );

  @override
  Widget build(BuildContext context) {
    final data = ModalRoute.of(context)!.settings.arguments as Map;
    Tender tender = data["Tender"];
    Map<String, dynamic> info1 = data["Info1"];

    return Scaffold(
      appBar: AppBar(title: const Text("Financial Envelope")),
      body: BlocConsumer<OfferCubit, OffersStates>(
        listener: (context, state) {
          if (state is OfferLoadingState) {
            Center(child: CircularProgressIndicator(color: kThemeColor));
          } else if (state is OfferSuccessState) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return HomePage();
                },
              ),
              (route) => false,
            );
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text("Success"),
                  content: Text("Sent Successfully"),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text("OK"),
                    ),
                  ],
                );
              },
            );
          } else if (state is OffersErrorState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Error: ${state.error}")));
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextFormField(
                  controller: controllers[0],
                  decoration: const InputDecoration(
                    labelText: "amount",
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: controllers[1],
                  decoration: const InputDecoration(
                    // labelText: "Warranty Details",
                    labelText: "Mobile",
                    border: OutlineInputBorder(),
                  ),
                  // keyboardType: TextInputType.multiline,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  maxLines: null,
                ),

                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    final cubit = context.read<OfferCubit>();
                    final authState = context.read<AuthCubit>().state;
                    if (authState is LogInSuccess) {
                      String token = authState.token;
                      // String companyID = authState.companyID;
                      cubit.submitEnvelope(tender.id,  {
                        "Artistic_envelope": info1["Artistic_envelope"],
                        "Financial_envelope": {
                          "Offer_Price": controllers[0].text,
                        },
                        "Mobile": controllers[1].text,
                      });
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kThemeColor,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Send"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
