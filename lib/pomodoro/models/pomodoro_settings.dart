class PomodoroSettings {
  final Duration focusDuration;
  final Duration longBreakDuration;
  final Duration shortBreakDuration;

  final int cyclesBeforeLongBreak;

  final bool autoStartBreak;
  final bool autoStartFocus;
  final bool soundEnabled;
  final bool notificationEnabled;

  const PomodoroSettings({
    this.focusDuration = const Duration(minutes: 25),
    this.shortBreakDuration = const Duration(minutes: 5),
    this.longBreakDuration = const Duration(minutes: 15),
    this.cyclesBeforeLongBreak = 4,
    this.autoStartBreak = false,
    this.autoStartFocus = false,
    this.soundEnabled = false,
    this.notificationEnabled = false,
  });

  PomodoroSettings copyWith({
    Duration? focusDuration,
    Duration? shortBreakDuration,
    Duration? longBreakDuration,
    int? cyclesBeforeLongBreak,
    bool? autoStartBreak,
    bool? autoStartFocus,
    bool? soundEnabled,
    bool? notificationEnabled,
  }) {
    return PomodoroSettings(
      focusDuration: focusDuration ?? this.focusDuration,
      shortBreakDuration: shortBreakDuration ?? this.shortBreakDuration,
      longBreakDuration: longBreakDuration ?? this.longBreakDuration,
      cyclesBeforeLongBreak:
          cyclesBeforeLongBreak ?? this.cyclesBeforeLongBreak,
      autoStartBreak: autoStartBreak ?? this.autoStartBreak,
      autoStartFocus: autoStartFocus ?? this.autoStartFocus,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      notificationEnabled: notificationEnabled ?? this.notificationEnabled,
    );
  }
}
