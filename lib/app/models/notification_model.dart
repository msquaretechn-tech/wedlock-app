class NotificationModel {
  bool? success;
  List<Data>? data;

  NotificationModel({this.success, this.data});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? notificationId;
  String? title;
  String? message;
  Body? body;
  DateTime? createdAt;

  Data({this.notificationId, this.title, this.message, this.body, this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    notificationId = json['notificationId'];
    title = json['title'];
    message = json['message'];
    body = json['body'] != null ? Body.fromJson(json['body']) : null;
    final rawTime = json["createdAt"] ??
        json["created_at"] ??
        json["timestamp"] ??
        json["time"] ??
        json["date"] ??
        json["updatedAt"];
    if (rawTime is String) {
      createdAt = DateTime.tryParse(rawTime)?.toLocal();
    } else if (rawTime is int) {
      createdAt = DateTime.fromMillisecondsSinceEpoch(
              rawTime < 100000000000 ? rawTime * 1000 : rawTime)
          .toLocal();
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['notificationId'] = notificationId;
    data['title'] = title;
    data['message'] = message;
    data["createdAt"] = createdAt?.toIso8601String();
    if (body != null) {
      data['body'] = body!.toJson();
    }
    return data;
  }
}

class Body {
  String? type;
  String? senderId;
  String? senderName;
  String? senderImage;

  Body({this.type, this.senderId, this.senderName, this.senderImage});

  Body.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    senderId = json['senderId'];
    senderName = json['senderName'];
    senderImage = json['senderImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['senderId'] = senderId;
    data['senderName'] = senderName;
    data['senderImage'] = senderImage;
    return data;
  }
}