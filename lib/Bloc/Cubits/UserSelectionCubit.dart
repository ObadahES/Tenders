import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tenders/Bloc/States/UserStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/models/User.dart';

class UserSelectionCubit extends Cubit<Userstates> {
  UserSelectionCubit() : super(UserInitialState());

  List<String> selectedUsers = [];
  int hour = 0;
  final int maxSelection = 3;
  Future<void> Add_Users(String token,List<String> ids, String tenderId) async {
    emit(UserLoadingState());
    try { 
      final response = await http.post(
        Uri.parse("$baseUrl/Tender/Add_Tender_Users/68c474c07227fd2f3030b98d"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({"user_ids": ids}),
      );

      if (response.statusCode == 200) {
        // final data = json.decode(response.body);
        // String message = data['message'] ?? 'Users added successfully';
        await Get_All_Users(   tenderId);
        // emit(UserSuccessState(message));
      } else {
        final data = json.decode(response.body);
        UsersFailure("${data["error"]}");
      }
    } catch (e) {
      UsersFailure("$e");
    }
  }

  Future<void> Get_All_Users( tenderId) async {
    emit(UserLoadingState());
    try {       final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      final response = await http.get(
        Uri.parse("$baseUrl/Auth/Get_All_Users/$tenderId"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        hour = data["hours"]; // القيمة الابتدائية
        final users = (data["users"] as List)
            .map<User>((user) => User.fromJson(user))
            .toList();

        emit(UsersLoaded(users, selectedUserIds: selectedUsers, hour: hour));
      }
    } catch (e) {
      emit(UsersFailure("$e"));
    }
  }

  void toggleUserSelection(User user, BuildContext context) {
    if (selectedUsers.contains(user.id)) {
      selectedUsers.remove(user.id);
      hour--;
    } else {
      if ((hour + 1) > maxSelection) {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Alert"),
            content: const Text("You cannot select more than 3 users."),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              ),
            ],
          ),
        );
        return;
      }

      selectedUsers.add(user.id);
      hour++;
    }

    if (state is UsersLoaded) {
      final current = state as UsersLoaded;
      emit(
        current.copyWith(selectedUserIds: List.from(selectedUsers), hour: hour),
      );
    }
  }
}
