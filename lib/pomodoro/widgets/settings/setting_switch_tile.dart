import 'package:flutter/material.dart';

class SettingSwitchTile extends StatelessWidget {
  final ValueChanged<bool> onChanged;

  final String title;

  final bool value;

  const SettingSwitchTile({
    super.key,
    required this.onChanged,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = const Color(0xFF14401D);

    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      title: Text(title),
    );
  }
}
