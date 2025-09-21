import 'package:flutter/material.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/widgets/customTextField.dart';

class TenderEditPage extends StatefulWidget {
  const TenderEditPage({super.key});
  static String id = "TenderEditPage";

  @override
  State<TenderEditPage> createState() => _tenderseEditpageState();
}

class _tenderseEditpageState extends State<TenderEditPage> {
  String? dropDownSelect;

  @override
  Widget build(BuildContext context) {
    final info =
        ModalRoute.of(context)!.settings.arguments as Map<String?, dynamic>;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kThemeColor,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          "Edit",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTextField(
              hintText: "${info["tenders"].description}",
              hintTextColor: Colors.grey,
              onChange: (data) {},
              bordercolor: Colors.black,
              enabledBorder: Colors.black,
            ),
            SizedBox(
              height: 10,
            ),
            DropdownMenu(
              // enableSearch: true,
              expandedInsets: EdgeInsets.symmetric(vertical: 10, horizontal: 0),
              hintText: "${info["tenders"].type}",
              textStyle: TextStyle(color: Colors.black),
              dropdownMenuEntries: [
                DropdownMenuEntry(value: "Public", label: "Public"),
                DropdownMenuEntry(value: "Restricted", label: "Restricted"),
                DropdownMenuEntry(value: "Undefined", label: "Undefined")
              ],
              // initialSelection: {dropDownSelect},
              onSelected: (data) {
                setState(
                  () {
                    dropDownSelect = data.toString();
                  },
                );
              },
            ),
            SizedBox(
              height: 10,
            ),
            // CustomTextField(
            //   hintText: "Location",
            //   hintTextColor: Colors.grey,
            //   onChange: (data) {},
            //   bordercolor: Colors.black,
            //   enabledBorder: Colors.black,
            // ),
          ],
        ),
      ),
    );
  }
}
