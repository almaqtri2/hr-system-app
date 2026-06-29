import 'package:bsys_hr_app/core/functions/translate_database.dart';
import 'package:bsys_hr_app/data/datasource/remote/reset_password_data.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/core/constant/routes.dart';

import '../core/class/statusrequest.dart';
import '../core/functions/handlingdata.dart';
import '../core/functions/show_message.dart';

class VerfiyCodeController extends GetxController {
  StatusRequest statusRequest = StatusRequest.none;
  ResetPasswordData resetPasswordData = ResetPasswordData(Get.find());
  goToResetPassword() {
    Get.offNamed(AppRoute.resetPassword);
  }

  checkCode(String verficationCode) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await resetPasswordData.checkVerfiyCode(verficationCode);
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == "success") {
        goToResetPassword();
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

  reSendCode() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await resetPasswordData.reSendVerfiyCode();
    statusRequest = handlingData(response);
    update();
  }
}
