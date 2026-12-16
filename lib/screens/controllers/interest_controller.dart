import 'package:get/get.dart';

class InterestController extends GetxController {
  var selectedInterests = <String>[].obs;

  var answers = <String, List<String>>{}.obs;

  void toggleInterest(String interest) {
    selectedInterests.remove('None');
    if (selectedInterests.contains(interest)) {
      selectedInterests.remove(interest);
    } else {
      selectedInterests.add(interest);
    }
    updateAnswerMap();
  }

  void selectNone() {
    if (selectedInterests.contains('None')) {
      selectedInterests.remove('None');
    } else {
      selectedInterests.clear();
      selectedInterests.add('None');
    }
    updateAnswerMap();
  }

  void updateAnswerMap() {
    answers['interests'] = selectedInterests;
  }
}
