import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../resources/strings/app_strings.dart';

class QuestionController extends GetxController {
  var isChecked = false.obs;
  var selectedOption1 = ''.obs;
  var selectedOption2 = ''.obs;
  var selectedOption3 = ''.obs;
  var selectedOption4 = ''.obs;
  var selectedOption5 = ''.obs;
  var selectedOption6 = ''.obs;
  var selectedOption7 = ''.obs;
  var selectedOption8 = ''.obs;
  var selectedOption9 = ''.obs;
  var selectedOption10 = ''.obs;
  var selectedOption11 = ''.obs;

  var currentPageIndex = 0.obs;


   RxString userType = "".obs;

  @override
  void onInit() {
    loadUserType();
    super.onInit();
    loadPageIndex();
    loadSelectedAnswers();
  }

  Future<void>loadUserType() async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userType.value = prefs.getString('userType') ??" ";
  }

  Future<void> savePageIndex() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt(PreferencesString.currentPageIndex, currentPageIndex.value);
  }

  Future<void> loadPageIndex() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? savedIndex = prefs.getInt(PreferencesString.currentPageIndex);
    if (savedIndex != null) {
      currentPageIndex.value = savedIndex;
    } else {}
  }

  var selectedAnswers = <Map<String, dynamic>>[].obs;

  bool isQuestionAnswered(int questionId) {
    return selectedAnswers.any((answer) => answer['questionId'] == questionId);
  }

  void updateSelectedInterests(List<String> interests) {
    int interestsSectionId = 12;

    selectedAnswers
        .removeWhere((element) => element['questionId'] == interestsSectionId);

    selectedAnswers.add({
      'questionId': interestsSectionId,
      'answerValue': interests,
    });

    saveSelectedAnswers(); // Save the updated list to SharedPreferences
  }

  void updateSelectedAge(String age) {
    int ageSectionId = 7;

    selectedAnswers
        .removeWhere((element) => element['questionId'] == ageSectionId);

    selectedAnswers.add({
      'questionId': ageSectionId,
      'answerValue': age,
    });

    print('Selected Age: ${selectedAnswers.last}');
    saveSelectedAnswers();
  }

  void updateSelectedAgeRange(String fromAge, String toAge) {
    int ageRangeSectionId = 8;

    selectedAnswers
        .removeWhere((element) => element['questionId'] == ageRangeSectionId);

    selectedAnswers.add({
      'questionId': ageRangeSectionId,
      'answerValue': '$fromAge-$toAge',
    });
    saveSelectedAnswers();
  }

  void updateSelection(int section, String heading) {
    Map<String, dynamic> answer = {
      'questionId': section,
      'answerValue': heading
    };

    selectedAnswers.removeWhere((element) => element['questionId'] == section);

    selectedAnswers.add(answer);

    if (section == 1) {
      selectedOption1.value = heading;
    } else if (section == 2) {
      selectedOption2.value = heading;
    } else if (section == 3) {
      selectedOption3.value = heading;
    } else if (section == 4) {
      selectedOption4.value = heading;
    } else if (section == 5) {
      selectedOption5.value = heading;
    } else if (section == 6) {
      selectedOption6.value = heading;
    } else if (section == 9) {
      selectedOption9.value = heading;
    } else if (section == 10) {
      selectedOption10.value = heading;
    } else if (section == 11) {
      selectedOption11.value = heading;
    }

    saveSelectedAnswers();
  }

  Future<void> saveSelectedAnswers() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(selectedAnswers);
    await prefs.setString(PreferencesString.selectedAnswers, jsonString);
  }

  Future<void> loadSelectedAnswers() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString(PreferencesString.selectedAnswers);
    if (jsonString != null) {
      List<dynamic> jsonData = jsonDecode(jsonString);
      selectedAnswers.value = jsonData.cast<Map<String, dynamic>>();
    } else {}
  }
}
