import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/emp_data_controller.dart';
import '../../../core/constant/appimage.dart';
import '../../../core/constant/color.dart';
import '../../../core/functions/translate_database.dart';
import 'employee_data.dart';

class DrawerEmpInfoAndLogo extends StatelessWidget {
  const DrawerEmpInfoAndLogo({super.key});

  @override
  Widget build(BuildContext context) {
    EmpDataController empDataController = Get.find();
    return Container(
      height: 200,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      color: AppColor.primaryColorDark,
      child: Column(
        children: [
          Text(
            "${translateDatabase(empDataController.employeeModel[0].empNameA, empDataController.employeeModel[0].empNameE)}",
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontSize: 17,
                ),
          ),
          const SizedBox(
            height: 10,
          ),
          const Row(
            children: [
              CircleAvatar(
                foregroundColor: AppColor.black,
                backgroundColor: Color.fromARGB(255, 255, 246, 237),
                radius: 40,
                backgroundImage: AssetImage(
                  AppImage.logo,
                ),
              ),
              SizedBox(
                width: 10,
              ),
              Expanded(child: EmployeeData()),
            ],
          ),
        ],
      ),
    );
  }
}
