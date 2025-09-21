import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tenders/Bloc/States/OffersStates.dart';
import 'package:tenders/constants.dart';

class OfferCubit extends Cubit<OffersStates> {
  OfferCubit() : super(OfferInitialState());

  Future<void> submitEnvelope( 
    String TenderID, 
    Map<String, dynamic> body,
  ) async { 
    emit(OfferLoadingState());
    try {      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      final response = await http.post(
        Uri.parse("$baseUrl/Offer/Add_Offer/$TenderID"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': "Bearer $token",
        },
        body: jsonEncode(body),
      );
      print(response.statusCode);
      if (response.statusCode == 200) {
        // final data = json.decode(response.body);
        emit(OfferSuccessState());
      } else {
        emit(OffersErrorState('Failed to submit technical envelope'));
      }
    } catch (e) {
      emit(OffersErrorState(e.toString()));
    }
  }
}
