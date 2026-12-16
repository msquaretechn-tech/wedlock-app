class CallModel {
  bool? success;
  Calls? calls;

  CallModel({this.success, this.calls});

  CallModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    calls = json['calls'] != null ? Calls.fromJson(json['calls']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (calls != null) {
      data['calls'] = calls!.toJson();
    }
    return data;
  }
}

class Calls {
  int? id;
  String? callId;
  String? userId;
  String? callerId;
  String? callieId;
  String? receiverId;
  int? totalCallDuration;

  Calls(
      {this.id,
        this.callId,
        this.userId,
        this.callerId,
        this.callieId,
        this.receiverId,
        this.totalCallDuration,
       });

  Calls.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    callId = json['callId'];
    userId = json['userId'];
    callerId = json['callerId'];
    callieId = json['callieId'];
    receiverId = json['recieverId'];
    totalCallDuration = json['totalCallDuration'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['callId'] = callId;
    data['userId'] = userId;
    data['callerId'] = callerId;
    data['callieId'] = callieId;
    data['recieverId'] = receiverId;
    data['totalCallDuration'] = totalCallDuration;
    return data;
  }
}