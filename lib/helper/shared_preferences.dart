import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SharedPrefKeys {
  static const String USER_BOX = 'user_box';
  static const String LOCAL_AUTH_SETUP = 'local_auth_setup';
  static const String PACKAGES = 'packages';
  static const String USER_CREDENTIALS = 'USER_CREDENTIALS';
  static const String FIRST_TIME = 'first_time';
  static const String LOGGED_IN = 'logged_in';
  static const String EMAIL = 'email';
  static const String PASSWORD = 'password';
}

class SharedPref {
  readString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  saveString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(key, value);
  }

  readInt(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(key);
  }

  saveInt(String key, int value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt(key, value);
  }

  readDouble(String key, double defaultValue) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(key) ?? defaultValue;
  }

  saveDouble(String key, double value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setDouble(key, value);
  }

  readBool(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key);
  }

  saveBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(key, value);
  }

  remove(String key) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove(key);
  }

  clear() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.clear();
  }
}
