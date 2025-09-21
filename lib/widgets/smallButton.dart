import 'package:flutter/material.dart';

class SmallButton extends StatelessWidget {
  SmallButton(
      {@required this.onTap, required this.text, required this.buttoncolor});
  Function()? onTap;
  String text;
  Color buttoncolor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: buttoncolor,
          borderRadius: BorderRadius.circular(8),
        ),
        // height: 30,

        // width: 80,
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(2),
            child: Text(
              text,
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
