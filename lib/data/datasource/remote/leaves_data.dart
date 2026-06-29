import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';

import '../../../core/class/crud.dart';
import '../../../core/services/services.dart';
import '../../../linkapi.dart';

class LeavesData {
  MyServices myServices = Get.find();
  Crud crud;
  LeavesData(this.crud);
  final currentDate =
      Jiffy.parse(DateTime.now().toString(), pattern: 'yyyy-MM-dd HH:mm:ss');

  getEmpLeavesBalanceRptData() async {
    var response = await crud.postData(AppApiLinkes.empLeavesBalanceRptData, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "empno": myServices.sharedPreferences.getString("empID"),
    });
    return response.fold((l) => l, (r) => r);
  }

  getLeavesData() async {
    var response = await crud.postData(AppApiLinkes.leavesTypes, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "empno": myServices.sharedPreferences.getString("empID"),
      // "empno": "000002",
    });
    return response.fold((l) => l, (r) => r);
  }

  addLeaves(
    String fromdate,
    String todate,
    String vacTypeNo,
    String vacShIdx,
    String vacNote,
    String isHalfDay,
    String empWrkID,
    String vacTypeName,
  ) async {
    var response = await crud.postData(AppApiLinkes.addLeave, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "empno": myServices.sharedPreferences.getString("empID"),
      "fromdate": fromdate,
      "todate": todate,
      "vacTypeNo": vacTypeNo,
      "vacShIdx": vacShIdx,
      "vacNote": vacNote,
      "isHalfDay": isHalfDay,
      "empWrkID": empWrkID,
      "userID": myServices.sharedPreferences.getString("userID"),
      "vacTypeName": vacTypeName,

      // "empno": "000002",
    });
    return response.fold((l) => l, (r) => r);
  }

  editLeaves(
    String fromdate,
    String todate,
    String vacTypeNo,
    String vacShIdx,
    String vacNote,
    String isHalfDay,
    String empWrkID,
    String vacTypeName,
    String transID,
  ) async {
    var response = await crud.postData(AppApiLinkes.editLeave, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "empno": myServices.sharedPreferences.getString("empID"),
      "fromdate": fromdate,
      "todate": todate,
      "vacTypeNo": vacTypeNo,
      "vacShIdx": vacShIdx,
      "vacNote": vacNote,
      "isHalfDay": isHalfDay,
      "empWrkID": empWrkID,
      "userID": myServices.sharedPreferences.getString("userID"),
      "vacTypeName": vacTypeName,
      "transID": transID
      // "empno": "000002",
    });
    return response.fold((l) => l, (r) => r);
  }

  getEmpLeavesRequestRptData(String? fromDate, String? toDate) async {
    var response = await crud.postData(AppApiLinkes.empLeaveRequestRptData, {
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

  getEmpLeavesRptData(String? fromDate, String? toDate) async {
    var response = await crud.postData(AppApiLinkes.empLeavesRptData, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "empno": myServices.sharedPreferences.getString("empID"),
      // "empno": "5938568109",
      "fromDate": fromDate ??
          currentDate.startOf(Unit.month).format(pattern: 'yyyy-MM-dd'),
      "toDate":
          toDate ?? currentDate.endOf(Unit.month).format(pattern: 'yyyy-MM-dd'),
    });
    return response.fold((l) => l, (r) => r);
  }

  deleteLeavesRequest(String? transID) async {
    var response = await crud.postData(AppApiLinkes.deleteEmpLeavesRequest, {
      "servername": myServices.sharedPreferences.getString("serverLink"),
      "dbname": myServices.sharedPreferences.getString("dbName"),
      "dbusername": myServices.sharedPreferences.getString("dbUsername"),
      "dbpass": myServices.sharedPreferences.getString("dbPassword"),
      "transID": transID,
    });
    return response.fold((l) => l, (r) => r);
  }
}
