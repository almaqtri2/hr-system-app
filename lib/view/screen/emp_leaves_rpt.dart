import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/date_controller.dart';
import 'package:bsys_hr_app/controller/emp_data_controller.dart';
import 'package:bsys_hr_app/controller/emp_leaves_rpt_controller.dart';

import 'package:bsys_hr_app/core/functions/translate_database.dart';

import '../widget/public_widget/custom_button.dart';
import '../widget/public_widget/custom_date.dart';
import '../widget/public_widget/emp_data.dart';
import '../widget/public_widget/handlingdataview.dart';
import '../../core/constant/appimage.dart';
import '../../core/constant/color.dart';

class EmpLeavesRpt extends StatelessWidget {
  const EmpLeavesRpt({super.key});

  @override
  Widget build(BuildContext context) {
    EmpLeavesRptController controller = Get.put(EmpLeavesRptController());
    EmpDataController empDataController = Get.find();

    Get.put(DateController());
    return Scaffold(
      appBar: AppBar(
        //"93": "تقرير الإجازات",
        title: Text("93".tr),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        children: [
          EmpData(
              empID: empDataController.employeeModel[0].empNo!,
              empName: translateDatabase(
                  empDataController.employeeModel[0].empNameA,
                  empDataController.employeeModel[0].empNameE)),
          const SizedBox(height: 30),
          //  "73": "من تأريخ",
          CustomDate(
            dateController: controller.fromDate,
            helpText: "73".tr,
            isLeave: true,
          ),
          const SizedBox(height: 30),
          // "74": "إلى تأريخ",
          CustomDate(
            dateController: controller.toDate,
            helpText: "74".tr,
            isLeave: true,
          ),
          const SizedBox(height: 30),
          CustomButton(
            onPressed: () async {
              await controller.getData(
                  controller.fromDate.text, controller.toDate.text);
              // controller.goToHome();
            },
            // "75": "عرض",
            buttonText: "75".tr,
          ),
          const SizedBox(height: 30),
          GetBuilder<EmpLeavesRptController>(
            builder: (controller) => HandlingDataView(
              statusRequest: controller.statusRequest,
              widget: GetBuilder<EmpLeavesRptController>(
                builder: (controller) => ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: controller.leavesRptData.length,
                    itemBuilder: (context, index) {
                      return Card(
                        color: AppColor.primaryColorLight,
                        child: ListTile(
                          title: Text(translateDatabase(
                              controller.leavesRptData[index].vacNameA,
                              controller.leavesRptData[index].vacNameE)),
                          subtitle: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // "72": "من @from إلى @to",
                              Text(
                                '72'.trParams({
                                  'from': controller.formatDate(DateTime.parse(
                                      controller.leavesRptData[index].startDate
                                          .toString())),
                                  'to': controller.formatDate(DateTime.parse(
                                      controller.leavesRptData[index].endDate
                                          .toString()))
                                }),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              //"94": "عدد الأيام @days",
                              Text(
                                '94'.trParams({
                                  'days': controller.leavesRptData[index].daysNo
                                      .toString()
                                }),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          leading: SvgPicture.asset(
                            height: 50,
                            AppImage.permission,
                            colorFilter: const ColorFilter.mode(
                                AppColor.primaryColor, BlendMode.srcIn),
                          ),
                        ),
                      );
                    }),
              ),
            ),
          )
        ],
      ),
    );
  }
}
