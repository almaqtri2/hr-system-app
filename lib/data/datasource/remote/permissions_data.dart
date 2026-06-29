import 'package:get/get.dart';
import 'package:bsys_hr_app/core/class/crud.dart';
import 'package:bsys_hr_app/core/services/services.dart';
import 'package:jiffy/jiffy.dart';

import '../../../linkapi.dart';

class PermissionsData {
  MyServices myServices = Get.find();
  Crud crud;

  PermissionsData(this.crud);

  final currentDate =
  Jiffy.parse(DateTime.now().toString(), pattern: 'yyyy-MM-dd HH:mm:ss');

  getPermissionTypesData() async {
    var response = await crud.postData(AppApiLinkes.permissionTypes, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
    });
    return response.fold((l) => l, (r) => r);
  }

  getEmpPermissionsRptData(String? fromDate, String? toDate) async {
    var response = await crud.postData(AppApiLinkes.empPermissionsRptData, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "empno": myServices.sharedPreferences.getString("empID"),
      // "empno": "001020",
      "fromDate": fromDate ??
          currentDate.startOf(Unit.month).format(pattern: 'yyyy-MM-dd'),
      "toDate":
      toDate ?? currentDate.endOf(Unit.month).format(pattern: 'yyyy-MM-dd'),
    });
    return response.fold((l) => l, (r) => r);
  }

  getEmpPermissionsRequestRptData(String? fromDate, String? toDate) async {
    var response =
    await crud.postData(AppApiLinkes.empPermissionsRequestRptData, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "empno": myServices.sharedPreferences.getString("empID"),
      // "empno": "001020",
      "fromDate": fromDate ??
          currentDate.startOf(Unit.month).format(pattern: 'yyyy-MM-dd'),
      "toDate":
      toDate ?? currentDate.endOf(Unit.month).format(pattern: 'yyyy-MM-dd'),
    });
    return response.fold((l) => l, (r) => r);
  }

  deleteEmpPermissionsRequest(String? transID) async {
    var response =
    await crud.postData(AppApiLinkes.deleteEmpPermissionsRequest, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "transID": transID,
    });
    return response.fold((l) => l, (r) => r);
  }

  addPermission(String fromdate, String perTypeNo, String movementTypeNo,
      String perFromTime, String perToTime, String perNote) async {
    var response = await crud.postData(AppApiLinkes.addPermission, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "empno": myServices.sharedPreferences.getString("empID"),
      "fromdate": fromdate,
      "perTypeNo": perTypeNo,
      "perIndex": movementTypeNo,
      "perFromTime": perFromTime,
      "perToTime": perToTime,
      "perNote": perNote,
      "userID": myServices.sharedPreferences.getString("userID"),
    });
    return response.fold((l) => l, (r) => r);
  }

  editPermission(String fromdate, String perTypeNo, String movementTypeNo,
      String perFromTime, String perToTime, String perNote) async {
    var response = await crud.postData(AppApiLinkes.addPermission, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "empno": myServices.sharedPreferences.getString("empID"),
      "fromdate": fromdate,
      "perTypeNo": perTypeNo,
      "perIndex": movementTypeNo,
      "perFromTime": perFromTime,
      "perToTime": perToTime,
      "perNote": perNote,
      "userID": myServices.sharedPreferences.getString("userID"),
    });
    return response.fold((l) => l, (r) => r);
  }
}