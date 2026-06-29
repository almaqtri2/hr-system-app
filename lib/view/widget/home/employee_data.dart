import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/emp_data_controller.dart';
import '../../../core/functions/translate_database.dart';

class EmployeeData extends StatelessWidget {
  const EmployeeData({super.key});

  @override
  Widget build(BuildContext context) {
    EmpDataController empDataController = Get.find();

    // التأكد أن هناك موظف واحد على الأقل
    final employee = empDataController.employeeModel.isNotEmpty
        ? empDataController.employeeModel[0]
        : null;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // الفرع
        Text(
          '42'.trParams({
            'name': translateDatabase(
                employee?.branchNameA ?? "",
                employee?.branchNameE ?? "")
          }),
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        // الإدارة
        Text(
          '43'.trParams({
            'name': translateDatabase(
                employee?.locNameA ?? "",
                employee?.locNameE ?? "")
          }),
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        // الوظيفة
        Text(
          '44'.trParams({
            'name': translateDatabase(
                employee?.jobNameA ?? "",
                employee?.jobNameE ?? "")
          }),
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        // فترة الدوام
        Text(
          '45'.trParams({
            'name': translateDatabase(
                employee?.shiftNameA ?? "",
                employee?.shiftNameE ?? "")
          }),
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 20),
        // اسمك في أسفل الشاشة
        Text(
          "Eng. Mohammed Almaqtri",
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: Colors.grey),
        ),
      ],
    );
  }
}
