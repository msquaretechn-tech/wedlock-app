class Endpoints {
  //static var baseUrl = "http://192.168.178.96:3005";
  // static var baseUrl = "https://api.wedlock.au";
  static var baseUrl = "https://api.wedlock.com.au";

  //unAuthenticate Urls
  static var notificationUrl =
      "https://fcm.googleapis.com/v1/projects/wedlock-4f698/messages:send";
  static var sendOTP = '$baseUrl/api/v1/user/registration';
  static var verifyOTP = '$baseUrl/api/v1/user/activate-user-mobile';
  static var setOTP = '$baseUrl/api/v1/user/set-password-mobile';
  static var login = '$baseUrl/api/v1/user/login';
  static var verifyLoginOtp = '$baseUrl/api/v1/user/verify-login-otp';
  static var logout = '$baseUrl/api/v1/user/logout';
  static var forgotPassword = '$baseUrl/api/v1/user/forgot-password';
  static var deleteMyAccount = '$baseUrl/api/v1/user/delete-user';
  static var verifyOtpForForgotPassword =
      '$baseUrl/api/v1/user/verify-otp-for-mobile';
  static var resetPassword = '$baseUrl/api/v1/user/reset-password-for-mobile';
  static var changePassword = '$baseUrl/api/v1/user/change-password';
  static var updateFcmToken = '$baseUrl/api/v1/user/updateFcmToken';
  static var addPersonalDetails = '$baseUrl/api/v1/form/personalDetails';
  static var addQualificationDetails =
      '$baseUrl/api/v1/form/qualificationDetails';
  static var addLocationDetails = '$baseUrl/api/v1/form/locationDetails';
  static var addOtherDetails = '$baseUrl/api/v1/form/otherDetails';
  static var addProfileImage = '$baseUrl/api/v1/form/profileImageUpload';
  static var getUserProfiles = '$baseUrl/api/v1/profile/getDummyProfiles';
  static var getMyDetails = '$baseUrl/api/v1/profile/myDetails';
  static var getMatchedProfile = '$baseUrl/api/v1/profile/getProfiles';
  static var getUserById = '$baseUrl/api/v1/profile/getUserDetails';
  static var getFilterCount = '$baseUrl/api/v1/profile/filterFieldCount';
  static var getFilterProfile = '$baseUrl/api/v1/profile/filtered-profiles';
  static var getProfileId = '$baseUrl/api/v1/profile/allProfiles';
  static var getDiscoverProfiles = '$baseUrl/api/v1/profile/discoverProfiles';
  static var getAllProfile = '$baseUrl/api/v1/profile/allProfiles';

  static var profileContact = '$baseUrl/api/v1/profile/contact';
  static var updatePersonalDetails =
      '$baseUrl/api/v1/profile/updatePersonalDetails';
  static var updateFamilyBackground =
      '$baseUrl/api/v1/profile/updateFamilyDetails';
  static var updateReligiousBackground =
      '$baseUrl/api/v1/profile/updateReligiousBackground';
  static var updateLocationBackground =
      '$baseUrl/api/v1/profile/updateLocationDetails';
  static var updatePersonalBackground =
      '$baseUrl/api/v1/profile/updatePersonalBackground';
  static var updateEducationalBackground =
      '$baseUrl/api/v1/profile/updateEducationAndFinancialDetails';
  static var updateInterestsAndHobbies =
      '$baseUrl/api/v1/profile/updateInterstAndHobbies';
  static var updateProfileImages = '$baseUrl/api/v1/profile/updatephotoUpload';
  static var getProfileCompletion =
      '$baseUrl/api/v1/profile/getProfilePercentage';

  static var toggleFavorites = '$baseUrl/api/v1/profile/favorite/toggleFav';
  static var getFavoritesProfile =
      '$baseUrl/api/v1/profile/favorite/getFavProfile';
  static var removeFavProfile =
      '$baseUrl/api/v1/profile/favorite/removeFavProfile';

  static var addConnection = '$baseUrl/api/v1/connection/addConnection';
  static var acceptConnection = '$baseUrl/api/v1/connection/acceptConnection';
  static var rejectConnection = '$baseUrl/api/v1/connection/rejectConnection';
  static var cancelConnection = '$baseUrl/api/v1/connection/cancelConnection';
  static var removeConnection = '$baseUrl/api/v1/connection/removeConnection';
  static var getConnectionStatus =
      '$baseUrl/api/v1/connection/getConnectionStatus';
  static var getMyConnection = '$baseUrl/api/v1/connection/getMyConnections';

  static var getAllPlan = '$baseUrl/api/v1/plan/getAllPlans';
  static var createCheckoutSession =
      '$baseUrl/api/v1/subscription/createCheckoutSession';
  static var handlePaymentProcess =
      '$baseUrl/api/v1/subscription/handlePaymentProcessForMobile';
  static var verifyApplePurchase =
      '$baseUrl/api/v1/subscription/verifyApplePurchase';
  static var verifyGooglePurchase =
      '$baseUrl/api/v1/subscription/verifyGooglePurchase';
  static var getSubscriptionHistory =
      '$baseUrl/api/v1/subscription/getSubscriptionHistory';
  static var getBillingInfo = '$baseUrl/api/v1/billing/getBillingInfo';

  static var getCallDuration = '$baseUrl/api/v1/call/getCallDuration';
  static var updateCallDuration = '$baseUrl/api/v1/call/updateCallDuration';

  static var getAllNotification =
      '$baseUrl/api/v1/notifications/getAllNotification';
  static var deleteNotification =
      '$baseUrl/api/v1/notifications/deleteNotification';

  // Dropdown master-data endpoints
  static var getCitizenshipDropdown =
      '$baseUrl/api/v1/dropdown/getCitizenshipDropdown';
  static var getReligionDropdown =
      '$baseUrl/api/v1/dropdown/getReligionDropdown';
  static var getCasteDropdown = '$baseUrl/api/v1/dropdown/getCasteDropdown';
  static var getCommunityDropdown =
      '$baseUrl/api/v1/dropdown/getCommunityDropdown';
  static var getIncomeDropdown = '$baseUrl/api/v1/dropdown/getIncomeDropdown';
  static var getOccupationDropdown =
      '$baseUrl/api/v1/dropdown/getOccupationDropdown';
  static var getQualificationDropdown =
      '$baseUrl/api/v1/dropdown/getQualificationDropdown';
}
