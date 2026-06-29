import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../data/model/employees_model.dart';

class EmpDataController extends GetxController {
  late List<EmployeeModel> employeeModel = [];

  setEmployeeModelList(List empData) {
    if (employeeModel.isNotEmpty) {
      employeeModel.clear();
    }
    employeeModel.addAll(empData.map((e) => EmployeeModel.fromJson(e)));
  }
}
