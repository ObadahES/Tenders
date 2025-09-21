import 'package:intl/intl.dart';

class Tender {
  final String id;
  final String title;
  final String descripion;
  final String university;
  final String category;
  final String type;
  final DateTime startDate;
  final String endDate;
  final String price;
  final dynamic remainingDays;
  final double progress;
  final String? status;
  final dynamic RemainingDays;
  final dynamic isOwner;
  final List<String> users;
  final bool isApplied;

  Tender({
    required this.id,
    required this.title,
    required this.descripion,
    required this.university,
    required this.category,
    required this.endDate,
    required this.price,
    required this.remainingDays,
    required this.progress,
    required this.startDate,
    required this.RemainingDays,
    required this.status,
    required this.type,
    required this.isOwner,
    required this.users,
    required this.isApplied,
  });

  factory Tender.fromJson(Map<String, dynamic> json, bool isOwner) {
    // تحويل endDate من String إلى DateTime
    DateTime end = DateFormat('d/M/yyyy').parse(json['endDate']);
    DateTime start = DateTime.parse(json['startDate']);

    // حساب عدد الأيام المتبقية بين اليوم الحالي و endDate
    int remainingDays = end.difference(DateTime.now()).inDays;

    // إذا كانت القيمة سالبة، نضبطها على 0
    if (remainingDays < 0) remainingDays = 0;

    // حساب عدد الأيام الكلي بين startDate و endDate
    int totalDays = end.difference(start).inDays;

    // حساب progress كنسبة بين 0 و 1
    double progress = totalDays == 0
        ? 1 // لتجنب القسمة على صفر
        : 1 - (remainingDays / totalDays);

    // progress مكتمل إذا انتهت المناقصة
    if (remainingDays == 0) progress = 1;
    if (progress < 0) progress = 0;
    if (progress > 1) progress = 1;

    // تحديد status بناءً على remainingDays
    String status = remainingDays == 0 ? 'UnActive' : 'Active';

    return Tender(
      id: json['_id'],
      title: json['title'] ?? '',
      university: json['university'] ?? '',
      category: json['category'] ?? '',
      startDate: start,
      endDate: json['endDate'],
      price: json['price'],
      remainingDays: remainingDays,
      descripion: json['descripion'],
      progress: progress,
      status: status,
      type: json['type'] ?? "Restricted",
      users: (json['users'] as List<dynamic>).map((e) => e.toString()).toList(),
      isApplied: json['isApplied'] ?? false,
      RemainingDays: remainingDays,
      isOwner: isOwner,
    );
  }
}
