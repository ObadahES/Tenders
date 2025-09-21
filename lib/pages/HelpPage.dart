import 'package:flutter/material.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/pages/AdsPage.dart';
import 'package:tenders/pages/UsersPage.dart';
import 'package:tenders/pages/homePage.dart';
import 'package:tenders/widgets/DrawerWidgets/Drawer.dart';

class HelpPage extends StatefulWidget {
  HelpPage({super.key});
  static String id = "HelpPage";

  @override
  State<HelpPage> createState() => _HelpPageState();
}

class _HelpPageState extends State<HelpPage> {
  int selectedIndex = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B2A), // Dark blue background
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF0D1B2A),
        elevation: 0,
        title: const Text('Help & Support'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Frequently Asked Questions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              _faqItem(
                question: "How can I submit a tenders?",
                answer:
                    "You can submit a tenders by navigating to the 'Submit tenders' page and filling out the required form.",
              ),
              _faqItem(
                question: "Where can I track submitted Tender?",
                answer:
                    "All your submitted Tender can be tracked in the 'My Tender' section under your profile.",
              ),
              _faqItem(
                question: "How to reset my password?",
                answer:
                    "Click on 'Forgot Password' from the login screen and follow the instructions.",
              ),
              _faqItem(
                question: "What is the tenders status 'Under Evaluation'?",
                answer:
                    "It means the tenders is being reviewed and results will be announced soon.",
              ),
              const SizedBox(height: 30),
              const Divider(),
              const SizedBox(height: 10),
              const Text(
                'Need more help?',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'If you didn’t find the answer you were looking for, feel free to contact our support team.',
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // action to contact support (e.g., open chat, send email, etc.)
                  },
                  icon: const Icon(Icons.support_agent, color: Colors.white),
                  label: const Text(
                    "Contact Support",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kThemeColor, // blue
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      drawer: DrawerSideBar(selectedIndex: selectedIndex),
    );
  }

  Widget _faqItem({required String question, required String answer}) {
    return ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(horizontal: 0),
      childrenPadding: const EdgeInsets.only(left: 16, bottom: 12, right: 8),
      title: Text(
        question,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 16,
          color: Colors.black87,
        ),
      ),
      children: [Text(answer, style: const TextStyle(color: Colors.black87))],
    );
  }
}
