import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/date_controller.dart';
import 'package:bsys_hr_app/controller/emp_data_controller.dart';

import 'package:bsys_hr_app/core/functions/translate_database.dart';

import '../../controller/emp_permissions_rpt_controller.dart';
import '../widget/public_widget/custom_button.dart';
import '../widget/public_widget/custom_date.dart';
import '../widget/public_widget/emp_data.dart';
import '../widget/public_widget/handlingdataview.dart';
import '../../core/constant/appimage.dart';
import '../../core/constant/color.dart';

class EmpPermissionRpt extends StatelessWidget {
  const EmpPermissionRpt({super.key});

  @override
  Widget build(BuildContext context) {
    EmpPermissionsRptController controller =
        Get.put(EmpPermissionsRptController());
    EmpDataController empDataController = Get.find();

    Get.put(DateController());
    return Scaffold(
      appBar: AppBar(
        //"71": "تقرير الأَذونات",
        title: Text("71".tr),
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
          //"73": "من تأريخ",
          CustomDate(dateController: controller.fromDate, helpText: "73".tr),
          const SizedBox(height: 30),
          // "74": "إلى تأريخ",
          CustomDate(dateController: controller.toDate, helpText: "74".tr),
          const SizedBox(height: 30),
          CustomButton(
            onPressed: () async {
              await controller.getData(
                  controller.fromDate.text, controller.toDate.text);
              // controller.goToHome();
            },
            //"75": "عرض",
            buttonText: "75".tr,
          ),
          const SizedBox(height: 30),
          GetBuilder<EmpPermissionsRptController>(
            builder: (controller) => HandlingDataView(
              statusRequest: controller.statusRequest,
              widget: GetBuilder<EmpPermissionsRptController>(
                builder: (controller) => ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: controller.permissionsRptData.length,
                    itemBuilder: (context, index) {
                      return Card(
                        color: AppColor.primaryColorLight,
                        child: ListTile(
                          title: Text(translateDatabase(
                              controller.permissionsRptData[index].permName,
                              controller
                                  .permissionsRptData[index].permEngName)),
                          subtitle: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(translateDatabase(
                                  controller
                                      .permissionsRptData[index].perTypeName,
                                  controller
                                      .permissionsRptData[index].perTypeNameE)),
                              // "72": "من @from إلى @to",
                              Text('72'.trParams({
                                'from': controller.formatTime(DateTime.parse(
                                    controller
                                        .permissionsRptData[index].perStart
                                        .toString())),
                                'to': controller.formatTime(DateTime.parse(
                                    controller.permissionsRptData[index].perEnd
                                        .toString()))
                              })),
                            ],
                          ),
                          trailing: Text(
                            controller.formatDate(DateTime.parse(controller
                                .permissionsRptData[index].perDate
                                .toString())),
                            style: const TextStyle(fontWeight: FontWeight.bold),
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
