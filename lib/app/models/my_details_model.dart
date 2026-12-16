class MyDetailsModel {
  bool? success;
  List<Data>? data;
  String? message;

  MyDetailsModel({this.success, this.data, this.message});

  MyDetailsModel.fromJson(Map<String, dynamic> json) {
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
  String? userType;
  List<String>? profileImage;
  BasicLifestye? basicLifestye;
  FamilyDetails? familyDetails;
  PersonalBackground? personalBackground;
  ReligiousBackground? religiousBackground;
  LocationBackground? locationBackground;
  EducationAndFinancial? educationAndFinancial;
  List<String>? interestAndHobbies;
  String? connectionStatus;
  String? connectionType;
 // "connection_status": "no connection",
 // "connectionType": "none"

  Data(
      {this.profileImage,
        this.userType,
      this.basicLifestye,
      this.familyDetails,
      this.personalBackground,
      this.religiousBackground,
      this.locationBackground,
      this.educationAndFinancial,
      this.interestAndHobbies,
      this.connectionStatus,
      this.connectionType});

  Data.fromJson(Map<String, dynamic> json) {
    profileImage = json['profileImage'].cast<String>();
    basicLifestye = json['basic_and_lifestyle'] != null
        ? BasicLifestye.fromJson(json['basic_and_lifestyle'])
        : null;
    familyDetails = json['family_details'] != null
        ? FamilyDetails.fromJson(json['family_details'])
        : null;
    personalBackground = json['personal_background'] != null
        ? PersonalBackground.fromJson(json['personal_background'])
        : null;
    religiousBackground = json['religious_background'] != null
        ? ReligiousBackground.fromJson(json['religious_background'])
        : null;
    locationBackground = json['location_background'] != null
        ? LocationBackground.fromJson(json['location_background'], json)
        : null;
    educationAndFinancial = json['education_and_financial'] != null
        ? EducationAndFinancial.fromJson(json['education_and_financial'], json)
        : null;
    interestAndHobbies = (json['interest_and_hobbies'] as List?)
        ?.map((e) => e.toString())
        .where((e) => cleanProfileValue(e) != null && e != 'None')
        .toList();
    connectionStatus = json['connection_status'];
    connectionType = json['connectionType'];
    userType = json['userType'];
    onboardingAnswers = _parseAnswers(json);
  }

  /// Onboarding question answers keyed by questionId (see QuestionController):
  /// 1 gender, 2 looking for, 4 how soon to marry, 7 age, 8 age range,
  /// 9 partner in Australia, 10 horoscope, 11 religion matters.
  Map<int, String> onboardingAnswers = {};

  static Map<int, String> _parseAnswers(Map<String, dynamic> json) {
    final result = <int, String>{};
    for (final key in const [
      'answer',
      'answers',
      'questionAnswers',
      'question_answers',
      'partner_preferences',
      'partnerPreferences',
    ]) {
      final raw = json[key];
      if (raw is! List) continue;
      for (final item in raw) {
        if (item is! Map) continue;
        final id = int.tryParse('${item['questionId'] ?? item['question_id']}');
        var value = item['answerValue'] ?? item['answer_value'] ?? item['answer'];
        if (value is List) value = value.join(', ');
        final text = cleanProfileValue(value);
        if (id != null && text != null) result[id] = text;
      }
    }
    return result;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['profileImage'] = profileImage;
    if (basicLifestye != null) {
      data['basic_and_lifestyle'] = basicLifestye!.toJson();
    }
    if (familyDetails != null) {
      data['family_details'] = familyDetails!.toJson();
    }
    if (personalBackground != null) {
      data['personal_background'] = personalBackground!.toJson();
    }
    if (religiousBackground != null) {
      data['religious_background'] = religiousBackground!.toJson();
    }
    if (locationBackground != null) {
      data['location_background'] = locationBackground!.toJson();
    }
    if (educationAndFinancial != null) {
      data['education_and_financial'] = educationAndFinancial!.toJson();
    }
    data['interest_and_hobbies'] = interestAndHobbies;
    data['connection_status'] = connectionStatus;
    data['connectionType'] = connectionType;
    data['userType'] = userType;

    return data;
  }
}

class BasicLifestye {
  String? firstName;
  String? lastName;
  String? displayName;
  String? gender;
  String? age;
  String? about;
  String? maritalStatus;
  int? numberOfChildren;
  String? postedBy;
  String? userId;

  BasicLifestye(
      {this.userId,
      this.firstName,
      this.lastName,
      this.displayName,
      this.gender,
      this.age,
      this.about,
      this.maritalStatus,
      this.numberOfChildren,
      this.postedBy});

  BasicLifestye.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    gender = json['gender'];
    age = json['age'];
    about = json['about'];
    maritalStatus = json['maritalStatus'];
    numberOfChildren = json['numberOfChildren'];
    postedBy = json['postedBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['displayName'] = displayName;
    data['gender'] = gender;
    data['age'] = age;
    data['about'] = about;
    data['maritalStatus'] = maritalStatus;
    data['numberOfChildren'] = numberOfChildren;
    data['postedBy'] = postedBy;
    return data;
  }

  @override
  String toString() {
    return toJson().toString();
  }
}

class FamilyDetails {
  String? fatherOccupation;
  String? motherOccupation;
  String? numberOfSiblings;
  String? livingWithFamily;

  FamilyDetails(
      {this.fatherOccupation,
      this.motherOccupation,
      this.numberOfSiblings,
      this.livingWithFamily});

  FamilyDetails.fromJson(Map<String, dynamic> json) {
    fatherOccupation = json['fatherOccupation'];
    motherOccupation = json['motherOccupation'];
    numberOfSiblings = json['numberOfSiblings'];
    livingWithFamily = json['livingWithFamily'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fatherOccupation'] = fatherOccupation;
    data['motherOccupation'] = motherOccupation;
    data['numberOfSiblings'] = numberOfSiblings;
    data['livingWithFamily'] = livingWithFamily;
    return data;
  }
}

class PersonalBackground {
  String? height;
  String? weight;
  String? bodyType;
  String? language;
  String? smokingHabbit;
  String? drinkingHabbit;
  String? diet;

  PersonalBackground(
      {this.height,
      this.weight,
      this.bodyType,
      this.language,
      this.smokingHabbit,
      this.drinkingHabbit,
      this.diet});

  PersonalBackground.fromJson(Map<String, dynamic> json) {
    height = json['height'];
    weight = json['weight'];
    bodyType = json['bodyType'];
    language = json['language'];
    smokingHabbit = json['smokingHabbit'];
    drinkingHabbit = json['drinkingHabbit'];
    diet = json['diet'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['height'] = height;
    data['weight'] = weight;
    data['bodyType'] = bodyType;
    data['language'] = language;
    data['smokingHabbit'] = smokingHabbit;
    data['drinkingHabbit'] = drinkingHabbit;
    data['diet'] = diet;
    return data;
  }
}

class ReligiousBackground {
  String? religion;
  String? caste;
  String? community;
  String? subCommunity;
  String? gothra;
  String? timeOfBirth;
  String? dateOfBirth;
  String? placeOfBirth;
  String? motherTongue;

  ReligiousBackground(
      {this.religion,
      this.caste,
      this.community,
      this.subCommunity,
      this.gothra,
      this.timeOfBirth,
      this.dateOfBirth,
      this.placeOfBirth,
      this.motherTongue});

  ReligiousBackground.fromJson(Map<String, dynamic> json) {
    religion = json['religion'];
    caste = json['caste'];
    community = json['community'];
    subCommunity = json['subCommunity'];
    gothra = json['gothra'];
    timeOfBirth = json['timeOfBirth'];
    dateOfBirth = json['dateOfBirth'];
    placeOfBirth = json['placeOfBirth'];
    motherTongue = json['motherTongue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['religion'] = religion;
    data['caste'] = caste;
    data['community'] = community;
    data['subCommunity'] = subCommunity;
    data['gothra'] = gothra;
    data['timeOfBirth'] = timeOfBirth;
    data['dateOfBirth'] = dateOfBirth;
    data['placeOfBirth'] = placeOfBirth;
    data['motherTongue'] = motherTongue;
    return data;
  }
}

class LocationBackground {
  String? currentLocation;
  String? cityOfResidence;
  String? nationality;
  String? citizenShip;
  String? residencyVisaStatus;

  LocationBackground(
      {this.currentLocation,
      this.cityOfResidence,
      this.nationality,
      this.citizenShip,
      this.residencyVisaStatus});

  /// Country and state as saved by the onboarding location step.
  String? country;
  String? state;

  LocationBackground.fromJson(Map<String, dynamic> json,
      [Map<String, dynamic>? root]) {
    country = cleanProfileValue(json['country'] ?? root?['country']);
    state = cleanProfileValue(json['state'] ?? root?['state']);
    // Onboarding saves country/state; the server defaults these two fields to
    // "Not Specified". Fall back to what the user actually entered.
    currentLocation = cleanProfileValue(json['currentLocation']) ?? country;
    cityOfResidence = cleanProfileValue(json['cityOfResidence']) ?? state;
    nationality = cleanProfileValue(json['nationality']);
    citizenShip = cleanProfileValue(json['citizenShip']);
    residencyVisaStatus = cleanProfileValue(json['residencyVisaStatus']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['currentLocation'] = currentLocation;
    data['cityOfResidence'] = cityOfResidence;
    data['nationality'] = nationality;
    data['citizenShip'] = citizenShip;
    data['residencyVisaStatus'] = residencyVisaStatus;
    return data;
  }
}

class EducationAndFinancial {
  String? qualification;
  String? workingStatus;
  String? occupation;
  String? income;

  EducationAndFinancial(
      {this.qualification, this.workingStatus, this.occupation, this.income});

  EducationAndFinancial.fromJson(Map<String, dynamic> json,
      [Map<String, dynamic>? root]) {
    qualification = cleanProfileValue(json['qualification']);
    workingStatus = cleanProfileValue(
        json['workingStatus'] ?? json['currentWorkingStatus']);
    occupation = cleanProfileValue(json['occupation'] ?? root?['occupation']);
    income = cleanProfileValue(json['income']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['qualification'] = qualification;
    data['workingStatus'] = workingStatus;
    data['occupation'] = occupation;
    data['income'] = income;
    return data;
  }
}

/// Returns null for empty values and the server's "Not Specified" placeholder,
/// so screens show their own fallback and edit forms start empty.
String? cleanProfileValue(dynamic value) {
  if (value == null) return null;
  final text = value.toString().trim();
  if (text.isEmpty) return null;
  final lower = text.toLowerCase();
  if (lower == 'not specified' || lower == 'null' || lower == 'n/a') {
    return null;
  }
  return text;
}
