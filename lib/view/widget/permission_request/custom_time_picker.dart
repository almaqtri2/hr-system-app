import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/permission_request_controller.dart';
import '../../../core/constant/color.dart';

class CustomTimePicker extends StatelessWidget {
  final TextEditingController? timePickerController;
  final String labelText;
  final void Function()? onTap;
  final bool? isFromTime;
  const CustomTimePicker(
      {super.key,
      required this.timePickerController,
      required this.labelText,
      this.onTap,
      this.isFromTime});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PermissionRequestController>(
      id: labelText,
      builder: (controller) => TextFormField(
        controller: timePickerController,
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          labelStyle: Theme.of(context).textTheme.labelLarge,
          label: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(labelText),
          ),
          suffixIconColor: AppColor.gray,
          suffixIcon: InkWell(
            onTap: onTap,
            child: const Icon(
              Icons.watch_later_outlined,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide:
                const BorderSide(color: AppColor.primaryColor, width: 3.0),
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        style: const TextStyle(color: AppColor.black),
        cursorColor: AppColor.primaryColor,
        readOnly: true,
        enabled: isFromTime == null || isFromTime == true
            ? controller.checkMovementTypeForFromTime == true
                ? true
                : false
            : controller.checkMovementTypeForToTime == true
                ? true
                : false,
      ),
    );
  }
}
