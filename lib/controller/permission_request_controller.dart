import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:bsys_hr_app/core/class/statusrequest.dart';
import '../core/constant/color.dart';
import '../core/functions/handlingdata.dart';
import '../core/functions/show_message.dart';
import '../core/functions/translate_database.dart';
import '../core/services/services.dart';
import '../data/datasource/remote/permissions_data.dart';
import 'emp_permissions_request_rpt_controller.dart';

class PermissionRequestController extends GetxController {
  // Controllers initialized immediately لتجنب LateInitializationError
  TextEditingController permissionDate = TextEditingController();
  TextEditingController fromTime = TextEditingController();
  TextEditingController toTime = TextEditingController();
  TextEditingController permissionNote = TextEditingController();

  // Services
  MyServices myServices = Get.find();
  PermissionsData permissionsData = PermissionsData(Get.find());

  // State
  StatusRequest statusRequest = StatusRequest.none;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  // Dropdown values
  String perTypeDropdownValue = "";
  String movementTypeDropdownValue = "";

  // Dropdown data maps
  Map<String, dynamic> permissionTypeName = {};
  Map<String, dynamic> movementTypeName = {};
  List permissionTypesData = [];
  List movementTypesData = [];

  // Flags
  bool checkMovementTypeForFromTime = false;
  bool checkMovementTypeForToTime = false;
  bool isBakeHome = false;

  // Selected date/time
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedFromTime = TimeOfDay.now();
  TimeOfDay selectedToTime = TimeOfDay.now();

  @override
  Future<void> onInit() async {
    await initialData();
    super.onInit();
  }

  @override
  void dispose() {
    permissionDate.dispose();
    fromTime.dispose();
    toTime.dispose();
    permissionNote.dispose();
    permissionTypesData.clear();
    movementTypesData.clear();
    permissionTypeName.clear();
    movementTypeName.clear();
    super.dispose();
  }

  /// Initialize controllers and fetch data
  Future<void> initialData() async {
    isBakeHome = Get.arguments?["isBakeHome"] ?? false;

    permissionDate.text =
        DateFormat("yyyy-MM-dd").format(selectedDate).toString();
    fromTime.text =
    "${selectedFromTime.hour.toString().padLeft(2, '0')}:${selectedFromTime.minute.toString().padLeft(2, '0')}:00";
    toTime.text =
    "${selectedToTime.hour.toString().padLeft(2, '0')}:${selectedToTime.minute.toString().padLeft(2, '0')}:00";
    permissionNote.text = "";

    checkMovementTypeForFromTime = false;
    checkMovementTypeForToTime = false;

    await getData();
  }

  /// Load permission data for editing
  void loadPermissionData(permission) {
    try {
      permissionDate.text = permission.perDate?.toString() ??
          DateFormat("yyyy-MM-dd").format(selectedDate).toString();
      fromTime.text = permission.perStart?.toString() ??
          "${selectedFromTime.hour.toString().padLeft(2, '0')}:${selectedFromTime.minute.toString().padLeft(2, '0')}:00";
      toTime.text = permission.perEnd?.toString() ??
          "${selectedToTime.hour.toString().padLeft(2, '0')}:${selectedToTime.minute.toString().padLeft(2, '0')}:00";
      permissionNote.text = permission.notes ?? "";
      perTypeDropdownValue = permission.perTypeID?.toString() ?? "";
      movementTypeDropdownValue = permission.movementTypeID?.toString() ?? "";

      changeTimeFieldEnabledStatus();
      update();
    } catch (e) {
      print("Error loading permission data: $e");
    }
  }

