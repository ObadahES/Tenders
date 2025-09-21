import 'package:flutter/material.dart';
import 'package:tenders/constants.dart';

class DrawerItem extends StatelessWidget {
  final IconData icon; // تعريف المتغيرات
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const DrawerItem({
    required this.icon,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: isSelected ? kThemeColor : Colors.grey[700]),
      title: Text(
        text,
        style: TextStyle(
          color: isSelected ? kThemeColor : Colors.grey[800],
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      tileColor: isSelected
          ? const Color.fromARGB(255, 84, 137, 180)
          : Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      selected: isSelected,
      onTap: onTap,
    );
  }
}
