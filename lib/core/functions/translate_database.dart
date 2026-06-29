import 'package:get/get.dart';
import 'package:bsys_hr_app/core/services/services.dart';

translateDatabase(colAr, cloEn) {
  MyServices myServices = Get.find();
  if (myServices.sharedPreferences.getString("lang") == "ar") {
    return colAr;
  } else {
    return cloEn;
  }
}
