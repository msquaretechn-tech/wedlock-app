class ConnectionStatusModel {
  bool? success;
  Data? data;
  String? message;

  ConnectionStatusModel({this.success, this.data, this.message});

  ConnectionStatusModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    return data;
  }
}

class Data {
  String? connectionStatus;
  String? connectionType;

  Data({this.connectionStatus, this.connectionType});

  Data.fromJson(Map<String, dynamic> json) {
    connectionStatus = json['connection_status'];
    connectionType = json['connectionType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['connection_status'] = connectionStatus;
    data['connectionType'] = connectionType;
    return data;
  }
}