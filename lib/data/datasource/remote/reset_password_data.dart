import 'package:bsys_hr_app/core/class/crud.dart';
import 'package:bsys_hr_app/core/services/services.dart';
import 'package:get/get.dart';
import '../../../linkapi.dart';

class ResetPasswordData {
  MyServices myServices = Get.find();
  Crud crud;
  ResetPasswordData(this.crud);

  chechEmail(String email) async {
    var response = await crud.postData(AppApiLinkes.checkEmail, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "userNo": myServices.sharedPreferences.getString("userID"),
      "email": email,
    });
    return response.fold((l) => l, (r) => r);
  }

  checkVerfiyCode(String verfiyCode) async {
    var response = await crud.postData(AppApiLinkes.checkVerfiyCode, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "userNo": myServices.sharedPreferences.getString("userID"),
      "verfiyCode": verfiyCode,
    });
    return response.fold((l) => l, (r) => r);
  }

  reSendVerfiyCode() async {
    var response = await crud.postData(AppApiLinkes.reSendCode, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "userNo": myServices.sharedPreferences.getString("userID"),
      "email": myServices.sharedPreferences.getString("email"),
    });
    return response.fold((l) => l, (r) => r);
  }

  resetPass(String pass) async {
    var response = await crud.postData(AppApiLinkes.resetPass, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "userNo": myServices.sharedPreferences.getString("userID"),
      "pass": pass,
    });
    return response.fold((l) => l, (r) => r);
  }
}
