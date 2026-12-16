class LocationDetailsModel {
  String? citizenShip;
  String? country;
  String? state;
  String? austrailanVisaStatus;

  LocationDetailsModel(
      {this.citizenShip, this.country, this.state, this.austrailanVisaStatus});

  LocationDetailsModel.fromJson(Map<String, dynamic> json) {
    citizenShip = json['citizenShip'];
    country = json['country'];
    state = json['state'];
    austrailanVisaStatus = json['austrailanVisaStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['citizenShip'] = this.citizenShip;
    data['country'] = this.country;
    data['state'] = this.state;
    data['austrailanVisaStatus'] = this.austrailanVisaStatus;
    return data;
  }
}
