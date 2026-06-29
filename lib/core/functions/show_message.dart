import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constant/color.dart';

showMessage(String title, String middleText, String textConfirm) {
  Get.defaultDialog(
    title: title,
    middleText: middleText,
    textConfirm: textConfirm,
    buttonColor: AppColor.primaryColor,
    backgroundColor: AppColor.primaryColorLight,
    radius: 20,
    titlePadding: const EdgeInsets.symmetric(vertical: 15),
    contentPadding: const EdgeInsets.only(bottom: 20, left: 10, right: 10),
    middleTextStyle: const TextStyle(color: AppColor.black, fontSize: 16),
    onConfirm: () {
      Get.back();
    },
  );
}
