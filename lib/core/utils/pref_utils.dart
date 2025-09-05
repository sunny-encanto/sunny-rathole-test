//ignore: unused_import
import 'dart:convert';
import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

class PrefUtils {
  static SharedPreferences? _sharedPreferences;

  PrefUtils() {
    SharedPreferences.getInstance().then((value) {
      _sharedPreferences = value;
    });
  }

  static Future<void> init() async {
    _sharedPreferences ??= await SharedPreferences.getInstance();
    log('/------SharedPreference Initialized------/');
    return;
  }

  ///will clear all the data stored in preference
  static void clearPreferencesData() async {
    await _sharedPreferences!.clear();
    // await FirebaseServices.handleLogOut();
  }

  Future<void> setThemeData(String value) {
    return _sharedPreferences!.setString('themeData', value);
  }

  static Future<void> setDownloadedDocId(List<String> value) {
    return _sharedPreferences!.setStringList('downloadedDocIds', value);
  }

  static List<String> getDownloadedDocId() {
    return _sharedPreferences?.getStringList('downloadedDocIds') ?? <String>[];
  }

  static Future<void> setIsNewUser(bool value) {
    return _sharedPreferences!.setBool('isNew', value);
  }

  static bool getIsNewUser() {
    return _sharedPreferences?.getBool('isNew') ?? true;
  }

  static Future<void> setIsGuest(bool value) {
    return _sharedPreferences!.setBool('isGuest', value);
  }

  static bool getIsGuest() {
    return _sharedPreferences?.getBool('isGuest') ?? false;
  }

  static Future<void> setRole(String value) {
    return _sharedPreferences!.setString('role', value);
  }

  static String getRole() {
    return _sharedPreferences?.getString('role') ?? '';
  }

  static Future<void> setAdditionalRole(List<String> value) {
    return _sharedPreferences!.setStringList('additionalRole', value);
  }

  static List<String> getAdditionalRole() {
    return _sharedPreferences?.getStringList('additionalRole') ?? <String>[];
  }

  static Future<void> setId(int value) {
    return _sharedPreferences!.setInt('id', value);
  }

  static int getId() {
    return _sharedPreferences?.getInt('id') ?? 0;
  }

  static Future<void> setToken(String value) {
    return _sharedPreferences!.setString('token', value);
  }

  static String getToken() {
    return _sharedPreferences?.getString('token') ?? '';
  }

  static Future<void> setNotificationStatus(String value) {
    return _sharedPreferences!.setString('notification', value);
  }

  static String getNotificationStatus() {
    return _sharedPreferences?.getString('notification') ?? '';
  }

  String getThemeData() {
    try {
      return _sharedPreferences!.getString('themeData')!;
    } catch (e) {
      return 'primary';
    }
  }
}
