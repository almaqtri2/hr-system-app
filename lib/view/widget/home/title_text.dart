import 'package:flutter/material.dart';

import '../../../core/constant/color.dart';

class TitleText extends StatelessWidget {
  final String titleText;
  const TitleText({super.key, required this.titleText});

  @override
  Widget build(BuildContext context) {
    return Text(
      titleText,
      style: Theme.of(context)
          .textTheme
          .titleLarge!
          .copyWith(color: AppColor.primaryColorDark),
    );
  }
}
