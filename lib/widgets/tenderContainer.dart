import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/models/Tender.dart';
import 'package:tenders/pages/CreateCompanyAccountPage.dart';
import 'package:tenders/pages/OfferPages/TechnicalEnvelopePage.dart';
import 'package:tenders/pages/TenderDetailsPage2.dart';

class TenderCard extends StatelessWidget {
  final Tender tender;

  TenderCard({super.key, required this.tender, this.showButton = true});
  bool showButton;
  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMMM d, yyyy');
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, TenderDetailsPage2.id, arguments: tender);
      },
      child: Card(
        margin: const EdgeInsets.all(12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: tender.status == "Active"
                        ? Colors.green[100]
                        : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    tender.status!,
                    style: TextStyle(
                      color: tender.status == "Active"
                          ? Colors.green[800]
                          : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              // Title
              Text(
                tender.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              // University
              Text(
                tender.university,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Type : ${tender.category}"),
                  Text(
                    "End Date : ${tender.endDate}",
                    overflow: TextOverflow.ellipsis,
                  ),
                  // Text("${dateFormat.format(tender.endDate)}"),
                  Row(
                    children: [
                      const Icon(Icons.monetization_on, size: 18),
                      const SizedBox(width: 4),
                      Text(tender.price),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.access_time, color: Colors.red[700], size: 18),
                  const SizedBox(width: 4),
                  Text(
                    "${tender.remainingDays} days left",
                    style: TextStyle(color: Colors.red[700]),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: tender.progress,
                minHeight: 8,
                color: Colors.green,
                backgroundColor: Colors.grey[300],
              ),
              const SizedBox(height: 8),
              Text("Start date: ${tender.startDate}"),
              // Text("Start date: ${dateFormat.format(tender.startDate)}"),
              const SizedBox(height: 12),
              if (showButton == true)
                ElevatedButton.icon(
                  onPressed: () {
                    final authCubit = context.read<AuthCubit>();
                    final authState = authCubit.state;
                    if (authState is LogInSuccess) {
                      bool? isHasCompany = authState.user.isHasCompany;
                      if (isHasCompany == true) {
                        Navigator.pushNamed(
                          context,
                          TechnicalEnvelopePage.id,
                          arguments: tender,
                        );
                      } else {
                        Navigator.pushNamed(
                          context,
                          CreateCompanyAccountPage.id,
                          arguments: tender,
                        );
                      }
                    }
                  },
                  icon: const Icon(Icons.send, color: Colors.white),
                  label: Text(
                    tender.isApplied ? "Applied" : "Apply for Tender",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: tender.isApplied
                        ? Colors.grey
                        : buttonCardColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    minimumSize: const Size(double.infinity, 48),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
