class FcmTokenModel {
  String? fcmToken;
  String? uId;
  bool? userStatus;

  FcmTokenModel({
    this.fcmToken,
    this.uId,
    this.userStatus,
  });

  FcmTokenModel.fromJson(Map<String, dynamic> json) {
    fcmToken = json['fcmToken'];
    fcmToken = json['uid'];
    fcmToken = json['userStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fcmToken'] = fcmToken;
    data['uid'] = uId;
    data['userStatus'] = userStatus;
    return data;
  }
}
