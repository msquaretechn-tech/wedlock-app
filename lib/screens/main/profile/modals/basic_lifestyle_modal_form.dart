import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../resources/widgets/reusable_dropdown_list_widget.dart';
import '../../../../resources/widgets/reusable_text_field.dart';
import '../../../controllers/userType_Controller.dart';
import '../../../main/profile/widgets/text_field_widget.dart';
import '../../../../app/app_size_config.dart';
import '../../../../resources/colors/app_color.dart';
import '../../../../resources/routes/routes_name.dart';
import '../../../../resources/strings/app_strings.dart';
import '../../../../resources/style/style.dart';
import '../../../../resources/widgets/custom_button.dart';
import '../../../controllers/my_details_controller.dart';

class BasicLifestyleModalForm extends StatelessWidget {
  const BasicLifestyleModalForm({super.key});

  @override
  Widget build(BuildContext context) {
    final MyDetailsController myDetailsController =
        Get.find<MyDetailsController>();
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
                AppStrings.basicAndLifestyle,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: editColor,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: const Icon(Icons.clear),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0, bottom: 8),
                      child: Text(
                        AppStrings.firstName,
                        style: getMediumStyle(color: WedlockPalette.gray700),
                      ),
                    ),
                    ReusableTextFieldWidget(
                      width: double.infinity,
                      borderColor: Colors.grey,
                      height: 40,
                      hintText: AppStrings.enterFastName,
                      isMultiline: false,
                      controller: myDetailsController.firstNameController,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 7),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0, bottom: 8),
                      child: Text(
                        AppStrings.lastName,
                        style: getMediumStyle(color: WedlockPalette.gray700),
                      ),
                    ),
                    ReusableTextFieldWidget(
                      width: double.infinity,
                      borderColor: Colors.grey,
                      height: 40,
                      hintText: AppStrings.enterLastName,
                      isMultiline: false,
                      controller: myDetailsController.lastNameController,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.displayName,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          ReusableTextFieldWidget(
            borderColor: Colors.grey,
            height: 40,
            hintText: AppStrings.enterDisplayName,
            isMultiline: false,
            controller: myDetailsController.displayNameController,
          ),

          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.maritalStatus,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          Container(
            height: 40,
            width: double.infinity,
            child: ReusableDropdownListWidget(
              items: myDetailsController.maritalStatusList,
              selectedValue: myDetailsController.selectedMaritalStatus,
              hintText: AppStrings.maritalStatus,
              onChanged: (value) {},
              hintColor: Colors.black38,
              dropDownColor: Colors.black,
              borderColor: Colors.grey,
              iconColor: Colors.grey,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 8),
            child: Text(
              AppStrings.about,
              style: getMediumStyle(color: WedlockPalette.gray700),
            ),
          ),
          CustomTextField1(
            borderColor: Colors.grey,
            height: 100,
            hintText: AppStrings.description,
            isMultiline: true,
            controller: myDetailsController.aboutController,
            errorText: myDetailsController.fieldError,
            validator: (value) => myDetailsController.validateField(value),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 2, right: 5),
            child: Align(
              alignment: Alignment.topRight,
              child: Text(
                AppStrings.word500,
                style: getMediumStyle(
                  color: AppColor.blackColor.withOpacity(1),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                fontSize: 12,
                width: AppSizes.blockSizeHorizontal * 40,
                height: 40,
                borderColor: Colors.grey,
                label: AppStrings.cancel,
                onPressed: () {
                  Navigator.of(context).pop();
                },
                backgroundColor: AppColor.activeColor,
                textColor: AppColor.blackColor,
              ),
              const SizedBox(width: 5),
              Obx(() => CustomButton(
                width: AppSizes.blockSizeHorizontal * 40,
                fontSize: 12,
                height: 40,
                borderColor: editColor,
                isLoading: myDetailsController.isLoading.value,
                label: AppStrings.save,
                onPressed: () async {
                  await myDetailsController.updatesMyLifeStyle();
                  if (context.mounted) {
                    Navigator.pop(context);
                  }
                },
                backgroundColor: editColor,
                textColor: AppColor.whiteColor,
              ))

            ],
          ),
        ],
      ),
    );
  }
}

void basicLifestyleBackgroundModal(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return const BasicLifestyleModalForm();
    },
  );
}
