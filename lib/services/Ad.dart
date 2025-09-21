// import 'dart:convert';

// import 'package:http/http.dart' as http;
// import 'package:tenders/models/Ad.dart';

// class AdServices {
//   Future<List<Ad>> getAllAds({required String token}) async {
//     http.Response response = await http.get(
//       Uri.parse("http://10.0.2.2:8050/api/Ad/Get_All_Ads"),
//       headers: {
//         "Cache-Control": "no-cache",
//         "Postman-Token": "<calculated when request is sent>",
//         'Content-Type': 'application/json',
//         "x-auth-token": token
//       },
//     );

//     if (response.statusCode == 200) {
//       List<dynamic> data = jsonDecode(response.body);
//       List<Ad> ads = [];

//       // for (int i = 0; i < data[0]["ads"].length; i++) {
//       for (int i = 0; i < data.length; i++) {
//         ads.add(
//           Ad.fromJson(data[i], data[i]["User_id"]),
//           // Ad.fromJson(data[1], data[0]["ads"][i]),
//         );
//         // print(data[i]);
//       }

//       return ads;
//     } else {
//       throw Exception("Err");
//     }
//   }

//   Future<List<dynamic>> addNewAd({
//     required String type,
//     required String details,
//     required dynamic startTime,
//     required String token,
//   }) async {
//     Map<String, dynamic> body = {
//       'Start_Time': startTime,
//       'Type': type,
//       'details': details
//     };

//     http.Response response = await http.post(
//       Uri.parse("http://10.0.2.2:8050/api/Ad/Add_Ad"),
//       body: jsonEncode(body),
//       headers: {
//         "Cache-Control": "no-cache",
//         "Postman-Token": "<calculated when request is sent>",
//         'Content-Type': 'application/json',
//         "x-auth-token": token
//       },
//     );

//     if (response.statusCode == 200) {
//       List<dynamic> data = jsonDecode(response.body);

//       return data;
//     } else {
//       throw Exception("Err");
//     }
//   }

//   Future<List<Ad>> getUserAds({
//     required String token,
//   }) async {
//     http.Response response = await http.get(
//       Uri.parse("http://10.0.2.2:8050/api/Ad/Get_User_Ads"),
//       headers: {
//         "Cache-Control": "no-cache",
//         "Postman-Token": "<calculated when request is sent>",
//         "x-auth-token": token
//       },
//     );
//     print('saaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaAAAA');
//     if (response.statusCode == 200) {
//       print('cccccccccccccccccccccccccccccccccccccccccc');
//       dynamic data = jsonDecode(response.body);
//       List<Ad> ads = [];

//       for (int i = 0; i < data.length; i++) {
//         ads.add(
//           Ad.fromJson(data[i], data[i]["User_id"]),
//         );
//       }
//       print("mmmmmmmmmmmmmmmmmmmmmmmmmmmmmmm");
//       print(ads);
//       return ads;
//     } else {
//       throw Exception("Err");
//     }
//   }
// }
