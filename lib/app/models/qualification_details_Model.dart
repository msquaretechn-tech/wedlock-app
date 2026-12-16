class QualificationDetailsModel {
  String? qualification;
  String? currentWorkingStatus;
  String? occupation;
  String? income;

  QualificationDetailsModel(
      {this.qualification,
      this.currentWorkingStatus,
      this.occupation,
      this.income});

  QualificationDetailsModel.fromJson(Map<String, dynamic> json) {
    qualification = json['qualification'];
    currentWorkingStatus = json['currentWorkingStatus'];
    occupation = json['occupation'];
    income = json['income'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['qualification'] = qualification;
    data['currentWorkingStatus'] = currentWorkingStatus;
    data['occupation'] = occupation;
    data['income'] = income;
    return data;
  }
}
