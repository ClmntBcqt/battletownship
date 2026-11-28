import 'package:flutter/material.dart';

class SettingsService extends ChangeNotifier {
  ThemeMode _darkModeSetting = ThemeMode.system;

  ThemeMode get darkModeSetting => _darkModeSetting;
  set darkModeSetting(ThemeMode setting) {
    _darkModeSetting = setting;
    notifyListeners();
  }
}
