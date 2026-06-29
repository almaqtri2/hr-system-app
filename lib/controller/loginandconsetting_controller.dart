import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/services/services.dart';
import '../view/screen/connsettings.dart';
import '../view/screen/login.dart';

class LoginAndConnSettingMainScreenController extends GetxController {
  MyServices myServices = Get.find();

  int currentPage = 0;
  List<Widget> listPages = [
    const Login(),
    const ConnectionSettings(),
  ];
  List bottomAppBarButton = [
    // "2": "تسجيل الدخول",
    //"24": "اعدادات الاتصال\n بقاعدة البيانات",
    {"text": "2".tr, "icon": Icons.login_outlined},
    {"text": "24".tr, "icon": Icons.settings_outlined}
  ];
  changePage(int pageIndex) {
    currentPage = pageIndex;
    update();
  }

  @override
  void onInit() {
    int? sharedPrefMainScreenIndex =
        myServices.sharedPreferences.getInt("mainScreenIndex");
    if (sharedPrefMainScreenIndex == 0) {
      currentPage = 0;
    } else {
      currentPage = 1;
    }
    update();
    super.onInit();
  }
}
