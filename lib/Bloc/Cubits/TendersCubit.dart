import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tenders/Bloc/States/TendersStates.dart';
import 'package:tenders/constants.dart';
import 'package:tenders/models/Tender.dart';

class TendersCubit extends Cubit<TendersStates> {
  TendersCubit() : super(TendersInitial());

  Future<void> Get_All_Tenders() async {
    emit(TendersLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      print(token);
      final response = await http.get(
        Uri.parse("$baseUrl/Tender/Get_All_Tenders"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print(response.statusCode);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print(data);
        List<Tender> tenders = data
            .map<Tender>((tender) => Tender.fromJson(tender, false))
            .toList();

        emit(TendersSuccess(tenders));
      } else {
        final data = json.decode(response.body);
        emit(TendersFailed(data["error"]));
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> Get_My_Tenders(String token) async {
    emit(TendersLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      print("SSSSSSSSSSSSSSSSSss");
      final response = await http.get(
        Uri.parse("$baseUrl/Tender/Get_All_User_Tenders"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print(response.statusCode);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print(data);
        List<Tender> tenders = data
            .map<Tender>((tender) => Tender.fromJson(tender, true))
            .toList();

        emit(TendersSuccess(tenders));
      } else {
        final data = json.decode(response.body);
        emit(TendersFailed(data["error"]));
      }
    } catch (e) {
      emit(TendersFailed("Try Later"));
    }
  }

  Future<void> Add_Tender(dynamic tender) async {
    emit(TenderAddLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      final response = await http.post(
        Uri.parse("$baseUrl/Tender/Add_Tender"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: json.encode(tender),
      );
      print(response.statusCode);
      if (response.statusCode == 201) {
        final data = json.decode(response.body);
        emit(TenderAddSuccess(data["message"]));
      } else {
        final data = json.decode(response.body);
        emit(TenderAddFailed(data["error"]));
      }
    } catch (e) {
      emit(TenderAddFailed("Try Later"));
    }
  }

  Future<void> Delete_Tender(String tenderId) async {
    emit(TenderDeleteLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      final response = await http.delete(
        Uri.parse("$baseUrl/Tender/Delete_Tender/$tenderId"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        emit(TenderDeleteSuccess(data["message"]));
      } else {
        final data = json.decode(response.body);
        emit(TenderDeleteFailure(data["error"]));
      }
    } catch (e) {
      emit(TenderDeleteFailure("Try Later"));
    }
  }

  Future<void> GetSavedTenders() async {
    emit(GetSavedTendersLoaing());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      final response = await http.get(
        Uri.parse("$baseUrl/Tender/GetSavedTenders"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final tenders = data
            .map<Tender>(
              (tender) => Tender.fromJson(tender["Tender_ID"], false),
            )
            .toList();
        emit(GetSavedTendersSuccess(tenders));
      } else {
        emit(GetSavedTendersFailure("Tender didn't save"));
      }
    } catch (e) {
      emit(GetSavedTendersFailure("Tender didn't save"));
    }
  }

  Future<void> AppliedTenders() async {
    emit(TendersLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      final response = await http.get(
        Uri.parse("$baseUrl/Tender/AppliedTenders"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      print(response.statusCode);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print(data);
        final tenders = data
            .map((tender) => Tender.fromJson(tender, false))
            .toList();
        emit(TendersSuccess(tenders));
      } else {
        final data = json.decode(response.body);
        emit(TendersFailed(data["error"]));
      }
    } catch (e) {
      emit(TendersFailed("Try Later"));
    }
  }
}
