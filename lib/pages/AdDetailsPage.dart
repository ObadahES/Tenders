import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:tenders/PagesBodies/AdCommentsBody.dart';
import 'package:tenders/provider.dart';
import 'package:tenders/services/comment.dart';

import 'package:tenders/widgets/borderdContainer.dart';

class AdDetailsPage extends StatefulWidget {
  AdDetailsPage();
  static String id = "AdDetailsPage";

  @override
  State<AdDetailsPage> createState() => _AdDetailsPageState();
}

class _AdDetailsPageState extends State<AdDetailsPage> {
  final _controller = ScrollController();
  TextEditingController controller = TextEditingController();
  final FocusNode _commentFocusNode = FocusNode();
  String? content;

  @override
  Widget build(BuildContext context) {
    final info =
        ModalRoute.of(context)!.settings.arguments as Map<String?, dynamic>;
    var ad = info["ad"];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 84, 137, 180),
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          "Details",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            SizedBox(
              height: 20,
            ),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 10,
                  ),
                  CircleAvatar(
                    backgroundImage: AssetImage("assets/profile2.png"),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 15),
                    child: Center(
                      child: Text(
                        ad!.UserFirstName + " " + ad!.UserLastName + " : ",
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
              child: Text(
                ad!.details,
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
            ),
            Divider(
              height: 10,
              color: Colors.blueGrey,
            ),
            GestureDetector(
              onTap: () {
                _commentFocusNode.requestFocus();
              },
              child: BorderedContainer(
                text: "Comment",
                height: 40,
                width: 100,
              ),
            ),
            Divider(
              height: 10,
              color: Colors.blueGrey,
            ),
            SizedBox(
              height: 20,
            ),
            AdCommentsBody(
              ad: ad,
              controller: _controller,
            ),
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
                          token: Provider.of<ProviderService>(context,
                                  listen: false)
                              .getToken(),
                          id: ad!.id,
                        );
                        setState(() {});
                        if (_controller.hasClients) {
                          _controller.animateTo(0,
                              duration: Duration(seconds: 1),
                              curve: Curves.fastOutSlowIn);
                        }
                        controller.clear();

                        // _controller.animateTo(0,
                        //       duration: Duration(seconds: 1),
                        //       curve: Curves.easeIn);
                        //   comment = null;
                        FocusScope.of(context).unfocus();
                      }
                    },
                    icon: Icon(
                      Icons.send,
                      color: Colors.blue,
                    ),
                  ),
                  hintText: "Write a comment",
                  hintStyle: TextStyle(color: Colors.grey),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
