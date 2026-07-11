import 'package:plantodoro/pomodoro/models/session_type.dart';

class PomodoroSession {
  final SessionType type;
  final Duration duration;

  const PomodoroSession({required this.type, required this.duration});
}
