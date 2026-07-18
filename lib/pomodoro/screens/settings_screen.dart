import 'package:flutter/material.dart';
import 'package:plantodoro/pomodoro/controllers/settings_controller.dart';
import 'package:plantodoro/pomodoro/widgets/settings/setting_number_tile.dart';
import 'package:plantodoro/pomodoro/widgets/settings/setting_switch_tile.dart';

class SettingsScreen extends StatelessWidget {
  final SettingsController controller;
  const SettingsScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: AnimatedBuilder(
        animation: controller,
        builder: (_, _) {
          final s = controller.settings;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SettingNumberTile(
                title: "Focus Lenght",
                value: s.focusDuration.inMinutes,
                onIncrease: () => controller.updateFocusDuration(
                  s.focusDuration.inMinutes + 1,
                ),
                onDecrease: () => controller.updateFocusDuration(
                  (s.focusDuration.inMinutes - 1).clamp(1, 120),
                ),
              ),
              SizedBox(height: 16),
              SettingNumberTile(
                title: "Pomodoros until long break",
                value: s.cyclesBeforeLongBreak,
                onIncrease: () =>
                    controller.updateCycles(s.cyclesBeforeLongBreak + 1),
                onDecrease: () => controller.updateCycles(
                  (s.cyclesBeforeLongBreak - 1).clamp(1, 10),
                ),
              ),
              SizedBox(height: 16),
              SettingNumberTile(
                title: "Short break lenght",
                value: s.focusDuration.inMinutes,
                onIncrease: () => controller.updateShortBreakDuration(
                  s.shortBreakDuration.inMinutes + 1,
                ),
                onDecrease: () => controller.updateShortBreakDuration(
                  (s.shortBreakDuration.inMinutes - 1).clamp(1, 60),
                ),
              ),
              SizedBox(height: 16),
              SettingNumberTile(
                title: "Long break lenght",
                value: s.focusDuration.inMinutes,
                onIncrease: () => controller.updateLongBreakDuration(
                  s.longBreakDuration.inMinutes + 1,
                ),
                onDecrease: () => controller.updateLongBreakDuration(
                  (s.longBreakDuration.inMinutes - 1).clamp(1, 60),
                ),
              ),
              Divider(height: 40),
              SettingSwitchTile(
                onChanged: controller.updateAutoStartFocus,
                title: "Auto Start Focus",
                value: s.autoStartFocus,
              ),
              SettingSwitchTile(
                onChanged: controller.updateAutoStartBreak,
                title: "Auto Start Break",
                value: s.autoStartBreak,
              ),
              SettingSwitchTile(
                onChanged: controller.updateSoundEnabled,
                title: "Sound",
                value: s.autoStartFocus,
              ),
              SettingSwitchTile(
                onChanged: controller.updateNotificationEnabled,
                title: "Notifications",
                value: s.notificationEnabled,
              ),
            ],
          );
        },
      ),
    );
  }
}
