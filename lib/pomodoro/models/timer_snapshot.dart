import 'package:plantodoro/pomodoro/models/pomodoro_session.dart';
import 'package:plantodoro/pomodoro/models/timer_state.dart';

class TimerSnapshot {
  late PomodoroSession session;
  late Duration remaining;
  late TimerState timerState;
}
