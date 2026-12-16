class PlanDetailsModel {
  bool? success;
  List<Data>? data;
  String? message;

  PlanDetailsModel({this.success, this.data, this.message});

  PlanDetailsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    return data;
  }
}

class Data {
  String? id;
  String? planName;
  String? price;
  int? durationInMonths;
  String? description;
  String? planType;
  String? appleProductId;
  List<String>? featureList;

  Data(
      {this.id,
        this.planName,
        this.price,
        this.durationInMonths,
        this.description,
        this.planType,
        this.appleProductId,
        this.featureList});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    planName = json['planName'];
    price = json['price'];
    durationInMonths = json['durationInMonths'];
    description = json['description'];
    planType = json['planType'];
    appleProductId = json['appleProductId'];
    featureList = json['featureList'] != null ? List<String>.from(json['featureList']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['planName'] = planName;
    data['price'] = price;
    data['durationInMonths'] = durationInMonths;
    data['description'] = description;
    data['planType'] = planType;
    if (featureList != null) {
      data['featureList'] = featureList;
    }
    return data;
  }
}
