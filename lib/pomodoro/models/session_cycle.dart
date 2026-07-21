import 'package:plantodoro/pomodoro/controllers/settings_controller.dart';
import 'package:plantodoro/pomodoro/models/pomodoro_session.dart';
import 'package:plantodoro/pomodoro/models/pomodoro_settings.dart';
import 'package:plantodoro/pomodoro/models/session_type.dart';

class SessionCycle {
  final SettingsController _settingsController;
  int _completedFocusSessions = 0;

  SessionCycle({required this._settingsController});

  PomodoroSettings get settings => _settingsController.settings;
  int get completedFocusSessions => _completedFocusSessions;

  PomodoroSession firstSession() {
    return _createSession(SessionType.focus);
  }

  Duration durationFor(SessionType sessionType) {
    switch (sessionType) {
      case SessionType.focus:
        return settings.focusDuration;
      case SessionType.shortBreak:
        return settings.shortBreakDuration;
      default:
        return settings.longBreakDuration;
    }
  }

  PomodoroSession next(PomodoroSession current) {
    switch (current.type) {
      case SessionType.focus:
        return _nextBreak();
      case SessionType.shortBreak:
      case SessionType.longBreak:
        return _createSession(SessionType.focus);
    }
  }

  void reset() {
    _completedFocusSessions = 0;
  }

  PomodoroSession _nextBreak() {
    _completedFocusSessions++;

    if (_completedFocusSessions >= settings.cyclesBeforeLongBreak) {
      _completedFocusSessions = 0;
      return _createSession(SessionType.longBreak);
    }

    return _createSession(SessionType.shortBreak);
  }

  PomodoroSession _createSession(SessionType type) {
    return PomodoroSession(type: type, duration: durationFor(type));
  }
}
