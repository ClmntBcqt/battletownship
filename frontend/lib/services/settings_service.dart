import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService(this._sharedPreferences) extends ChangeNotifier {
  final SharedPreferencesWithCache _sharedPreferences;

  static const _themeModeKey = "settings.themeMode";
  static const _flipFrontalKey = "settings.flipFrontal";

  ThemeMode get themeMode =>
      ThemeMode.values[_sharedPreferences.getInt(_themeModeKey) ??
          ThemeMode.system.index];

  Future<void> setThemeMode(ThemeMode setting) async {
    await _sharedPreferences.setInt(_themeModeKey, setting.index);
    notifyListeners();
  }

  bool get flipFrontal => _sharedPreferences.getBool(_flipFrontalKey) ?? false;

  Future<void> setFlipFrontal(bool setting) async {
    await _sharedPreferences.setBool(_flipFrontalKey, setting);
    notifyListeners();
  }
}
