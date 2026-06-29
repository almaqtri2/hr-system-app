class EmpLeavesRptModel {
  String? transID;
  String? transNo;
  String? empNo;
  String? transDate;
  String? startDate;
  String? endDate;
  String? vacTypeNo;
  String? daysNo;
  String? vacNote;
  String? isHAlfDay;
  String? throwWhatShift;
  String? flag;
  String? empWorkerNo;
  String? attach;
  String? inputDate;
  String? shNo;
  String? opListId;
  String? approverId;
  String? branchNo;
  String? transYear;
  String? userNo;
  String? docstatus;
  String? status;
  String? locationNO;
  String? jobTitleNO;
  String? vacNameA;
  String? vacNameE;

  EmpLeavesRptModel(
      {this.transID,
      this.transNo,
      this.empNo,
      this.transDate,
      this.startDate,
      this.endDate,
      this.vacTypeNo,
      this.daysNo,
      this.vacNote,
      this.isHAlfDay,
      this.throwWhatShift,
      this.flag,
      this.empWorkerNo,
      this.attach,
      this.inputDate,
      this.shNo,
      this.opListId,
      this.approverId,
      this.branchNo,
      this.transYear,
      this.userNo,
      this.docstatus,
      this.status,
      this.locationNO,
      this.jobTitleNO,
      this.vacNameA,
      this.vacNameE});

  EmpLeavesRptModel.fromJson(Map<String, dynamic> json) {
    transID = json['transID'];
    transNo = json['transNo'];
    empNo = json['empNo'];
    transDate = json['transDate'].toString();
    startDate = json['startDate'].toString();
    endDate = json['endDate'].toString();
    vacTypeNo = json['vacTypeNo'];
    daysNo = json['daysNo'].toString();
    vacNote = json['vacNote'];
    isHAlfDay = json['isHAlfDay'].toString();
    throwWhatShift = json['throwWhatShift'].toString();
    flag = json['flag'].toString();
    empWorkerNo = json['empWorkerNo'];
    attach = json['attach'];
    inputDate = json['inputDate'].toString();
    shNo = json['shNo'];
    opListId = json['opListId'];
    approverId = json['approverId'];
    branchNo = json['branchNo'];
    transYear = json['transYear'].toString();
    userNo = json['userNo'];
    docstatus = json['docstatus'];
    status = json['status'];
    locationNO = json['locationNO'];
    jobTitleNO = json['jobTitleNO'];
    vacNameA = json['vacNameA'];
    vacNameE = json['vacNameE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['transID'] = transID;
    data['transNo'] = transNo;
    data['empNo'] = empNo;
    data['transDate'] = transDate;
    data['startDate'] = startDate;
    data['endDate'] = endDate;
    data['vacTypeNo'] = vacTypeNo;
    data['daysNo'] = daysNo;
    data['vacNote'] = vacNote;
    data['isHAlfDay'] = isHAlfDay;
    data['throwWhatShift'] = throwWhatShift;
    data['flag'] = flag;
    data['empWorkerNo'] = empWorkerNo;
    data['attach'] = attach;
    data['inputDate'] = inputDate;
    data['shNo'] = shNo;
    data['opListId'] = opListId;
    data['approverId'] = approverId;
    data['branchNo'] = branchNo;
    data['transYear'] = transYear;
    data['userNo'] = userNo;
    data['docstatus'] = docstatus;
    data['status'] = status;
    data['locationNO'] = locationNO;
    data['jobTitleNO'] = jobTitleNO;
    data['vacNameA'] = vacNameA;
    data['vacNameE'] = vacNameE;
    return data;
  }
}
