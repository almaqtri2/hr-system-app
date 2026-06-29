import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/emp_data_controller.dart';
import 'package:bsys_hr_app/core/services/services.dart';

import '../core/constant/routes.dart';
import '../core/localization/change_language.dart';

class HomeController extends GetxController {
  MyServices myServices = Get.find();
  ChangeLanguage langController = Get.find();
  late EmpDataController empDataController = Get.find();
  String? empName;
  String? empID;
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  initialData() async {
    empID = myServices.sharedPreferences.getString('empID');
  }

  goToPermissionRequest() {
    Get.toNamed(AppRoute.permissionRequest, arguments: {"isBakeHome": true});
  }

  goToLeaveRequest() {
    Get.toNamed(AppRoute.leaveRequest, arguments: {"isBakeHome": true});
  }

  goEmpPermissionsRpt() {
    Get.toNamed(AppRoute.empPermissionsRpt);
  }

  goEmpPermissionsRequestRpt() {
    Get.toNamed(AppRoute.empPermissionsRequestRpt);
  }

  goEmpLeavesRequestRpt() {
    Get.toNamed(AppRoute.empLeaveRequestRpt);
  }

  goEmpLeavesRpt() {
    Get.toNamed(AppRoute.empLeaveRpt);
  }

  goEmpLeavesBalanceRpt() {
    Get.toNamed(AppRoute.empLeavesBalanceRpt);
  }

  void closeDrawers() {
    if (scaffoldKey.currentState != null) {
      if (scaffoldKey.currentState!.isDrawerOpen) {
        scaffoldKey.currentState!.closeDrawer();
      } else if (scaffoldKey.currentState!.isEndDrawerOpen) {
        scaffoldKey.currentState!.closeEndDrawer();
      }
    }
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }
}
