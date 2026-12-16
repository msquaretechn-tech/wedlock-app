class OtherDetailsModel {
  String? caste;
  String? community;
  String? dateOfBirth;
  String? timeOfBirth;
  String? religion;
  String? placeOfBirth;

  OtherDetailsModel(
      {this.caste,
      this.community,
      this.dateOfBirth,
      this.timeOfBirth,
      this.religion,
      this.placeOfBirth});

  OtherDetailsModel.fromJson(Map<String, dynamic> json) {
    caste = json['caste'];
    community = json['community'];
    dateOfBirth = json['dateOfBirth'];
    timeOfBirth = json['timeOfBirth'];
    religion = json['religion'];
    placeOfBirth = json['placeOfBirth'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['caste'] = caste;
    data['community'] = community;
    data['dateOfBirth'] = dateOfBirth;
    data['timeOfBirth'] = timeOfBirth;
    data['religion'] = religion;
    data['placeOfBirth'] = placeOfBirth;
    return data;
  }
}
