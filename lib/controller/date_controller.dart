import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DateController extends GetxController {
  late TextEditingController permissionDate;
  var selectedDate = DateTime.now();
  bool? isLeave;
  chooseDate(
      String? helpText,
      String? cancelText,
      String? confirmText,
      String? errorFormatText,
      String? errorInvalidText,
      String? fieldHintText,
      DateTime initialDate,
      TextEditingController controller) async {
    DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
      helpText: helpText,
      cancelText: cancelText,
      confirmText: confirmText,
      errorFormatText: errorFormatText,
      errorInvalidText: errorInvalidText,
      fieldHintText: fieldHintText,
      selectableDayPredicate: disableDate,
    );
    if (pickedDate != null && pickedDate != initialDate) {
      initialDate = pickedDate;
      selectedDate = pickedDate;
      controller.text =
          DateFormat("yyyy-MM-dd").format(selectedDate).toString();
      update();
    }
  }

  bool disableDate(DateTime day) {
    isLeave ?? false;
    if (day.isBefore(DateTime.now()
        .add(Duration(days: isLeave != null && isLeave == true ? 60 : 0)))) {
      return true;
    }
    return false;
  }
}
