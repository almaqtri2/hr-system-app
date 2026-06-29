import 'package:bsys_hr_app/core/functions/translate_database.dart';
import 'package:bsys_hr_app/data/datasource/remote/reset_password_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/core/constant/routes.dart';

import '../core/class/statusrequest.dart';
import '../core/functions/handlingdata.dart';
import '../core/functions/show_message.dart';
import '../core/services/services.dart';

class ForgetPassworedController extends GetxController {
  StatusRequest statusRequest = StatusRequest.none;
  MyServices myServices = Get.find();
  late TextEditingController email;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  ResetPasswordData resetPasswordData = ResetPasswordData(Get.find());

  goToVerfiyCode() {
    Get.offNamed(AppRoute.verfiyCode);
  }

  checkEmail() async {
    if (formstate.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await resetPasswordData.chechEmail(email.text);
      statusRequest = handlingData(response);
      if (statusRequest == StatusRequest.timeOutException) {
        // "100": "خطأ....!",
        // "108":"انتهت مهلة الاتصال....! حاول مرة أخرى",
        // "63": "موافق",
        showMessage("100".tr, "108".tr, "63".tr);
        update();
      } else if (statusRequest == StatusRequest.success) {
        if (response['status'] == "success") {
          myServices.sharedPreferences.setString("email", email.text.trim());
          goToVerfiyCode();
        } else {
          if (response['message'] != null) {
            update();
            // "20": "تنبيه",
            // "63": "موافق",
            await showMessage(
                "20".tr,
                translateDatabase((response['message'].split(';'))[1],
                    (response['message'].split(';'))[0]),
                "63".tr);
            statusRequest = StatusRequest.failure;
          } else {
            statusRequest = StatusRequest.failure;
          }
        }
      }
    }
  }

  @override
  void onInit() async {
    email = TextEditingController(
        text: myServices.sharedPreferences.getString("email"));
    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    super.dispose();
  }
}
