import 'package:flutter/material.dart';
import 'package:tenders/PagesBodies/AdCommentRepliesBody.dart';
// import 'package:tenders/PagesBodies/AdCommentsBody.dart';
import 'package:tenders/models/comment.dart';
import 'package:tenders/services/comment.dart';
import 'package:tenders/widgets/borderdContainer.dart';

class AdCommentRepliesPage extends StatefulWidget {
  AdCommentRepliesPage({required this.comment});
  static String id = "AdCommentRepliesPage";
  Comment comment;

  @override
  State<AdCommentRepliesPage> createState() => _AdCommentRepliesPageState();
}

class _AdCommentRepliesPageState extends State<AdCommentRepliesPage> {
  final _controller = ScrollController();
  TextEditingController controller = TextEditingController();
  final FocusNode _commentFocusNode = FocusNode();
  String? content;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 84, 137, 180),
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("", style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            SizedBox(height: 10),
            SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  SizedBox(width: 10),
                  CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage("assets/profile2.png"),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 15),
                    child: Center(
                      child: Text(
                        widget.comment.FirstName +
                            " " +
                            widget.comment.LastName +
                            " : ",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Text(
                    widget.comment.content,
                    style: TextStyle(color: Colors.black, fontSize: 20),
                  ),
                ),
              ),
            ),
            Divider(height: 10, color: Colors.blueGrey),
            GestureDetector(
              onTap: () {
                _commentFocusNode.requestFocus();
              },
              child: BorderedContainer(
                text: "Add Reply",
                height: 40,
                width: 100,
              ),
            ),
            Divider(height: 10, color: Colors.blueGrey),
            SizedBox(height: 20),
            AdCommentRepliesBody(comment: widget.comment),
            // AdCommentRepliesBody(
            //   comment: widget.comment,
            //   controller: _controller,
            // ),
            Padding(
              padding: EdgeInsets.only(bottom: 10),
              child: TextField(
                focusNode: _commentFocusNode,
                controller: controller,
                onChanged: (data) {
                  content = data;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () async {
                      if (controller.text.trim().isNotEmpty) {
                        await CommentsServices().addAdComment(
                          content: content!,
                          token:
                              "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJfaWQiOiI2NmY2ZDdhZTAyYjg5ODFhOGM2YjBkY2QiLCJpYXQiOjE3Mjc3NzQ1Mzd9.3sySyi8HGUtYWtYhTT_Q-WxHt5ZzKw2rNz1Jg4CNJGU",
                          id: "66f6da1b02b8981a8c6b0e2c",
                        );
                        setState(() {});
                        if (_controller.hasClients) {
                          _controller.animateTo(
                            0,
                            duration: Duration(seconds: 1),
                            curve: Curves.fastOutSlowIn,
                          );
                        }
                        controller.clear();

                        // _controller.animateTo(0,
                        //       duration: Duration(seconds: 1),
                        //       curve: Curves.easeIn);
                        //   comment = null;
                        FocusScope.of(context).unfocus();
                      }
                    },
                    icon: Icon(Icons.send, color: Colors.blue),
                  ),
                  hintText: "Write a comment",
                  hintStyle: TextStyle(color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
