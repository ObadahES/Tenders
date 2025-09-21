// import 'dart:convert';

// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:http/http.dart' as http;
// import 'package:tenders/Bloc/States/AuthStates.dart';
// import 'package:tenders/constants.dart';
// import 'package:tenders/models/User.dart';

// class AuthCubit extends Cubit<AuthStates> {
//   AuthCubit() : super(LogInInitial());

//   Future<void> logIn(String email, String password) async {
//     emit(LogInLoading());
//     print(email);
//     print(password);
//     try {
//       final response = await http.post(
//         Uri.parse("$baseUrl/Auth/Login"),
//         headers: {"Content-Type": "application/json"},
//         body: json.encode({"Email": email, "Password": password}),
//       );
//       print(response.statusCode);
//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         print(data);
//         User user = User.fromJson(data["user"]);
//         String token = data["token"];
//         emit(LogInSuccess(user, token));
//       } else {
//         emit(LogInFailed("Invalid Email or Password"));
//       }
//     } catch (e) {
//       emit(LogInFailed("$e"));
//     }
//   }
// }

import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tenders/Bloc/States/AuthStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/models/User.dart';

class AuthCubit extends Cubit<AuthStates> {
  AuthCubit() : super(LogInInitial());

  Future<void> logIn(String email, String password) async {
    emit(LogInLoading());
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/Auth/Login"),
        headers: {"Content-Type": "application/json"},
        body: json.encode({"Email": email, "Password": password}),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        User user = User.fromJson(data);
        String token = data["token"];

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", token);

        emit(LogInSuccess(user, token));
      } else {
        emit(LogInFailed("Invalid Email or Password"));
      }
    } catch (e) {
      emit(LogInFailed("$e"));
    }
  }

  Future<void> register({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String password,
    required String confirmPassword,
  }) async {
    emit(LogInLoading());
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/Auth/Register"),
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "First_Name": firstName,
          "Last_Name": lastName,
          "Email": email,
          "PhoneNumber": phoneNumber,
          "Password": password,
          "ConfirmPassword": confirmPassword,
        }),
      );
      print(response.statusCode); 
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(response.body);
        User user = User.fromJson(data);
        String token = data["token"];

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", token);

        emit(LogInSuccess(user, token));
      } else {
        final data = json.decode(response.body);
        emit(LogInFailed(data["error"]));
      }
    } catch (e) {
      emit(LogInFailed("$e"));
    }
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  Future<void> logout() async {
    try {
      emit(LogoutLaoding());
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove("token");
      emit(LogOutSuccess());
    } catch (e) {
      emit(LogOutFailed());
    }
  }
}
