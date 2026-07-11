import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final IconData buttonIcon;

  final void Function()? onButtonClicked;

  const Button({
    super.key,
    this.buttonIcon = Icons.disabled_by_default,
    this.onButtonClicked,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onButtonClicked,
      style: FilledButton.styleFrom(
        fixedSize: Size(90, 90),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      ),
      child: Icon(buttonIcon),
    );
  }
}
