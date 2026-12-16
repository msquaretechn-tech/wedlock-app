class UserModel {
  final String id;
  final String userId;
  final String firstName;
  final String lastName;
  final String email;
  final String displayName;
  final String fcmToken;
  final bool isOnline;
  final String profilePic;

  UserModel({
    this.id = '',
    this.userId = '',
    this.firstName = '',
    this.lastName = '',
    this.email = '',
    this.displayName = '',
    this.fcmToken = '',
    this.isOnline = false,
    this.profilePic = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'displayName': displayName,
      'fcmToken': fcmToken,
      'isOnline': isOnline,
      'profilePic': profilePic,
    };
  }

  // Create User object from Map
  factory UserModel.fromMap(String id, Map<String, dynamic> map) {
    return UserModel(
      id: id,
      userId: map['userId'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      email: map['email'] ?? '',
      displayName: map['displayName'] ?? '',
      fcmToken: map['fcmToken'] ?? '',
      isOnline: map['isOnline'] ?? false,
      profilePic: map['profilePic'] ?? '',
    );
  }
}
