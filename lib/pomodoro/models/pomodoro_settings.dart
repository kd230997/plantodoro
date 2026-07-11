class PomodoroSettings {
  final Duration focusDuration;
  final Duration longBreakDuration;
  final Duration shortBreakDuration;
  final int cyclesBeforeLongBreak = 4;
  // TODO:
  // Autoplay the next session

  const PomodoroSettings({
    this.focusDuration = const Duration(minutes: 25),
    this.shortBreakDuration = const Duration(minutes: 5),
    this.longBreakDuration = const Duration(minutes: 15),
  });
}
