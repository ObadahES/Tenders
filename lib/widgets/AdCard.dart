import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tenders/Bloc/Cubits/AdsCubit.dart';
import 'package:tenders/Bloc/Cubits/AuthCubit.dart';
import 'package:tenders/Bloc/Cubits/NotifiyingCubit.dart';
import 'package:tenders/Bloc/States/AdsStates.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/models/Ad.dart';

class AdCard extends StatelessWidget {
  final Ad ad;

  const AdCard({super.key, required this.ad});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NotifyingCubit(),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        margin: const EdgeInsets.all(6),
        child: Padding(
          padding: const EdgeInsets.all(10),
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
                    color: Colors.green[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    ad.status,
                    style: TextStyle(
                      color: Colors.green[800],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                ad.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.account_balance),
                  const SizedBox(width: 6),
                  Text(ad.authority),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.category),
                  const SizedBox(width: 6),
                  Text(ad.category),
                ],
              ),
              const SizedBox(height: 12),
              // Dates
              Row(
                children: [
                  const Icon(Icons.date_range),
                  const SizedBox(width: 6),
                  Text("Start date: ${ad.publishDate}"),
                  // Text("Start date: ${dateFormat.format(ad.publishDate)}"),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.announcement),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      "Expected announcement: ${ad.announcementDate}",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.monetization_on),
                  const SizedBox(width: 6),
                  Text("Estimated price: ${ad.price}"),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                "Published on ${ad.publishDate}",
                style: const TextStyle(color: Colors.grey),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              BlocConsumer<NotifyingCubit, NotifyingStates>(
                listener: (context, state) {
                  if (state is NotifyFailed) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text("Try Later")));
                  } else if (state is NotifySuccess) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(state.message)));
                  }
                },
                builder: (context, state) {
                  bool isNotified = state is NotifySuccess;

                  return ElevatedButton.icon(
                    onPressed: state is NotifyLoading
                        ? null
                        : () {
                            final cubit = context.read<NotifyingCubit>();
                            final authCubit = context.read<AuthCubit>();
                            final authState = authCubit.state;
                            if (authState is LogInSuccess) {
                              String token = authState.token;
                              cubit.NotifyNewAd(ad.id);
                            }
                          },
                    icon: (state is NotifyLoading)
                        ? const SizedBox.shrink()
                        : Icon(
                            isNotified
                                ? Icons.check_circle
                                : Icons.notifications_active,
                            color: Colors.white,
                          ),
                    label: (state is NotifyLoading)
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            isNotified ? "Notified" : "Notify me on release",
                            style: const TextStyle(color: Colors.white),
                          ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isNotified
                          ? Colors.grey
                          : buttonCardColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      minimumSize: const Size(double.infinity, 48),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
