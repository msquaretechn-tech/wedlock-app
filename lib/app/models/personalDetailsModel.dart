class PersonalDetailsModel {
  String? firstName;
  String? lastName;
  String? displayName;
  String? contactNumber;
  String? maritalStatus;
  String? numberOfChildren;
  String? aboutYourSelf;

  PersonalDetailsModel({
    this.firstName,
    this.lastName,
    this.displayName,
    this.contactNumber,
    this.maritalStatus,
    this.numberOfChildren,
    this.aboutYourSelf,
  });

  PersonalDetailsModel.fromJson(Map<String, dynamic> json) {
    firstName = json['firstName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    contactNumber = json['contactNumber'];
    maritalStatus = json['maritalStatus'];
    numberOfChildren = json['numberOfChildren'];
    aboutYourSelf = json['aboutYourSelf'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['displayName'] = displayName;
    data['contactNumber'] = contactNumber;
    data['maritalStatus'] = maritalStatus;
    data['numberOfChildren'] = numberOfChildren;
    data['aboutYourSelf'] = aboutYourSelf;
    return data;
  }
}
