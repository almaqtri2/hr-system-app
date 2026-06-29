import 'package:bsys_hr_app/core/class/crud.dart';
import 'package:bsys_hr_app/core/services/services.dart';
import 'package:get/get.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(Crud());
    Get.put(MyServices()); // 🟢 inject MyServices
  }
}
