import 'package:flutter/material.dart';

class BiggerButton extends StatelessWidget {
  final IconData buttonIcon;

  final void Function()? onButtonClicked;

  const BiggerButton({
    super.key,
    this.buttonIcon = Icons.disabled_by_default,
    required this.onButtonClicked,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onButtonClicked,
      style: FilledButton.styleFrom(
        minimumSize: Size(140, 100),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      ),
      child: Icon(buttonIcon),
    );
  }
}
