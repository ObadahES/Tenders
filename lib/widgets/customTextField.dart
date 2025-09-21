import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomTextField extends StatelessWidget {
  CustomTextField({
    this.obscureText = false,
    required this.hintText,
    required this.onChange,
    @required this.keyboardType,
    required this.bordercolor,
    required this.enabledBorder,
    required this.hintTextColor,
    @required this.validator,
  });

  bool? obscureText;
  String hintText;
  Color hintTextColor;
  Function(String) onChange;
  String? Function(String?)? validator;
  dynamic keyboardType;
  Color bordercolor;
  Color enabledBorder;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      // controller: ,
      onChanged: onChange,
      obscureText: obscureText!,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderSide: BorderSide(color: bordercolor),
          // borderRadius: BorderRadius.all(
          //   Radius.circular(50),
          // ),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: enabledBorder),
        ),
        hintText: hintText,
        hintStyle: TextStyle(color: hintTextColor),
      ),
    );
  }
}
