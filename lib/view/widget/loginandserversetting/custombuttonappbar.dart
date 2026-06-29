import 'package:flutter/material.dart';

import '../../../core/constant/color.dart';

// ignore: must_be_immutable
class CustomButtonAppBar extends StatelessWidget {
  final void Function()? onPressed;
  final String buttonText;
  final IconData buttonIcon;
  bool active = false;
  CustomButtonAppBar(
      {super.key,
      required this.onPressed,
      required this.buttonText,
      required this.buttonIcon,
      required this.active});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(buttonIcon,
              size: 24,
              color: active == true ? AppColor.primaryColor : AppColor.black),
          Text(buttonText,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color:
                      active == true ? AppColor.primaryColor : AppColor.black)),
        ],
      ),
    );
  }
}
