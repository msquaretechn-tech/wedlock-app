import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wedlock_application/resources/strings/app_strings.dart';
import '../../../resources/colors/app_color.dart';
import '../../controllers/userType_Controller.dart';

class EthnicitySelector extends StatelessWidget {
  final String heading;

  EthnicitySelector({
    Key? key,
    required this.heading,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final EthnicityController controller = Get.find<EthnicityController>();
    final UserTypeController userTypeController = Get.put(UserTypeController());

    return Obx(() {
      bool isSelected = controller.selectedOptions.contains(heading);

      return GestureDetector(
        onTap: () {
          controller.toggleSelection(heading);
        },
        child: Container(
          decoration: BoxDecoration(
            color: AppColor.whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            border: Border.all(
              color:
              isSelected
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                            fontWeight: FontWeight.bold,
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
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      border: Border.all(
                        color:
                        isSelected
                            ? (userTypeController.userType == "Exclusive"
                            ? AppColor.primaryColor
                            : AppColor.secondaryColor)
                            : Colors.grey,
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(4.0),
                      color:
                      isSelected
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

class EthnicityController extends GetxController {
  var selectedOptions = <String>[].obs;
  final String allOption = 'All';

  @override
  void onInit() {
    super.onInit();
    loadPreferences();
  }

  void loadPreferences() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? storedSelections = prefs.getStringList(PreferencesString.selectedEthnicity);
    if (storedSelections != null) {
      selectedOptions.assignAll(storedSelections);
    }
  }

  void saveSelections() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(PreferencesString.selectedEthnicity, selectedOptions);
  }

  void toggleSelection(String option) {
    if (option == allOption) {
      selectedOptions.clear();
      selectedOptions.add(allOption);
    } else {
      if (selectedOptions.contains(allOption)) {
        selectedOptions.remove(allOption);
      }

      if (selectedOptions.contains(option)) {
        selectedOptions.remove(option); // Deselect
      } else {
        selectedOptions.add(option); // Select
      }
    }

    saveSelections();
  }
}
