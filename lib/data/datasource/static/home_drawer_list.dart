import 'package:get/get.dart';
import '../../../controller/home_controller.dart';
import '../../../core/constant/appimage.dart';

HomeController controller = Get.find();
List drawerExpansiontile = [
  {
    //"46": "الخدمات",
    "ExpansiontileTitle": "46",
    "leadingSvgPath": AppImage.services,
    "children": [
      {
        "listTileSvgPath": AppImage.leaveRequest,
        //"47": "طلب إجازة",
        "listTileTitle": "47",
        "listTileOnTap": () {
          controller.goToLeaveRequest();
        },
      },
      {
        "listTileSvgPath": AppImage.permissionRequest,
        // "48": "طلب إذن",
        "listTileTitle": "48",
        "listTileOnTap": () {
          controller.goToPermissionRequest();
        },
      },
    ],
  },
  {
    //"49": "التقارير",
    "ExpansiontileTitle": "49",
    "leadingSvgPath": AppImage.report,
    "children": [
      {
        "listTileSvgPath": AppImage.leaveBalance,
        //"50": "أرصدة الإجازات",
        "listTileTitle": "50",
        "listTileOnTap": () {
          controller.goEmpLeavesBalanceRpt();
        },
      },
      {
        "listTileSvgPath": AppImage.attendanceLeave,
        //"51": "الإجازات",
        "listTileTitle": "51",
        "listTileOnTap": () {
          controller.goEmpLeavesRpt();
        },
      },
      {
        "listTileSvgPath": AppImage.permission,
        //"52": "الأَذونات",
        "listTileTitle": "52",
        "listTileOnTap": () {
          controller.goEmpPermissionsRpt();
        },
      },
      {
        "listTileSvgPath": AppImage.leave,
        //"53": "طلبات الإجازات",
        "listTileTitle": "53",
        "listTileOnTap": () {
          controller.goEmpLeavesRequestRpt();
        },
      },
      {
        "listTileSvgPath": AppImage.permissionReport,
        //"54": "طلبات الأَذونات",
        "listTileTitle": "54",
        "listTileOnTap": () {
          controller.goEmpPermissionsRequestRpt();
        },
      },
    ],
  },
  {
    //"55": "اللغة",
    "ExpansiontileTitle": "55",
    "leadingSvgPath": AppImage.languages,
    "children": [
      {
        "listTileSvgPath": null,
        // "56": "عربي"
        "listTileTitle": "56",
        "listTileOnTap": () async {
          controller.langController.changeLang("ar");
        },
      },
      {
        "listTileSvgPath": null,
        //"57": "انجليزي",
        "listTileTitle": "57",
        "listTileOnTap": () async {
          controller.langController.changeLang("en");
        },
      },
    ],
  },
];
