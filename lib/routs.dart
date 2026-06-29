import 'package:bsys_hr_app/core/constant/routes.dart';
import 'package:bsys_hr_app/core/middleware/middleware.dart';
import 'package:bsys_hr_app/view/screen/edit_leave_request.dart';
import 'package:bsys_hr_app/view/screen/emp_leaves_balance_rpt.dart';
import 'package:bsys_hr_app/view/screen/emp_leaves_request_rpt.dart';
import 'package:bsys_hr_app/view/screen/emp_leaves_rpt.dart';
import 'package:bsys_hr_app/view/screen/emp_permission_request_rpt.dart';
import 'package:bsys_hr_app/view/screen/emp_permission_rpt.dart';
import 'package:bsys_hr_app/view/screen/forget_passwored.dart';
import 'package:bsys_hr_app/view/screen/home.dart';
import 'package:bsys_hr_app/view/screen/leave_request.dart';
import 'package:bsys_hr_app/view/screen/permission_request.dart';
import 'package:bsys_hr_app/view/screen/reset_password.dart';
import 'package:bsys_hr_app/view/screen/verfiy_code.dart';
import 'package:get/get.dart';

import 'view/screen/language.dart';
import 'view/screen/login.dart';
import 'view/screen/loginandserversetting.dart';

List<GetPage<dynamic>>? routes = [
  GetPage(name: "/", page: () => const Language(), middlewares: [
    AppMiddleWare(),
  ]),
  GetPage(
      name: AppRoute.loginAndServerSetting,
      page: () => const LoginAndServerSettingMainScreen()),
  GetPage(name: AppRoute.login, page: () => const Login()),
  GetPage(name: AppRoute.forgetPassword, page: () => const ForgetPasswored()),
  GetPage(name: AppRoute.verfiyCode, page: () => const VerfiyCode()),
  GetPage(name: AppRoute.resetPassword, page: () => const ResetPassword()),
  GetPage(name: AppRoute.home, page: () => const Home()),
  GetPage(
      name: AppRoute.permissionRequest, page: () => const PermissionRequest()),
  GetPage(
      name: AppRoute.empPermissionsRpt, page: () => const EmpPermissionRpt()),
  GetPage(
      name: AppRoute.empPermissionsRequestRpt,
      page: () => const EmpPermissionRequestRpt()),
  GetPage(
      name: AppRoute.empLeavesBalanceRpt,
      page: () => const EmpLeavesBalanceRpt()),
  GetPage(name: AppRoute.leaveRequest, page: () => const LeaveRequest()),
  GetPage(
      name: AppRoute.empLeaveRequestRpt,
      page: () => const EmpLeavesRequestRpt()),
  GetPage(name: AppRoute.empLeaveRpt, page: () => const EmpLeavesRpt()),
  GetPage(
      name: AppRoute.editEmpLeaveReques, page: () => const EditLeaveRequest()),
];
