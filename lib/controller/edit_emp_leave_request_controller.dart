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
import '../data/model/emp_leaves_rpt.dart';
import 'emp_leaves_request_rpt_controller.dart';

class EditEmpLeaveRequestController extends GetxController {
  MyServices myServices = Get.find();

  // تهيئة جميع ال Controllers مباشرة لتجنب late initialization
  TextEditingController fromDate = TextEditingController();
  TextEditingController toDate = TextEditingController();
  TextEditingController leaveNotes = TextEditingController();
  TextEditingController empWorkerNo = TextEditingController();
  TextEditingController empWorkerName = TextEditingController();

  late EmpLeavesRptModel empLeaveData;
  StatusRequest statusRequest = StatusRequest.none;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  LeavesData leavesData = LeavesData(Get.find());

  String leaveBalance = "0";
  String vacTypeName = "";
  String initialSelection = "";
  String leaveTypeDropdownValue = "";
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
    super.onInit();
    await initialData();
    debugPrint("onInit");
  }

  @override
  void dispose() {
    fromDate.dispose();
    toDate.dispose();
    leaveNotes.dispose();
    empWorkerNo.dispose();
    empWorkerName.dispose();
    empWorkerData.clear();
    leavesTypesData.clear();
    super.dispose();
  }

  Future<void> initialData() async {
    isBakeHome = Get.arguments["isBakeHome"] ?? false;
    empLeaveData = Get.arguments["empLeavesData"];

    isHalfDay = false;

    fromDate.text = formatDate(empLeaveData.startDate?.toString());
    toDate.text = formatDate(empLeaveData.endDate?.toString());
    leaveNotes.text = empLeaveData.vacNote?.toString() ?? "";
    empWorkerNo.text = empLeaveData.empWorkerNo?.toString().trim() ?? "";

    await getData();

    empNoOnSubmit(["empNo"]);
    leaveTypeOnSelected(empLeaveData.vacTypeNo?.toString().trim() ?? "",
        ["79".tr, "leaveBalanceText"]);

    isHalfDay = empLeaveData.isHAlfDay?.toString().trim() != "0";
    halfDayGroupVal = empLeaveData.throwWhatShift?.toString() ?? "1";
    isHalfDayOnChange(isHalfDay, ["isHalfDayChange"]);
  }

  Future<void> getData() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await leavesData.getLeavesData();
    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['status'] == "success") {
        if (response['data']['leavesData'] != null) {
          leavesTypesData.addAll(response['data']['leavesData']);
          for (var lvsBalance in response['data']['leavesData']) {
            leavesBalance[lvsBalance['VNO']] = lvsBalance['leaveBalance'].toString();
            leavesTypeName[lvsBalance['VNO']] =
            "${lvsBalance['nameA']};${lvsBalance['nameE']}";
          }
          leaveBalance =
              leavesBalance[response['data']['leavesData'][0]['VNO']] ?? "0";
          vacTypeName =
              leavesTypeName[response['data']['leavesData'][0]['VNO']] ?? "";
        }

        for (var empWorker in response['data']['empWorkersData'] ?? []) {
          empWorkerData[empWorker['empNo']] =
          "${empWorker['empNameA']};${empWorker['empNameE']}";
        }
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return "";
    try {
      return DateFormat("yyyy-MM-dd").format(DateTime.parse(date));
    } catch (_) {
      return "";
    }
  }

  void leaveTypeOnSelected(String? value, List<Object>? updateid) {
    leaveTypeDropdownValue = value ?? "";
    initialSelection = leaveTypeDropdownValue;
    leaveBalance = leavesBalance[leaveTypeDropdownValue].toString();
    vacTypeName = leavesTypeName[leaveTypeDropdownValue].toString();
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
    if (empWorkerData[empNoKey] != null) {
      var names = empWorkerData[empNoKey].split(';');
      empWorkerName.text = translateDatabase(names[0], names[1]);
    }
    update(updateid ?? []);
  }

  Future<void> applay() async {
    if (leavesTypesData.isEmpty) {
      showMessage("20".tr, "104".tr, "63".tr);
      return;
    }

    if (leaveTypeDropdownValue.isEmpty && leavesTypesData.isNotEmpty) {
      leaveTypeDropdownValue = leavesTypesData[0]["VNO"];
    }

    empNoOnSubmit(["empNo"]);

    var formData = formstate.currentState;
    if (formData != null && formData.validate()) {
      if (empWorkerName.text.isEmpty) {
        showMessage("20".tr, "103".tr, "63".tr);
        return;
      }

      statusRequest = StatusRequest.loading;
      update();

      var response = await leavesData.editLeaves(
        fromDate.text,
        toDate.text,
        leaveTypeDropdownValue.trim(),
        isHalfDay ? halfDayGroupVal : "0",
        leaveNotes.text.trim(),
        "$isHalfDay",
        empWorkerNo.text,
        vacTypeName,
        empLeaveData.transID.toString(),
      );

      statusRequest = handlingData(response);

      if (statusRequest == StatusRequest.success) {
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
            middleTextStyle: const TextStyle(color: AppColor.black, fontSize: 16),
            onConfirm: () => Get.back(),
          );

          if (!isBakeHome) {
            EmpLeavesRequestRptController c = Get.find();
            c.getData(null, null);
          }

          Get.back();
        } else {
          statusRequest = StatusRequest.failure;
          showMessage(
            "20".tr,
            translateDatabase(
              (response['message'].split(';').length > 1
                  ? response['message'].split(';')[1]
                  : response['message']),
              (response['message'].split(';').first),
            ),
            "63".tr,
          );
        }
      }
    }
  }
}
