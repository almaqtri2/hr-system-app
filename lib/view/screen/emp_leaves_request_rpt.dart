import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/date_controller.dart';
import 'package:bsys_hr_app/controller/emp_data_controller.dart';
import 'package:bsys_hr_app/core/functions/translate_database.dart';
import '../../controller/emp_leaves_request_rpt_controller.dart';
import '../widget/public_widget/custom_button.dart';
import '../widget/public_widget/custom_date.dart';
import '../widget/public_widget/emp_data.dart';
import '../widget/public_widget/handlingdataview.dart';
import '../widget/public_widget/report_request_card.dart';

class EmpLeavesRequestRpt extends StatelessWidget {
  const EmpLeavesRequestRpt({super.key});

  @override
  Widget build(BuildContext context) {
    EmpLeavesRequestRptController controller =
    Get.put(EmpLeavesRequestRptController());
    EmpDataController empDataController = Get.find();
    Get.put(DateController());

    return Scaffold(
      appBar: AppBar(
        title: Text("91".tr), // "تقرير طلبات الإجازات"
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.goToLeavesRequest();
        },
        tooltip: "47".tr, // "طلب إجازة"
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
        children: [
          EmpData(
            empID: empDataController.employeeModel.isNotEmpty
                ? empDataController.employeeModel[0].empNo ?? ""
                : "",
            empName: empDataController.employeeModel.isNotEmpty
                ? translateDatabase(
                empDataController.employeeModel[0].empNameA,
                empDataController.employeeModel[0].empNameE)
                : "",
          ),
          const SizedBox(height: 30),
          CustomDate(
            dateController: controller.fromDate,
            helpText: "73".tr, // "من تأريخ"
            isLeave: true,
          ),
          const SizedBox(height: 30),
          CustomDate(
            dateController: controller.toDate,
            helpText: "74".tr, // "إلى تأريخ"
            isLeave: true,
          ),
          const SizedBox(height: 30),
          CustomButton(
            onPressed: () async {
              await controller.getData(
                  controller.fromDate.text, controller.toDate.text);
            },
            buttonText: "75".tr, // "عرض"
          ),
          const SizedBox(height: 30),
          GetBuilder<EmpLeavesRequestRptController>(
            builder: (controller) => HandlingDataView(
              statusRequest: controller.statusRequest,
              widget: ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: controller.leavesRptData.length,
                itemBuilder: (context, index) {
                  var leave = controller.leavesRptData[index];

                  // حماية الحقول من null
                  String vacA = leave.vacNameA ?? "";
                  String vacE = leave.vacNameE ?? "";

                  // حماية status
                  String statusString = leave.status?.toString() ?? "";
                  List<String> statusParts = statusString.split(';');
                  String statusA = statusParts.isNotEmpty ? statusParts[0] : "";
                  String statusB = statusParts.length > 1 ? statusParts[1] : "";

                  // حماية startDate و endDate
                  String startDate = "";
                  String endDate = "";
                  try {
                    startDate = leave.startDate != null
                        ? controller.formatDate(DateTime.parse(leave.startDate.toString()))
                        : "";
                    endDate = leave.endDate != null
                        ? controller.formatDate(DateTime.parse(leave.endDate.toString()))
                        : "";
                  } catch (_) {
                    startDate = "";
                    endDate = "";
                  }

                  return ReportRequestCard(
                    onTap: () {
                      controller.goToEditLeaveRequest(leave);
                    },
                    title: translateDatabase(vacA, vacE),
                    subtitleDate: '72'.trParams({
                      'from': startDate,
                      'to': endDate,
                    }),
                    docStatus: leave.docstatus?.toString() ?? "",
                    status: translateDatabase(statusB, statusA),
                    defaultDialogMiddleText: "92".tr,
                    onConfirm: () async {
                      await controller.deleteleave(
                          leave.transID?.toString() ?? "");
                    },
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }
}
