import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/emp_data_controller.dart';
import 'package:bsys_hr_app/core/constant/routes.dart';

import '../core/class/statusrequest.dart';
import '../core/functions/handlingdata.dart';
import '../core/functions/show_message.dart';
import '../core/services/services.dart';
import '../data/datasource/remote/connection_setting_data.dart';
import '../data/datasource/remote/login_data.dart';
import 'loginandconsetting_controller.dart';

class LoginController extends GetxController {
  StatusRequest statusRequest = StatusRequest.none;
  MyServices myServices = Get.find();
  late EmpDataController empDataController;
  late TextEditingController userName;
  late TextEditingController password;
  late String? serverLink, dbName, dbUsername, dbPassword;
  bool isShow = true;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  ConnectionSettingData connectionSettingData =
      ConnectionSettingData(Get.find());
  LoginData loginData = LoginData(Get.find());
  LoginAndConnSettingMainScreenController controller = (Get.find());

  List empData = [];

  testConnect() async {
    var formData = formstate.currentState;
    getConnectionSettings();
    if (serverLink == null ||
        dbName == null ||
        dbUsername == null ||
        dbPassword == null) {
      // "100": "خطأ....!",
      // "35": "فشل الاتصال بقاعدة البيانات يرجى التاكد من بيانات الاتصال",
      // "63": "موافق",
      await showMessage("100".tr, "35".tr, "63".tr);
      controller.changePage(1);
    } else if (formData!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await connectionSettingData.postData(serverLink.toString(),
          dbName.toString(), dbUsername.toString(), dbPassword.toString());
      statusRequest = handlingData(response);
      if (statusRequest == StatusRequest.offlinefailure) {
        statusRequest = StatusRequest.none;
        //"33": "معلومات الاتصال",
        // "109": "أنت غير متصل بالإنترنت. تحقق من اتصالك.",
        // "63": "موافق",
        showMessage("33".tr, "109".tr, "63".tr);
        update();
      }
      if (statusRequest == StatusRequest.success) {
        if (response['status'] == "success") {
          login();
        } else {
          // "100": "خطأ....!",
          // "35": "فشل الاتصال بقاعدة البيانات يرجى التاكد من بيانات الاتصال",
          // "63": "موافق",
          showMessage("100".tr, "35".tr, "63".tr);
          statusRequest = StatusRequest.failure;
          update();
        }
      }
      if (statusRequest == StatusRequest.timeOutException) {
        //"33": "معلومات الاتصال",
        // "108":"انتهت مهلة الاتصال....! حاول مرة أخرى",
        // "63": "موافق",
        showMessage("33".tr, "108".tr, "63".tr);
        update();
      }
    }
    // update();
  }

  login() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await loginData.postData(
        serverLink.toString(),
        dbName.toString(),
        dbUsername.toString(),
        dbPassword.toString(),
        userName.text,
        password.text);
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == "success") {
        myServices.sharedPreferences.setString("username", userName.text);
        myServices.sharedPreferences.setString(
            "email", response['data']['userData'][0]['EMail'].toString());
        myServices.sharedPreferences.setString("userID",
            response['data']['userData'][0]['TA_USR_NO'].toString().trim());
        myServices.sharedPreferences.setString("empID",
            response['data']['empData'][0]['TA_EMPD_EMPNO'].toString().trim());
        myServices.sharedPreferences.setString(
            "empName",
            response['data']['empData'][0]['TA_EMPD_EMPNAMEA']
                .toString()
                .trim());
        myServices.sharedPreferences.setString(
            "empNameE",
            response['data']['empData'][0]['TA_EMPD_EMPNAMEE']
                .toString()
                .trim());
        debugPrint(response.toString());
        empDataController.setEmployeeModelList(response['data']['empData']);
        // update();
        goToHome(empData);
      } else {
        if (response['message'].toString().trim() == "This user is inactive") {
          //"20": "تنبيه",
          //"37": "تم ايقاف هذا المستخدم يرجى التواصل مع الموارد البشرية لتفعيله",
          // "63": "موافق",
          showMessage("20".tr, "37".tr, "63".tr);
        } else if (response['message'].toString().trim() ==
            "This user does not exist") {
          // "100":"خطأ....!",
          //"36":"اسم المستخدم أو كلمة المرور غير صحيحة.! حاول مرة أخرى",
          // "63": "موافق",
          showMessage("100".tr, "36".tr, "63".tr);
        } else if (response['message'].toString().trim() ==
            "This employee is inactive") {
          //"20": "تنبيه",
          //"38":"تم إيقاف الموظف الرتبط بهذا المستخدم. برجاء التواصل مع الموارد البشرية لتفعيله",
          // "63": "موافق",
          showMessage("20".tr, "38".tr, "63".tr);
        } else {
          //"20": "تنبيه",
          //"39": "لا يوجد موظف مرتبط بهذا المستخدم",
          // "63": "موافق",
          showMessage("20".tr, "39".tr, "63".tr);
        }
        statusRequest = StatusRequest.failure;
        update();
      }
    }
  }

  getConnectionSettings() {
    serverLink = myServices.sharedPreferences.getString("serverLink");
    dbName = myServices.sharedPreferences.getString("dbName");
    dbUsername = myServices.sharedPreferences.getString("dbUsername");
    dbPassword = myServices.sharedPreferences.getString("dbPassword");
  }

  showPassword() {
    isShow = !isShow;
    update();
  }

  @override
  void onInit() async {
    empDataController = Get.put(EmpDataController(), permanent: true);
    userName = TextEditingController(
        text: myServices.sharedPreferences.getString("username"));
    password = TextEditingController();
    getConnectionSettings();
    super.onInit();
  }

  goToHome(List empData) {
    Get.offNamed(AppRoute.home);
  }

  @override
  void dispose() {
    userName.dispose();
    password.dispose();
    super.dispose();
  }
}
