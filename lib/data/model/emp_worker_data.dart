class EmpWorkersDataModel {
  String? tAEMPDEMPNO;
  String? tAEMPDEMPNAMEA;
  String? tAEMPDEMPNAMEE;

  EmpWorkersDataModel(
      {this.tAEMPDEMPNO, this.tAEMPDEMPNAMEA, this.tAEMPDEMPNAMEE});

  EmpWorkersDataModel.fromJson(Map<String, dynamic> json) {
    tAEMPDEMPNO = json['TA_EMPD_EMPNO'];
    tAEMPDEMPNAMEA = json['TA_EMPD_EMPNAMEA'];
    tAEMPDEMPNAMEE = json['TA_EMPD_EMPNAMEE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TA_EMPD_EMPNO'] = tAEMPDEMPNO;
    data['TA_EMPD_EMPNAMEA'] = tAEMPDEMPNAMEA;
    data['TA_EMPD_EMPNAMEE'] = tAEMPDEMPNAMEE;
    return data;
  }
}
