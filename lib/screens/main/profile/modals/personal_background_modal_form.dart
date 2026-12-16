import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_size_config.dart';
import '../../../../resources/colors/app_color.dart';
import '../../../../resources/strings/app_strings.dart';
import '../../../../resources/style/style.dart';
import '../../../../resources/widgets/custom_button.dart';
import '../../../../resources/widgets/reusable_dropdown_list_widget.dart';
import '../../../controllers/my_details_controller.dart';
import '../../../controllers/userType_Controller.dart';

class PersonalBackgroundModalForm extends StatelessWidget {
  const PersonalBackgroundModalForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final MyDetailsController myDetailsController =
        Get.put(MyDetailsController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    Color editColor = userTypeController.userType.value == "Exclusive"
        ? AppColor.primaryColor
        : AppColor.secondaryColor;
    return AlertDialog(
      scrollable: true,
      insetPadding: const EdgeInsets.all(8),
      backgroundColor: AppColor.whiteColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text(
                AppStrings.personalBackground,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: editColor
                ),
              ),
              GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: const Icon(Icons.clear))
            ],
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.height,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.heightList,
                selectedValue: myDetailsController.selectedHeight,
                hintText: AppStrings.height,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.weight,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.weightList,
                selectedValue: myDetailsController.selectedWeight,
                hintText: AppStrings.weight,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.bodyType,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.bodyTypeList,
                selectedValue: myDetailsController.selectedBodyType,
                hintText: AppStrings.bodyType,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.language,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.languageList,
                selectedValue: myDetailsController.selectedLanguage,
                hintText: AppStrings.language,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.smokingHabbits,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.smokingHabitsList,
                selectedValue: myDetailsController.selectedSmoking,
                hintText: AppStrings.smokingHabbits,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.drinkingHabbits,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.drinkingHabitsList,
                selectedValue: myDetailsController.selectedDrink,
                hintText: AppStrings.drinkingHabbits,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.diet,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          SizedBox(
              height: 40,
              width: AppSizes.blockSizeHorizontal * 90,
              child: ReusableDropdownListWidget(
                items: myDetailsController.dietList,
                selectedValue: myDetailsController.selectedDiet,
                hintText: AppStrings.diet,
                onChanged: (value) {},
                hintColor: Colors.black38,
                dropDownColor: Colors.black,
                borderColor: Colors.grey,
                iconColor: Colors.grey,
              )),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              CustomButton(
                fontSize: 12,
                width: AppSizes.blockSizeHorizontal * 40,
                height: 40,
                borderColor: Colors.grey,
                label: AppStrings.cancel,
                onPressed: () {
                  Navigator.pop(context);
                },
                backgroundColor: AppColor.activeColor,
                textColor: AppColor.blackColor,
              ),
              const SizedBox(
                width: 5,
              ),
              Obx(
                () => CustomButton(
                  width: AppSizes.blockSizeHorizontal * 40,
                  fontSize: 12,
                  height: 40,
                  borderColor: editColor,
                  label: AppStrings.save,
                  isLoading: myDetailsController.isLoading.value,
                  onPressed: () {
                    myDetailsController.updatesPersonalBackground();
                    Navigator.pop(context);
                  },
                  backgroundColor: editColor,
                  textColor: AppColor.whiteColor,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}

void personalBackgroundModal(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return PersonalBackgroundModalForm();
    },
  );
}
