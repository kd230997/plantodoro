import 'package:flutter/material.dart';
import 'package:plantodoro/pomodoro/screens/pomodoro_main.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: PomodoroMain());
  }
}
