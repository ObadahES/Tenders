import 'package:flutter/material.dart';

class BorderedContainer extends StatelessWidget {
  BorderedContainer({this.text, this.height, this.width});
  String? text;
  int? height;
  int? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height?.toDouble(),
      width: width?.toDouble(),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          // إضافة الحواف الملونة
          color: Colors.blueGrey, // لون الحواف
          width: 2.0, // سماكة الحواف
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          text!,
          style: TextStyle(
              color: Colors.blueGrey,
              fontWeight: FontWeight.bold,
              fontSize: 15),
        ),
      ),
    );
  }
}
