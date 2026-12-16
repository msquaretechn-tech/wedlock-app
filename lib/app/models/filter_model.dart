class FilterModel {
  bool? success;
  Data? data;

  FilterModel({this.success, this.data});

  FilterModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = Data.fromJson(json['data']);
    } else if (json['profiles'] != null) {
      data = Data(
        profiles: (json['profiles'] as List<dynamic>?)
            ?.map((e) => Profiles.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> jsonMap = {};
    jsonMap['success'] = success;
    if (data != null) {
      jsonMap['data'] = data!.toJson();
    }
    return jsonMap;
  }
}

class Data {
  List<Profiles>? profiles;

  Data({this.profiles});

  Data.fromJson(Map<String, dynamic> json) {
    profiles = (json['profiles'] as List<dynamic>?)
            ?.map((e) => Profiles.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['profiles'] = profiles?.map((v) => v.toJson()).toList() ?? [];
    return data;
  }
}

class Profiles {
  String? userId;
  String? uid;
  String? fcmToken;
  bool? userStatus;
  String? usertype;
  String? occupation;
  String? firstName;
  String? lastName;
  String? displayName;
  String? religion;
  String? country;
  String? state;
  String? gender;
  String? age;
  num? matchPercentage;
  List<String>? profileImage;

  Profiles({
    this.userId,
    this.uid,
    this.fcmToken,
    this.userStatus,
    this.usertype,
    this.occupation,
    this.firstName,
    this.lastName,
    this.displayName,
    this.religion,
    this.country,
    this.state,
    this.gender,
    this.age,
    this.matchPercentage,
    this.profileImage,
  });

  Profiles.fromJson(Map<String, dynamic> json) {
    userId = json['userId'] ?? json['_id'] ?? json['id'] ?? json['uid'];
    uid = json['uid'] ?? json['userId'] ?? json['_id'] ?? json['id'];
    fcmToken = json['fcmToken'] ?? '';
    userStatus = json['userStatus'];
    usertype = json['userType'];
    occupation = json['occupation'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    religion = json['religion'];
    country = json['country'];
    state = json['state'];
    gender = json['gender'];
    age = json['age'];
    matchPercentage = json['match_percentage'] ?? json['matchPercentage'];
    profileImage =
        (json['profileImage'] as List<dynamic>?)?.cast<String>() ??
        (json['profileImages'] as List<dynamic>?)?.cast<String>() ??
        [];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['userId'] = userId;
    data['uid'] = uid;
    data['fcmToken'] = fcmToken;
    data['userStatus'] = userStatus;
    data['userType'] = usertype;
    data['occupation'] = occupation;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['displayName'] = displayName;
    data['religion'] = religion;
    data['country'] = country;
    data['state'] = state;
    data['gender'] = gender;
    data['age'] = age;
    data['matchPercentage'] = matchPercentage;
    data['profileImage'] = profileImage;
    return data;
  }
}
