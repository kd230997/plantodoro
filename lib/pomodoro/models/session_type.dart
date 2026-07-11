import 'package:flutter/material.dart';

enum SessionType {
  focus(label: 'Focus', icon: Icons.work),
  shortBreak(label: 'Short break', icon: Icons.coffee),
  longBreak(label: 'Long break', icon: Icons.hotel);

  const SessionType({required this.label, required this.icon});

  final String label;
  final IconData icon;
}
