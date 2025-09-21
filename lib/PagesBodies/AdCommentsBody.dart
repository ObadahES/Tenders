import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tenders/models/Ad.dart';
import 'package:tenders/models/comment.dart';
import 'package:tenders/provider.dart';
import 'package:tenders/services/comment.dart';
import 'package:tenders/widgets/bubblesContainer.dart';
import 'package:tenders/widgets/CommentBubble.dart';

class AdCommentsBody extends StatefulWidget {
  AdCommentsBody({
    required this.ad,
    @required this.controller,
  });
  Ad ad;
  ScrollController? controller;

  @override
  State<AdCommentsBody> createState() => _AdCommentsBodyState();
}

class _AdCommentsBodyState extends State<AdCommentsBody> {
  Future<void> reloadComments() async {
    setState(() {
      // إعادة بناء الويدجت لتحديث التعليقات
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Comment>>(
      future: CommentsServices().getAdComments(
          id: widget.ad.id, token: Provider.of<ProviderService>(context).token),
      builder: (context, snapshot) {
        // حالة الانتظار أثناء تحميل البيانات
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator(
            color: Colors.blueGrey,
          );
        }
        // حالة وجود خطأ في استرجاع البيانات
        // else if (snapshot.hasError) {
        //   // print(snapshot.error);
        //   return Center(child: Text(""));
        //   // print(snapshot.error);
        //   // return Center(child: Text("Error: ${snapshot.error}"));
        // }
        // حالة وجود بيانات
        else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
          List<Comment> comments = snapshot.data!;
          return Expanded(
            child: ListView.builder(
              reverse: true,
              controller: widget.controller,
              itemCount: comments.length,
              itemBuilder: (context, index) {
                return comments[index].User_id ==
                        Provider.of<ProviderService>(context, listen: true)
                            .getuserId()
                    ? Receivedcomment(
                        comment: comments[index],
                      )
                    : ReceivedcommentR(
                        comment: comments[index],
                      );
              },
            ),
          );
        }
        // حالة عدم وجود بيانات (قائمة التعليقات فارغة)
        else {
          return Expanded(
            child: ListView(),
          );
          // return Center(child: Text("No comments found."));
        }
      },
    );
  }
}
