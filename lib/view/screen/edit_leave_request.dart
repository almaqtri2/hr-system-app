import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/date_controller.dart';
import '../../controller/edit_emp_leave_request_controller.dart';
import '../../controller/emp_data_controller.dart';
import '../widget/edit_leave_request/custom_dropdown_menu.dart';
import '../widget/public_widget/custom_button.dart';
import '../widget/public_widget/custom_date.dart';
import '../widget/public_widget/customtextformfield.dart';
import '../widget/public_widget/emp_data.dart';
import '../widget/public_widget/handlingdataview.dart';
import '../../core/constant/color.dart';
import '../../core/functions/translate_database.dart';
import '../../core/functions/validinput.dart';

class EditLeaveRequest extends StatelessWidget {
  const EditLeaveRequest({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(EditEmpLeaveRequestController());
    Get.put(DateController());
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          // "106": "تعديل طلب إجازة",
          title: Text("106".tr),
        ),
        body: GetBuilder<EditEmpLeaveRequestController>(builder: (controller) {
          debugPrint("EditEmpLeaveRequestController");

          return HandlingDataRequest(
            statusRequest: controller.statusRequest,
            widget: ListView(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              children: [
                GetBuilder<EditEmpLeaveRequestController>(
                    builder: (controller) {
                  EmpDataController empDataController = Get.find();
                  return EmpData(
                    empID: empDataController.employeeModel[0].empNo!,
                    empName: translateDatabase(
                        empDataController.employeeModel[0].empNameA!,
                        empDataController.employeeModel[0].empNameE!),
                  );
                }),
                const SizedBox(
                  height: 30,
                ),
                CustomEditDropdownMenu(
                  //"79":"نوع الإجازاة",
                  labelText: "79".tr,
                  initialSelection: controller.initialSelection,
                  dropdownMenuEntries: controller.leavesTypesData,
                  columnValue: "VNO",
                  labelValue: translateDatabase("nameA", "nameE"),
                  onSelected: (String? value) {
                    controller.leaveTypeOnSelected(
                        value, ["79".tr, "leaveBalanceText"]);
                  },
                ),
                const SizedBox(height: 20),
                GetBuilder<EditEmpLeaveRequestController>(
                    id: "leaveBalanceText",
                    builder: (controller) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        //"80": "رصيد الإجازاة   @leaveBalance  يوم",
                        child: Text(
                          '80'.trParams(
                              {'leaveBalance': controller.leaveBalance}),
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      );
                    }),
                const SizedBox(height: 30),
                //"81":"تاريخ بدء الإجازة",
                CustomDate(
                  dateController: controller.fromDate,
                  helpText: "81".tr,
                  isLeave: true,
                ),
                const SizedBox(height: 30),
                //"82":"تاريخ إنتهاء الإجازة"
                CustomDate(
                  dateController: controller.toDate,
                  helpText: "82".tr,
                  isLeave: true,
                ),
                const SizedBox(height: 30),
                GetBuilder<EditEmpLeaveRequestController>(
                    id: "isHalfDayChange",
                    builder: (context) {
                      return Column(
                        children: [
                          Row(
                            children: [
                              Checkbox(
                                  value: controller.isHalfDay,
                                  activeColor: AppColor.primaryColor,
                                  onChanged: (bool? val) {
                                    controller.isHalfDayOnChange(
                                        val, ["isHalfDayChange"]);
                                  }),
                              //"85": "إجازة نصف يوم"
                              Text(
                                "85".tr,
                                style:
                                    Theme.of(Get.context!).textTheme.bodyLarge,
                              )
                            ],
                          ),
                          GetBuilder<EditEmpLeaveRequestController>(
                            id: "halfDayGroupOnChange",
                            builder: (context) => controller.isHalfDay
                                ? Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 30),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Radio(
                                                value: "1",
                                                activeColor:
                                                    AppColor.primaryColor,
                                                groupValue:
                                                    controller.halfDayGroupVal,
                                                onChanged: (val) {
                                                  controller
                                                      .halfDayGroupValOnChange(
                                                          val, [
                                                    "halfDayGroupOnChange"
                                                  ]);
                                                }),
                                            Text(
                                              //"86":"الفترة الأولى",
                                              "86".tr,
                                              style: Theme.of(Get.context!)
                                                  .textTheme
                                                  .bodyLarge,
                                            )
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Radio(
                                                value: "2",
                                                activeColor:
                                                    AppColor.primaryColor,
                                                groupValue:
                                                    controller.halfDayGroupVal,
                                                onChanged: (val) {
                                                  controller
                                                      .halfDayGroupValOnChange(
                                                          val, [
                                                    "halfDayGroupOnChange"
                                                  ]);
                                                }),
                                            Text(
                                              //"87":"الفترة الثانية",
                                              "87".tr,
                                              style: Theme.of(Get.context!)
                                                  .textTheme
                                                  .bodyLarge,
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  )
                                : const SizedBox(height: 1),
                          ),
                        ],
                      );
                    }),

                const SizedBox(height: 20),
                Form(
                  key: controller.formstate,
                  child: ListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      GetBuilder<EditEmpLeaveRequestController>(
                        id: "empNo",
                        builder: (controller) => Column(
                          children: [
                            CustomTextFormField(
                              valid: (val) {
                                return validInput(val!, 3, 20);
                              },
                              //"88": "رقم الموظف القائم بالعمل",♂
                              //"89": "أدخل رقم الموظف الذي قام بالعمل",
                              labelText: "88".tr,
                              hintText: "89".tr,
                              icon: null,
                              textController: controller.empWorkerNo,
                              onFieldSubmitted: (value) {
                                controller.empNoOnSubmit(["empNo"]);
                              },
                            ),
                            controller.empWorkerName.text != ""
                                ? CustomTextFormField(
                                    //"90": "اسم الموظف القائم بالعمل",
                                    labelText: "90".tr,
                                    hintText: "90".tr,
                                    icon: null,
                                    textController: controller.empWorkerName,
                                    readOnly: true,
                                  )
                                : const SizedBox(
                                    height: 0,
                                  ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      CustomTextFormField(
                        valid: (val) {
                          return validInput(val!, 3, 500);
                        },
                        //"83": "سبب الإجازة",
                        labelText: "83".tr,
                        //"84": "إدخل سبب الإجازة",
                        hintText: "84".tr,
                        icon: null,
                        textController: controller.leaveNotes,
                        maxLines: 4,
                        minLines: 3,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                CustomButton(
                  onPressed: () {
                    controller.applay();
                  },
                  //  "107": "تعديل",
                  buttonText: "107".tr,
                ),
                const SizedBox(height: 20),
                const Divider(),
              ],
            ),
          );
        }));
  }
}
