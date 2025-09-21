import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tenders/Bloc/States/AdsStates.dart';
import 'package:tenders/constants.dart';

class NotifyingCubit extends Cubit<NotifyingStates> {
  NotifyingCubit() : super(NotifyingInitial());

  Future<void> NotifyNewAd(  String Ad_ID) async {
    emit(NotifyLoading());
    try {      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      final response = await http.post(
        Uri.parse("$baseUrl/Ad/NotifyNewAd/$Ad_ID"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print(response.statusCode);
      if (response.statusCode == 200) {
        emit(NotifySuccess("Notified Successfully"));
      } else {
        emit(NotifyFailed("Notify Request Failed"));
      }
    } catch (e) {
      emit(NotifyFailed("RRRRRRRRRRRRRRR"));
    }
  }

  Future<void> CancelNotifyAd(String token, String Ad_ID) async {
    emit(NotifyLoading());
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/Ad/CancelNotifyAd/$Ad_ID"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print(response.statusCode);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print(data);

        emit(NotifySuccess("Canceled Successfully"));
      } else {
        emit(NotifyFailed("Cancel Notify Request Failed"));
      }
    } catch (e) {
      emit(NotifyFailed("Try Later"));
    }
  }
}
