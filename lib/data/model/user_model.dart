class UserModel {
  String? tAUSRNO;
  String? tAUSRNAME;
  String? tAUSRPASSWORD;
  String? tAUSRTYPE;
  String? tAUSRBRANCHNO;
  String? tAUSRSTATE;

  UserModel(
      {this.tAUSRNO,
      this.tAUSRNAME,
      this.tAUSRPASSWORD,
      this.tAUSRTYPE,
      this.tAUSRBRANCHNO,
      this.tAUSRSTATE});

  UserModel.fromJson(Map<String, dynamic> json) {
    tAUSRNO = json['TA_USR_NO'];
    tAUSRNAME = json['TA_USR_NAME'];
    tAUSRPASSWORD = json['TA_USR_PASSWORD'];
    tAUSRTYPE = json['TA_USR_TYPE'];
    tAUSRBRANCHNO = json['TA_USR_BRANCHNO'];
    tAUSRSTATE = json['TA_USR_STATE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['TA_USR_NO'] = tAUSRNO;
    data['TA_USR_NAME'] = tAUSRNAME;
    data['TA_USR_PASSWORD'] = tAUSRPASSWORD;
    data['TA_USR_TYPE'] = tAUSRTYPE;
    data['TA_USR_BRANCHNO'] = tAUSRBRANCHNO;
    data['TA_USR_STATE'] = tAUSRSTATE;
    return data;
  }
}
