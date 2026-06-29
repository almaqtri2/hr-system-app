import 'package:flutter/material.dart';

import '../../../core/constant/color.dart';

class SignInCustomTextBody extends StatelessWidget {
  final String bodyText;
  const SignInCustomTextBody({super.key, required this.bodyText});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25),
      child: Text(
        bodyText,
        style: Theme.of(context)
            .textTheme
            .bodyLarge!
            .copyWith(color: AppColor.myTextColor),
        textAlign: TextAlign.center,
      ),
    );
  }
}
