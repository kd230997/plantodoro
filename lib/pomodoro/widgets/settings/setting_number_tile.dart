import 'package:flutter/material.dart';

class SettingNumberTile extends StatelessWidget {
  final String title;
  final int value;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  const SettingNumberTile({
    super.key,
    required this.title,
    required this.value,
    required this.onIncrease,
    required this.onDecrease,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      trailing: SizedBox(
        width: 130,
        child: Row(
          children: [
            Expanded(
              child: Center(
                child: Text(
                  value.toString(),
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),
            Column(
              children: [
                IconButton(
                  onPressed: onIncrease,
                  icon: const Icon(Icons.keyboard_arrow_up),
                ),
                IconButton(
                  onPressed: onDecrease,
                  icon: const Icon(Icons.keyboard_arrow_down),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
