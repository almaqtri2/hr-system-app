import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/core/constant/color.dart';
import '../../../controller/leave_request_controller.dart';

class CustomDropdownMenu extends StatelessWidget {
  final String labelText;
  final String columnValue;
  final String labelValue;
  final List dropdownMenuEntries;
  final void Function(String?)? onSelected;

  const CustomDropdownMenu(
      {super.key,
      required this.labelText,
      required this.dropdownMenuEntries,
      required this.columnValue,
      required this.labelValue,
      this.onSelected});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LeaveRequestController>(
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
          initialSelection: dropdownMenuEntries.isNotEmpty
              ? dropdownMenuEntries[0][columnValue]
              : "",
          onSelected: onSelected,
        );
      },
    );
  }
}
