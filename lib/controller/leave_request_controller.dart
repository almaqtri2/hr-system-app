import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:bsys_hr_app/data/datasource/remote/leaves_data.dart';

import '../core/class/statusrequest.dart';
import '../core/constant/color.dart';
import '../core/functions/handlingdata.dart';
import '../core/functions/show_message.dart';
import '../core/functions/translate_database.dart';
import '../core/services/services.dart';
import 'emp_leaves_request_rpt_controller.dart';

class LeaveRequestController extends GetxController {
  MyServices myServices = Get.find();
  late TextEditingController fromDate;
  late TextEditingController toDate;
  late TextEditingController leaveNotes;
  late TextEditingController empWorkerNo;
  late TextEditingController empWorkerName;
  late StatusRequest statusRequest = StatusRequest.none;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  LeavesData leavesData = LeavesData(Get.find());
  String leaveBalance = "0";
  String vacTypeName = "";
  late String leaveTypeDropdownValue = "";
  Map<String, dynamic> leavesBalance = <String, dynamic>{};
  Map<String, dynamic> leavesTypeName = <String, dynamic>{};
  Map<String, dynamic> empWorkerData = <String, dynamic>{};
  List leavesTypesData = [];

  var selectedFromDate = DateTime.now();
  var selectedToDate = DateTime.now();
  String halfDayGroupVal = "1";
  late bool isBakeHome;
  late bool isHalfDay;

  @override
  Future<void> onInit() async {
    await initialData();
    super.onInit();
  }

  @override
  void dispose() {
    fromDate.dispose();
    toDate.dispose();
    empWorkerData.clear();
    leavesTypesData.clear();
    super.dispose();
  }

  initialData() async {
    isBakeHome = Get.arguments["isBakeHome"] ?? false;
    isHalfDay = false;
    fromDate = TextEditingController();
    toDate = TextEditingController();
    leaveNotes = TextEditingController();
    empWorkerNo = TextEditingController();
    empWorkerName = TextEditingController();
    fromDate.text =
        DateFormat("yyyy-MM-dd").format(selectedFromDate).toString();
    toDate.text = DateFormat("yyyy-MM-dd").format(selectedToDate).toString();
    await getData();
  }

  getData() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await leavesData.getLeavesData();
    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.timeOutException) {
      showMessage("100".tr, "108".tr, "63".tr);
    } else if (statusRequest == StatusRequest.success) {
      if (response['status'] == "success") {
        // معالجة leavesData
        var leavesDataList = response['data']['leavesData'];
        if (leavesDataList != null && leavesDataList is List) {
          leavesTypesData.clear();
          leavesTypesData.addAll(leavesDataList);

          for (var lvsBalance in leavesDataList) {
            if (lvsBalance is Map) {
              String vno = lvsBalance['VNO']?.toString() ?? "";
              leavesBalance[vno] = lvsBalance['leaveBalance']?.toString() ?? "0";
              leavesTypeName[vno] =
              "${lvsBalance['nameA'] ?? ""};${lvsBalance['nameE'] ?? ""}";
            }
          }

          if (leavesDataList.isNotEmpty && leavesDataList[0] is Map) {
            String firstVno = leavesDataList[0]['VNO']?.toString() ?? "";
            leaveBalance = leavesBalance[firstVno] ?? "0";
            vacTypeName = leavesTypeName[firstVno] ?? "";
          }
        }

        // معالجة empWorkersData
        var empWorkers = response['data']['empWorkersData'];
        if (empWorkers != null && empWorkers is List) {
          empWorkerData.clear();
          for (var empWorker in empWorkers) {
            if (empWorker is Map) {
              String empNo = empWorker['empNo']?.toString() ?? "";
              empWorkerData[empNo] =
              "${empWorker['empNameA'] ?? ""};${empWorker['empNameE'] ?? ""}";
            }
          }
        }
      } else {
        statusRequest = StatusRequest.failure;
      }
    }

    update();
  }

  void leaveTypeOnSelected(String? value, List<Object>? updateid) {
    leaveTypeDropdownValue = value ?? "";
    leaveBalance = leavesBalance[leaveTypeDropdownValue] ?? "0";
    vacTypeName = leavesTypeName[leaveTypeDropdownValue] ?? "";
    update(updateid ?? []);
  }

  void isHalfDayOnChange(bool? val, List<Object>? updateid) {
    isHalfDay = val ?? false;
    update(updateid ?? []);
  }

  void halfDayGroupValOnChange(String? val, List<Object>? updateid) {
    halfDayGroupVal = val ?? "1";
    update(updateid ?? []);
  }

  void empNoOnSubmit(List<Object>? updateid) {
    empWorkerName.text = "";
    String empNoKey = empWorkerNo.text.trim();
    if (empWorkerData.containsKey(empNoKey)) {
      var names = empWorkerData[empNoKey]?.toString().split(';') ?? [];
      empWorkerName.text = translateDatabase(
          names.isNotEmpty ? names[0] : "",
          names.length > 1 ? names[1] : "");
    }
    update(updateid ?? []);
  }

  void applay() async {
    if (leavesTypesData.isNotEmpty && leaveTypeDropdownValue.isEmpty) {
      var firstElement = leavesTypesData[0];
      if (firstElement is Map) {
        leaveTypeDropdownValue = firstElement['VNO']?.toString() ?? "";
      }
    }

    empNoOnSubmit(["empNo"]);

    if (leavesTypesData.isEmpty) {
      showMessage("20".tr, "104".tr, "63".tr);
      return;
    }

    var formData = formstate.currentState;
    if (formData != null && formData.validate()) {
      if (empWorkerName.text.isEmpty) {
        showMessage("20".tr, "103".tr, "63".tr);
        return;
      }

      statusRequest = StatusRequest.loading;
      update();

      var response = await leavesData.addLeaves(
          fromDate.text,
          toDate.text,
          leaveTypeDropdownValue.trim(),
          isHalfDay ? halfDayGroupVal : "0",
          leaveNotes.text.trim(),
          "$isHalfDay",
          empWorkerNo.text,
          vacTypeName);

      statusRequest = handlingData(response);

      if (statusRequest == StatusRequest.timeOutException) {
        showMessage("100".tr, "108".tr, "63".tr);
        update();
      } else if (statusRequest == StatusRequest.success) {
        if (response['status'] == "success") {
          await Get.defaultDialog(
              title: "101".tr,
              middleText: "70".tr,
              textConfirm: "63".tr,
              buttonColor: AppColor.primaryColor,
              backgroundColor: AppColor.primaryColorLight,
              radius: 20,
              titlePadding: const EdgeInsets.symmetric(vertical: 15),
              contentPadding:
              const EdgeInsets.only(bottom: 20, left: 10, right: 10),
              middleTextStyle:
              const TextStyle(color: AppColor.black, fontSize: 16),
              onConfirm: () {
                Get.back();
              });

          if (!isBakeHome) {
            EmpLeavesRequestRptController c = Get.find();
            c.getData(null, null);
          }

          Get.back();
        } else {
          statusRequest = StatusRequest.failure;
          var messages = response['message']?.toString().split(';') ?? [];
          String msgA = messages.isNotEmpty ? messages[0] : "";
          String msgB = messages.length > 1 ? messages[1] : "";
          showMessage("20".tr, translateDatabase(msgB, msgA), "63".tr);
        }
      }
    }
  }
}
