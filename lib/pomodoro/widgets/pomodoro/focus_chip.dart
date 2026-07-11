import 'package:flutter/material.dart';
import 'package:plantodoro/pomodoro/controllers/pomodoro_timer.dart';

class Focuschip extends StatelessWidget {
  final PomodoroTimer timer;

  const Focuschip({super.key, required this.timer});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.brown.shade900, width: 2),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(timer.session.type.icon),
          SizedBox(width: 5),
          Text(timer.session.type.label),
        ],
      ),
    );
  }
}
