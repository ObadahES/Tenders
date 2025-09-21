import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tenders/Bloc/States/CompanyAcountStates.dart';
import 'package:tenders/constants.dart';

class CompanyAccountCubit extends Cubit<CompanyAccountStates> {
  CompanyAccountCubit() : super(CompanyAccountInitial());

  Future<void> CreateAccount(Map<String, dynamic> body) async {
    emit(CompanyAccountLoading());
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      final response = await http.post(
        Uri.parse("$baseUrl/Company/CreateCompany"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: json.encode(body),
      );
      print(response.statusCode);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(response.body);
        emit(CompanyAccountSuccess("Created Successfully"));
      } else {
        final data = json.decode(response.body);
        emit(CompanyAccountFailed(data["message"]));
      }
    } catch (e) {
      emit(CompanyAccountFailed("Try Later"));
    }
  }
}
