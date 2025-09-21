// import 'dart:convert';

// import 'package:http/http.dart' as http;
// import 'package:tenders/models/tender.dart';

// class TenderServices {
//   Future<List<Tender>> getAllTenders() async {
//     Map<String, String> headers = {
//       "Cache-Control": "no-cache",
//       "Postman-Token": "<calculated when request is sent>"
//     };
//     http.Response response = await http.get(
//         Uri.parse("http://10.0.2.2:8050/api/Tender/Get_All_Tenders"),
//         headers: headers);
//     if (response.statusCode == 200) {
//       List<dynamic> data = jsonDecode(response.body);
//       List<Tender> tenders = [];

//       for (int i = 0; i < data.length; i++) {
//         // tenders.add(
//         //   Tender.fromJson(data[i]),
//         // );
//       }
//       return tenders;
//     } else {
//       throw Exception("Err");
//     }
//   }

//   Future<List<Tender>> getUserTenders({
//     required String token,
//   }) async {
//     Map<String, String> headers = {
//       "Cache-Control": "no-cache",
//       "Postman-Token": "<calculated when request is sent>",
//       "x-auth-token": token
//     };
//     try {
//       http.Response response = await http.get(
//         Uri.parse("http://10.0.2.2:8050/api/Tender/Get_All_User_Tenders"),
//         headers: headers,
//       );

//       if (response.statusCode == 200) {
//         dynamic data = jsonDecode(response.body);
//         List<Tender> userTenders = [];
//         for (int i = 0; i < data.length; i++) {
//           userTenders.add(
//             Tender.fromJson(
//               data[i],
//             ),
//           );
//         }
//         return userTenders;
//       } else {
//         throw Exception("Err");
//       }
//     } catch (e) {
//       throw Exception(e);
//     }
//   }
// }
