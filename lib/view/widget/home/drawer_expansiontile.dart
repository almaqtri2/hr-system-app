import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../controller/home_controller.dart';
import '../../../core/constant/color.dart';

class DrawerExpansiontile extends GetView<HomeController> {
  final String expansionTileTitle;
  final String leadingSvgPath;
  final List children;
  const DrawerExpansiontile(
      {super.key,
      required this.expansionTileTitle,
      required this.leadingSvgPath,
      required this.children});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) => ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        title: Text(
          expansionTileTitle,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        leading: SvgPicture.asset(
          height: 40,
          leadingSvgPath,
          colorFilter:
              const ColorFilter.mode(AppColor.primaryColor, BlendMode.srcIn),
        ),
        iconColor: AppColor.primaryColor,
        textColor: AppColor.primaryColor,
        collapsedIconColor: AppColor.black,
        collapsedTextColor: AppColor.black,
        childrenPadding:
            const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
        children: [
          ...List.generate(
            children.length,
            (index) => ListTile(
              title: Text(
                children[index]['listTileTitle'].toString().tr,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              leading: children[index]['listTileSvgPath'] != null
                  ? SvgPicture.asset(
                      height: 40,
                      children[index]['listTileSvgPath'],
                      colorFilter: const ColorFilter.mode(
                          AppColor.primaryColor, BlendMode.srcIn),
                    )
                  : null,
              onTap: children[index]['listTileOnTap'],
            ),
          ),
        ],
      ),
    );
  }
}
