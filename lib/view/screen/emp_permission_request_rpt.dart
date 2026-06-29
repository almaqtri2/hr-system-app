import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/date_controller.dart';
import 'package:bsys_hr_app/controller/emp_data_controller.dart';
import 'package:bsys_hr_app/core/functions/translate_database.dart';
import '../../controller/emp_permissions_request_rpt_controller.dart';
import '../widget/public_widget/custom_button.dart';
import '../widget/public_widget/custom_date.dart';
import '../widget/public_widget/emp_data.dart';
import '../widget/public_widget/handlingdataview.dart';
import '../widget/public_widget/report_request_card.dart';
import '../../controller/permission_request_controller.dart';
import 'permission_request.dart';

class EmpPermissionRequestRpt extends StatelessWidget {
  const EmpPermissionRequestRpt({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EmpPermissionsRequestRptController());
    final empDataController = Get.find<EmpDataController>();
    Get.put(DateController());

    return Scaffold(
      appBar: AppBar(
        title: Text("76".tr), // "تقرير طلبات الأذونات"
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.goToPermissionRequest();
        },
        tooltip: "48".tr, // "طلب إذن"
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        children: [
          EmpData(
            empID: empDataController.employeeModel[0].empNo!,
            empName: translateDatabase(
                empDataController.employeeModel[0].empNameA,
                empDataController.employeeModel[0].empNameE),
          ),
          const SizedBox(height: 30),
          CustomDate(dateController: controller.fromDate, helpText: "73".tr),
          const SizedBox(height: 30),
          CustomDate(dateController: controller.toDate, helpText: "74".tr),
          const SizedBox(height: 30),
          CustomButton(
            onPressed: () async {
              await controller.getData(
                  controller.fromDate.text, controller.toDate.text);
            },
            buttonText: "75".tr,
          ),
          const SizedBox(height: 30),
          GetBuilder<EmpPermissionsRequestRptController>(
            builder: (controller) => HandlingDataView(
              statusRequest: controller.statusRequest,
              widget: ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: controller.permissionsRptData.length,
                itemBuilder: (context, index) {
                  final permission = controller.permissionsRptData[index];

                  return ReportRequestCard(
                    title: translateDatabase(permission.permName,
                        permission.permEngName),
                    subtitleTitle: translateDatabase(
                        permission.perTypeName.toString(),
                        permission.perTypeNameE.toString()),
                    subtitleTime: '72'.trParams({
                      'from': controller.formatTime(
                          DateTime.parse(permission.perStart.toString())),
                      'to': controller.formatTime(
                          DateTime.parse(permission.perEnd.toString())),
                    }),
                    subtitleDate: controller.formatDate(
                        DateTime.parse(permission.perDate.toString())),
                    docStatus: permission.docStatus.toString(),
                    status: translateDatabase(
                        permission.status.toString().split(';')[1],
                        permission.status.toString().split(';')[0]),
                    defaultDialogMiddleText: "77".tr,
                    onConfirm: () async {
                      await controller.deletePermission(permission.perID.toString());
                    },
                    onTap: () {
                      // الانتقال لشاشة تعديل الإذن
                      final editController =
                      Get.put(PermissionRequestController());
                      editController.loadPermissionData(permission);
                      Get.to(() => const PermissionRequest());
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
