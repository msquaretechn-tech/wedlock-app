class FcmTokenModel {
  String? fcmToken;
  String? uId;

  /// Sent as a string ("true" / "false"); the API expects a string.
  String? userStatus;

  FcmTokenModel({
    this.fcmToken,
    this.uId,
    this.userStatus,
  });

  FcmTokenModel.fromJson(Map<String, dynamic> json) {
    fcmToken = json['fcmToken'];
    uId = json['uid'];
    userStatus = json['userStatus']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fcmToken'] = fcmToken;
    data['uid'] = uId;
    data['userStatus'] = userStatus;
    return data;
  }
}
