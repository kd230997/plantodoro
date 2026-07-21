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
    final textColor = const Color(0xFF14401D);

    return ListTile(
      title: Text(title, style: TextStyle(color: textColor)),
      trailing: SizedBox(
        width: 100,
        child: Row(
          children: [
            Expanded(
              child: Center(
                child: Text(
                  value.toString(),
                  style: TextStyle(fontSize: 24, color: textColor),
                ),
              ),
            ),
            Column(
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                    iconSize: 18,
                    onPressed: onIncrease,
                    icon: Icon(Icons.keyboard_arrow_up, color: textColor),
                  ),
                ),
                SizedBox(
                  width: 24,
                  height: 24,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(),
                    iconSize: 18,
                    onPressed: onDecrease,
                    icon: Icon(Icons.keyboard_arrow_down),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
