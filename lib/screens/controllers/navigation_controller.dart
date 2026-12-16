import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/strings/app_strings.dart';
import '../controllers/question_controller.dart';

class NavigationController extends GetxController {
  final QuestionController questionController = Get.put(QuestionController());

  Future<void> checkAndNavigate() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int pageIndex = prefs.getInt(PreferencesString.currentPageIndex) ?? -1;
    String token = prefs.getString(PreferencesString.token) ?? "";
    String displayName = prefs.getString(PreferencesString.displayName) ?? "";

    print("Wedlock token: $token");
    print("Wedlock displayName : $displayName");

    var form1 = prefs.getBool(PreferencesString.isPersonalFormFilled) ?? false;
    var form2 = prefs.getBool(PreferencesString.isQualificationFormFilled) ?? false;
    var form3 = prefs.getBool(PreferencesString.isLocationFormFilled) ?? false;
    var form4 = prefs.getBool(PreferencesString.isImageFormFilled) ?? false;
    var form5 = prefs.getBool(PreferencesString.isOtherFormFilled) ?? false;

    await Future.delayed(const Duration(seconds: 3));

    if (token.isNotEmpty) {
      if (!form1) {
        Get.offNamed(RouteName.personalDetailsFormScreen);
      } else if (!form2) {
        Get.offNamed(RouteName.qualificationDetailsFormScreen);
      } else if (!form3) {
        Get.offNamed(RouteName.locationDetailsFormScreen);
      } else if (!form4) {
        Get.offNamed(RouteName.uploadPhotoScreen);
      } else if (!form5) {
        Get.offNamed(RouteName.finalUploadFormScreen);
      } else {
        Get.offAllNamed(RouteName.mainScreen);
      }
    } else {
      if (pageIndex >= 0 && pageIndex < 10) {
        Get.offNamed(RouteName.questionsScreen, arguments: pageIndex);
      } else if (pageIndex == 10) {
        Get.offAllNamed(RouteName.registerScreen);
      } else {
        Get.offNamed(RouteName.onboardingScreen);
      }
    }
  }
}
