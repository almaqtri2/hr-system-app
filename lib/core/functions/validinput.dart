import 'package:get/get_utils/get_utils.dart';

// validInput(String val, int min, int max, String type) {
validInput(String val, int min, int max) {
  // if (type == "username") {
  //   if (!GetUtils.isUsername(val)) {
  //     return "10".tr;
  //   }
  // }
  // if (type == "password") {
  //   if (!GetUtils.isPassport(val)) {
  //     return "11".tr;
  //   }
  // }
  String str13 = "13".tr;
  String str14 = "14".tr;
  if (val.isEmpty) {
    return "12".tr;
  }
  if (val.length < min) {
    return "$str13  $min";
  }
  if (val.length > max) {
    return "$str14  $max";
  }
}
