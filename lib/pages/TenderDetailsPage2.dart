import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/Cubits/SaveCubit.dart';
import 'package:tenders/Bloc/Cubits/TendersCubit.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/Bloc/States/SaveStates.dart';
import 'package:tenders/Bloc/States/TendersStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/models/Tender.dart';
import 'package:tenders/pages/EvaluationPage.dart';
import 'package:tenders/pages/UsersPage.dart';
import 'package:tenders/pages/homePage.dart';

class TenderDetailsPage2 extends StatelessWidget {
  // TenderDetailsPage2({required this.tender});
  static String id = "TenderDetailsPage2";
  final dateFormat = DateFormat('d/M/yyyy');
  @override
  Widget build(BuildContext context) {
    Tender tender = ModalRoute.of(context)!.settings.arguments as Tender;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Tender Details'),
        backgroundColor: kThemeColor,
        foregroundColor: Colors.white,

        actions: tender.isOwner
            ? [
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'delete') {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Confirm Deletion"),
                          content: const Text(
                            "Are you sure you want to delete this tender?",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text("Cancel"),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red.shade300,
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                                final cubit = context.read<TendersCubit>();
                                final authCubit = context.read<AuthCubit>();
                                final authState = authCubit.state;
                                if (authState is LogInSuccess) {
                                  final token = authState.token;
                                  cubit.Delete_Tender(tender.id);
                                }
                              },
                              child: const Text(
                                "Delete",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      );
                    } else if (value == 'add_user') {
                      Navigator.pushNamed(
                        context,
                        UsersPage.id,
                        arguments: tender.id,
                      );
                    } else if (value == 'evaluation') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return EvaluationPage(
                              tenderTitle: tender.title,
                              evaluations: [
                                {
                                  "userName": "أحمد",
                                  "rating": 4,
                                  "comment": "العرض المالي جيد",
                                  "date": "2025-09-14",
                                  "type": "financial",
                                },
                                {
                                  "userName": "سارة",
                                  "rating": 5,
                                  "comment": "العرض الفني ممتاز",
                                  "date": "2025-09-13",
                                  "type": "technical",
                                },
                              ],
                            );
                          },
                        ),
                      );
                    }
                  },

                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, color: Colors.red),
                          SizedBox(width: 8),
                          Text("Delete Tender"),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'add_user',
                      child: Row(
                        children: [
                          Icon(Icons.person_add, color: Colors.blue),
                          SizedBox(width: 8),
                          Text("Add User"),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'evaluation',
                      child: Row(
                        children: [
                          Icon(Icons.bar_chart, color: Colors.green),
                          SizedBox(width: 8),
                          Text("Show Evaluation"),
                        ],
                      ),
                    ),
                  ],
                ),
              ]
            : null,
      ),

      body: BlocConsumer<TendersCubit, TendersStates>(
        listener: (context, state) {
          if (state is TenderDeleteLoading) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) =>
                  Center(child: CircularProgressIndicator(color: kThemeColor)),
            );
          } else if (state is TenderDeleteSuccess) {
            Navigator.pop(context);
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return HomePage();
                },
              ),
              (route) => false,
            );
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          } else if (state is TenderDeleteFailure) {
            Navigator.pop(context); // Close the loading dialog
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildHeaderCard(tender),
                const SizedBox(height: 16),
                _buildTimelineCard(tender),
                const SizedBox(height: 16),
                _buildAdditionalInfoCard(context, tender),
                const SizedBox(height: 16),
                _buildDescriptionCard(tender),
                const SizedBox(height: 16),
                _buildActionButtons(context, tender),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeaderCard(Tender tender) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Computer Lab Equipment Supply",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: const [
                Icon(Icons.business, color: Colors.grey),
                SizedBox(width: 5),
                Text("King Saud University"),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Active",
                    style: TextStyle(color: Colors.green),
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text("Equipment"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineCard(Tender tender) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Timeline",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.calendar_today, color: Colors.green),
                Text("Start Date"),
                Spacer(),
                Text("${dateFormat.format(tender.startDate)}"),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.calendar_month, color: Colors.red),
                Text("End Date : "),
                Spacer(),
                SizedBox(
                  child: Text(
                    "${tender.endDate}",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.hourglass_bottom, color: Colors.orange),
                Text("Remaining"),
                Spacer(),
                SizedBox(
                  child: Text(
                    "${tender.RemainingDays} Days",
                    // overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: tender.progress,
              minHeight: 8,
              color: Colors.blue,
              backgroundColor: Colors.grey[300],
            ),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerRight,
              child: Text("${(tender.progress * 100).toStringAsFixed(0)}%"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdditionalInfoCard(BuildContext context, Tender tender) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Additional Information",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.monetization_on_outlined, color: Colors.green),
                SizedBox(width: 10),
                Text("Estimated Price: "),
                Spacer(),
                Text("${tender.price} SAR"),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: const [
                Icon(Icons.confirmation_num_outlined, color: Colors.purple),
                SizedBox(width: 10),
                Text("tenders Number: "),
                Spacer(),
                Text("TDR-2025-017"),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: const [
                Icon(Icons.description_outlined, color: Colors.blue),
                SizedBox(width: 10),
                Text("Document Type: "),
                Spacer(),
                Text("PDF, DOCX"),
              ],
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("There is no file to download")),
                  );
                },
                icon: Icon(Icons.file_download, color: kThemeColor),
                label: Text("Download", style: TextStyle(color: kThemeColor)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDescriptionCard(Tender tender) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          "This tenders aims to provide fully equipped computer lab stations for the new faculty building. "
          "It includes over 50 modern computers, interactive boards, and supporting furniture. "
          "Suppliers must adhere to technical specifications listed in the document.",
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, Tender tender) {
    return BlocProvider(
      create: (context) => SaveCubit(),
      child: Column(
        children: [
          ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonCardColor,
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.send, color: Colors.white),
            label: const Text(
              "Submit Offer",
              style: TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          BlocConsumer<SaveCubit, SaveStates>(
            listener: (context, state) {
              if (state is SaveFailure) {
                Navigator.pop(context);
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            builder: (context, state) {
              return TextButton.icon(
                onPressed: () {
                  final cubit = context.read<SaveCubit>();
                  final authState = context.read<AuthCubit>().state;
                  if (authState is LogInSuccess) {
                    String token = authState.token;
                    cubit.SaveNewTender(tender.id);
                  }
                },
                icon: (state is SaveLoading)
                    ? CircularProgressIndicator(color: kThemeColor)
                    : Icon(
                        state is SaveSuccess
                            ? Icons.check
                            : Icons.bookmark_outline,
                        color: kThemeColor,
                      ),
                label: Text(
                  "Save tenders",
                  style: TextStyle(color: kThemeColor),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
