import 'package:flutter/material.dart';
import 'package:tenders/constants.dart';

class EvaluationPage extends StatelessWidget {
  final String tenderTitle; // عنوان المناقصة
  final List<Map<String, dynamic>> evaluations; // بيانات التقييمات
  static String id = "EvaluationPage";

  const EvaluationPage({
    super.key,
    required this.tenderTitle,
    required this.evaluations,
  });

  @override
  Widget build(BuildContext context) {
    final financialEvaluations = evaluations
        .where((e) => e["type"] == "financial")
        .toList();

    final technicalEvaluations = evaluations
        .where((e) => e["type"] == "technical")
        .toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text("Evaluations", style: TextStyle(color: Colors.white)),
          backgroundColor: kThemeColor,
          bottom: const TabBar(
            isScrollable: false,
            unselectedLabelColor: Color(0xFFB0B0B0),
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            // tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: "Financial"),
              Tab(text: "Technical"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildEvaluationList(
              financialEvaluations,
              "No financial evaluations yet.",
            ),
            _buildEvaluationList(
              technicalEvaluations,
              "No technical evaluations yet.",
            ),
          ],
        ),
      ),
    );
  }

  // ويدجت مشتركة لبناء قائمة التقييمات
  Widget _buildEvaluationList(
    List<Map<String, dynamic>> evals,
    String emptyMsg,
  ) {
    if (evals.isEmpty) {
      return Center(
        child: Text(emptyMsg, style: const TextStyle(fontSize: 16)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: evals.length,
      itemBuilder: (context, index) {
        final eval = evals[index];
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: const EdgeInsets.symmetric(vertical: 8),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // اسم المستخدم
                Row(
                  children: [
                    const Icon(Icons.person, color: Colors.blueAccent),
                    const SizedBox(width: 8),
                    Text(
                      eval["userName"] ?? "Unknown User",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // التقييم (نجوم)
                Row(
                  children: List.generate(5, (starIndex) {
                    return Icon(
                      starIndex < (eval["rating"] ?? 0)
                          ? Icons.star
                          : Icons.star_border,
                      color: Colors.amber,
                    );
                  }),
                ),
                const SizedBox(height: 8),

                // التعليق
                Text(
                  eval["comment"] ?? "",
                  style: const TextStyle(fontSize: 14),
                ),

                const SizedBox(height: 8),
                Text(
                  eval["date"] ?? "",
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
