import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService(this._sharedPreferences) extends ChangeNotifier {
  final SharedPreferencesWithCache _sharedPreferences;

  static const _themeModeKey = "settings.themeMode";

  ThemeMode get themeMode =>
      ThemeMode.values[_sharedPreferences.getInt(_themeModeKey) ??
          ThemeMode.system.index];

  Future<void> setThemeMode(ThemeMode setting) async {
    await _sharedPreferences.setInt(_themeModeKey, setting.index);
    notifyListeners();
  }
}
