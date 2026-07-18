import 'package:flutter/material.dart';
import 'package:plantodoro/pomodoro/models/pomodoro_settings.dart';

class SettingsController extends ChangeNotifier {
  PomodoroSettings _settings = const PomodoroSettings();

  PomodoroSettings get settings => _settings;

  void updateFocusDuration(int minutes) {
    _settings = _settings.copyWith(focusDuration: Duration(minutes: minutes));
    notifyListeners();
  }

  void updateShortBreakDuration(int minutes) {
    _settings = _settings.copyWith(
      shortBreakDuration: Duration(minutes: minutes),
    );
    notifyListeners();
  }

  void updateLongBreakDuration(int minutes) {
    _settings = _settings.copyWith(
      longBreakDuration: Duration(minutes: minutes),
    );
    notifyListeners();
  }

  void updateCycles(int value) {
    _settings = _settings.copyWith(cyclesBeforeLongBreak: value);
    notifyListeners();
  }

  void updateAutoStartBreak(bool value) {
    _settings = _settings.copyWith(autoStartBreak: value);
    notifyListeners();
  }

  void updateAutoStartFocus(bool value) {
    _settings = _settings.copyWith(autoStartFocus: value);
    notifyListeners();
  }

  void updateSoundEnabled(bool value) {
    _settings = _settings.copyWith(soundEnabled: value);
    notifyListeners();
  }

  void updateNotificationEnabled(bool value) {
    _settings = _settings.copyWith(notificationEnabled: value);
    notifyListeners();
  }
}
