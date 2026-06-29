import 'package:bsys_hr_app/core/constant/color.dart';
import 'package:bsys_hr_app/core/functions/translate_database.dart';
import 'package:bsys_hr_app/data/datasource/remote/reset_password_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/class/statusrequest.dart';
import '../core/functions/handlingdata.dart';
import '../core/functions/show_message.dart';
import '../core/services/services.dart';

class ResetPasswordController extends GetxController {
  StatusRequest statusRequest = StatusRequest.none;
  MyServices myServices = Get.find();
  late TextEditingController password;
  late TextEditingController confirmPassword;
  ResetPasswordData resetPasswordData = ResetPasswordData(Get.find());
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  bool isShow = true;
  bool isConfirmShow = true;

  resetPassword() async {
    var formData = formstate.currentState;
    if (formData!.validate()) {
      if (password.text != confirmPassword.text) {
        // "100": "خطأ....!",
        // "124": "كلمة المرور غير متطابقة",
        // "63": "موافق",
        return showMessage("100".tr, "124".tr, "63".tr);
      }
      statusRequest = StatusRequest.loading;
      update();

      var response = await resetPasswordData.resetPass(password.text.trim());
      statusRequest = handlingData(response);
      if (statusRequest == StatusRequest.offlinefailure) {
        statusRequest = StatusRequest.none;
        //"33": "معلومات الاتصال",
        // "109": "أنت غير متصل بالإنترنت. تحقق من اتصالك.",
        // "63": "موافق",
        showMessage("33".tr, "109".tr, "63".tr);
        update();
      } else if (statusRequest == StatusRequest.timeOutException) {
        // "100": "خطأ....!",
        // "108":"انتهت مهلة الاتصال....! حاول مرة أخرى",
        // "63": "موافق",
        showMessage("100".tr, "108".tr, "63".tr);
        update();
      } else if (statusRequest == StatusRequest.success) {
        if (response['status'] == "success") {
          // "101":"نجاح..!",
          // "125": "تم إعادة تعيين كلمة المرور بنجاح",
          // "63": "موافق",
          // await showMessage("101".tr, "70".tr, "63".tr);
          await Get.defaultDialog(
              title: "101".tr,
              middleText: "125".tr,
              textConfirm: "63".tr,
              buttonColor: AppColor.primaryColor,
              backgroundColor: AppColor.primaryColorLight,
              radius: 20,
              titlePadding: const EdgeInsets.symmetric(vertical: 15),
              contentPadding:
                  const EdgeInsets.only(bottom: 20, left: 10, right: 10),
              middleTextStyle:
                  const TextStyle(color: AppColor.black, fontSize: 16),
              onConfirm: () {
                Get.back();
              });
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
          update();
        }
      }
      Get.back();
    }
  }

  @override
  void onInit() async {
    password = TextEditingController();
    confirmPassword = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    password.dispose();
    confirmPassword.dispose();
    super.dispose();
  }

  showPassword() {
    isShow = !isShow;
    update();
  }

  showConfirmPassword() {
    isConfirmShow = !isConfirmShow;
    update();
  }
}
