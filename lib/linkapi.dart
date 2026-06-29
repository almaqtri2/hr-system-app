class AppApiLinkes {
  static const String serverPath = "http://10.10.10.114:8084/api_hr";

  //check connection
  static const String checkConnection = "$serverPath/connection.php";
  static const String login = "$serverPath/login.php";

  //reset password
  static const String checkEmail = "$serverPath/ResetPassword/checkEmail.php";
  static const String reSendCode = "$serverPath/ResetPassword/reSendCode.php";
  static const String checkVerfiyCode =
      "$serverPath/ResetPassword/verfiyCode.php";
  static const String resetPass = "$serverPath/ResetPassword/resetPassword.php";

  static const String test = "$serverPath/Permissisons/perRequests.php";

  //Permission Links
  static const String permissionTypes =
      "$serverPath/Permissions/perRequests.php";
      
  static const String addPermission =
      "$serverPath/Permissions/addPermission.php";
  static const String editPermission =
      "$serverPath/Permissions/editPermission.php";
  static const String empPermissionsRptData =
      "$serverPath/Permissions/showEmpPermission.php";
  static const String empPermissionsRequestRptData =
      "$serverPath/Permissions/showPermissionRequests.php";
  static const String deleteEmpPermissionsRequest =
      "$serverPath/Permissions/removePermission.php";

  //Leaves Links
  static const String leavesTypes = "$serverPath/Leaves/leaveRequest.php";
  static const String addLeave = "$serverPath/Leaves/addLeaveRequest.php";
  static const String editLeave = "$serverPath/Leaves/editLeaveRequest.php";
  static const String empLeavesRptData = "$serverPath/Leaves/showLeaves.php";
  static const String empLeaveRequestRptData =
      "$serverPath/Leaves/showLeavesRequest.php";
  static const String deleteEmpLeavesRequest =
      "$serverPath/Leaves/removeLeaveRequest.php";
  static const String empLeavesBalanceRptData =
      "$serverPath/Leaves/leavesBalanceRpt.php";
}
