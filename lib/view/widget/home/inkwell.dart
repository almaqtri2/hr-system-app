import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constant/color.dart';

class Inkwell extends StatelessWidget {
  final String inkWellText;
  final String svgImagaePath;
  final bool? withMargin;
  final void Function()? onTaps;
  const Inkwell({
    super.key,
    required this.inkWellText,
    required this.svgImagaePath,
    this.withMargin,
    this.onTaps,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: onTaps,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColor.primaryColorLight,
                borderRadius: BorderRadius.circular(70),
              ),
              padding: const EdgeInsets.all(25),
              margin: withMargin == null || withMargin == false
                  ? null
                  : const EdgeInsets.all(5),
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
          ],
        ));
  }
}
