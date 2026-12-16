class SubscriptionHistoryModel {
  bool? success;
  String? message;
  List<Data>? data;

  SubscriptionHistoryModel({this.success, this.message, this.data});

  SubscriptionHistoryModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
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
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? orderId;
  String? paymentStatus;
  String? planName;
  String? purchaseDate;
  String? amount;

  Data(
      {this.orderId,
      this.paymentStatus,
      this.planName,
      this.purchaseDate,
      this.amount});

  Data.fromJson(Map<String, dynamic> json) {
    orderId = json['orderId'];
    paymentStatus = json['paymentStatus'];
    planName = json['planName'];
    purchaseDate = json['purchaseDate'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['orderId'] = orderId;
    data['paymentStatus'] = paymentStatus;
    data['planName'] = planName;
    data['purchaseDate'] = purchaseDate;
    data['amount'] = amount;
    return data;
  }
}
