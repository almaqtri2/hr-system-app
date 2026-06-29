import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/core/constant/routes.dart';

import '../services/services.dart';

class AppMiddleWare extends GetMiddleware {
  @override
  int? get priority => 1;

  MyServices myServices = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    if (myServices.sharedPreferences.getString("lang") != null) {
      return const RouteSettings(name: AppRoute.loginAndServerSetting);
    } else {
      return null;
    }
  }
}
