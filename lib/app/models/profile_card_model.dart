class ProfileMatchedModel {
  bool? success;
  List<Profiles>? profiles;

  ProfileMatchedModel({this.success, this.profiles});

  ProfileMatchedModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['profiles'] != null) {
      profiles = <Profiles>[];
      json['profiles'].forEach((v) {
        profiles!.add(Profiles.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (profiles != null) {
      data['profiles'] = profiles!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Profiles {
  String? userId;
  String? uid;
  String? fcmToken;
  bool? userStatus;
  num? matchPercentage;
  String? gender;
  String? religion;
  String? firstName;
  String? lastName;
  String? displayName;
  String? occupation;
  String? state;
  String? country;
  String? userType;
  String? age;
  List<String>? profileImages;

  Profiles({
    this.userId,
    this.uid,
    this.fcmToken,
    this.userStatus,
    this.matchPercentage,
    this.gender,
    this.religion,
    this.firstName,
    this.lastName,
    this.displayName,
    this.occupation,
    this.state,
    this.country,
    this.age,
    this.userType,
    this.profileImages,
  });

  Profiles.fromJson(Map<String, dynamic> json) {
    userId = json['userId'] ?? json['_id'] ?? json['id'] ?? json['uid'];
    uid = json['uid'] ?? json['userId'] ?? json['_id'] ?? json['id'];
    fcmToken = json['fcmToken'] ?? '';
    userStatus = json['userStatus'];
    matchPercentage = json['match_percentage'];
    gender = json['gender'];
    religion = json['religion'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    occupation = json['occupation'];
    state = json['state'];
    country = json['country'];
    userType = json['userType'];
    age = json['age'];
    if (json['profileImages'] != null) {
      profileImages = List<String>.from(json['profileImages']);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['uid'] = uid;
    data['fcmToken'] = fcmToken;
    data['userStatus'] = userStatus;
    data['match_percentage'] = matchPercentage;
    data['gender'] = gender;
    data['religion'] = religion;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['displayName'] = displayName;
    data['occupation'] = occupation;
    data['state'] = state;
    data['country'] = country;
    data['userType'] = userType;
    data['age'] = age;
    if (profileImages != null) {
      data['profileImages'] = profileImages;
    }
    return data;
  }
}
