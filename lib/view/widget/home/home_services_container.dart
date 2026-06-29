import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/home_controller.dart';

import '../../../data/datasource/static/home_services_list.dart';
import 'custom_home_inkwell.dart';

class ServicesContainer extends GetView<HomeController> {
  const ServicesContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      //
      height: 160,
      child: ListView.builder(
        // s = false,
        scrollDirection: Axis.horizontal,
        itemCount: servicesListItems.length,
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.only(left: 10),
            alignment: Alignment.center,
            margin: const EdgeInsets.only(right: 20),
            child: CustomInkWell(
              svgImagaePath: servicesListItems[index]['svgImagaePath'],
              inkWellText:
                  servicesListItems[index]['inkWellText'].toString().tr,
              onTap: servicesListItems[index]['onTap'],
              // withMargin: true,
            ),
          );
        },
      ),
    );
  }
}
