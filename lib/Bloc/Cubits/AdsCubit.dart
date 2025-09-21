import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tenders/Bloc/States/AdsStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/models/Ad.dart';

class AdsCubit extends Cubit<AdsStates> {
  AdsCubit() : super(AdsInitial());

  Future<void> Get_All_Ads() async {
    emit(AdsLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      print("SSSSSSSSSSSSSSSSSss");
      final response = await http.get(
        Uri.parse("$baseUrl/Ad/Get_All_Ads"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print("TTTTTTTTTTTTT");
      print(response.statusCode);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print(data);
        List<Ad> Ads = data.map<Ad>((tender) => Ad.fromJson(tender)).toList();

        emit(AdsSuccess(Ads));
      } else {
        final data = json.decode(response.body);
        emit(AdsFailed(data["error"]));
      }
    } catch (e) {
      emit(AdsFailed("$e"));
    }
  }

  Future<void> Get_My_Ads() async {
    emit(AdsLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      print("SSSSSSSSSSSSSSSSSss");
      final response = await http.get(
        Uri.parse("$baseUrl/Ad/Get_User_Ads"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print(response.statusCode);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print(data);
        List<Ad> Ads = data.map<Ad>((ad) => Ad.fromJson(ad)).toList();

        emit(AdsSuccess(Ads));
      } else {
        final data = json.decode(response.body);
        emit(AdsFailed(data["error"]));
      }
    } catch (e) {
      emit(AdsFailed("Try Later"));
    }
  }
}
