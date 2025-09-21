import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tenders/models/comment.dart';
import 'package:tenders/provider.dart';
import 'package:tenders/services/comment.dart';
import 'package:tenders/widgets/CommentBubble.dart';

class AdCommentRepliesBody extends StatefulWidget {
  AdCommentRepliesBody({required this.comment});
  Comment comment;

  @override
  State<AdCommentRepliesBody> createState() => _AdCommentRepliesBodyState();
}

class _AdCommentRepliesBodyState extends State<AdCommentRepliesBody> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Comment>>(
      future: CommentsServices().getCommentReplies(
        id: widget.comment.id,
        token: Provider.of<ProviderService>(context).getToken(),
      ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Center(
            child: Text("${snapshot.error}"),
          );
        } else if (snapshot.hasData) {
          List<Comment> comments = snapshot.data!;
          return Expanded(
            child: ListView.builder(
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
        } else {
          return Expanded(
            child: ListView(),
          );
        }
      },
    );
  }
}
