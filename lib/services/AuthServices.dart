import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:tenders/models/User.dart';

class Authservices {
  Future<String> login({
    required dynamic email,
    required dynamic password,
  }) async {
    Map<String, dynamic> body = {
      "Email": email,
      "Password": password,
    };

    http.Response response = await http.post(
      Uri.parse("http://10.0.2.2:8050/api/Auth/Login"),
      body: jsonEncode(body),
      headers: {
        "Cache-Control": "no-cache",
        "Postman-Token": "<calculated when request is sent>",
        "Host": "<calculated when request is sent>",
        "User-Agent": "PostmanRuntime/7.42.0",
        'Content-Type': 'application/json',
        // "x-auth-token": token
      },
    );
    try {
      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        return data["authToken"];
      } else {
        throw Exception("Err");
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<User>> getAllUsers() async {
    http.Response response = await http.get(
      Uri.parse("http://10.0.2.2:8050/api/Auth/Get_All_Users"),
    );

    try {
      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        List<User> users = [];
        // for (int i = 0; i < data.length; i++) {
        //   users.add(
        //     User.fromJson(
        //       data[i],
        //     ),
        //   );
        // }
        return users;
      } else {
        throw Exception("Err");
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
