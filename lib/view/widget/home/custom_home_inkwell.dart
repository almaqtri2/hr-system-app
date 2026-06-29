import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/constant/color.dart';

class CustomInkWell extends StatelessWidget {
  final String svgImagaePath;
  final String inkWellText;
  final void Function()? onTap;
  final bool withMargin;
  const CustomInkWell(
      {super.key,
      required this.svgImagaePath,
      required this.inkWellText,
      required this.onTap,
      this.withMargin = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColor.primaryColorLight,
              borderRadius: BorderRadius.circular(70),
            ),
            padding: const EdgeInsets.all(25),
            margin: withMargin == true ? const EdgeInsets.all(10) : null,
            child: SvgPicture.asset(
              height: 50,
              svgImagaePath,
              colorFilter: const ColorFilter.mode(
                  AppColor.primaryColor, BlendMode.srcIn),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Expanded(
            child: Text(
              inkWellText.tr,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          )
        ],
      ),
    );
  }
}
