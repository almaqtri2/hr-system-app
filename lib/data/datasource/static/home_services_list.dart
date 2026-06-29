import 'package:get/get.dart';
import 'package:bsys_hr_app/controller/home_controller.dart';

import '../../../core/constant/appimage.dart';

HomeController controller = Get.find();
List servicesListItems = [
  {
    "svgImagaePath": AppImage.leaveRequest,
    // "47": "طلب إجازة",
    "inkWellText": "47",
    "onTap": () {
      controller.goToLeaveRequest();
    },
  },
  {
    "svgImagaePath": AppImage.permissionRequest,
    // "48": "طلب إذن",
    "inkWellText": "48",
    "onTap": () {
      controller.goToPermissionRequest();
    },
  },
];
