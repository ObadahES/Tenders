import 'package:flutter/material.dart';
import 'package:tenders/models/User.dart';

class UserCard extends StatelessWidget {
  final User user;
  final bool isSelected;

  const UserCard({super.key, required this.user, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isSelected ? Colors.green[100] : Colors.white,
      child: ListTile(
        leading: const Icon(Icons.person_outlined),
        title: Text("${user.FirstName} ${user.LastName}"),
        subtitle: const Text('This is a UserAccount'),
      ),
    );
  }
}
