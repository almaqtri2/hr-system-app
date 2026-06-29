import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/core/constant/color.dart';
import '../../../controller/permission_request_controller.dart';

class CustomDropdownMenu extends StatelessWidget {
  final String labelText;
  final String columnValue;
  final String labelValue;
  final List dropdownMenuEntries;
  final void Function(String?)? onSelected;

  const CustomDropdownMenu({
    super.key,
    required this.labelText,
    required this.dropdownMenuEntries,
    required this.columnValue,
    required this.labelValue,
    this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    // فلترة العناصر التي تحتوي على قيم غير صالحة
    final safeEntries = dropdownMenuEntries.where((entry) {
      return entry[columnValue] != null && entry[labelValue] != null;
    }).toList();

    return GetBuilder<PermissionRequestController>(
      id: labelText,
      builder: (controller) {
        return DropdownMenu<String>(
          inputDecorationTheme: const InputDecorationTheme().copyWith(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 30),
            hoverColor: Colors.red,
          ),
          textStyle: const TextStyle(color: AppColor.black),
          menuStyle: MenuStyle(
            backgroundColor: WidgetStateProperty.all(AppColor.primaryColorLight),
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30.0),
              ),
            ),
          ),
          width: Get.width - 40,
          label: Container(
            margin: const EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              labelText,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
          dropdownMenuEntries: <DropdownMenuEntry<String>>[
            ...List.generate(
              safeEntries.length,
                  (index) {
                final value = safeEntries[index][columnValue]?.toString() ?? "";
                final label = safeEntries[index][labelValue]?.toString() ?? "";
                return DropdownMenuEntry<String>(
                  value: value,
                  label: label,
                  labelWidget: Text(
                    label,
                    style: const TextStyle(
                        color: AppColor.black, fontWeight: FontWeight.bold),
                  ),
                );
              },
            ),
          ],
          initialSelection: safeEntries.isNotEmpty
              ? safeEntries[0][columnValue]?.toString() ?? ""
              : "",
          onSelected: onSelected,
        );
      },
    );
  }
}
