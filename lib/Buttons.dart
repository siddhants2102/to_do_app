import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final String heading;
  VoidCallback onPressed;

  MyButton({
    super.key,
    required this.heading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
        onPressed: onPressed,
        child: Text(heading),
        color:Theme.of(context).primaryColor,
    );
  }
}
