class LeavesBalanceRptModel {
  String? leaveStore;
  String? leaveBalance;
  String? vNO;
  String? nameA;
  String? nameE;

  LeavesBalanceRptModel(
      {this.leaveStore, this.leaveBalance, this.vNO, this.nameA, this.nameE});

  LeavesBalanceRptModel.fromJson(Map<String, dynamic> json) {
    leaveStore = json['leaveStore'].toString() ;
    leaveBalance = json['leaveBalance'].toString();
    vNO = json['VNO'];
    nameA = json['nameA'];
    nameE = json['nameE'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['leaveStore'] = leaveStore;
    data['leaveBalance'] = leaveBalance;
    data['VNO'] = vNO;
    data['nameA'] = nameA;
    data['nameE'] = nameE;
    return data;
  }
}
