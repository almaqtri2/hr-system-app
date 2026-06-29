import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/core/constant/routes.dart';
import '../../core/localization/change_language.dart';
import '../widget/language/btn_language.dart';
import '../widget/public_widget/logo.dart';

class Language extends GetView<ChangeLanguage> {
  const Language({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Logo(),
            const SizedBox(height: 30),
            //"1": "إختر اللغة",
            Text(
              "1".tr,
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: 30),
            BtnLanguage(
              onPressed: () {
                controller.changeLang("ar");
                Get.offAllNamed(AppRoute.loginAndServerSetting);
              },
              //"56": "عربي",
              btnText: "56".tr,
            ),
            const SizedBox(height: 20),
            BtnLanguage(
              onPressed: () {
                controller.changeLang("en");
                Get.offAllNamed(AppRoute.loginAndServerSetting);
              },
              //"57": "انجليزي",
              btnText: "57".tr,
            ),
          ],
        ),
      ),
    );
  }
}
