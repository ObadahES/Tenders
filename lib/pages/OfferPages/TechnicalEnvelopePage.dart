import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/Cubits/OffersCubit.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/Bloc/States/OffersStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/models/Tender.dart';
import 'package:intl/intl.dart';
import 'package:tenders/pages/OfferPages/FinancialEnvelopePage.dart';
import 'package:tenders/pages/homePage.dart';

class TechnicalEnvelopePage extends StatefulWidget {
  static String id = "TechnicalEnvelopePage";

  const TechnicalEnvelopePage({super.key});

  @override
  State<TechnicalEnvelopePage> createState() => _TechnicalEnvelopePageState();
}

class _TechnicalEnvelopePageState extends State<TechnicalEnvelopePage> {
  List<TextEditingController> controllers = List.generate(
    4,
    (index) => TextEditingController(),
  );

  DateTime? selectedDate;

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Tender tender = ModalRoute.of(context)!.settings.arguments as Tender;

    return Scaffold(
      appBar: AppBar(title: const Text("Technical Envelope")),
      body: BlocConsumer<OfferCubit, OffersStates>(
        listener: (context, state) {
          if (state is OfferSuccessState) {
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
                  title: const Text("Success"),
                  content: const Text("Sent Successfully"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text("OK"),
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
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextField(
                    controller: controllers[0],
                    decoration: const InputDecoration(
                      labelText: "Previous Experience",
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.multiline,
                    maxLines: null,
                  ),
                  const SizedBox(height: 16),

                  InkWell(
                    onTap: () => _pickDate(context),
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText:
                            "The expected timetable for project implementation",
                        border: OutlineInputBorder(),
                      ),
                      child: Text(
                        selectedDate != null
                            ? DateFormat("yyyy-MM-dd").format(selectedDate!)
                            : "Select Date",
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  TextField(
                    controller: controllers[2],
                    decoration: const InputDecoration(
                      labelText: "Other Details",
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.multiline,
                    maxLines: null,
                  ),
                  const SizedBox(height: 16),

                  TextField(
                    controller: controllers[3],
                    decoration: const InputDecoration(
                      labelText: "Mobile",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kThemeColor,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      if (selectedDate == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Please select a date")),
                        );
                        return;
                      }
                      Navigator.pushNamed(
                        context,
                        FinancialEnvelopePage.id,
                        arguments: {
                          "Tender": tender,
                          "Info1": {
                            "Artistic_envelope": {
                              "Previous_work": controllers[0].text,
                              "The_expected_timetable_for_project_implementation":
                                  DateFormat(
                                    "yyyy-MM-dd",
                                  ).format(selectedDate!),
                              "details": controllers[2].text,
                            },
                            "Mobile": controllers[3].text,
                          },
                        },
                      );
                    },
                    child: const Text("Next"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
