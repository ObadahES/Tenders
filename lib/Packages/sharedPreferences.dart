import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesServices{
  // دالة لاسترجاع حالة تسجيل الدخول
  Future<bool> getLoginState() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLoggedIn') ??
        false; // قيمة افتراضية false إذا لم تكن موجودة
  }

  // دالة لتخزين حالة تسجيل الدخول
  Future<void> saveLoginState(bool isLoggedIn) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', isLoggedIn);
  }

  Future<void> removeLoginState() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn'); // حذف المفتاح المحدد
  }

// دالة لمسح جميع البيانات
  Future<void> clearAllData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // مسح جميع البيانات
  }
}