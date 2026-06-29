import 'package:flutter/material.dart';

class SignInCustomTextTitle extends StatelessWidget {
  final String titleText;
  const SignInCustomTextTitle({super.key, required this.titleText});

  @override
  Widget build(BuildContext context) {
    return Text(
      titleText,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.displayMedium,
    );
  }
}
