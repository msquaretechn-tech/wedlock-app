class BillingInfoModel {
  bool? success;
  Data? data;
  String? message;

  BillingInfoModel({this.success, this.data, this.message});

  BillingInfoModel.fromJson(Map<String, dynamic> json) {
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
  String? currentPlan;
  int? totalDays;
  String? expirationDate;
  String? planType;
  bool? notifications;
  int? remainingDays;
  String? price;

  Data(
      {this.currentPlan,
        this.totalDays,
        this.expirationDate,
        this.planType,
        this.notifications,
        this.remainingDays,
        this.price});

  Data.fromJson(Map<String, dynamic> json) {
    currentPlan = json['currentPlan'];
    totalDays = json['totalDays'];
    expirationDate = json['expirationDate'];
    planType = json['planType'];
    notifications = json['notifications'];
    remainingDays = json['remainingDays'];
    price = json['price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['currentPlan'] = currentPlan;
    data['totalDays'] = totalDays;
    data['expirationDate'] = expirationDate;
    data['planType'] = planType;
    data['notifications'] = notifications;
    data['remainingDays'] = remainingDays;
    data['price'] = price;
    return data;
  }
}