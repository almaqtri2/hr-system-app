class EmployeeModel {
  String? empNo;
  String? empNameA;
  String? empNameE;
  String? empWorkDate;
  String? empStatus;
  String? branchNo;
  String? branchNameA;
  String? branchNameE;
  String? jobNo;
  String? jobNameA;
  String? jobNameE;
  String? shiftNo;
  String? shiftNameA;
  String? shiftNameE;
  String? locNo;
  String? locNameA;
  String? locNameE;
  String? approverID;

  EmployeeModel(
      {this.empNo,
      this.empNameA,
      this.empNameE,
      this.empWorkDate,
      this.empStatus,
      this.branchNo,
      this.branchNameA,
      this.branchNameE,
      this.jobNo,
      this.jobNameA,
      this.jobNameE,
      this.shiftNo,
      this.shiftNameA,
      this.shiftNameE,
      this.locNo,
      this.locNameA,
      this.locNameE,
      this.approverID});

  EmployeeModel.fromJson(Map<String, dynamic> json) {
    empNo = json['TA_EMPD_EMPNO']?.toString();
    empNameA = json['TA_EMPD_EMPNAMEA']?.toString();
    empNameE = json['TA_EMPD_EMPNAMEE']?.toString();
    empWorkDate = json['TA_EMPD_WORKDATE']?.toString();
    empStatus = json['TA_EMPD_EMPSTATE']?.toString(); // من int إلى String
    branchNo = json['TA_EMPD_BRANCHNO']?.toString();
    branchNameA = json['TA_BR_BNAMEA']?.toString();
    branchNameE = json['TA_BR_BNAMEE']?.toString();
    jobNo = json['TA_EMPD_JNO']?.toString();
    jobNameA = json['TA_JOB_JNAMEA']?.toString();
    jobNameE = json['TA_JOB_JNAMEE']?.toString();
    shiftNo = json['TA_EMPD_SHIFTNO']?.toString();
    shiftNameA = json['TA_SHF_SHNAMEA']?.toString();
    shiftNameE = json['TA_SHF_SHNAMEE']?.toString();
    locNo = json['TA_EMPD_LOCNO']?.toString();
    locNameA = json['TA_LOC_NAMEA']?.toString();
    locNameE = json['TA_LOC_NAMEE']?.toString();
    approverID = json['approverID']?.toString();
  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TA_EMPD_EMPNO'] = empNo;
    data['TA_EMPD_EMPNAMEA'] = empNameA;
    data['TA_EMPD_EMPNAMEE'] = empNameE;
    data['TA_EMPD_WORKDATE'] = empWorkDate;
    data['TA_EMPD_EMPSTATE'] = empStatus;
    data['TA_EMPD_BRANCHNO'] = branchNo;
    data['TA_BR_BNAMEA'] = branchNameA;
    data['TA_BR_BNAMEE'] = branchNameE;
    data['TA_EMPD_JNO'] = jobNo;
    data['TA_JOB_JNAMEA'] = jobNameA;
    data['TA_JOB_JNAMEE'] = jobNameE;
    data['TA_EMPD_SHIFTNO'] = shiftNo;
    data['TA_SHF_SHNAMEA'] = shiftNameA;
    data['TA_SHF_SHNAMEE'] = shiftNameE;
    data['TA_EMPD_LOCNO'] = locNo;
    data['TA_LOC_NAMEA'] = locNameA;
    data['TA_LOC_NAMEE'] = locNameE;
    data['approverID'] = approverID;
    return data;
  }
}