  /// Fetch permission and movement types from API
  Future<void> getData() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await permissionsData.getPermissionTypesData();
    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.timeOutException) {
      showMessage("100".tr, "108".tr, "63".tr);
    } else if (statusRequest == StatusRequest.success &&
        response['status'] == "success") {
      var data = response['data'];

      // معالجة أنواع الأذونات
      var perms = data['permissionsTypes'];
      if (perms != null && perms is List) {
        permissionTypesData.clear();
        permissionTypesData.addAll(perms);

        for (var p in perms) {
          if (p is Map) {
            String id = p['PermTypeID']?.toString() ?? "";
            String nameA = p['PermName'] ?? "";
            String nameE = p['PermEngName'] ?? "";
            permissionTypeName[id] = "$nameA;$nameE";
          }
        }

        if (permissionTypesData.isNotEmpty &&
            permissionTypesData[0] is Map) {
          perTypeDropdownValue =
              permissionTypesData[0]['PermTypeID']?.toString() ?? "";
        }
      }

      // معالجة أنواع الحركة
      var moves = data['movementsTypes'];
      if (moves != null && moves is List) {
        movementTypesData.clear();
        movementTypesData.addAll(moves);

        for (var m in moves) {
          if (m is Map) {
            String id = m['TA_TYPE_ID']?.toString() ?? "";
            String nameA = m['TA_TYPE_NAME'] ?? "";
            String nameE = m['TA_TYPE_ENGNAME'] ?? "";
            movementTypeName[id] = "$nameA;$nameE";
          }
        }

        if (movementTypesData.isNotEmpty &&
            movementTypesData[0] is Map) {
          movementTypeDropdownValue =
              movementTypesData[0]['TA_TYPE_ID']?.toString() ?? "";
        }
      }

      changeTimeFieldEnabledStatus();
    } else {
      statusRequest = StatusRequest.failure;
    }

    update();
  }

  /// Handle permission type selection
  void perTypeOnSelected(String? value, List<Object>? updateid) {
    perTypeDropdownValue = value ?? "";
    update(updateid ?? []);
  }

  /// Handle movement type selection
  void movementTypeOnSelected(String? value, List<Object>? updateid) {
    movementTypeDropdownValue = value ?? "";
    changeTimeFieldEnabledStatus();
    update(updateid ?? []);
  }

  /// Enable/disable time fields based on movement type
  void changeTimeFieldEnabledStatus() {
    int val = int.tryParse(movementTypeDropdownValue) ?? -1;
    checkMovementTypeForFromTime = (val == 0 || val == 12 || val == 22);
    checkMovementTypeForToTime = (val == 0 || val == 11 || val == 21);
  }

  /// Show time picker
  Future<void> chooseTime(TimeOfDay initialTime,
      TextEditingController controller, String? updateid) async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: Get.context!,
      initialTime: initialTime,
    );

    if (pickedTime != null && pickedTime != initialTime) {
      controller.text =
      "${pickedTime.hour.toString().padLeft(2, '0')}:${pickedTime.minute.toString().padLeft(2, '0')}:00";
      update(updateid != null ? [updateid] : []);
    }
  }

  /// Submit permission request
  Future<void> applay() async {
    if (permissionTypesData.isNotEmpty && perTypeDropdownValue.isEmpty) {
      var first = permissionTypesData[0];
      if (first is Map) {
        perTypeDropdownValue = first['PermTypeID']?.toString() ?? "";
      }
    }

    if (movementTypesData.isNotEmpty && movementTypeDropdownValue.isEmpty) {
      var first = movementTypesData[0];
      if (first is Map) {
        movementTypeDropdownValue = first['TA_TYPE_ID']?.toString() ?? "";
      }
    }

    if (permissionTypesData.isEmpty || movementTypesData.isEmpty) {
      showMessage("20".tr, "104".tr, "63".tr);
      return;
    }

    String fromTimeToSend = fromTime.text;
    int moveVal = int.tryParse(movementTypeDropdownValue) ?? 0;
    if (moveVal == 11 || moveVal == 21) {
      fromTimeToSend = toTime.text;
    }

    var formData = formstate.currentState;
    if (formData != null && formData.validate()) {
      statusRequest = StatusRequest.loading;
      update();

      var response = await permissionsData.addPermission(
          permissionDate.text,
          perTypeDropdownValue.trim(),
          movementTypeDropdownValue.trim(),
          fromTimeToSend,
          toTime.text,
          permissionNote.text.trim());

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
            EmpPermissionsRequestRptController c = Get.find();
            c.getData(null, null);
          }

          Get.back();
        } else {
          statusRequest = StatusRequest.failure;
          var messages = response['message']?.toString().split(';') ?? [];
          String msgA = messages.isNotEmpty ? messages[0] : "";
          String msgB = messages.length > 1 ? messages[1] : "";
          showMessage("102".tr, translateDatabase(msgB, msgA), "63".tr);
        }
      }
    }
  }
}
