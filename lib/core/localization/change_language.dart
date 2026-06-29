import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/core/constant/appthemes.dart';
import 'package:bsys_hr_app/core/services/services.dart';

class ChangeLanguage extends GetxController {
  Locale? localeLang;
  MyServices myServices = Get.find();
  ThemeData appTheme = themeArabic;

  changeLang(String langCode) {
    Locale locale = Locale(langCode);
    myServices.sharedPreferences.setString("lang", langCode);
    appTheme = langCode == "ar" ? themeArabic : themeEnglish;
    Get.changeTheme(appTheme);
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    String? sharedPrefLang = myServices.sharedPreferences.getString("lang");
    if (sharedPrefLang == "ar") {
      localeLang = const Locale("ar");
      appTheme = themeArabic;
      // Jiffy.setLocale("ar");
    } else if (sharedPrefLang == "en") {
      localeLang = const Locale("en");
      appTheme = themeEnglish;
      // Jiffy.setLocale("en");
    } else {
      localeLang = Locale(Get.deviceLocale!.languageCode);
    }
    super.onInit();
  }
}
