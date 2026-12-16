class UserProfilesModel {
  bool? success;
  Data? data;

  UserProfilesModel({this.success, this.data});

  UserProfilesModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<Userdata>? userdata;

  Data({this.userdata});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['userdata'] != null) {
      userdata = <Userdata>[];
      json['userdata'].forEach((v) {
        userdata!.add(Userdata.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (userdata != null) {
      data['userdata'] = userdata!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Userdata {
  String? userId;
  String? email;
  String? fcmToken;
  String? uId;
  String? userStatus;

  Userdata({this.userId, this.email, this.fcmToken, this.uId, this.userStatus});

  Userdata.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    email = json['email'];
    fcmToken = json['fcmToken'];
    uId = json['uId'];
    userStatus = json['userStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['email'] = email;
    data['fcmToken'] = fcmToken;
    data['uId'] = uId;
    data['userStatus'] = userStatus;
    return data;
  }
}
