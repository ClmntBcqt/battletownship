import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService(this._sharedPreferences) extends ChangeNotifier {
  final SharedPreferencesWithCache _sharedPreferences;

  static const themeModeKey = "settings.themeMode";

  ThemeMode get darkModeSetting =>
      ThemeMode.values[_sharedPreferences.getInt(themeModeKey) ??
          ThemeMode.system.index];

  Future<void> setDarkModeSetting(ThemeMode setting) async {
    await _sharedPreferences.setInt(themeModeKey, setting.index);
    notifyListeners();
  }
}
