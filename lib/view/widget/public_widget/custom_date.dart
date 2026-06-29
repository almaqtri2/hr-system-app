import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constant/color.dart';
import '../../../controller/date_controller.dart';

class CustomDate extends StatelessWidget {
  final TextEditingController dateController;
  final String? helpText;
  final bool? isLeave;
  const CustomDate(
      {super.key, required this.dateController, this.helpText, this.isLeave});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DateController>(builder: (controller) {
      controller.isLeave = isLeave;
      return TextFormField(
        onTap: () => controller.chooseDate(
            helpText,
            "62".tr, //"62": "إلغاء"
            '63'.tr, //"63": "موافق"
            "64".tr, //"64": "أدخل نطاقًا زمنيًا صالحًا"
            "64".tr,
            'Month/Day/Year',
            dateController.text.isNotEmpty
                ? DateTime.parse(dateController.text)
                : DateTime.now(),
            dateController),
        controller: dateController,
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          labelStyle: Theme.of(context).textTheme.labelLarge,
          label: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(helpText!),
          ),
          suffixIconColor: AppColor.gray,
          suffixIcon: InkWell(
            onTap: () => controller.chooseDate(
                helpText,
                "62".tr, //"62": "إلغاء"
                '63'.tr, //"63": "موافق"
                "64".tr, //"64": "أدخل نطاقًا زمنيًا صالحًا"
                "64".tr,
                'Month/Day/Year',
                dateController.text.isNotEmpty
                    ? DateTime.parse(dateController.text)
                    : DateTime.now(),
                dateController),
            child: const Icon(
              Icons.calendar_today,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide:
                const BorderSide(color: AppColor.primaryColor, width: 1.0),
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        style: const TextStyle(color: AppColor.black),
        cursorColor: AppColor.primaryColor,
        readOnly: true,
      );
    });
  }
}
