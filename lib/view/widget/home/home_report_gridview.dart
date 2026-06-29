import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/datasource/static/home_report_list.dart';
import 'custom_home_inkwell.dart';

class ReportGridView extends StatelessWidget {
  const ReportGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, mainAxisSpacing: 10, mainAxisExtent: 170),
      itemCount: reportListItems.length,
      itemBuilder: (context, index) {
        return CustomInkWell(
            svgImagaePath: reportListItems[index]['svgImagaePath'],
            inkWellText: reportListItems[index]['inkWellText'].toString().tr,
            onTap: reportListItems[index]['onTap']);
      },
    );
  }
}
