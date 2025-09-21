import 'package:flutter/material.dart';

class CardAccount extends StatelessWidget {
  CardAccount({
    required this.text,
    @required this.cardColor = Colors.white70,
    @required this.iconTextColor = Colors.black,
    @required this.iconData,
    required this.onTap
  });
  String text;
  Color? cardColor;
  Color? iconTextColor;
  IconData? iconData;
  void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onTap,
      child: Card(
        elevation: 10,
        child: Row(
          children: [
            SizedBox(
              width: 15,
            ),
            Icon(
              iconData,
              color: iconTextColor,
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: 20,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  text,
                  style: TextStyle(color: iconTextColor, fontSize: 18),
                ),
              ),
            ),
          ],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        color: cardColor,
      ),
    );
  }
}
