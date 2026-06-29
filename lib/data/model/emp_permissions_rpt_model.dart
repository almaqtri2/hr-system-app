class EmpPermissionsRptModel {
  String? perID;
  String? empNo;
  String? perDate;
  String? perType;
  String? perIndex;
  String? perStart;
  String? perEnd;
  String? prePeriod;
  String? perNote;
  String? transFlag;
  String? perTransNo;
  String? opListID;
  String? bRANCHNO;
  String? tRANSYEAR;
  String? refrenceOpListID;
  String? refrenceID;
  String? refrenceNo;
  String? locationNO;
  String? jobTitleNO;
  String? shiftNO;
  String? discFromVacBal;
  String? leaveTypeNO;
  String? discType;
  String? leaveDays;
  String? inputDate;
  String? userID;
  String? approverID;
  String? docStatus;
  String? status;
  String? permName;
  String? permEngName;
  String? perTypeName;
  String? perTypeNameE;

  EmpPermissionsRptModel(
      {this.perID,
      this.empNo,
      this.perDate,
      this.perType,
      this.perIndex,
      this.perStart,
      this.perEnd,
      this.prePeriod,
      this.perNote,
      this.transFlag,
      this.perTransNo,
      this.opListID,
      this.bRANCHNO,
      this.tRANSYEAR,
      this.refrenceOpListID,
      this.refrenceID,
      this.refrenceNo,
      this.locationNO,
      this.jobTitleNO,
      this.shiftNO,
      this.discFromVacBal,
      this.leaveTypeNO,
      this.discType,
      this.leaveDays,
      this.inputDate,
      this.userID,
      this.approverID,
      this.docStatus,
      this.status,
      this.permName,
      this.permEngName,
      this.perTypeName,
      this.perTypeNameE});

  EmpPermissionsRptModel.fromJson(Map<String, dynamic> json) {
    perID = json['EMP_PER_ID'];
    empNo = json['EMP_PER_EMPNO'];
    perDate = json['EMP_PER_DATE'];
    perType = json['EMP_PER_TYPE'];
    perIndex = json['EMP_PER_INDEX'];
    perStart = json['EMP_PER_START'];
    perEnd = json['EMP_PER_END'];
    prePeriod = json['EMP_PER_PERIOD'];
    perNote = json['EMP_PER_NOTE'];
    transFlag = json['EMP_PER_TRNSFLAG'];
    perTransNo = json['EMP_PER_TRANSNO'];
    opListID = json['OPRLST_ID'];
    bRANCHNO = json['BRANCHNO'];
    tRANSYEAR = json['TRANSYEAR'];
    refrenceOpListID = json['REFRENCE_OPRLST_ID'];
    refrenceID = json['REFRENCE_ID'];
    refrenceNo = json['REFRENCE_NO'];
    locationNO = json['LocationNO'];
    jobTitleNO = json['JobTitleNO'];
    shiftNO = json['ShiftNO'];
    discFromVacBal = json['DiscFromVacBal'];
    leaveTypeNO = json['LeaveTypeNO'];
    discType = json['DiscType'];
    leaveDays = json['LeaveDays'];
    inputDate = json['InputDate'];
    userID = json['UserID'];
    approverID = json['APPROVERID'];
    docStatus = json['DOC_STATUS'];
    status = json['STATUS'];
    permName = json['PermName'];
    permEngName = json['PermEngName'];
    perTypeName = json['TA_TYPE_NAME'];
    perTypeNameE = json['TA_TYPE_ENGNAME'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['EMP_PER_ID'] = perID;
    data['EMP_PER_EMPNO'] = empNo;
    data['EMP_PER_DATE'] = perDate;
    data['EMP_PER_TYPE'] = perType;
    data['EMP_PER_INDEX'] = perIndex;
    data['EMP_PER_START'] = perStart;
    data['EMP_PER_END'] = perEnd;
    data['EMP_PER_PERIOD'] = prePeriod;
    data['EMP_PER_NOTE'] = perNote;
    data['EMP_PER_TRNSFLAG'] = transFlag;
    data['EMP_PER_TRANSNO'] = perTransNo;
    data['OPRLST_ID'] = opListID;
    data['BRANCHNO'] = bRANCHNO;
    data['TRANSYEAR'] = tRANSYEAR;
    data['REFRENCE_OPRLST_ID'] = refrenceOpListID;
    data['REFRENCE_ID'] = refrenceID;
    data['REFRENCE_NO'] = refrenceNo;
    data['LocationNO'] = locationNO;
    data['JobTitleNO'] = jobTitleNO;
    data['ShiftNO'] = shiftNO;
    data['DiscFromVacBal'] = discFromVacBal;
    data['LeaveTypeNO'] = leaveTypeNO;
    data['DiscType'] = discType;
    data['LeaveDays'] = leaveDays;
    data['InputDate'] = inputDate;
    data['UserID'] = userID;
    data['APPROVERID'] = approverID;
    data['DOC_STATUS'] = docStatus;
    data['STATUS'] = status;
    data['PermName'] = permName;
    data['PermEngName'] = permEngName;
    data['TA_TYPE_NAME'] = perTypeName;
    data['TA_TYPE_ENGNAME'] = perTypeNameE;
    return data;
  }
}
