import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/svg.dart';
import '../../../resources/assets/image_assets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/strings/app_strings.dart';
import '../../controllers/userType_Controller.dart';

class CheckBoxOptionSelector extends StatelessWidget {
  final String heading;
  final String section;

  CheckBoxOptionSelector({
    Key? key,
    required this.heading,
    required this.section,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final CheckBoxOptionController checkBoxController = Get.find<CheckBoxOptionController>();
    final UserTypeController userTypeController = Get.put(UserTypeController());
    return Obx(() {
      bool isSelected = false;
      switch (section) {
        case AppStrings.qualification:
          isSelected = checkBoxController.selectedQualifications.contains(heading);
          break;
        case AppStrings.smokingHabits:
          isSelected = checkBoxController.selectedOptionSmokingHabits.value == heading;
          break;
        case AppStrings.workingWith:
          isSelected = checkBoxController.selectedWorkingAs.contains(heading);
          break;
      }

      return GestureDetector(
        onTap: () {
          checkBoxController.saveSelection(section, heading);
        },
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? AppColor.whiteColor : AppColor.whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            border: Border.all(
              color: isSelected
            ? (userTypeController.userType == "Exclusive"
    ? AppColor.primaryColor
        : AppColor.secondaryColor)
        : Colors.grey.shade300,
              width: isSelected ? 3.0 : 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 5.0),
                        child: Text(
                          heading,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            color: isSelected ? WedlockPalette.purple700 : WedlockPalette.gray700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Center(
                  child: section == AppStrings.smokingHabits
                      // Single choice: round radio, same as the Has Children tiles.
                      ? (isSelected
                          ? SvgPicture.asset(ImageAssets.iconRadioSelect)
                          : const Icon(Icons.circle_outlined, color: Colors.grey))
                      // Multiple choice: square checkbox.
                      : Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      border: Border.all(
                        color: isSelected
                      ? (userTypeController.userType == "Exclusive"
    ? AppColor.primaryColor
        : AppColor.secondaryColor)
        : Colors.grey,
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(4.0),
                      color: isSelected
    ? (userTypeController.userType == "Exclusive"
    ? AppColor.primaryColor
        : AppColor.secondaryColor)
        : Colors.white,
                    ),
                    child: isSelected
                        ? const Icon(
                      Icons.check,
                      size: 16.0,
                      color: AppColor.whiteColor,
                    )
                        : const SizedBox(
                      width: 16.0,
                      height: 16.0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}


class CheckBoxOptionController extends GetxController {
  // Qualification and Working As allow several choices; Smoking allows one.
  final RxList<String> selectedQualifications = <String>[].obs;
  var selectedOptionSmokingHabits = ''.obs;
  // Working As allows several choices; the other sections allow one.
  final RxList<String> selectedWorkingAs = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadPreferences();
  }

  // Function to load stored values from SharedPreferences
  void loadPreferences() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    selectedQualifications.assignAll(
        prefs.getStringList(PreferencesString.selectedQualifications) ?? const []);
    await prefs.remove(PreferencesString.selectedOptionQualification);
    selectedOptionSmokingHabits.value = prefs.getString(PreferencesString.selectedOptionSmokingHabits) ?? '';
    selectedWorkingAs.assignAll(
        prefs.getStringList(PreferencesString.selectedWorkingAs) ?? const []);
    // Drop the old single-choice "Working with" value (old sector options).
    await prefs.remove(PreferencesString.selectedOptionWorkingWith);

  }

  Future<void> saveSelection(String section, String value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();


    switch (section) {

      case AppStrings.qualification:
        _toggleMulti(selectedQualifications, value);
        await prefs.setStringList(
            PreferencesString.selectedQualifications, selectedQualifications.toList());
        break;
      case AppStrings.smokingHabits:
        selectedOptionSmokingHabits.value = value;
        await prefs.setString(PreferencesString.selectedOptionSmokingHabits, value);
        break;
      case AppStrings.workingWith:
        _toggleMulti(selectedWorkingAs, value);
        await prefs.setStringList(
            PreferencesString.selectedWorkingAs, selectedWorkingAs.toList());
        break;

    }

  }

  /// "All" clears every other choice; picking anything else clears "All".
  /// Tapping a selected option deselects it.
  void _toggleMulti(RxList<String> list, String value) {
    if (value == AppStrings.all) {
      list.assignAll([AppStrings.all]);
      return;
    }
    list.remove(AppStrings.all);
    if (!list.remove(value)) {
      list.add(value);
    }
  }
}
