import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constant/color.dart';

Future<bool> alertExitApp() {
  Get.defaultDialog(
    //"20": "تنبيه",
    // "21": "هل تريد الخروج من التطبيق؟",
    // "22": "نعم",
    // "23": "لا",
    //"63": "موافق",
    title: "20".tr,
    middleText: "21".tr,
    textConfirm: "22".tr,
    textCancel: "23".tr,
    buttonColor: AppColor.primaryColor,
    backgroundColor: AppColor.primaryColorLight,
    radius: 20,
    titlePadding: const EdgeInsets.symmetric(vertical: 15),
    contentPadding: const EdgeInsets.only(bottom: 20, left: 10, right: 10),
    middleTextStyle: const TextStyle(color: AppColor.black, fontSize: 16),
    onCancel: () {
      Get.back();
    },
    onConfirm: () {
      exit(0);
    },
    // actions: [
    //   ElevatedButton(
    //       onPressed: () {
    //         exit(0);
    //       },
    //       child: Text("22".tr)),
    //   ElevatedButton(
    //       onPressed: () {
    //         Get.back();
    //       },
    //       child: Text("23".tr)),
    // ],
  );
  return Future.value(true);
}
