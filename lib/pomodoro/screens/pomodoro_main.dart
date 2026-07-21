import 'package:flutter/material.dart';
import 'package:plantodoro/pomodoro/controllers/pomodoro_timer.dart';
import 'package:plantodoro/pomodoro/controllers/settings_controller.dart';
import 'package:plantodoro/pomodoro/widgets/pomodoro_timer/bottom_control.dart';

import '../widgets/pomodoro_timer/focus_chip.dart';
import '../widgets/pomodoro_timer/timer_display.dart';

class PomodoroMain extends StatefulWidget {
  const PomodoroMain({super.key});

  @override
  State<PomodoroMain> createState() => _PomodoroMainState();
}

class _PomodoroMainState extends State<PomodoroMain> {
  late final PomodoroTimer timer;
  final settingsController = SettingsController();

  @override
  void initState() {
    super.initState();
    timer = PomodoroTimer(settingsController: settingsController);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent,
      body: AnimatedBuilder(
        animation: timer,
        builder: (context, child) {
          return Column(
            children: [
              SizedBox(height: 60),
              Focuschip(timer: timer),
              Expanded(
                child: Center(child: TimerDisplay(timer: timer)),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 60),
                child: BottomControl(
                  timer: timer,
                  settingsController: settingsController,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    timer.dispose();
    super.dispose();
  }
}
