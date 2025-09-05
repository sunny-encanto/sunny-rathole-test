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

  static void clearPreferencesData() async {
    await _sharedPreferences!.clear();
  }
}
