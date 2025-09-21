import 'package:flutter/material.dart';

class ProviderService extends ChangeNotifier {
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;
  String? userId;
  String token = "";

  void login() {
    _isLoggedIn = true;
    notifyListeners(); // تحديث جميع المستمعين (listeners)
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners(); // تحديث جميع المستمعين (listeners)
  }

//********************************************* */

  void setToken({required String token}) {
    this.token = token;
  }

  String getToken() {
    return token;
  }

  //********************************************* */

  void setuserId({required String userId}) {
    this.userId = userId;
  }

  String? getuserId() {
    return userId;
  }

  //********************************************* */
}
