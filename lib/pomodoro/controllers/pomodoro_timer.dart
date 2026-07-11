import 'dart:async';

import 'package:flutter/material.dart';
import 'package:plantodoro/pomodoro/models/pomodoro_session.dart';
import 'package:plantodoro/pomodoro/models/pomodoro_settings.dart';
import 'package:plantodoro/pomodoro/models/session_cycle.dart';
import 'package:plantodoro/pomodoro/models/session_type.dart';
import 'package:plantodoro/pomodoro/models/timer_state.dart';

const defaultSeconds = 25 * 60;

class PomodoroTimer extends ChangeNotifier {
  final PomodoroSettings settings;
  late PomodoroSession _session;
  late Duration _remaining;
  late final SessionCycle _cycle;

  Timer? _timer;
  TimerState _timerState = TimerState.idle;

  PomodoroTimer({PomodoroSettings? settings})
    : settings = settings ?? const PomodoroSettings() {
    _cycle = SessionCycle(settings: this.settings);
    _session = PomodoroSession(
      type: SessionType.focus,
      duration: this.settings.focusDuration,
    );

    _remaining = _session.duration;
  }

  Duration get remaining => _remaining;

  TimerState get state => _timerState;

  String get minutes =>
      _remaining.inMinutes.remainder(60).toString().padLeft(2, '0');
  String get remainSeconds =>
      _remaining.inSeconds.remainder(60).toString().padLeft(2, '0');

  PomodoroSession get session => _session;

  void start() {
    if (_timerState == TimerState.running) return;

    _setTimerState(TimerState.running);

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_remaining <= Duration.zero) {
        _setRemaining(Duration.zero);
        _finishSession();
        return;
      }

      _setRemaining(_remaining - const Duration(seconds: 1));
    });
  }

  void nextSession() {
    _session = _cycle.next(_session);
    _timerState = TimerState.idle;
    _remaining = _session.duration;

    notifyListeners();
  }

  void _setSession(PomodoroSession session) {
    _session = session;
    _remaining = session.duration;
    notifyListeners();
  }

  void _setTimerState(TimerState value) {
    _timerState = value;
    notifyListeners();
  }

  void _setRemaining(Duration value) {
    _remaining = value;
    notifyListeners();
  }

  void _finishSession() {
    _cancelTimer();
    _setRemaining(Duration.zero);
    _setTimerState(TimerState.finished);

    // TODO:
    // - Move to the next session
    // - Save history
    // - Show Notification
    // - Grow plant
  }

  void pause() {
    _cancelTimer();

    _setTimerState(TimerState.paused);
  }

  void reset() {
    _cancelTimer();

    _remaining = _session.duration;
    _setTimerState(TimerState.idle);
  }

  void stop() {
    pause();
  }

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
