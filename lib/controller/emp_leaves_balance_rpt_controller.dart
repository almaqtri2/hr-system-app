import 'package:bsys_hr_app/core/functions/show_message.dart';
import 'package:get/get.dart';

import '../core/class/statusrequest.dart';
import '../core/functions/handlingdata.dart';
import '../core/services/services.dart';
import '../data/datasource/remote/leaves_data.dart';
import '../data/model/emp_leaves_balance_rpr_model.dart';

class EmpLeavesBalanceRptController extends GetxController {
  MyServices myServices = Get.find();
  late StatusRequest statusRequest = StatusRequest.none;
  List<LeavesBalanceRptModel> leavesBalanceRptData = [];
  LeavesData leavesData = LeavesData(Get.find());

  @override
  void onInit() async {
    await getData();
    super.onInit();
  }

  getData() async {
    leavesBalanceRptData.clear();
    statusRequest = StatusRequest.loading;
    var response = await leavesData.getEmpLeavesBalanceRptData();
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.timeOutException) {
      // "100": "خطأ....!",
      // "108":"انتهت مهلة الاتصال....! حاول مرة أخرى",
      // "63": "موافق",
      showMessage("100".tr, "108".tr, "63".tr);
      update();
    } else if (statusRequest == StatusRequest.success) {
      if (response['status'] == "success") {
        List responseData = response['data'];
        leavesBalanceRptData
            .addAll(responseData.map((e) => LeavesBalanceRptModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }
}
