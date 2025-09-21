import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tenders/Bloc/States/SaveStates.dart';
import 'package:tenders/constants.dart';

class SaveCubit extends Cubit<SaveStates> {
  SaveCubit() : super(SaveInitial());

  Future<void> SaveNewTender( String tenderId) async {
    emit(SaveLoading());
    try {       final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      final response = await http.post(
        Uri.parse("$baseUrl/Tender/SaveNewTender/$tenderId"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
      if (response.statusCode == 200) {
        emit(SaveSuccess("Saved Successfully"));
      } else {
        emit(SaveFailure("Tender didn't save"));
      }
    } catch (e) {
      emit(SaveFailure("Tender didn't save"));
    }
  }
}
