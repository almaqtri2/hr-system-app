import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/emp_data_controller.dart';
import 'package:bsys_hr_app/controller/permission_request_controller.dart';
import '../../controller/date_controller.dart';
import '../widget/public_widget/custom_button.dart';
import '../widget/public_widget/custom_date.dart';
import '../widget/public_widget/customtextformfield.dart';
import '../widget/public_widget/handlingdataview.dart';
import '../../core/functions/translate_database.dart';
import '../../core/functions/validinput.dart';
import '../widget/permission_request/custom_dropdown_menu.dart';
import '../widget/permission_request/custom_time_picker.dart';
import '../widget/public_widget/emp_data.dart';

class PermissionRequest extends StatelessWidget {
  const PermissionRequest({super.key});
  @override
  Widget build(BuildContext context) {
    Get.put(PermissionRequestController());
    Get.put(DateController());
    return Scaffold(
        appBar: AppBar(
          //"48": "طلب إذن",
          title: Text("48".tr),
        ),
        body: GetBuilder<PermissionRequestController>(builder: (controller) {
          debugPrint("PermissionRequestController");

          return HandlingDataRequest(
            statusRequest: controller.statusRequest,
            widget: ListView(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              children: [
                GetBuilder<PermissionRequestController>(builder: (controller) {
                  EmpDataController empDataController = Get.find();
                  return EmpData(
                    empID: empDataController.employeeModel[0].empNo!.trim(),
                    empName: translateDatabase(
                        empDataController.employeeModel[0].empNameA!.trim(),
                        empDataController.employeeModel[0].empNameE!.trim()),
                  );
                }),
                const SizedBox(
                  height: 30,
                ),
                CustomDropdownMenu(
                  //"59": "نوع الإذن",
                  labelText: "59".tr,
                  dropdownMenuEntries: controller.permissionTypesData,
                  columnValue: "PermTypeID",
                  labelValue: translateDatabase("PermName", "PermEngName"),
                  onSelected: (String? value) {
                    controller.perTypeOnSelected(value, ["59".tr]);
                  },
                ),
                const SizedBox(height: 30),
                CustomDropdownMenu(
                  //"60": "نوع الحركة",
                  //"65": "بداية الإذن",
                  // "66": "نهاية الإذن",
                  labelText: "60".tr,
                  dropdownMenuEntries: controller.movementTypesData,
                  columnValue: "TA_TYPE_ID",
                  labelValue:
                      translateDatabase("TA_TYPE_NAME", "TA_TYPE_ENGNAME"),
                  onSelected: (String? value) {
                    controller.movementTypeOnSelected(
                        value, ["60".tr, "65".tr, "66".tr]);
                  },
                ),
                const SizedBox(height: 30),
                CustomDate(
                    dateController: controller.permissionDate,
                    // "61": "تأريخ الإذن",
                    helpText: "61".tr),
                const SizedBox(height: 30),
                CustomTimePicker(
                    timePickerController: controller.fromTime,
                    //"65": "بداية الإذن",
                    labelText: "65".tr,
                    onTap: () => controller.chooseTime(
                        controller.selectedFromTime,
                        controller.fromTime,
                        //"65": "بداية الإذن",
                        "65".tr)),
                const SizedBox(height: 30),
                CustomTimePicker(
                  timePickerController: controller.toTime,
                  // "66": "نهاية الإذن",
                  labelText: "66".tr,
                  onTap: () => controller.chooseTime(
                      // "66": "نهاية الإذن",
                      controller.selectedToTime,
                      controller.toTime,
                      "66".tr),
                  isFromTime: false,
                ),
                const SizedBox(height: 30),
                Form(
                  key: controller.formstate,
                  child: CustomTextFormField(
                    valid: (val) {
                      return validInput(val!, 3, 500);
                    },
                    // "67": "سبب الإذن",
                    // "68": "إدخل سبب الإذن",
                    labelText: "67".tr,
                    hintText: "68".tr,
                    icon: null,
                    textController: controller.permissionNote,
                    maxLines: 4,
                    minLines: 3,
                  ),
                ),
                const SizedBox(height: 20),
                CustomButton(
                  onPressed: () {
                    controller.applay();
                  },
                  // "69": "إرسال الطلب",
                  buttonText: "69".tr,
                ),
                const SizedBox(height: 20),
                const Divider(),
              ],
            ),
          );
        }));
  }
}
