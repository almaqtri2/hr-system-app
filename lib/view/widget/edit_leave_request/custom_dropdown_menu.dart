import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/edit_emp_leave_request_controller.dart';
import 'package:bsys_hr_app/core/constant/color.dart';

class CustomEditDropdownMenu extends StatelessWidget {
  final String labelText;
  final String columnValue;
  final String labelValue;
  final String initialSelection;
  final List dropdownMenuEntries;
  final void Function(String?)? onSelected;

  const CustomEditDropdownMenu(
      {super.key,
      required this.labelText,
      required this.dropdownMenuEntries,
      required this.columnValue,
      required this.labelValue,
      this.onSelected,
      required this.initialSelection});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EditEmpLeaveRequestController>(
      id: labelText,
      builder: (controller) {
        return DropdownMenu<String>(
          inputDecorationTheme: const InputDecorationTheme().copyWith(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 30),
          ),
          textStyle: const TextStyle(color: AppColor.black),
          menuStyle: MenuStyle(
            backgroundColor:
                WidgetStateProperty.all(AppColor.primaryColorLight),
            shape: WidgetStateProperty.all(RoundedRectangleBorder(
              side: const BorderSide(color: AppColor.primaryColorDark),
              borderRadius: BorderRadius.circular(30.0),
            )),
          ),
          width: Get.width - 40,
          label: Container(
            margin: const EdgeInsets.symmetric(horizontal: 15),
            child:
                Text(labelText, style: Theme.of(context).textTheme.labelLarge),
          ),
          dropdownMenuEntries: <DropdownMenuEntry<String>>[
            ...List.generate(
              dropdownMenuEntries.length,
              (index) => DropdownMenuEntry<String>(
                  value: dropdownMenuEntries.isNotEmpty
                      ? dropdownMenuEntries[index][columnValue]!
                      : "",
                  label: dropdownMenuEntries.isNotEmpty
                      ? dropdownMenuEntries[index][labelValue]
                      : "",
                  labelWidget: Text(
                    dropdownMenuEntries[index][labelValue],
                    style: Theme.of(context).textTheme.bodyLarge,
                  )),
            ),
          ],
          initialSelection:
              dropdownMenuEntries.isNotEmpty ? initialSelection : "",
          onSelected: onSelected,
        );
      },
    );
  }
}
