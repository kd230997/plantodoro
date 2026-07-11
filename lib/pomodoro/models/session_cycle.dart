import 'package:plantodoro/pomodoro/models/pomodoro_session.dart';
import 'package:plantodoro/pomodoro/models/pomodoro_settings.dart';
import 'package:plantodoro/pomodoro/models/session_type.dart';

class SessionCycle {
  SessionCycle({required this.settings});

  final PomodoroSettings settings;
  int _completedFocusSessions = 0;

  PomodoroSession firstSession() {
    return PomodoroSession(
      type: SessionType.focus,
      duration: settings.focusDuration,
    );
  }

  PomodoroSession next(PomodoroSession current) {
    switch (current.type) {
      case SessionType.focus:
        _completedFocusSessions++;

        if (_completedFocusSessions >= settings.cyclesBeforeLongBreak) {
          _completedFocusSessions = 0;
          return PomodoroSession(
            type: SessionType.longBreak,
            duration: settings.longBreakDuration,
          );
        }

        return PomodoroSession(
          type: SessionType.shortBreak,
          duration: settings.shortBreakDuration,
        );
      case SessionType.shortBreak:
      case SessionType.longBreak:
        return PomodoroSession(
          type: SessionType.focus,
          duration: settings.focusDuration,
        );
    }
  }
}
