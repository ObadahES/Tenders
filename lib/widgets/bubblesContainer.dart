import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tenders/models/comment.dart';
import 'package:tenders/provider.dart';

class BubbleContainer extends StatelessWidget {
  BubbleContainer({
    required this.comment,
  });

  Comment comment;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Card(
        margin: EdgeInsets.only(top: 10, left: 10, right: 5, bottom: 15),
        color: Color.fromARGB(255, 84, 137, 180),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(left: 20, top: 20, bottom: 20, right: 10),
          child: Column(children: [
            Text(
              comment.FirstName + " " + comment.LastName + " :",
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            Text(
              comment.content.toString(),
              style: TextStyle(fontSize: 15, color: Colors.white),
            ),
          ]),
        ),
      ),
    );
  }
}

//****************************************************************** */

class BubbleContainerR extends StatelessWidget {
  BubbleContainerR({
    required this.comment,
    @required this.color,
  });

  Comment comment;
  Color? color;

  @override
  Widget build(BuildContext context) {
    print(Provider.of<ProviderService>(context, listen: true).getuserId());
    return Align(
      alignment: Alignment.centerLeft,
      child: Card(
        // color: Color.fromARGB(255, 206, 201, 201),
        color: color,
        margin: EdgeInsets.only(top: 10, left: 10, right: 20, bottom: 15),
        elevation: 5, // قيمة الارتفاع
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(left: 10, top: 10, bottom: 10, right: 7),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                comment.FirstName + " " + comment.LastName + " :",
                style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 5,
              ),
              Text(
                comment.content.toString(),
                style: TextStyle(fontSize: 15, color: Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
