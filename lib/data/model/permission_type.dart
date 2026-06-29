class PermissionsTypeModel {
  String? permTypeID;
  String? permName;
  String? permEngName;
  String? permDuration;
  String? permMceiling;
  String? permDceiling;
  String? discFromVacBal;
  String? vacTypeID;
  String? discType;
  String? tAVACVNAMEA;
  String? tAVACVNAMEE;

  PermissionsTypeModel(
      {this.permTypeID,
      this.permName,
      this.permEngName,
      this.permDuration,
      this.permMceiling,
      this.permDceiling,
      this.discFromVacBal,
      this.vacTypeID,
      this.discType,
      this.tAVACVNAMEA,
      this.tAVACVNAMEE});

  PermissionsTypeModel.fromJson(Map<String, dynamic> json) {
    permTypeID = json['PermTypeID'].toString();
    permName = json['PermName'].toString();
    permEngName = json['PermEngName'].toString();
    permDuration = json['PermDuration'].toString();
    permMceiling = json['PermMceiling'].toString();
    permDceiling = json['PermDceiling'].toString();
    discFromVacBal = json['DiscFromVacBal'].toString();
    vacTypeID = json['VacTypeID'].toString();
    discType = json['DiscType'].toString();
    tAVACVNAMEA = json['TA_VAC_VNAMEA'].toString();
    tAVACVNAMEE = json['TA_VAC_VNAMEE'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['PermTypeID'] = permTypeID;
    data['PermName'] = permName;
    data['PermEngName'] = permEngName;
    data['PermDuration'] = permDuration;
    data['PermMceiling'] = permMceiling;
    data['PermDceiling'] = permDceiling;
    data['DiscFromVacBal'] = discFromVacBal;
    data['VacTypeID'] = vacTypeID;
    data['DiscType'] = discType;
    data['TA_VAC_VNAMEA'] = tAVACVNAMEA;
    data['TA_VAC_VNAMEE'] = tAVACVNAMEE;
    return data;
  }
}
