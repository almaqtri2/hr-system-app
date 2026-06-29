import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../core/constant/appimage.dart';
import '../../../core/constant/color.dart';

class ReportRequestCard extends StatelessWidget {
  const ReportRequestCard({
    super.key,
    required this.title,
    this.subtitleTitle,
    this.subtitleTime,
    this.subtitleDate,
    required this.docStatus,
    required this.status,
    required this.defaultDialogMiddleText,
    this.onConfirm,
    this.onTap,
    this.onEdit, // اضفنا دالة جديدة
  });

  final String title;
  final String? subtitleTitle;
  final String? subtitleTime;
  final String? subtitleDate;
  final String docStatus;
  final String status;
  final String defaultDialogMiddleText;
  final void Function()? onConfirm;
  final void Function()? onTap;
  final void Function()? onEdit; // دالة تعديل

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onEdit ?? onTap, // إذا كان هناك onEdit استخدمه، وإلا onTap
      child: Card(
        color: AppColor.primaryColorLight,
        child: Row(
          children: [
            Expanded(
              flex: 7,
              child: ListTile(
                title: Text(title),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (subtitleDate != null) Text(subtitleDate!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    if (subtitleTitle != null) Text(subtitleTitle!),
                    if (subtitleTime != null) Text(subtitleTime!),
                  ],
                ),
                leading: SvgPicture.asset(
                  height: 50,
                  AppImage.permission,
                  colorFilter: const ColorFilter.mode(AppColor.primaryColor, BlendMode.srcIn),
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                    decoration: BoxDecoration(
                        color: docStatus == "0" ? Colors.blue : docStatus == "1" ? Colors.green : Colors.red,
                        borderRadius: BorderRadius.circular(20)),
                    child: Text(status, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                  IconButton(
                      iconSize: 40,
                      color: Colors.red,
                      onPressed: () {
                        Get.defaultDialog(
                          title: "20".tr,
                          middleText: defaultDialogMiddleText,
                          textConfirm: "22".tr,
                          onConfirm: onConfirm,
                          buttonColor: AppColor.primaryColor,
                          textCancel: "23".tr,
                          cancelTextColor: Colors.pink,
                          backgroundColor: AppColor.primaryColorLight,
                          radius: 70,
                        );
                      },
                      icon: const Icon(Icons.delete_outline)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
