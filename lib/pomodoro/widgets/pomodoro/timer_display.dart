import 'package:flutter/material.dart';
import 'package:plantodoro/pomodoro/controllers/pomodoro_timer.dart';

class TimerDisplay extends StatelessWidget {
  final PomodoroTimer timer;

  const TimerDisplay({super.key, required this.timer});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(timer.minutes, style: TextStyle(fontSize: 220, height: 0.9)),
        Text(timer.remainSeconds, style: TextStyle(fontSize: 220, height: 0.9)),
      ],
    );
  }
}
