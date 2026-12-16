import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../resources/assets/image_assets.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/colors/app_color.dart';
import '../../controllers/userType_Controller.dart';

class RadioButtonOptionSector extends StatelessWidget {
  final String heading;
  final String section;

  const RadioButtonOptionSector({
    super.key,
    required this.heading,
    required this.section,
  });

  @override
  Widget build(BuildContext context) {
    final RadioController radioController = Get.find<RadioController>();
    final UserTypeController userTypeController = Get.put(UserTypeController());

    return Obx(() {
      bool isSelected = false;
      switch (section) {
        case AppStrings.hasChild:
          isSelected = radioController.selectedOptionHasChild.value == heading;
          break;
      }

      return GestureDetector(
        onTap: () {
          radioController.saveSelection(section, heading);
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
              width: isSelected ? 3.0 : 1, // Set the border width
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.zero,
                        child: Text(
                          heading,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            color: isSelected
                                ? WedlockPalette.purple700
                                : WedlockPalette.gray700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Center(
                  child: isSelected
                      ? SvgPicture.asset(ImageAssets.iconRadioSelect)
                      : const Icon(Icons.circle_outlined, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class RadioController extends GetxController {
  var selectedOptionHasChild = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadPreferences();
  }

  void loadPreferences() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    selectedOptionHasChild.value = prefs.getString(PreferencesString.HasChild) ?? '';
  }

  Future<void> saveSelection(String section, String value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    switch (section) {
      case 'HasChild':
        selectedOptionHasChild.value = value;
        await prefs.setString(PreferencesString.HasChild, value);
        break;
    }
  }
}
