import 'dart:convert';

import 'package:tenders/models/comment.dart';
import 'package:http/http.dart' as http;

class CommentsServices {
  Future<List<Comment>> getAdComments(
      {required dynamic id, required String token}) async {
    http.Response response = await http.get(
      Uri.parse("http://10.0.2.2:4800/api/Comment/Get_All_Ad_Comments/$id"),
      headers: {
        "x-auth-token":
            "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJfaWQiOiI2NmFjYzU4YTZlNTZjODIxODNlYTFmNzkiLCJpYXQiOjE3MjI1OTg4MDB9.rXUuxc4-SyDJAq9maQkOaqKmFlJLOKR1feESSycY1XQ"
      },
    );
    try {
      if (response.statusCode == 200) {
        List<Comment> comments = [];
        if (response.body.toString() != "No Comments") {
          dynamic data = jsonDecode(response.body);

          // print(data);
          for (int i = 0; i < data.length; i++) {
            comments.add(
              Comment.fromJson(
                data[i],
              ),
            );
          }
        }
        print(comments);
        return comments;
      } else {
        throw Exception("Err");
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<String?> addAdComment({
    required String content,
    required String token,
    required String id,
  }) async {
    Map<String, dynamic> body = {"Content": content};

    http.Response response = await http.post(
      Uri.parse("http://10.0.2.2:4800/api/Comment/Add_Ad_Comment/$id"),
      body: jsonEncode(body),
      headers: {
        "Cache-Control": "no-cache",
        "Postman-Token": "<calculated when request is sent>",
        'Content-Type': 'application/json',
        "x-auth-token": token
      },
    );

    try {
      if (response.statusCode == 200) {
        String data = response.body.toString();
        return data;
      } else {
        return response.statusCode.toString();
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<Comment>> getCommentReplies(
      {required String id, required String token}) async {
    http.Response response = await http.get(
      Uri.parse("http://10.0.2.2:4800/api/Comment/Get_Ad_Comment_Replies/$id"),
      headers: {"x-auth-token": token},
    );

    if (response.statusCode == 200) {
      dynamic data = jsonDecode(response.body);
      List<Comment> comments = [];
      for (int i = 0; i < data.length; i++) {
        comments.add(
          Comment.fromJson(
            data[i],
          ),
        );
      }
      return comments;
    } else {
      throw Exception(Error);
    }
  }
}
