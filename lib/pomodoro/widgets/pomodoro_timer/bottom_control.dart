import 'package:flutter/material.dart';
import 'package:plantodoro/pomodoro/controllers/pomodoro_timer.dart';
import 'package:plantodoro/pomodoro/controllers/settings_controller.dart';
import 'package:plantodoro/pomodoro/models/timer_state.dart';
import 'package:plantodoro/pomodoro/screens/settings_screen.dart';

import '../../../core/widgets/buttons/bigger_button.dart';
import '../../../core/widgets/buttons/button.dart';

class BottomControl extends StatelessWidget {
  final PomodoroTimer timer;
  final SettingsController _settingsController;
  const BottomControl({
    super.key,
    required this.timer,
    required this._settingsController,
  });

  @override
  Widget build(BuildContext context) {
    final IconData playButtonIcon = switch (timer.state) {
      TimerState.running => Icons.pause,
      _ => Icons.play_arrow,
    };

    final VoidCallback? playAction = switch (timer.state) {
      TimerState.idle => onPlayClicked,
      TimerState.running => onPlayClicked,
      TimerState.paused => onPlayClicked,
      _ => null,
    };

    final firstButton = switch (timer.state) {
      TimerState.running => Button(
        buttonIcon: Icons.stop_circle_outlined,
        onButtonClicked: timer.stop,
      ),
      TimerState.paused => Button(
        buttonIcon: Icons.restart_alt_sharp,
        onButtonClicked: timer.reset,
      ),
      _ => Button(
        buttonIcon: Icons.more_horiz,
        onButtonClicked: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) =>
                  SettingsScreen(controller: _settingsController),
            ),
          );
        },
      ),
    };

    /* 
      Support:
      START, V
      PAUSE, V
      RESUME, V
      STOP, 
      RESET, 
      SKIP SESSION, V
     */
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        firstButton,
        SizedBox(width: 24),
        BiggerButton(buttonIcon: playButtonIcon, onButtonClicked: playAction),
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
