import 'package:flutter/material.dart';
import 'package:tenders/models/comment.dart';
import 'package:tenders/pages/AdCommentRepliesPage.dart';
import 'package:tenders/widgets/bubblesContainer.dart';

class Receivedcomment extends StatelessWidget {
  Receivedcomment({required this.comment});
  Comment comment;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage("assets/profile2.png"),
          ),
        ),
        BubbleContainerR(
          comment: comment,
          color: Colors.blue[200],
        ),
        Padding(
          padding: EdgeInsets.only(bottom: 35),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return AdCommentRepliesPage(
                      comment: comment,
                    );
                  },
                ),
              );
            },
            child: Text(
              "Reply",
              style: TextStyle(color: Colors.black54),
            ),
          ),
        ),
      ],
    );
  }
}

//************************************************************** */

class ReceivedcommentR extends StatelessWidget {
  ReceivedcommentR({required this.comment});
  Comment comment;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage("assets/profile2.png"),
          ),
        ),
        BubbleContainerR(
          comment: comment,
          color: Color.fromARGB(255, 206, 201, 201),
        ),
        Padding(
          padding: EdgeInsets.only(bottom: 35),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return AdCommentRepliesPage(
                      comment: comment,
                    );
                  },
                ),
              );
            },
            child: Text(
              "Reply",
              style: TextStyle(color: Colors.black54),
            ),
          ),
        ),
      ],
    );
  }
}
