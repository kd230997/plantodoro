import 'package:flutter/material.dart';
import 'package:plantodoro/pomodoro/controllers/pomodoro_timer.dart';
import 'package:plantodoro/pomodoro/models/timer_state.dart';

import '../shared/buttons/bigger_button.dart';
import '../shared/buttons/button.dart';

class BottomControl extends StatelessWidget {
  final PomodoroTimer timer;

  const BottomControl({super.key, required this.timer});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Button(buttonIcon: Icons.more_horiz, onButtonClicked: null),
        SizedBox(width: 24),
        BiggerButton(
          buttonIcon: timer.state == TimerState.running
              ? Icons.pause
              : Icons.play_arrow,
          onButtonClicked: timer.state == TimerState.finished
              ? null
              : onPlayClicked,
        ),
        SizedBox(width: 24),
        Button(buttonIcon: Icons.skip_next, onButtonClicked: timer.nextSession),
      ],
    );
  }

  void onPlayClicked() {
    if (timer.state == TimerState.running) {
      timer.pause();
    } else {
      timer.start();
    }
  }
}
