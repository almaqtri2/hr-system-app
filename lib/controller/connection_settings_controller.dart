import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/core/class/statusrequest.dart';
import 'package:bsys_hr_app/data/datasource/remote/connection_setting_data.dart';

import '../core/functions/handlingdata.dart';
import '../core/functions/show_message.dart';
import '../core/services/services.dart';
import 'loginandconsetting_controller.dart';

class ConnectionSettingsController extends GetxController {
  late TextEditingController serverLink;
  late TextEditingController dbName;
  late TextEditingController dbUsername;
  late TextEditingController dbPassword;
  bool isShow = true;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  MyServices myServices = Get.find();

  ConnectionSettingData connectionSettingData =
      ConnectionSettingData(Get.find());
  LoginAndConnSettingMainScreenController controller = (Get.find());

  StatusRequest statusRequest = StatusRequest.none;
  testConnect() async {
    var formData = formstate.currentState;

    if (formData!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await connectionSettingData.postData(
          serverLink.text, dbName.text, dbUsername.text, dbPassword.text);
      statusRequest = handlingData(response);
      if (statusRequest == StatusRequest.success) {
        if (response['status'] == "success") {
          saveConnectionSettings();
          update();
          //"33": "معلومات الاتصال",
          // "34": "تم الاتصال بنجاح",
          // "63": "موافق",
          await showMessage("33".tr, "34".tr, "63".tr);
          controller.changePage(0);
        } else {
          //"33": "معلومات الاتصال",
          // "35": "فشل الاتصال بقاعدة البيانات يرجى التاكد من بيانات الاتصال",
          // "63": "موافق",
          showMessage("33".tr, "35".tr, "63".tr);
          statusRequest = StatusRequest.failure;
          update();
        }
      } else if (statusRequest == StatusRequest.offlinefailure) {
        statusRequest = StatusRequest.none;
        //"33": "معلومات الاتصال",
        // "109": "أنت غير متصل بالإنترنت. تحقق من اتصالك.",
        // "63": "موافق",
        showMessage("33".tr, "109".tr, "63".tr);
        update();
      } else if (statusRequest == StatusRequest.timeOutException) {
        //"33": "معلومات الاتصال",
        // "108":"انتهت مهلة الاتصال....! حاول مرة أخرى",
        // "63": "موافق",
        showMessage("33".tr, "108".tr, "63".tr);
        update();
      }
    }
    // update();
  }

  saveConnectionSettings() {
    myServices.sharedPreferences.setString("serverLink", serverLink.text);
    myServices.sharedPreferences.setString("dbName", dbName.text);
    myServices.sharedPreferences.setString("dbUsername", dbUsername.text);
    myServices.sharedPreferences.setString("dbPassword", dbPassword.text);
    myServices.sharedPreferences.setInt("mainScreenIndex", 0);
  }

  showPassword() {
    isShow = !isShow;
    update();
  }

  @override
  void onInit() {
    String? sharedPrefServerLink =
        myServices.sharedPreferences.getString("serverLink");
    String? sharedPrefDbName = myServices.sharedPreferences.getString("dbName");
    String? sharedPrefDbUsername =
        myServices.sharedPreferences.getString("dbUsername");
    String? sharedPrefDbPassword =
        myServices.sharedPreferences.getString("dbPassword");
    serverLink = TextEditingController();
    dbName = TextEditingController();
    dbUsername = TextEditingController();
    dbPassword = TextEditingController();
    if (sharedPrefServerLink != null) {
      serverLink.text = sharedPrefServerLink;
    }
    if (sharedPrefDbName != null) {
      dbName.text = sharedPrefDbName;
    }
    if (sharedPrefDbUsername != null) {
      dbUsername.text = sharedPrefDbUsername;
    }
    if (sharedPrefDbPassword != null) {
      dbPassword.text = sharedPrefDbPassword;
    }
    super.onInit();
  }

  @override
  void dispose() {
    serverLink.dispose();
    dbName.dispose();
    dbUsername.dispose();
    dbPassword.dispose();
    super.dispose();
  }
}
