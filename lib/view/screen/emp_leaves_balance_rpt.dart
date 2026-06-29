import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/emp_leaves_balance_rpt_controller.dart';
import 'package:bsys_hr_app/core/functions/translate_database.dart';

import '../widget/public_widget/handlingdataview.dart';
import '../../core/constant/color.dart';

class EmpLeavesBalanceRpt extends StatelessWidget {
  const EmpLeavesBalanceRpt({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(EmpLeavesBalanceRptController());
    return Scaffold(
      appBar: AppBar(
        //"78":"تقرير أرصدة الإجازات"
        title: Text("78".tr),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: GetBuilder<EmpLeavesBalanceRptController>(
          builder: (controller) => HandlingDataView(
            statusRequest: controller.statusRequest,
            widget: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                mainAxisExtent: 160,
              ),
              itemCount: controller.leavesBalanceRptData.length,
              itemBuilder: (context, index) {
                return Container(
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.primaryColorLight),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          translateDatabase(
                              controller.leavesBalanceRptData[index].nameA
                                  .toString(),
                              controller.leavesBalanceRptData[index].nameE
                                  .toString()),
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        controller.leavesBalanceRptData[index].leaveBalance
                            .toString(),
                        style: const TextStyle(
                            color: AppColor.primaryColorDark,
                            fontSize: 20,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
