import 'package:get/get.dart';

import '../../../controller/home_controller.dart';
import '../../../core/constant/appimage.dart';

HomeController controller = Get.find();
List reportListItems = [
  {
    "svgImagaePath": AppImage.leaveBalance,
    //"50": "أرصدة الإجازات",
    "inkWellText": "50",
    "onTap": () {
      controller.goEmpLeavesBalanceRpt();
    },
  },
  {
    "svgImagaePath": AppImage.attendanceLeave,
    //"51": "الإجازات",
    "inkWellText": "51",
    "onTap": () {
      controller.goEmpLeavesRpt();
    },
  },
  {
    "svgImagaePath": AppImage.permission,
    // "52": "الأَذونات",
    "inkWellText": "52",
    "onTap": () {
      controller.goEmpPermissionsRpt();
    },
  },
  {
    "svgImagaePath": AppImage.leave,
    // "53": "طلبات الإجازات",
    "inkWellText": "53",
    "onTap": () {
      controller.goEmpLeavesRequestRpt();
    },
  },
  {
    "svgImagaePath": AppImage.permissionReport,
    // "54": "طلبات الأَذونات",
    "inkWellText": "54",
    "onTap": () {
      controller.goEmpPermissionsRequestRpt();
    },
  },
];
