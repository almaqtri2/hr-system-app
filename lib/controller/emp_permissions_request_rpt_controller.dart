import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../core/class/statusrequest.dart';
import '../core/constant/routes.dart';
import '../core/functions/handlingdata.dart';
import '../core/functions/show_message.dart';
import '../core/functions/translate_database.dart';
import '../core/services/services.dart';
import '../data/datasource/remote/permissions_data.dart';
import '../data/model/emp_permissions_rpt_model.dart';

class EmpPermissionsRequestRptController extends GetxController {
  MyServices myServices = Get.find();
  late TextEditingController fromDate;
  late TextEditingController toDate;
  late StatusRequest statusRequest = StatusRequest.none;
  List<EmpPermissionsRptModel> permissionsRptData = [];
  PermissionsData permissionsData = PermissionsData(Get.find());

  @override
  void onInit() async {
    fromDate = TextEditingController();
    toDate = TextEditingController();
    fromDate.text = DateFormat("yyyy-MM-dd").format(DateTime.now()).toString();
    toDate.text = DateFormat("yyyy-MM-dd").format(DateTime.now()).toString();
    await getData(null, null);
    super.onInit();
  }

  getData(String? fromDate, String? toDate) async {
    permissionsRptData.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await permissionsData.getEmpPermissionsRequestRptData(fromDate, toDate);
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.timeOutException) {
      // "100": "خطأ....!",
      // "108":"انتهت مهلة الاتصال....! حاول مرة أخرى",
      // "63": "موافق",
      showMessage("100".tr, "108".tr, "63".tr);
      update();
    } else if (statusRequest == StatusRequest.success) {
      if (response['status'] == "success") {
        List responseData = response['data'];
        permissionsRptData.addAll(
            responseData.map((e) => EmpPermissionsRptModel.fromJson(e)));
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
    update();
  }

  deletePermission(String? transID) async {
    statusRequest = StatusRequest.loading;
    var response = await permissionsData.deleteEmpPermissionsRequest(transID);
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == "success") {
        Get.back();
        // permissionsRptData.removeWhere((element) => element.perID.toString().trim()==transID.toString().trim());
        if (fromDate.text.isNotEmpty && toDate.text.isNotEmpty) {
          if (fromDate.text.trim() == toDate.text.trim()) {
            await getData(null, null);
          } else {
            await getData(fromDate.text, toDate.text);
          }
        }
        // "20": "تنبيه",
        // "105": "تم الحذف بنجاح",
        // "63": "موافق",
        await showMessage("20".tr, "105".tr, "63".tr);
        update();
      } else {
        if (response['message'] != null) {
          Get.back();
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

  String formatDate(DateTime date) {
    return DateFormat("yyyy-MM-dd").format(date).toString();
  }

  String formatTime(DateTime date) {
    return DateFormat("HH:mm:ss").format(date).toString();
  }

  goToPermissionRequest() {
    Get.toNamed(AppRoute.permissionRequest, arguments: {"isBakeHome": false});
  }
}
