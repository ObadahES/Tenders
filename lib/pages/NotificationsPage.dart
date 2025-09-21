import 'package:flutter/material.dart';
import 'package:tenders/widgets/BottomBar/BottomBar.dart';

class NotificationsPage extends StatefulWidget {
  NotificationsPage();
  static String id = "NotificationsPage";

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  int _selectedItemBottomBar = 1;

  final List<Map<String, String>> notifications = [
    {
      "title": "New Tender Available",
      "subtitle": "Check out the latest tender in your category.",
      "time": "2 min ago",
    },
    {
      "title": "Ad Updated",
      "subtitle": "Your advertisement has been approved.",
      "time": "10 min ago",
    },
    {
      "title": "Account Notice",
      "subtitle": "Update your profile to continue using the app.",
      "time": "1 hr ago",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // خلفية ناعمة
      appBar: AppBar(
        elevation: 4,
        backgroundColor: const Color.fromARGB(255, 84, 137, 180),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Notifications",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 3,
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: CircleAvatar(
                radius: 22,
                backgroundColor: const Color.fromARGB(255, 84, 137, 180),
                child: const Icon(Icons.notifications, color: Colors.white),
              ),
              title: Text(
                notification["title"]!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(notification["subtitle"]!),
                  const SizedBox(height: 4),
                  Text(
                    notification["time"]!,
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BottomBar(
        selectedItemBottomBar: _selectedItemBottomBar,
      ),
    );
  }
}
