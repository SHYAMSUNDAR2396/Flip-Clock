import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  bool _use24HourFormat = true;
  bool _soundEnabled = true;
  bool _hapticsEnabled = true;
  int _pomodoroFocusMinutes = 25;
  int _pomodoroShortBreakMinutes = 5;
  int _pomodoroLongBreakMinutes = 15;

  bool get use24HourFormat => _use24HourFormat;
  bool get soundEnabled => _soundEnabled;
  bool get hapticsEnabled => _hapticsEnabled;
  int get pomodoroFocusMinutes => _pomodoroFocusMinutes;
  int get pomodoroShortBreakMinutes => _pomodoroShortBreakMinutes;
  int get pomodoroLongBreakMinutes => _pomodoroLongBreakMinutes;

  SettingsProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _use24HourFormat = prefs.getBool('use24HourFormat') ?? true;
    _soundEnabled = prefs.getBool('soundEnabled') ?? true;
    _hapticsEnabled = prefs.getBool('hapticsEnabled') ?? true;
    _pomodoroFocusMinutes = prefs.getInt('focus') ?? 25;
    _pomodoroShortBreakMinutes = prefs.getInt('shortBreak') ?? 5;
    _pomodoroLongBreakMinutes = prefs.getInt('longBreak') ?? 15;
    notifyListeners();
  }

  void toggle24HourFormat(bool value) async {
    _use24HourFormat = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('use24HourFormat', value);
    notifyListeners();
  }

  void toggleSound(bool value) async {
    _soundEnabled = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('soundEnabled', value);
    notifyListeners();
  }

  void toggleHaptics(bool value) async {
    _hapticsEnabled = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hapticsEnabled', value);
    notifyListeners();
  }

  void updatePomodoroSettings({int? focus, int? shortBreak, int? longBreak}) async {
    final prefs = await SharedPreferences.getInstance();
    if (focus != null) {
      _pomodoroFocusMinutes = focus;
      await prefs.setInt('focus', focus);
    }
    if (shortBreak != null) {
      _pomodoroShortBreakMinutes = shortBreak;
      await prefs.setInt('shortBreak', shortBreak);
    }
    if (longBreak != null) {
      _pomodoroLongBreakMinutes = longBreak;
      await prefs.setInt('longBreak', longBreak);
    }
    notifyListeners();
  }
}
