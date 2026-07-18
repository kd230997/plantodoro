import 'package:flutter/material.dart';
import 'package:plantodoro/pomodoro/controllers/countdown_engine.dart';
import 'package:plantodoro/pomodoro/models/pomodoro_session.dart';
import 'package:plantodoro/pomodoro/models/pomodoro_settings.dart';
import 'package:plantodoro/pomodoro/models/session_cycle.dart';
import 'package:plantodoro/pomodoro/models/session_type.dart';
import 'package:plantodoro/pomodoro/models/timer_event.dart';
import 'package:plantodoro/pomodoro/models/timer_state.dart';

const defaultSeconds = 25 * 60;

class PomodoroTimer extends ChangeNotifier {
  final PomodoroSettings settings;
  late PomodoroSession _session;
  late Duration _remaining;
  late final SessionCycle _cycle;
  final void Function(TimerEvent event)? onEvent;

  final CountdownEngine _engine = CountdownEngine();

  TimerState _timerState = TimerState.idle;

  PomodoroTimer({PomodoroSettings? settings, this.onEvent})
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

  bool get isRunning => _timerState == TimerState.running;
  bool get isPaused => _timerState == TimerState.paused;
  bool get isFinished => _timerState == TimerState.finished;

  @override
  void dispose() {
    _engine.dispose();
    super.dispose();
  }

  // Action
  void start() {
    if (_timerState == TimerState.running) return;

    _setTimerState(TimerState.running);
    notifyListeners();

    _engine.start(interval: const Duration(seconds: 1), onTick: _onTick);
  }

  void nextSession() {
    _engine.stop();
    _timerState = TimerState.idle;
    _session = _cycle.next(_session);
    _remaining = _session.duration;

    notifyListeners();
  }

  void pause() {
    if (!_engine.isRunning) return;

    _engine.stop();
    _setTimerState(TimerState.paused);
    notifyListeners();
  }

  void reset() {
    _engine.stop();

    _remaining = _session.duration;
    _setTimerState(TimerState.idle);
    notifyListeners();
  }

  void stop() {
    pause();
  }

  // Helper
  void _onTick() {
    if (_remaining <= Duration.zero) {
      _setRemaining(Duration.zero);
      _finishSession();
      return;
    }

    _setRemaining(_remaining - const Duration(seconds: 1));
    notifyListeners();
  }

  void _setSession(PomodoroSession session) {
    _session = session;
    _remaining = session.duration;
  }

  void _setTimerState(TimerState value) {
    _timerState = value;
  }

  void _setRemaining(Duration value) {
    _remaining = value;
  }

  void _finishSession() {
    // TODO:
    // - Move to the next session
    // - Save history
    // - Show Notification
    // - Grow plant
    _engine.stop();

    _setRemaining(Duration.zero);

    _setTimerState(TimerState.finished);

    _emit(TimerEvent.sessionFinished);

    notifyListeners();
  }

  void _emit(TimerEvent event) {
    onEvent?.call(event);
  }
}
