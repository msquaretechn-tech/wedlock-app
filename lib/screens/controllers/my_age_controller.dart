import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wedlock_application/screens/controllers/question_controller.dart';

class MyAgeController extends GetxController {
  var selectedValue = ''.obs;
  var isFromDob = false.obs;
  final QuestionController checkBoxController = Get.find<QuestionController>();

  List<String> items = List<String>.generate(43, (index) => (18 + index).toString());

  @override
  void onInit() {
    super.onInit();
    loadAgeFromDob();
  }

  Future<void> loadAgeFromDob() async {
    final prefs = await SharedPreferences.getInstance();
    final day = int.tryParse(prefs.getString('dob_day') ?? '');
    final month = int.tryParse(prefs.getString('dob_month') ?? '');
    final year = int.tryParse(prefs.getString('dob_year') ?? '');
    if (day == null || month == null || year == null) return;

    final now = DateTime.now();
    final birthDate = DateTime(year, month, day);
    int age = now.year - birthDate.year;
    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    if (age >= 18) {
      final ageStr = age.toString();
      if (!items.contains(ageStr)) {
        items.add(ageStr);
      }
      isFromDob.value = true;
      setSelected(ageStr);
    }
  }

  void setSelected(String newValue) {
    selectedValue.value = newValue;
    checkBoxController.updateSelectedAge(newValue);
  }
}

class FromAgeController1 extends GetxController {
  var selectedValue = ''.obs;
  final QuestionController checkBoxController = Get.find<QuestionController>();

  List<String> items = List<String>.generate(43, (index) => (18 + index).toString());

  void fromAgeSetSelected(String newValue) {
    selectedValue.value = newValue;
    checkBoxController.updateSelectedAge(newValue);
  }
}

class ToAgeController1 extends GetxController {
  var selectedValue = ''.obs;
  final QuestionController checkBoxController = Get.find<QuestionController>();

  List<String> items = List<String>.generate(43, (index) => (18 + index).toString());

  void toAgeSetSelected(String newValue) {
    selectedValue.value = newValue;
    checkBoxController.updateSelectedAge(newValue);
  }
}

class ToAgeController extends GetxController {
  var selectedValue = ''.obs;
  final AgeRangeController ageRangeController = Get.find<AgeRangeController>();

  List<String> items = List<String>.generate(43, (index) => (18 + index).toString());

  void toAgeSetSelected(String newValue) {
    selectedValue.value = newValue;
    ageRangeController.setToAge(newValue);
  }
}


class FromAgeController extends GetxController {
  var selectedValue = ''.obs;
  final AgeRangeController ageRangeController = Get.find<AgeRangeController>();

  List<String> items = List<String>.generate(43, (index) => (18 + index).toString());

  void fromAgeSetSelected(String newValue) {
    selectedValue.value = newValue;
    ageRangeController.setFromAge(newValue);
  }
}



class AgeRangeController extends GetxController {
  var fromAge = ''.obs;
  var toAge = ''.obs;
  final QuestionController questionController = Get.find<QuestionController>();

  void setFromAge(String newValue) {
    fromAge.value = newValue;
    updateAgeRange();
  }

  void setToAge(String newValue) {
    toAge.value = newValue;
    updateAgeRange();
  }

  void updateAgeRange() {
    if (fromAge.value.isNotEmpty && toAge.value.isNotEmpty) {
      questionController.updateSelectedAgeRange(fromAge.value, toAge.value);
    }
  }
}






